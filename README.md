# Loading Screen (FiveM)

A simple FiveM loading screen with a full-screen YouTube video background, centered logo, and looped background music with keyboard volume controls.

- Resource manifest: [fxmanifest.lua](fxmanifest.lua)
- Client script: [client.lua](client.lua)
- Web assets: [html/index.html](html/index.html), [html/styles.css](html/styles.css), [html/assets/logo.png](html/assets/logo.png), [html/assets/music.mp3](html/assets/music.mp3)
- License: [LICENSE.md](LICENSE.md)

## Features

- YouTube background video (autoplay + loop).
- Centered logo overlay.
- Looping audio with controls UI and keyboard shortcuts:
  - Arrow Up/Down: volume up/down.
  - Space: mute/unmute.
- Loading screen closes automatically on player spawn via [`isLoadingActive`](client.lua).

## Install

1. Copy this folder into your FiveM server resources (e.g. resources/[local]/fivem_loadingscreen).
2. Add to your server.cfg:
   ```cfg
   ensure fivem_loadingscreen
   ```
3. Start the server and join to see the loading screen.

## Configure

- Change the background video:
  - Edit the iframe `src` in [html/index.html](html/index.html). Replace the YouTube video ID in both `embed/<VIDEO_ID>` and `playlist=<VIDEO_ID>`.
- Change the logo:
  - Replace [html/assets/logo.png](html/assets/logo.png) and keep the same filename, or update the `<img>` `src` in [html/index.html](html/index.html).
- Change the music:
  - Replace [html/assets/music.mp3](html/assets/music.mp3). The `<audio>` element points to `assets/music.mp3`.
  - Default volume is set to 0.2 in the script inside [html/index.html](html/index.html); modify `audio.volume = 0.2;` as desired.
- Styling:
  - Tweak layout and scaling in [html/styles.css](html/styles.css).

## How it works

- The loadscreen is served by [fxmanifest.lua](fxmanifest.lua) using `loadscreen 'html/index.html'`.
- On `playerSpawned`, [client.lua](client.lua) calls `ShutdownLoadingScreenNui()` once, guarded by [`isLoadingActive`](client.lua), to close the UI.
- The video background is an iframe scaled to cover the viewport; pointer events are disabled so it won’t capture input.
- The audio element is separate from the video, allowing volume and mute control even though the video is muted for autoplay compliance.

## Notes

- Some platforms require muted video to autoplay; this is already configured via `mute=1` in [html/index.html](html/index.html).
- If you change the YouTube URL, keep `playlist=<VIDEO_ID>` for looping.

## License

Apache 2.0 — see [LICENSE.md](LICENSE.md).
