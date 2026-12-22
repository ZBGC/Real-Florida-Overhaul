-- Real Apps VI v1.2.0 - Complete Phone Home Screen Rebrand Configuration
-- Toggle any app or custom home-screen icons on/off below. Save while running to hot-reload.
-- Covers 16 stock phone apps (79 verified English text labels + 32 crisp 128x128 / 64x64 icons)
-- while keeping the full Real Miami Suite cleanly under VISE's 512 global text-override cap!

local Config = {}

Config.icons_enabled = true  -- Set false to keep stock GTA VI home-screen icons (text-only mode)

Config.enabled = {
    -- Core Social, Rideshare, Messaging, Payments & AI (v1.0 - v1.1)
    uber = true,       -- RydeMe -> Uber
    cashapp = true,    -- BuckMe -> Cash App
    whatsapp = true,   -- WhatUp -> WhatsApp
    instagram = true,  -- Snapmatic -> Instagram
    chatgpt = true,    -- WAiNK -> ChatGPT
    -- Complete Phone Home Screen Expansion (v1.2.0)
    weather = true,    -- Weather -> Weather Channel
    news = true,       -- News / Weazel News -> Miami Herald
    maps = true,       -- Map -> Google Maps icon
    photos = true,     -- Gallery -> Photos (iOS rainbow flower)
    camera = true,     -- Camera -> Pro Camera icon
    fitness = true,    -- Fitness -> Apple Fitness rings icon
    tinder = true,     -- Dating -> Tinder icon
    coinbase = true,   -- DacityCoin -> Coinbase
    zillow = true,     -- Vice City Real Estate -> Zillow
    aaa = true,        -- Scooter Bros -> AAA Roadside
    reminders = true,  -- Reminders -> iOS Reminders icon
}

