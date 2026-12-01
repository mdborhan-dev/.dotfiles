-- smart-screenshot.lua
-- Saves mpv screenshots into one folder PER VIDEO, with the timestamp in the name.
--
-- Result looks like:
--   ~/Pictures/mpv-screenshots/
--     My Movie/
--       My Movie_00-12-34.567.png
--       My Movie_01-05-10.120.png
--     Another Video/
--       Another Video_00-00-42.000.png
--
-- Keys:
--   s  -> screenshot WITH subtitles
--   S  -> screenshot WITHOUT subtitles (video only)

local utils = require("mp.utils") -- ✅ ADDED

local opts = {
    -- Where all screenshots go. Change this if you want another place.
    base_dir = "~/Pictures/mpv-screenshots",
    -- png, jpg or webp
    format = "png",
    -- ✅ ADDED: also copy every screenshot to the clipboard (true/false)
    copy_to_clipboard = true,
}

-- ✅ ADDED: copy an image file to the clipboard (Wayland or X11)
local function copy_image_to_clipboard(file)
    local mime = "image/png"
    if opts.format == "jpg" then mime = "image/jpeg" end
    if opts.format == "webp" then mime = "image/webp" end

    local args
    if os.getenv("WAYLAND_DISPLAY") then
        -- Wayland: needs wl-clipboard   (sudo pacman -S wl-clipboard)
        args = {"sh", "-c", 'wl-copy --type "$2" < "$1"', "sh", file, mime}
    else
        -- X11: needs xclip   (sudo pacman -S xclip)
        args = {"sh", "-c", 'xclip -selection clipboard -t "$2" -i "$1"', "sh", file, mime}
    end

    -- async so mpv never freezes waiting for the clipboard tool
    mp.command_native_async({name = "subprocess", args = args})
end

-- Make a string safe to use as a file/folder name
local function sanitize(name)
    name = name:gsub("[/\\:*?\"<>|]", "_")   -- characters that are bad in filenames
    name = name:gsub("%s+", " ")              -- collapse extra spaces
    name = name:gsub("^%s+", ""):gsub("%s+$", "")
    if name == "" then name = "unknown" end
    return name:sub(1, 100)                   -- keep it from getting too long
end

-- Turn seconds into HH-MM-SS.mmm
local function format_time(t)
    local h = math.floor(t / 3600)
    local m = math.floor((t % 3600) / 60)
    local s = t % 60
    return string.format("%02d-%02d-%06.3f", h, m, s)
end

local function take_screenshot(flags)
    -- Nothing is playing? Do nothing.
    local pos = mp.get_property_number("time-pos")
    if not pos then
        mp.osd_message("No video playing")
        return
    end

    -- Use the video's name (works for local files and streams)
    local title = mp.get_property("filename/no-ext") or mp.get_property("media-title") or "unknown"
    title = sanitize(title)

    -- Expand "~" into your real home path
    local base = mp.command_native({"expand-path", opts.base_dir})
    local dir = base .. "/" .. title

    -- Create the folder (mkdir -p does nothing if it already exists)
    mp.command_native({name = "subprocess", args = {"mkdir", "-p", dir}})

    local file = string.format("%s/%s_%s.%s", dir, title, format_time(pos), opts.format)

    local ok = mp.commandv("screenshot-to-file", file, flags)
    if ok then
        -- ✅ CHANGED: copy to clipboard and mention it in the message
        local msg = "Saved: " .. title .. "/" .. file:match("[^/]+$")
        if opts.copy_to_clipboard then
            copy_image_to_clipboard(file)
            msg = msg .. "\n(copied to clipboard)"
        end
        mp.osd_message(msg)
    else
        mp.osd_message("Screenshot failed")
    end
end

mp.add_key_binding("s", "smart-screenshot", function() take_screenshot("subtitles") end)
mp.add_key_binding("S", "smart-screenshot-video", function() take_screenshot("video") end)

-- ✅ ADDED: open this video's screenshot folder in your file manager.
-- Used by the folder button in uosc (script-binding smart_screenshot/open-screenshot-folder).
local function open_screenshot_folder()
    local base = mp.command_native({"expand-path", opts.base_dir})
    local dir = base
    local title = mp.get_property("filename/no-ext") or mp.get_property("media-title")
    if title then
        local d = base .. "/" .. sanitize(title)
        local info = utils.file_info(d)
        if info and info.is_dir then dir = d end   -- this video has a folder: open it
    end
    mp.command_native({name = "subprocess", args = {"mkdir", "-p", dir}})
    mp.command_native_async({name = "subprocess", args = {"xdg-open", dir}})
    mp.osd_message("Opening: " .. dir)
end
mp.add_key_binding(nil, "open-screenshot-folder", open_screenshot_folder)
