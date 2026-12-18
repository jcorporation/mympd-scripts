# Last.fm

Scrobble tracks, send now playing and feedback from myMPD to Last.fm.

## Create variables

| VARIABLE | VALUE |
| -------- | ----- |
| lastfm_api_key | your api key |
| lastfm_secret | your shared secret |
| lastfm_session_key | your session key |
| scrobble_genre_blacklist | Comma separated list of genres that should not be scrobbled. |

You can use the script `Lastfm.lua` with the trigger argument set to `key` to fetch and set the session key. It will asks for your Last.fm username and password. Set the variables `lastfm_api_key` and `lastfm_secret` before.

The Last.fm API is since December 2026 only available for pro users. Existing api keys should still work for scrobbling, but new ones are only available for pro users.

- [Discussion](https://github.com/jcorporation/mympd-scripts/discussions/52)

## Set triggers for events

| EVENT | SCRIPT | ARGUMENT |
| ----- | ------ | -------- |
| mpd_player | Lastfm | trigger = player |
| mympd_scrobble | Lastfm | trigger = scrobble |
| mympd_feedback | Lastfm | trigger = feedback |

***

- Initial version: https://github.com/loop333/mympd_lastfm_scrobbler
- [License](LICENSE)
