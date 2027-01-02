# ``OversizeUI/ListCoverLayout``

@Metadata {
    @DocumentationExtension(mergeBehavior: override)
}

A `List` beneath a stretchy cover.

## Overview

``ListCoverLayout`` is ``CoverLayout`` for list-shaped screens: the cover behaves the same way,
but the content is a native `List`, so rows get swipe actions, edit mode and selection.

## Basic Usage

```swift
NavigationStack {
    ListCoverLayout("Playlist") {
        ListSection("Tracks") {
            ForEach(tracks) { track in
                ListRow(track.title, subtitle: track.artist)
            }
        }
    } cover: {
        Image("playlist-art")
            .resizable()
            .scaledToFill()
    }
}
```

## Navigation Title

The cover is drawn above the `List`, so that buttons and other controls inside it stay tappable.
Use an inline navigation title:

```swift
ListCoverLayout("Playlist") {
    ListSection("Tracks") {
        ForEach(tracks) { track in
            ListRow(track.title)
        }
    }
} cover: {
    Image("playlist-art")
        .resizable()
        .scaledToFill()
}
.toolbarTitleDisplayMode(.inline)
```

- Do not use `.large` or `.inlineLarge`, and do not rely on the automatic mode on a pushed screen:
  the cover hides a large title until the list is scrolled.
- A swipe that starts on the cover does not scroll the list, so keep the cover short enough to leave
  room for rows.

## Selection

Not available on watchOS.

```swift
@State private var selection: Set<Track.ID>?

ListCoverLayout("Playlist", selection: $selection) {
    ListSection {
        ForEach(tracks) { track in
            ListRow(track.title)
        }
    }
} cover: {
    Image("playlist-art")
        .resizable()
        .scaledToFill()
}
```

## Topics

### Related layouts

- ``CoverLayout``
- ``ListLayout``
