# Playback Widgets

This scripts can be used as the backend for widgets in the playback view. They return a http response with html content that is displayed in the widget.

## WidgetAlbumart

Displays the albumart of the current playing song. Clicking on the widget opens the album details view.

Works also as a home screen widget.

## WidgetListenBrainzSimilarArtists

Lists similar artists for the current track using ListenBrainz Labs. Requires `MUSICBRAINZ_ARTISTID` or `MUSICBRAINZ_ALBUMARTISTID` to be enabled and present; no API key is required.

## WidgetLastFMsimilarArtists

Lists similar artists from current playing song from Last.fm. Requires an Last.fm API key configured in the variable `lastfm_api_key`.

The Last.fm API is since December 2026 only available for pro users. Existing api keys should still work for scrobbling, but new ones are only available for pro users.

- [Discussion](https://github.com/jcorporation/mympd-scripts/discussions/52)
