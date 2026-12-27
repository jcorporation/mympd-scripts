-- {"name": "WidgetAlbums", "file": "HomeWidgets/WidgetAlbums.lua", "version": 5, "desc": "Home widget for albums.", "order":0,"arguments":["view|select;newest;random","entries","cover|checkbox"]}
local headers = "Content-type: text/html\r\n"
local method
local options

local rc, msg = mympd.check_arguments({view = "notempty", entries = "number"})
if rc == false then
    local body = "<div class=\"text-center p-3\">" .. msg .. "</div>"
    return mympd.http_reply("500", headers, body)
end

local entries = tonumber(mympd_arguments.entries)

if mympd_arguments.view == "newest" then
    method = "MYMPD_API_DATABASE_ALBUM_LIST"
    options = {
        expression = "",
        sort = "Last-Modified",
        sortdesc = false,
        fields = {
            "AlbumArtist",
            "Album"
        },
        offset = 0,
        limit = entries
    }
elseif mympd_arguments.view == "random" then
    method = "MYMPD_API_DATABASE_LIST_RANDOM"
    options = {
        plist = "Database",
        quantity = entries,
        mode = 2
    }
else
    return mympd.http_reply("200", headers, "<p>Invalid view</p>")
end
local rows = {}
local result
rc, result = mympd.api(method, options)
if rc == 0 then
    for _,data in ipairs(result.data)
    do
        if mympd_arguments.cover == true then
            table.insert(rows, "<div class=\"list-group-item list-group-item-action clickable d-flex align-items-center\" data-href='{\"cmd\":\"gotoAlbum\",\"options\":[\"" .. data.AlbumId .. "\"]}'>" ..
                "<div class=\"pe-none me-2 d-inline-block align-middle\"><svg width=\"32\" height=\"32\" viewBox=\"0 0 1 1\" preserveAspectRatio=\"xMidYMid meet\">" ..
                "<image href=\"albumart-thumb/" .. mympd.htmlencode(data.AlbumId) .. "\" width=\"1\" height=\"1\" preserveAspectRatio=\"xMidYMid meet\"/></svg></div>" ..
                "<div class=\"pe-none text-truncate\"><div class=\"text-truncate\">" .. mympd.htmlencode(data.Album) .. "</div><small>" ..
                mympd.htmlencode(table.concat(data.AlbumArtist, ", ")) .. "</small></div></div>")
        else
            table.insert(rows, "<div class=\"list-group-item list-group-item-action clickable\" data-href='{\"cmd\":\"gotoAlbum\",\"options\":[\"" .. data.AlbumId .. "\"]}'>" ..
            mympd.htmlencode(data.Album) .. "<br/><small>" ..
            mympd.htmlencode(table.concat(data.AlbumArtist, ", ")) .. "</small></div>")
        end
    end
end

local body = "<div class=\"list-group list-group-flush\">" ..
    table.concat(rows) ..
    "</div>"

return mympd.http_reply("200", headers, body)
