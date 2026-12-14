-- {"name": "WidgetListenBrainzSimilarArtists", "file": "PlaybackWidgets/WidgetListenBrainzSimilarArtists.lua", "version": 1, "desc": "Playback widget for ListenBrainz similar artists.", "order":0,"arguments":[]}
local response_headers = "Content-type: text/html\r\n"
local entries = 5
local algorithm = "session_based_days_7500_session_300_contribution_5_threshold_10_limit_100_filter_True_skip_30"

local function reply(message)
    return mympd.http_reply("200", response_headers,
        "<div class=\"text-center p-3\">" .. message .. "</div>")
end

mympd.init()
if not mympd_state.current_song then
    return reply("Not playing")
end

local song = mympd_state.current_song

local artist_mbid = mympd.firstTableValue(song.MUSICBRAINZ_ARTISTID)
if artist_mbid == "" then
    artist_mbid = mympd.firstTableValue(song.MUSICBRAINZ_ALBUMARTISTID)
end
if artist_mbid == "" then
    return reply("No MusicBrainz artist ID set.")
end

local uri = "https://labs.api.listenbrainz.org/similar-artists/json?artist_mbids=" ..
    mympd.urlencode(artist_mbid) .. "&algorithm=" .. mympd.urlencode(algorithm)
local rc, code, headers, body = mympd.http_client("GET", uri, "", "")
if rc ~= 0 or code < 200 or code >= 300 then
    return reply("Invalid response from ListenBrainz.")
end

local result = json.decode(body)
if type(result) ~= "table" then
    return reply("Invalid response from ListenBrainz.")
end

local rows = {}
for _, data in ipairs(result) do
    if type(data) == "table" and type(data.name) == "string" and type(data.artist_mbid) == "string" then
        local name = mympd.htmlencode(data.name)
        local artist_href = "https://musicbrainz.org/artist/" .. mympd.htmlencode(data.artist_mbid)
        table.insert(rows, "<li><span class=\"clickable\" data-href='{\"cmd\":\"gotoAlbumList\",\"options\":[" ..
            "\"Artist\"," .. json.encode(name) .. "]}'>" .. name .. "</span>&nbsp;&ndash;&nbsp;<small>" ..
            "<a target=\"_blank\" rel=\"noopener noreferrer\" href=\"" .. artist_href .. "\">MusicBrainz</a></small></li>")
        if #rows >= entries then
            break
        end
    end
end

if #rows == 0 then
    return reply("No similar artists found.")
end

local response_body = "<div><h4>Similar Artists</h4><ul>" .. table.concat(rows) .. "</ul></div>"
return mympd.http_reply("200", response_headers, response_body)
