<p align="center">
  <img src="docs/icon.png" width="128" alt="Pulse icon">
</p>

<h1 align="center">Pulse</h1>

<p align="center">
  Your Mac's battery, temperature, power and Spotify, in one menu bar icon and the notch.<br>
  <a href="https://github.com/jotapefernandes/pulse-releases/releases/latest"><b>⬇︎ Download the latest version</b></a>
</p>

<p align="center">
  <img src="docs/power.png" width="392" alt="Power panel"><br>
  <img src="docs/island.png" width="460" alt="Notch island"><br>
  <img src="docs/panel.png" width="360" alt="Full panel">
</p>

## Install

Open **Terminal**, paste this line and press Enter:

```sh
curl -fsSL https://raw.githubusercontent.com/jotapefernandes/pulse-releases/main/install.sh | sh
```

It downloads the latest Pulse, puts it in Applications and opens it. Run it again any time to reinstall.

<details>
<summary>Or install by hand</summary>

1. Download **Pulse.zip** from the [latest release](https://github.com/jotapefernandes/pulse-releases/releases/latest) and open it.
2. First launch only: **right-click Pulse.app › Open**, then **Open** again (the app isn't notarized by Apple). If macOS still blocks it, go to **System Settings › Privacy & Security** and click **Open Anyway**.
3. Pulse offers to move itself to Applications.
</details>

Pulse lives in the menu bar (a battery with %). Click it for the power panel, right-click for settings, hover the notch for the island.

Requires macOS 14 or newer · Apple Silicon and Intel · English and Portuguese (menu › Idioma / Language).

## What you get

- **Power panel**: charge limit with alerts, Discharge and Top Up, live energy flow, heat protection and your battery's real health in mAh.
- **Notch island**: chip temperature, CPU, power, battery and a Spotify mini player (like, seek, volume) tinted by the album art. Right-click the ♥ to save the song to a playlist. Up to 5 Reminders from the lists you pick, most urgent first with a countdown. Choose what shows next to the notch (or nothing) and which monitors show the island. Screens without a notch get a tiny aurora slit at the top that opens it.
- **Full panel**: hover the menu bar icon for energy flow, battery health, charts, swap, fan, thermal state and the apps using the most CPU. Click it to pin it.
- **Game overlay**: shows up over fullscreen games with the bottleneck diagnosis, in the same look as the rest of Pulse. Press ⌥⌘F to measure the game's FPS and 1% low for 10 seconds. ⌥⌘O shows/hides, ⌥⌘E minimizes.
- **Updates**: Pulse checks here once a day and installs by itself when the Mac has been idle for 5 minutes, never during a game. If a new version doesn't open, the previous one comes back. Turn it off or update by hand in **⚙ › Check for updates…**.

## Permissions

Nothing is asked to install or update. Each feature asks once, only when you use it, and updates keep the answer (every version is signed with the same certificate):

- **Spotify**: seeing the song, artist and cover needs no account and no permission. The play buttons and volume ask for **Automation › Spotify**, and the ♥ for **Accessibility**; connect your account instead (⚙ › Notch island) and neither is needed, plus you get playlists.
- **Reminders**: read only, when you click Allow in the island.
- **Notifications**: only if you turn on the charge or heat alerts.
- **Screen Recording**: only for the game FPS (⌥⌘F). Pulse counts new frames for 10 seconds; nothing is recorded or saved.

## Security

Every release is signed (Ed25519) and its app is code-signed with the Pulse certificate. Pulse checks both before updating itself, so a swapped file on GitHub or on the way isn't installed. The installer checks only the code signature, and the install command trusts this repository: whoever controlled it could change the script itself. You can [read the script](install.sh) before running it. The app is checked again at the moment it's swapped in. The Spotify login uses PKCE in your browser (Pulse never sees your password) and the access is kept in a file only your Mac account can read (not the Keychain, which would ask for your password after every update).

Versions up to 4.14 also left a copy of that access, and of the songs you played, in the Mac's network cache (`~/Library/Caches`), inside your own account. 4.15 deletes it the first time it opens and no longer writes any network cache. If you connected Spotify on a Mac you no longer use, you can cut the access at [spotify.com/account/apps](https://www.spotify.com/account/apps).

## License

[MIT](LICENSE). Pulse is not affiliated with Spotify or Apple.

---

<sub>Em português: este repositório guarda os downloads do Pulse. Para instalar, abra o Terminal, cole a linha acima e aperte Enter. O app também fala português (⚙ › Ajustes › Idioma / Language).</sub>
