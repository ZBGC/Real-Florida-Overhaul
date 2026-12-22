--!strict
-- Real Brands VI v1.3.0
-- Crash-free real-world vehicle makes, iconic car models & firearm brands for GTA VI (1.0.2.1) via VISE 0.9.5+.
-- Supports Config.compact_hud_only = true (default) to unlock 45 car makes + 46 iconic car models +
-- 10 firearm makes + 31 core firearms simultaneously (149 slots) safely alongside Real Florida Overhaul!
-- License: MIT

local VERSION = "1.3.0"
local TAG = "[RealBrandsVI] "

local ok_cfg, Config = pcall(require, "real_brands_vi_config")
if not ok_cfg or type(Config) ~= "table" then
    vise.log(TAG .. "ERROR: could not load scripts/lib/real_brands_vi_config.luau: " .. tostring(Config))
    return
end

local applied_hashes: { number } = {}
local applied_count = 0
local failed_count = 0
local initialized = false

-- Deterministic order so primary HUD makes, iconic car models, and core firearms always claim slots first.
local CATEGORY_ORDER = {
    "car_makes",
    "car_models_iconic",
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

local function apply_all()
    if initialized then return end
    local g = (vise :: any).gameui
    if type(g) ~= "table" or type(g.text_override) ~= "function" then
        vise.log(TAG .. "ERROR: vise.gameui.text_override not available (requires VISE 0.9.5+)")
        initialized = true
        return
    end

    local compact_hud_only = ((Config :: any).compact_hud_only ~= false)
    local enabled = (Config :: any).enabled or {}
    local categories = (Config :: any).categories or {}
    local seen: { [number]: boolean } = {}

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
                            local ok, res, err = pcall(g.text_override, h, new_name)
                            if ok and res == true then
                                applied_count += 1
                                table.insert(applied_hashes, h)
                            else
                                failed_count += 1
                                if failed_count <= 5 then
                                    vise.log(string.format("%sWARN: failed 0x%08X (%s -> %s): %s",
                                        TAG, h, tostring(item.orig), new_name, tostring(err or res)))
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
    vise.log(string.format("%sv%s (%s mode) loaded: %d brand/model label(s) overridden (%d failed)",
        TAG, VERSION, mode_str, applied_count, failed_count))
end

vise.on_tick(function(_dt: number)
    if not initialized then
        apply_all()
    end
end)

vise.on_unload(function()
    local g = (vise :: any).gameui
    if type(g) == "table" and type(g.text_clear) == "function" then
        for _, h in ipairs(applied_hashes) do
            pcall(g.text_clear, h)
        end
    end
    vise.log(string.format("%sunloaded: cleared %d brand override(s)", TAG, #applied_hashes))
end)
