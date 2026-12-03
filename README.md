<p align="center">
  <img src="docs/icon.png" width="96" alt="">
</p>

<h1 align="center">Chroma</h1>

<p align="center">Spotify, in glass.</p>

<p align="center">
  <a href="https://github.com/skopevoj/spoti.pw/releases/latest"><img src="https://img.shields.io/github/v/release/skopevoj/spoti.pw?style=for-the-badge&label=Release&color=2F5BFF" alt="Latest release"></a>
  <img src="https://img.shields.io/badge/iOS-000000?style=for-the-badge&logo=ios&logoColor=white" alt="iOS">
  <img src="https://img.shields.io/badge/Spotify-9.2.4-1ED760?style=for-the-badge&logo=spotify&logoColor=white" alt="Spotify 9.2.4">
  <img src="https://img.shields.io/badge/License-PolyForm_Strict_1.0.0-blue?style=for-the-badge" alt="PolyForm Strict 1.0.0">
</p>

<p align="center">
  <a href="https://chroma.pw">chroma.pw</a> ·
  <a href="#install">Install</a> ·
  <a href="https://discord.gg/9e4GR8TKMj">Discord</a>
</p>

<p align="center">
  <img src="docs/media/player.webp" width="24%" alt="The player">
  <img src="docs/media/lyrics.webp" width="24%" alt="Lyrics word by word">
  <img src="docs/media/covers.webp" width="24%" alt="An album page with its animated cover">
  <img src="docs/media/tab-bar-shader.webp" width="24%" alt="A shader around the tab bar">
</p>

A no-jailbreak tweak that redesigns the Spotify app for iOS in Liquid Glass: lyrics word by word,
animated covers, shaders behind the player, lyrics on the lock screen, podcasts in the new look and
sound controls. It goes into your own decrypted IPA, which you sign with your own certificate.

Chroma changes how Spotify looks and adds features of its own. It unlocks nothing Spotify charges for:
your account keeps exactly what its plan gives it, Free or Premium, ads and limits included.

Built and tested on **Spotify 9.2.4**. Use that version's IPA: another version may patch fine and then
break.

| | |
|---|---|
| The redesign | **iOS 26+** |
| Spotify's own look, with Chroma's extras | iOS 16.1+ |

## What's in it

### Lyrics, word by word

Each word lights up as it's sung, and the lines around it blur. Tap a line to jump there.

- Translations under each line, and romanised or furigana lines
- Pick the song's lyrics source and adjust its timing by holding the lyrics button
- Right-to-left scripts the right way round
- Lyrics on the lock screen, in a style you pick

<p align="center">
  <img src="docs/media/translation.webp" width="30%" alt="Lyrics translated line by line">
  <img src="docs/media/lock-screen.webp" width="30%" alt="Picking a lock screen lyrics style">
</p>

### Covers that move

Animated covers play in the player, on album pages, in lists, on Home and in Search.

- Hold a cover to pick what shows there: an animated cover from another edition, or your own picture
  or clip
- Your own logos in place of album and artist names, with an editor
- A CD that slides out of its case

<p align="center">
  <img src="docs/media/cd.webp" width="30%" alt="A CD sliding out of the album cover">
</p>

### Shaders

Moving pictures behind the player and around the tab bar, from built-in ones or ones shared on
chroma.pw.

<p align="center">
  <img src="docs/media/shaders.webp" width="30%" alt="Picking a shader behind the player">
</p>

### The tab bar

The Music app style tab bar and mini player. Pick the tabs, their order and the mini player's
controls, and the player opens out of the mini player.

<p align="center">
  <img src="docs/media/tab-bar.webp" width="30%" alt="The tab bar page">
  <img src="docs/media/glass.webp" width="30%" alt="Liquid Glass options">
</p>

### Sound

EQ, bass boost, balance for each output, headphone corrections and presets, plus speed, pitch and
reverb.

<p align="center">
  <img src="docs/media/sound.webp" width="30%" alt="Audio effects">
</p>

### And more

- Podcasts in the redesign, with show and episode pages and an episode player
- A landscape player
- A Live Activity with the controls, the queue or a sleep timer
- App icons, an app-wide font, an accent colour and true black
- Chroma in ten languages

## Install

No IPA is distributed. Bring a decrypted **Spotify 9.2.4** IPA; you get an unsigned IPA to sign with
SideStore, Feather or any certificate signer. No Mac needed.

### In the browser

Open [chroma.pw/patch](https://chroma.pw/patch), choose the IPA and download the patched one. The IPA
is patched on your device and never uploaded.

### With GitHub Actions

Fork the repo, enable Actions, run **Build IPA from your own Spotify IPA**. It takes a direct link to
your decrypted `.ipa`, patches it with the newest release and hands the IPA back as a workflow artifact.
The link is masked in the log and the result stays in your fork. An older fork needs **Sync fork**
first.

### Signing

Sign with a bundle id matching your certificate's App ID. If it doesn't match, the app still works
but tapping the player on the lock screen won't open it, and it tells you on first launch which id
to use. In Feather, copy the App ID into **Identifier** and leave **PPQ protection** off; AltStore,
SideStore and Sideloadly get this right on their own.

The app keeps Spotify's bundle id, so it installs over the real Spotify.

## Community

The [Discord server](https://discord.gg/9e4GR8TKMj) has help, previews of upcoming features and a
message when a release is out. Bugs can also go to [issues](https://github.com/skopevoj/spoti.pw/issues).

## Contributing

Pull requests are welcome. The pull request's description has a box for agreeing to the
[Contributor License Agreement](CLA.md), which gives the project's owner the rights to the
contribution; it is ticked once, before the first pull request is merged.

## Star history

<a href="https://star-history.com/#skopevoj/spoti.pw&Date">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/svg?repos=skopevoj/spoti.pw&type=Date&theme=dark">
    <img src="https://api.star-history.com/svg?repos=skopevoj/spoti.pw&type=Date" alt="Star history chart">
  </picture>
</a>

## Credits

[cyan](https://github.com/asdfzxcvbn/pyzule-rw) injects, [Theos](https://theos.dev) builds, and
[FLEX](https://github.com/FLEXTool/FLEX), as hopeless's AutoFLEX build in `vendor/`, is the inspector
the view trees are read through. The headphone corrections come from
[AutoEq](https://github.com/jaakkopasanen/AutoEq).

## License

Since 0.50 Chroma is developed in a private repository; the source here is that of 0.22.0 and the
0.23.0 beta. It is available under the [PolyForm Strict License 1.0.0](LICENSE): you can read the
code and use the mod yourself, but not change it, reuse it in other projects or redistribute it.
Releases up to v0.21.1 were published under GPL-3.0 and stay under it. Files in `vendor/` and
`.agents/` keep their own licences.

Not affiliated with Spotify.
