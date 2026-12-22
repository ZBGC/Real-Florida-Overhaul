--!strict
-- Real Apps VI v1.2.0
-- Rebrands GTA VI's complete in-game smartphone home screen (16 apps: Uber, Cash App, WhatsApp,
-- Instagram, ChatGPT, Weather Channel, Miami Herald, Google Maps, Photos, Pro Camera, Apple Fitness,
-- Tinder, Coinbase, Zillow, AAA Roadside, Reminders) — both labels AND 128x128 / 64x64 icons cleanly via VISE 0.9.5+.
-- License: MIT

local VERSION = "1.3.0"
local TAG = "[RealAppsVI] "

local ok_cfg, Config = pcall(require, "real_apps_vi_config")
if not ok_cfg or type(Config) ~= "table" then
    vise.log(TAG .. "ERROR: could not load scripts/lib/real_apps_vi_config.luau: " .. tostring(Config))
    return
end

local applied_hashes: { number } = {}
local bound_assets: { string } = {}
local text_done = false
local icons_done = false
local icon_retry_wait = 0
local icon_attempts = 0
local MAX_ICON_ATTEMPTS = 30

local function apply_text()
    if text_done then return end
    local g = (vise :: any).gameui
    if type(g) ~= "table" or type(g.text_override) ~= "function" then
        vise.log(TAG .. "ERROR: vise.gameui.text_override not available (requires VISE 0.9.5+)")
        text_done = true
        return
    end

    local enabled = (Config :: any).enabled or {}
    local apps_tbl = (Config :: any).apps or {}
    local ext_tbl = (Config :: any).extended_apps or {}
    local compact_labels = ((Config :: any).compact_labels ~= false)
    local seen: { [number]: boolean } = {}
    local applied_count = 0
    local failed_count = 0

    local function apply_table(tbl: any)
        for app_key, entries in pairs(tbl) do
            if enabled[app_key] ~= false and type(entries) == "table" then
                for _, item in ipairs(entries) do
                    local h = item.hash
                    local txt = item.text
                    if type(h) == "number" and h ~= 0 and type(txt) == "string" and #txt > 0 and #txt <= 255 and not seen[h] then
                        seen[h] = true
                        local ok, res, err = pcall(g.text_override, h, txt)
                        if ok and res == true then
                            applied_count += 1
                            table.insert(applied_hashes, h)
                        else
                            failed_count += 1
                            if failed_count <= 5 then
                                vise.log(string.format("%sWARN: text failed 0x%08X (%s): %s", TAG, h, tostring(app_key), tostring(err or res)))
                            end
                        end
                    end
                end
            end
        end
    end

    apply_table(apps_tbl)
    if not compact_labels then
        apply_table(ext_tbl)
    end

    text_done = true
    vise.log(string.format("%sv%s loaded: %d app label(s) overridden (%d failed)",
        TAG, VERSION, applied_count, failed_count))
end

local function apply_icons()
    if icons_done then return end
    if (Config :: any).icons_enabled == false then
        icons_done = true
        return
    end
    local g = (vise :: any).gameui
    if type(g) ~= "table" or type(g.picture_load) ~= "function" or type(g.picture_bind) ~= "function" then
        vise.log(TAG .. "NOTE: picture_bind not available on this VISE build; keeping stock icons")
        icons_done = true
        return
    end

    if type(g.available) == "function" then
        local ok_av, is_av = pcall(g.available)
        if not (ok_av and is_av) then
            return
        end
    end

    icon_attempts += 1
    local enabled = (Config :: any).enabled or {}
    local icons_tbl = (Config :: any).icons or {}
    local inapp_tbl = (Config :: any).inapp_assets or {}
    local wp_tbl = (Config :: any).wallpapers or {}
    local wp_enabled = ((Config :: any).wallpapers_enabled ~= false)
    local bound_count = 0
    local failed_count = 0
    local transient_fail = false

    local function bind_list(entries: any)
        if type(entries) ~= "table" then return end
        for _, item in ipairs(entries) do
            local asset_key = item.asset_key
            local file_path = item.file
            local pic_name = item.name
            if type(asset_key) == "string" and type(file_path) == "string" and type(pic_name) == "string" then
                local ok_l, pic_key, why_l = pcall(g.picture_load, file_path, pic_name)
                if ok_l and (type(pic_key) == "string" or type(pic_key) == "number") then
                    local ok_b, res_b, why_b = pcall(g.picture_bind, asset_key, pic_key)
                    if ok_b and res_b == true then
                        bound_count += 1
                        table.insert(bound_assets, asset_key)
                    else
                        local reason = tostring(ok_b and why_b or res_b)
                        if reason == "unavailable" then
                            transient_fail = true
                        else
                            failed_count += 1
                            vise.log(string.format("%sWARN: picture_bind failed %s (%s): %s", TAG, asset_key, pic_name, reason))
                        end
                    end
                else
                    local reason = tostring(ok_l and why_l or pic_key)
                    if reason == "unavailable" then
                        transient_fail = true
                    else
                        failed_count += 1
                        vise.log(string.format("%sWARN: picture_load failed %s: %s", TAG, file_path, reason))
                    end
                end
            end
        end
    end

    for app_key, entries in pairs(icons_tbl) do
        if enabled[app_key] ~= false then
            bind_list(entries)
        end
    end
    for app_key, entries in pairs(inapp_tbl) do
        if enabled[app_key] ~= false then
            bind_list(entries)
        end
    end
    if wp_enabled then
        bind_list(wp_tbl)
    end

    if transient_fail and bound_count == 0 and icon_attempts < MAX_ICON_ATTEMPTS then
        icon_retry_wait = 60
        return
    end

    icons_done = true
    vise.log(string.format("%sv%s icons bound: %d phone icon(s) overridden (%d failed)",
        TAG, VERSION, bound_count, failed_count))
end

vise.on_tick(function(_dt: number)
    if not text_done then
        apply_text()
    end
    if not icons_done then
        if icon_retry_wait > 0 then
            icon_retry_wait -= 1
        else
            apply_icons()
        end
    end
end)

vise.on_unload(function()
    local g = (vise :: any).gameui
    if type(g) == "table" then
        if type(g.picture_bind) == "function" then
            for _, asset_key in ipairs(bound_assets) do
                pcall(g.picture_bind, asset_key)
            end
        end
        if type(g.text_clear) == "function" then
            for _, h in ipairs(applied_hashes) do
                pcall(g.text_clear, h)
            end
        end
    end
    vise.log(string.format("%sunloaded: cleared %d label(s) and %d icon binding(s)",
        TAG, #applied_hashes, #bound_assets))
end)