Config.apps = {
    -- RydeMe -> Uber (9 hashes)
    uber = {
        { hash = 0x2AA4BEB8, text = "Uber", orig = "RydeMe" },
        { hash = 0x603D2DCF, text = "Uber", orig = "RydeMe" },
        { hash = 0x78BD0218, text = "Uber", orig = "RydeMe" },
        { hash = 0xD6BAEA7D, text = "Book an Uber", orig = "Book a RydeMe" },
        { hash = 0x5EA28566, text = "~BLIP_APP_TAXI~ Uber & Taxis", orig = "~BLIP_APP_TAXI~ RydeMe & Taxis" },
        { hash = 0xA5447B7B, text = "Uber Trips", orig = "RydeMe Trips" },
        { hash = 0x4511A5CD, text = "Uber Trips Paid For", orig = "RydeMe Trips Paid For" },
        { hash = 0x6F5D7253, text = "20% off all Uber rides", orig = "20% off all RydeMe journeys" },
        { hash = 0xDDC7283B, text = "You can use the ~b~Uber~b~ app ~BLIP_APP_TAXI~ to order a ride.", orig = "You can use the ~b~RydeMe~b~ app ~BLIP_APP_TAXI~ to order a ride." },
    },
    -- BuckMe -> Cash App (21 hashes)
    cashapp = {
        { hash = 0x507D7316, text = "Cash App", orig = "BuckMe" },
        { hash = 0x657D1C6D, text = "Cash App", orig = "BuckMe" },
        { hash = 0x7FF52330, text = "Cash App", orig = "BuckMe" },
        { hash = 0xCD5A5627, text = "Cash App", orig = "BuckMe" },
        { hash = 0xE7149948, text = "Cash App", orig = "BuckMe" },
        { hash = 0x084A7955, text = "Cash App Earned", orig = "BuckMe Earned" },
        { hash = 0xB011A8DF, text = "Cash App Earned", orig = "BuckMe Earned" },
        { hash = 0x478A484E, text = "Total Cash App Funds Lost", orig = "Total BuckMe Funds Lost" },
        { hash = 0x2BF49BCB, text = "Complete the Cash App Offer", orig = "Complete the BuckMe Offer" },
        { hash = 0xC4FB7318, text = "Complete the Cash App Offer", orig = "Complete the BuckMe Offer" },
        { hash = 0x23E56D11, text = "Cash App Family Savings Account Deposits", orig = "BuckMe Family Savings Account Deposits" },
        { hash = 0x299E374B, text = "Cash App Family Savings Account Interest", orig = "BuckMe Family Savings Account Interest" },
        { hash = 0x43F70218, text = "Cash App Tier: Buckin' Broke", orig = "BuckMe Tier: Buckin' Broke" },
        { hash = 0x2FB35991, text = "Cash App Tier: Decently Bucked", orig = "BuckMe Tier: Decently Bucked" },
        { hash = 0x0B31908E, text = "Cash App Tier: Rich as Buck", orig = "BuckMe Tier: Rich as Buck" },
        { hash = 0x1652A148, text = "You've hit your Cash App ~BLIP_APP_PAYMENT~ account balance limit.", orig = "You've hit your BuckMe ~BLIP_APP_PAYMENT~ account balance limit." },
        { hash = 0x1B1B3789, text = "Make room in your Cash App ~BLIP_APP_PAYMENT~ account to receive the full payment.", orig = "Make room in your BuckMe ~BLIP_APP_PAYMENT~ account to receive the full payment." },
        { hash = 0x45C13AF4, text = "Deposit some pocket or stashed cash into your Cash App account at an ATM.", orig = "Deposit some pocket or stashed cash into your BuckMe account at an ATM." },
        { hash = 0xAC3043FA, text = "Deposit some pocket or stashed cash into your Cash App account at an ATM.", orig = "Deposit some pocket or stashed cash into your BuckMe account at an ATM." },
        { hash = 0x01441537, text = "Complete the introductory Cash App offer to increase your balance limit.", orig = "Complete the introductory BuckMe offer to increase your balance limit." },
        { hash = 0xA7F81E3C, text = "Complete the introductory Cash App offer to increase your balance limit.", orig = "Complete the introductory BuckMe offer to increase your balance limit." },
    },
    -- WhatUp -> WhatsApp (17 hashes)
    whatsapp = {
        { hash = 0x0B981EB8, text = "WhatsApp", orig = "WhatUp" },
        { hash = 0x0BDCC349, text = "WhatsApp", orig = "WhatUp" },
        { hash = 0x0D291C77, text = "WhatsApp", orig = "WhatUp" },
        { hash = 0x2017EB6A, text = "WhatsApp", orig = "WhatUp" },
        { hash = 0x26AEB1E5, text = "WhatsApp", orig = "WhatUp" },
        { hash = 0x32ED6F78, text = "WhatsApp", orig = "WhatUp" },
        { hash = 0x34C28D7E, text = "WhatsApp", orig = "WhatUp" },
        { hash = 0x4F3FF967, text = "WhatsApp", orig = "WhatUp" },
        { hash = 0x50174756, text = "WhatsApp", orig = "WhatUp" },
        { hash = 0x85991D64, text = "WhatsApp", orig = "WhatUp" },
        { hash = 0x9694A80E, text = "WhatsApp", orig = "WhatUp" },
        { hash = 0xAFB350CD, text = "WhatsApp", orig = "WhatUp" },
        { hash = 0xB5CAA4DE, text = "WhatsApp", orig = "WhatUp" },
        { hash = 0xE56D0467, text = "WhatsApp", orig = "WhatUp" },
        { hash = 0x728A2DAC, text = "Open WhatsApp", orig = "Open WhatUp" },
        { hash = 0x160EB246, text = "Open in WhatsApp", orig = "Open in WhatUp" },
        { hash = 0x2F7C3C18, text = "WhatsApp message sent.", orig = "WhatUp message sent." },
    },
    -- Snapmatic -> Instagram (5 hashes)
    instagram = {
        { hash = 0x05D93905, text = "Instagram", orig = "Snapmatic" },
        { hash = 0x34B5A344, text = "Instagram", orig = "Snapmatic" },
        { hash = 0x543D4174, text = "Open Instagram", orig = "Open Snapmatic" },
        { hash = 0x3E5F0C51, text = "Open in Instagram", orig = "Open in Snapmatic" },
        { hash = 0xA08F7ED2, text = "Instagram Animals", orig = "Snapmatic Animals" },
    },
    -- WAiNK -> ChatGPT (8 hashes)
    chatgpt = {
        { hash = 0x037D2F90, text = "ChatGPT", orig = "WAiNK" },
        { hash = 0x4B0C05D9, text = "ChatGPT", orig = "WAiNK" },
        { hash = 0x58AE89A5, text = "ChatGPT", orig = "WAiNK" },
        { hash = 0xBC92A1E4, text = "ChatGPT", orig = "WAiNK" },
        { hash = 0xF7BD72DC, text = "~BLIP_APP_AI_ASSISTANT~ ChatGPT", orig = "~BLIP_APP_AI_ASSISTANT~ WAiNK" },
        { hash = 0xB01EB973, text = "ChatGPT IT", orig = "WAiNK IT" },
        { hash = 0xF375E1F2, text = "ChatGPT Location", orig = "WAiNK Location" },
        { hash = 0x47B73E78, text = "ChatGPT Locations", orig = "WAiNK Locations" },
    },
    -- Weather -> Weather Channel (2 hashes)
    weather = {
        { hash = 0x6D09E55D, text = "Weather Channel", orig = "Weather" },
        { hash = 0x5A900898, text = "Weather Channel", orig = "Weather App" },
    },
    -- News / Weazel News -> Miami Herald (3 hashes)
    news = {
        { hash = 0x50F26D82, text = "Miami Herald", orig = "News" },
        { hash = 0x5E481FAC, text = "Miami Herald", orig = "News App" },
        { hash = 0x40E10ECE, text = "Miami Herald", orig = "Weazel News" },
    },
    -- Gallery -> Photos (5 hashes)
    photos = {
        { hash = 0x68F8F1BC, text = "Photos", orig = "Gallery" },
        { hash = 0x82EE0DB3, text = "Photos", orig = "Gallery" },
        { hash = 0xF60827C7, text = "Photos", orig = "Gallery App" },
        { hash = 0x28580B82, text = "Open in Photos", orig = "Open in Gallery" },
        { hash = 0xD89C4291, text = "~BLIP_APP_GALLERY~ Photos", orig = "~BLIP_APP_GALLERY~ Gallery" },
    },
    -- DacityCoin -> Coinbase (2 hashes)
    coinbase = {
        { hash = 0xD53BBA1A, text = "Coinbase", orig = "DacityCoin" },
        { hash = 0x916E99DF, text = "Coinbase", orig = "DacityCoin App" },
    },
    -- Vice City Real Estate -> Zillow (3 hashes)
    zillow = {
        { hash = 0x03455954, text = "Zillow", orig = "Vice City Real Estate" },
        { hash = 0xBDE010D8, text = "Zillow", orig = "Vice City Real Estate" },
        { hash = 0xD6A63FC6, text = "Zillow", orig = "Vice City Real Estate" },
    },
    -- Scooter Bros -> AAA Roadside (4 hashes)
    aaa = {
        { hash = 0x691E6786, text = "AAA Roadside", orig = "Scooter Bros" },
        { hash = 0x90E1654F, text = "AAA Roadside", orig = "Scooter Bros" },
        { hash = 0xA35B1CFC, text = "~BLIP_APP_VEHICLE_MANAGEMENT~ AAA Roadside", orig = "~BLIP_APP_VEHICLE_MANAGEMENT~ Scooter Bros" },
        { hash = 0x7BDF3962, text = "AAA Roadside Updated ~BLIP_APP_VEHICLE_MANAGEMENT~", orig = "Scooter Bros Updated ~BLIP_APP_VEHICLE_MANAGEMENT~" },
    },
}

