--!strict
-- Real Brands VI v1.16.1
-- Real vehicle makes and models, full vehicle names on the map, and real firearm names, shown through
-- VISE's text functions, plus native .dgtex car badges, a Chevrolet gauge cluster, ammo boxes, Miami
-- sports jerseys and real streetwear and luxury clothing textures.
-- License: MIT

local VERSION = "1.16.1"
local TAG = "[RealBrandsVI] "

local ok_cfg, Config = pcall(require, "real_brands_vi_config")
if not ok_cfg or type(Config) ~= "table" then
    vise.log(TAG .. "ERROR: could not load scripts/lib/real_brands_vi_config.luau: " .. tostring(Config))
    return
end

local ok_user, UserCfg = pcall(require, "user_real_brands_vi")
if ok_user and type(UserCfg) == "table" then
    for k, v in pairs(UserCfg) do
        if k == "enabled" and type(v) == "table" and type((Config :: any).enabled) == "table" then
            for ek, ev in pairs(v) do
                (Config :: any).enabled[ek] = ev
            end
        elseif k ~= "categories" then
            (Config :: any)[k] = v
        end
    end
    vise.log(TAG .. "Loaded user overrides from scripts/lib/user_real_brands_vi.luau")
end

local ok_i18n, I18n = pcall(require, "real_brands_vi_i18n")

local native_hashes: { number } = {}
local gameui_hashes: { number } = {}
local initialized = false

-- Clothes: the first names (shops, brands and the sports gear) use the two stores above. The rest use the game item
-- text store, which has room of its own, so the shared stores are never filled up by shirts and shoes.
local CLOTHES_IN_STORES = 400
-- Since VISE 0.9.9 each item text also takes a place in the shared gameui store (512 for all mods) when one is free.
-- They go in a little later than everything else, so the map names of other mods find their places first.
local ITEM_TEXT_WAIT_S = 5.0
local item_text_count = 0
local item_text_failed = 0
local item_text_wait = 0.0
local late_items: { { hash: number, name: string } } = {}

-- Deterministic order so primary HUD makes, iconic car models, and core firearms always claim slots first.
local CATEGORY_ORDER = {
    "car_makes",
    "car_models_iconic",
    "car_models_expanded",
    "weapon_makes",
    "weapon_models",
    "car_makes_extra",
    "weapon_models_long",
    "car_makes_more",
    "weapon_desert_eagle",
    "weapon_models_more",
    "clothes_and_shops",
    "vehicle_names",
    "vehicle_info_names",
    "souvenir_clothes",
}

-- These go to the gameui store first, so the native store keeps room for other mods.
local GAMEUI_FIRST: { [string]: boolean } = {
    vehicle_names = true,
    vehicle_info_names = true,
}

-- Only vehicle categories are localized. Weapon and clothing tables stay English even when
-- a make string is shared (for example Taurus is both a Ford model and a firearm brand).
local VEHICLE_CATEGORIES: { [string]: boolean } = {
    car_makes = true,
    car_models_iconic = true,
    car_models_expanded = true,
    car_makes_extra = true,
    car_makes_more = true,
    vehicle_names = true,
    vehicle_info_names = true,
}

local function should_load_category(cat_name: string, enabled: any, compact_hud_only: boolean): boolean
    if cat_name == "car_makes_extra" then
        if compact_hud_only then return false end
        return enabled.car_makes == true and enabled.car_makes_extra ~= false
    end
    if cat_name == "weapon_models_long" then
        if compact_hud_only then return false end
        return enabled.weapon_models == true and enabled.weapon_models_long ~= false
    end
    if cat_name == "car_makes_more" then return enabled.car_makes == true end
    if cat_name == "weapon_desert_eagle" or cat_name == "weapon_models_more" then return enabled.weapon_models == true end
    if cat_name == "vehicle_names" or cat_name == "vehicle_info_names" or cat_name == "clothes_and_shops" then
        return not compact_hud_only and enabled[cat_name] == true
    end
    return enabled[cat_name] == true
end

local function set_native(hash: number, text: string): boolean
    local nat = (vise :: any).native
    if type(nat) ~= "table" or type(nat.call) ~= "function" then return false end
    local ok, res = pcall(nat.call, "VISE::_SET_TEXT_LABEL", "u32,str->b", hash, text)
    return ok and res == true
end

local function set_gameui(hash: number, text: string): (boolean, string)
    local g = (vise :: any).gameui
    if type(g) ~= "table" or type(g.text_override) ~= "function" then return false, "no_text_api" end
    local ok, res, err = pcall(g.text_override, hash, text)
    if ok and res == true then return true, "" end
    return false, tostring(ok and err or res)
end

