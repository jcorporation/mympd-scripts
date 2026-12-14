# Playback Widgets

This scripts can be used as the backend for widgets in the playback view. They return a http response with html content that is displayed in the widget.

## WidgetListenBrainzSimilarArtists

Lists similar artists for the current track using ListenBrainz Labs. Requires `MUSICBRAINZ_ARTISTID` or `MUSICBRAINZ_ALBUMARTISTID` to be enabled and present; no API key is required.

## WidgetLastFMsimilarArtists

Lists similar artists from current playing song from Last.fm. Requires an Last.fm API key configured in the variable `lastfm_api_key`.