-- Verified GTA VI 1.0.2.1 stock phone icon asset keys (from data/ttdb/ui/ttdb_ui.ttpf)
-- All 16 stock phone apps override both their 128x128 home-screen tile icon and 64x64 small header/notification icon (32 icons total).
Config.icons = {
    uber = {
        { asset_key = "0xDA894B11C537CEA3", file = "real_apps_vi_icons/uber.png",            name = "real_apps_vi_uber" },            -- app_icon_taxi (128x128)
        { asset_key = "0x5258A6679AD39175", file = "real_apps_vi_icons/uber_small.png",      name = "real_apps_vi_uber_small" },      -- app_icon_taxi_small (64x64)
    },
    cashapp = {
        { asset_key = "0x156F0D13148B5B28", file = "real_apps_vi_icons/cashapp.png",         name = "real_apps_vi_cashapp" },         -- app_icon_payment (128x128)
        { asset_key = "0xB0D6B9AC7C0A906E", file = "real_apps_vi_icons/cashapp_small.png",   name = "real_apps_vi_cashapp_small" },   -- app_icon_payment_small (64x64)
    },
    whatsapp = {
        { asset_key = "0xCD6D915AFE40B53A", file = "real_apps_vi_icons/whatsapp.png",        name = "real_apps_vi_whatsapp" },        -- app_icon_text_messenger (128x128)
        { asset_key = "0x3656CF6A2E116706", file = "real_apps_vi_icons/whatsapp_small.png",  name = "real_apps_vi_whatsapp_small" },  -- app_icon_text_messenger_small (64x64)
    },
    instagram = {
        { asset_key = "0x2F76EE0DE2C140A5", file = "real_apps_vi_icons/instagram.png",       name = "real_apps_vi_instagram" },       -- app_icon_social_media (128x128)
        { asset_key = "0x7F9823C73700F193", file = "real_apps_vi_icons/instagram_small.png", name = "real_apps_vi_instagram_small" }, -- app_icon_social_media_small (64x64)
    },
    chatgpt = {
        { asset_key = "0xF697BDD61881D527", file = "real_apps_vi_icons/chatgpt.png",         name = "real_apps_vi_chatgpt" },         -- app_icon_ai_assistant (128x128)
        { asset_key = "0x6F2F359F5D2F6DF1", file = "real_apps_vi_icons/chatgpt_small.png",   name = "real_apps_vi_chatgpt_small" },   -- app_icon_ai_assistant_small (64x64)
    },
    weather = {
        { asset_key = "0x45259314ED0862B0", file = "real_apps_vi_icons/weather.png",         name = "real_apps_vi_weather" },         -- app_icon_weather (128x128)
        { asset_key = "0xD313AEBDA770FF1A", file = "real_apps_vi_icons/weather_small.png",   name = "real_apps_vi_weather_small" },   -- app_icon_weather_small (64x64)
    },
    news = {
        { asset_key = "0x7B83E24910C3369E", file = "real_apps_vi_icons/news.png",            name = "real_apps_vi_news" },            -- app_icon_news (128x128)
        { asset_key = "0xC84816F912EEDCB5", file = "real_apps_vi_icons/news_small.png",      name = "real_apps_vi_news_small" },      -- app_icon_news_small (64x64)
    },
    maps = {
        { asset_key = "0x4294EAA5DFFA421F", file = "real_apps_vi_icons/maps.png",            name = "real_apps_vi_maps" },            -- app_icon_map (128x128)
        { asset_key = "0xA6E26E2C18026376", file = "real_apps_vi_icons/maps_small.png",      name = "real_apps_vi_maps_small" },      -- app_icon_map_small (64x64)
    },
    photos = {
        { asset_key = "0xFBC21C2FEC307055", file = "real_apps_vi_icons/photos.png",          name = "real_apps_vi_photos" },          -- app_icon_gallery (128x128)
        { asset_key = "0xD569E67C3F0A4929", file = "real_apps_vi_icons/photos_small.png",    name = "real_apps_vi_photos_small" },    -- app_icon_gallery_small (64x64)
    },
    camera = {
        { asset_key = "0xC25D6A6B7CA1E49F", file = "real_apps_vi_icons/camera.png",          name = "real_apps_vi_camera" },          -- app_icon_camera (128x128)
        { asset_key = "0x6182BAD3FA62F287", file = "real_apps_vi_icons/camera_small.png",    name = "real_apps_vi_camera_small" },    -- app_icon_camera_small (64x64)
    },
    fitness = {
        { asset_key = "0x69DAF42E4BEC0869", file = "real_apps_vi_icons/fitness.png",         name = "real_apps_vi_fitness" },         -- app_icon_fitness (128x128)
        { asset_key = "0xD7E778CFD1CD7B40", file = "real_apps_vi_icons/fitness_small.png",   name = "real_apps_vi_fitness_small" },   -- app_icon_fitness_small (64x64)
    },
    tinder = {
        { asset_key = "0xA846CC4AAF2D03F0", file = "real_apps_vi_icons/tinder.png",          name = "real_apps_vi_tinder" },          -- app_icon_dating (128x128)
        { asset_key = "0x60E26F6510AE41BF", file = "real_apps_vi_icons/tinder_small.png",    name = "real_apps_vi_tinder_small" },    -- app_icon_dating_small (64x64)
    },
    coinbase = {
        { asset_key = "0x59F80CD85776D231", file = "real_apps_vi_icons/coinbase.png",        name = "real_apps_vi_coinbase" },        -- app_icon_crypto (128x128)
        { asset_key = "0x6E133476D9E05D34", file = "real_apps_vi_icons/coinbase_small.png",  name = "real_apps_vi_coinbase_small" },  -- app_icon_crypto_small (64x64)
    },
    zillow = {
        { asset_key = "0x60DED01BD56F4A89", file = "real_apps_vi_icons/zillow.png",          name = "real_apps_vi_zillow" },          -- app_icon_property (128x128)
        { asset_key = "0xA7216D3FD3F95729", file = "real_apps_vi_icons/zillow_small.png",    name = "real_apps_vi_zillow_small" },    -- app_icon_property_small (64x64)
    },
    aaa = {
        { asset_key = "0x45A89A7F0A26424B", file = "real_apps_vi_icons/aaa.png",             name = "real_apps_vi_aaa" },             -- app_icon_vehicle_management (128x128)
        { asset_key = "0x8430F86271A0AD2D", file = "real_apps_vi_icons/aaa_small.png",       name = "real_apps_vi_aaa_small" },       -- app_icon_vehicle_management_small (64x64)
    },
    reminders = {
        { asset_key = "0x246AC175D94E4D38", file = "real_apps_vi_icons/reminders.png",       name = "real_apps_vi_reminders" },       -- app_icon_reminder (128x128)
        { asset_key = "0xA40F6B14BBB6E725", file = "real_apps_vi_icons/reminders_small.png", name = "real_apps_vi_reminders_small" }, -- app_icon_reminder_small (64x64)
    },
}

return Config
