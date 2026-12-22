--!strict
-- Real Brands VI v1.0.0
-- Crash-free real-world vehicle & firearm brands for GTA VI (1.0.2.1) via VISE 0.9.5+.
-- Uses native vise.gameui.text_override (up to 255 bytes UTF-8 per label, zero 0xC0000005 crashes).
-- License: MIT

local VERSION = "1.0.1"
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

-- Deterministic order so car_makes & weapon_makes always claim slots first.
local CATEGORY_ORDER = {
    "car_makes",
    "weapon_makes",
    "weapon_models",
    "car_makes_extra",
    "car_models_iconic",
}

local function apply_all()
    if initialized then return end
    local g = (vise :: any).gameui
    if type(g) ~= "table" or type(g.text_override) ~= "function" then
        vise.log(TAG .. "ERROR: vise.gameui.text_override not available (requires VISE 0.9.5+)")
        initialized = true
        return
    end

    local enabled = (Config :: any).enabled or {}
    local categories = (Config :: any).categories or {}
    local seen: { [number]: boolean } = {}

    for _, cat_name in ipairs(CATEGORY_ORDER) do
        local entries = categories[cat_name]
        if enabled[cat_name] == true and type(entries) == "table" then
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
    vise.log(string.format("%sv%s loaded: %d brand label(s) overridden (%d failed)",
        TAG, VERSION, applied_count, failed_count))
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
