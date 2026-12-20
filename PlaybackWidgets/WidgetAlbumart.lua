-- {"name": "WidgetAlbumart", "file": "PlaybackWidgets/WidgetAlbumart.lua", "version": 1, "desc": "Playback widget for the albumart of the current playing song.", "order":0,"arguments":[]}
local response_headers = "Content-type: text/html\r\n"

local function reply(message)
    return mympd.http_reply("200", response_headers,
        "<div class=\"text-center p-3\">" .. message .. "</div>")
end

mympd.init()
if not mympd_state.current_song then
    return reply("Not playing")
end

local song = mympd_state.current_song

local artist = mympd.firstTableValue(song.Artist)
if artist == "" then
    artist = mympd.firstTableValue(song.AlbumArtist)
end
local album = song.Album or ""
if album == "" then
    album = "Unknown album"
end

local album_id = mympd_state.current_album
if mympd.isnilorempty(album_id) or mympd.isnilorempty(song.uri) then
    return reply("No albumart found.")
end

local image_html = "<svg width=\"100%\" viewBox=\"0 0 1 1\" preserveAspectRatio=\"xMidYMid meet\">" ..
    "<image href=\"albumart-thumb?offset=0&uri=" .. mympd.urlencode(song.uri) ..
    "\" width=\"1\" height=\"1\" preserveAspectRatio=\"xMidYMid meet\"/></svg>"
local text_html = "<p class=\"text-center mt-1 mb-0 text-truncate w-100 px-1\">" ..
    mympd.htmlencode(album) .. "&nbsp;&ndash;&nbsp;" .. mympd.htmlencode(artist) .. "</p>"

local click_attr = "data-href='{\"cmd\":\"gotoAlbum\",\"options\":[" .. json.encode(album_id) .. "]}'"

local response_body = "<div class=\"list-group-item list-group-item-action clickable\" " .. click_attr .. ">" ..
    "<div class=\"pe-none d-flex flex-column w-100 align-items-center p-2\">" ..
    image_html ..
    text_html ..
    "</div></div>"

return mympd.http_reply("200", response_headers, response_body)
