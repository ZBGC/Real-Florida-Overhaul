--!strict
-- Real Brands VI v1.6.0
-- Crash-free real-world vehicle makes (all 119 HUD+shop hashes), 86 iconic + expanded car models
-- & 55 firearm brands/models (282 total labels) via VISE's 1,024-slot VISE::_SET_TEXT_LABEL store
-- (with automatic overflow to vise.gameui.text_override) + 124 native .dgtex car badges, Chevy gauge,
-- ammo boxes, Wave 1 + Wave 2 Miami sports jerseys, AND real-asset streetwear & luxury clothing
-- (Supreme, Nike, Adidas, Louis Vuitton, Gucci, Salvatore Ferragamo, Versace)!
-- License: MIT

local VERSION = "1.6.0"
local TAG = "[RealBrandsVI] "

local ok_cfg, Config = pcall(require, "real_brands_vi_config")
if not ok_cfg or type(Config) ~= "table" then
    vise.log(TAG .. "ERROR: could not load scripts/lib/real_brands_vi_config.luau: " .. tostring(Config))
    return
end

local native_hashes: { number } = {}
local gameui_hashes: { number } = {}
local initialized = false

-- Deterministic order so primary HUD makes, iconic car models, and core firearms always claim slots first.
local CATEGORY_ORDER = {
    "car_makes",
    "car_models_iconic",
    "car_models_expanded",
    "weapon_makes",
    "weapon_models",
    "car_makes_extra",
    "weapon_models_long",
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
    return enabled[cat_name] == true
end

local function set_text_dual(hash: number, text: string): (boolean, string)
    local nat = (vise :: any).native
    if type(nat) == "table" and type(nat.call) == "function" then
        local ok_n, res_n = pcall(nat.call, "VISE::_SET_TEXT_LABEL", "u32,str->b", hash, text)
        if ok_n and res_n == true then
            return true, "native"
        end
    end
    local g = (vise :: any).gameui
    if type(g) == "table" and type(g.text_override) == "function" then
        local ok_g, res_g, err_g = pcall(g.text_override, hash, text)
        if ok_g and res_g == true then
            return true, "gameui"
        end
        return false, tostring(ok_g and err_g or res_g)
    end
    return false, "no_text_api"
end

local function apply_all()
    if initialized then return end

    local compact_hud_only = ((Config :: any).compact_hud_only == true)
    local enabled = (Config :: any).enabled or {}
    local categories = (Config :: any).categories or {}
    local seen: { [number]: boolean } = {}
    local native_count = 0
    local gameui_count = 0
    local failed_count = 0

    for _, cat_name in ipairs(CATEGORY_ORDER) do
        local entries = categories[cat_name]
        if should_load_category(cat_name, enabled, compact_hud_only) and type(entries) == "table" then
            for _, item in ipairs(entries) do
                local new_name = item.name
                local hashes = item.hashes
                if type(new_name) == "string" and #new_name > 0 and #new_name <= 255 and type(hashes) == "table" then
                    for _, h in ipairs(hashes) do
                        if type(h) == "number" and h ~= 0 and not seen[h] then
                            seen[h] = true
                            local ok, where = set_text_dual(h, new_name)
                            if ok then
                                if where == "native" then
                                    native_count += 1
                                    table.insert(native_hashes, h)
                                else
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
    vise.log(string.format("%sv%s (%s mode) loaded: %d brand/model label(s) overridden (%d native, %d gameui, %d failed)",
        TAG, VERSION, mode_str, native_count + gameui_count, native_count, gameui_count, failed_count))
end

vise.on_tick(function(_dt: number)
    if not initialized then
        apply_all()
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