local function set_text_dual(hash: number, text: string, gameui_first: boolean): (boolean, string)
    if gameui_first then
        local ok, why = set_gameui(hash, text)
        if ok then return true, "gameui" end
        if set_native(hash, text) then return true, "native" end
        return false, why
    end
    if set_native(hash, text) then return true, "native" end
    local ok, why = set_gameui(hash, text)
    if ok then return true, "gameui" end
    return false, why
end

local function set_item_text(hash: number, text: string): boolean
    local nat = (vise :: any).native
    if type(nat) ~= "table" or type(nat.call) ~= "function" then return false end
    local words = buffer.create(#text + 1)
    buffer.writestring(words, 0, text)
    local ok, res = pcall(nat.call, "VISE::_TEXT_SET", "u64,buf->i32", hash, words)
    return ok and res == 1
end

local function apply_all()
    if initialized then return end

    local compact_hud_only = ((Config :: any).compact_hud_only == true)
    local enabled = (Config :: any).enabled or {}
    local categories = (Config :: any).categories or {}
    local lang = "en"
    if ok_i18n and type(I18n) == "table" and type((I18n :: any).detect_language) == "function" then
        lang = (I18n :: any).detect_language((Config :: any).language)
    end
    local seen: { [number]: boolean } = {}
    local native_count = 0
    local gameui_count = 0
    local failed_count = 0
    local clothes = 0
    local localized_count = 0

    for _, cat_name in ipairs(CATEGORY_ORDER) do
        local entries = categories[cat_name]
        if should_load_category(cat_name, enabled, compact_hud_only) and type(entries) == "table" then
            for _, item in ipairs(entries) do
                local base_name = item.name
                local new_name = base_name
                if type(base_name) == "string" and lang ~= "en" and VEHICLE_CATEGORIES[cat_name] and ok_i18n and type(I18n) == "table" then
                    new_name = (I18n :: any).translate(base_name, lang)
                    if new_name ~= base_name then
                        localized_count += 1
                    end
                end
                local hashes = item.hashes
                if type(new_name) == "string" and #new_name > 0 and #new_name <= 255 and type(hashes) == "table" then
                    for _, h in ipairs(hashes) do
                        if type(h) == "number" and h ~= 0 and not seen[h] then
                            seen[h] = true
                            local ok, where
                            if cat_name == "clothes_and_shops" then
                                clothes += 1
                                if clothes > CLOTHES_IN_STORES then
                                    table.insert(late_items, { hash = h, name = new_name })
                                    ok, where = true, "item"
                                else
                                    ok, where = set_text_dual(h, new_name, false)
                                end
                            else
                                ok, where = set_text_dual(h, new_name, GAMEUI_FIRST[cat_name] == true)
                            end
                            if ok then
                                if where == "native" then
                                    native_count += 1
                                    table.insert(native_hashes, h)
                                elseif where ~= "item" then
                                    gameui_count += 1
                                    table.insert(gameui_hashes, h)
                                end
                            else
                                failed_count += 1
                                if failed_count <= 5 then
                                    vise.log(string.format("%sWARN: failed 0x%08X (%s -> %s): %s",
                                        TAG, h, tostring(item.orig), new_name, tostring(where)))
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    initialized = true
    local mode_str = compact_hud_only and "compact HUD" or "full"
    vise.log(string.format("%sv%s (%s mode, lang=%s, %d localized) loaded: %d brand/model label(s) overridden (%d native, %d gameui, %d failed), %d clothing name(s) follow",
        TAG, VERSION, mode_str, lang, localized_count, native_count + gameui_count, native_count, gameui_count, failed_count, #late_items))
end

local function apply_late_items()
    for _, item in ipairs(late_items) do
        if set_item_text(item.hash, item.name) then
            item_text_count += 1
        else
            local ok, where = set_text_dual(item.hash, item.name, false)
            if ok then
                item_text_count += 1
                table.insert(if where == "native" then native_hashes else gameui_hashes, item.hash)
            else
                item_text_failed += 1
            end
        end
    end
    vise.log(string.format("%sclothing names: %d set, %d failed", TAG, item_text_count, item_text_failed))
    late_items = {}
end

vise.on_tick(function(dt: number)
    if not initialized then
        apply_all()
    elseif #late_items > 0 then
        item_text_wait += dt
        if item_text_wait >= ITEM_TEXT_WAIT_S then
            apply_late_items()
        end
    end
end)

vise.on_unload(function()
    local nat = (vise :: any).native
    if type(nat) == "table" and type(nat.call) == "function" then
        for _, h in ipairs(native_hashes) do
            pcall(nat.call, "VISE::_CLEAR_TEXT_LABEL", "u32->b", h)
        end
    end
    local g = (vise :: any).gameui
    if type(g) == "table" and type(g.text_clear) == "function" then
        for _, h in ipairs(gameui_hashes) do
            pcall(g.text_clear, h)
        end
    end
    vise.log(string.format("%sunloaded: cleared %d native + %d gameui brand override(s)",
        TAG, #native_hashes, #gameui_hashes))
end)
