<p align="center">
  <img src="docs/banner.png" alt="lexsound" width="691">
</p>

> A player for your [Navidrome](https://www.navidrome.org/) server in the Omarchy bar, which also works with [Octo](https://github.com/winters27/octo) servers. Search your library, play, keep your place in podcasts, and watch the music video, without opening a browser.

**Servers:** [Navidrome](https://www.navidrome.org/) · [Octo](https://github.com/winters27/octo)

[![tests](https://github.com/lexcode/omarchy-lexsound/actions/workflows/test.yml/badge.svg)](https://github.com/lexcode/omarchy-lexsound/actions/workflows/test.yml)
[![version](https://img.shields.io/github/manifest-json/v/lexcode/omarchy-lexsound?label=version)](CHANGELOG.md)
[![omarchy](https://img.shields.io/badge/omarchy-shell%20plugin-blue)](https://omarchy.org)
[![license](https://img.shields.io/badge/license-MIT-blue)](LICENSE)

## Why lexsound

A web player or a desktop app gives your server a window of its own. On an Omarchy desktop, this plugin adds what a window doesn't: your music in the bar, a key away.

The plugin's icon (a note and the song while one plays, a pause sign while it's paused) opens a keyboard-driven panel. What an Octo server adds is marked **Octo**:

- **Now**: the song playing, here or in Octo Player, with seek, volume, like, shuffle and repeat, then the queue or synced lyrics.
- **Search**: your library. **Octo**: also the artists, albums and songs it finds online, which play straight away.
- **Keep** (**Octo**; `L` on a song found online): the server downloads it into your library. Whole albums work too. Follow it under Library → Downloads. A server set to **Stream only** saves a link instead, and the widget says so.
- **Playlists of your own**: add a song to one from its menu, start a new one, or save the queue as one. Read-only playlists aren't offered.
- **Library**: your playlists, liked songs, albums, artists, recently played, and downloads.
- **Home**: recently played, recently added and most played. **Octo**: Made for you (Liked Songs, New Releases, Rediscover, Deep Cuts), your stations and popular right now.
- **Explore**: albums to explore and genres. **Octo**: charts and its genre and decade lists.
- **Pages** for albums, artists (top songs, with the ones you don't have yet, and albums), playlists, stations, charts and genres, with Play, Shuffle and Like or Keep.
- **Stations keep going** (**Octo**): play one and the widget asks for its next songs as the queue runs out.
- **Music videos**: on Now, the song's official video from YouTube plays above it, muted and in step with the music. See [Music videos](#music-videos).
- **Podcasts**: subscribe by feed address, OPML or a search, browse a show's episodes and play them in the same player, picking up where you left off. See [Podcasts](#podcasts).

<p align="center">
  <img src="preview.png" alt="The panel open under its bar widget: the song's music video playing above it, its controls and the queue" width="420">
</p>

## Screenshots

<table>
  <tr>
    <td align="center" width="33%"><img src="docs/screenshot-search.png" alt="Search tab: typing radiohead shows artists, albums and songs"><br><b>Search</b><br><sub>Your library first; with Octo, what it finds online</sub></td>
    <td align="center" width="33%"><img src="docs/screenshot-library.png" alt="Library tab on Liked: play all, shuffle and the liked songs"><br><b>Library</b><br><sub>Playlists, liked, albums, artists, recent, downloads</sub></td>
    <td align="center" width="33%"><img src="docs/screenshot-home.png" alt="Home tab: shuffle my library, Made for you, stations and popular right now"><br><b>Home</b><br><sub>Made for you, stations and what's popular</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/screenshot-explore.png" alt="Explore tab: charts and albums to explore"><br><b>Explore</b><br><sub>Charts, genres, decades and albums to explore</sub></td>
    <td align="center"><img src="docs/screenshot-podcasts.png" alt="Podcasts tab: the feed field, refresh and export, new episodes with time left, and the shows subscribed to"><br><b>Podcasts</b><br><sub>New episodes, picking up where you left off</sub></td>
    <td align="center"><img src="docs/screenshot-settings.png" alt="Settings: music videos on, source Both, 360p, 30 song videos and 1 podcast video kept on disk"><br><b>Settings</b><br><sub>Video source, quality, and what stays on disk</sub></td>
  </tr>
</table>

## In sync with Octo Player

- **Octo Player playing on this computer.** The widget shows its song live (position, cover, queue, lyrics), and its buttons, media keys and scroll wheel control Octo Player. Octo Player publishes its song over MPRIS, and the widget knows it by name.
- **Playing here.** Songs play in mpv, and the queue is saved to your server, so apps that read the saved queue show the same song.
- **One player at a time.** Start something in Octo Player and the widget's player pauses. Start something in the panel and Octo Player pauses.
- **Play here** (or `c`) moves what plays in Octo Player, or last played on another device, to this computer, from the same song and second.

## Before you start: a server

This plugin is a client. It plays music from a server that you host yourself: [Navidrome](https://www.navidrome.org/), or [Octo](https://github.com/winters27/octo), which adds music found online, stations, charts and downloads. It doesn't work without one.

| The server runs | Address to use (Navidrome `4533`, Octo `5274`) |
| --- | --- |
| On this computer | `http://localhost:4533` |
| On another machine at home | `http://192.168.1.20:4533` (its LAN address) |
| Away from home, over [Tailscale](https://tailscale.com) | `http://<machine name>:4533` or its `100.x` address |
| Behind your own domain and reverse proxy | `https://music.example.com` |

Outside your own network, use HTTPS or Tailscale. With Octo in front of Navidrome, use Octo's address: pointed at Navidrome you get your library and nothing from Octo.

Sign in with your **Navidrome** username and password, or your account on Octo's own music server.

## Install

```bash
omarchy plugin add https://github.com/lexcode/omarchy-lexsound.git --enable
```

The plugin's icon appears in the bar. Click it and connect with the server's address and your login. It is checked against the server and saved to `~/.config/lexsound/config.json` (mode 600). It never goes into the plugin folder and never appears on a command line. The password itself never goes over the network: each request carries a salted token (Subsonic token authentication), a new one every time.

To open it from the keyboard, see [Keybindings and scripts](#keybindings-and-scripts).

Update with `omarchy plugin update lexcode.lexsound`.

### Dependencies

On the computer: everything ships with Omarchy: `python3` (standard library only, no packages), `mpv`, the shell, and for music videos `yt-dlp`, `ffmpeg` and Qt Multimedia.

On the server: Navidrome or Octo.

### Coming from "Octo for Omarchy"

The plugin was renamed, and its id changed from `lexcode.octo` to `lexcode.lexsound`, so `omarchy plugin update` can't carry it over. Remove it and add it again.

Removing it also deletes its widget settings, so first note any you changed, under `lexcode.octo` in `~/.config/omarchy/shell.json`. Then run:

```bash
omarchy-shell octo stop
omarchy plugin remove lexcode.octo
omarchy plugin add https://github.com/lexcode/omarchy-lexsound.git --enable
```

If you already ran `omarchy plugin update lexcode.octo`, the widget has left the bar: run the `remove` and `add` lines above. If music is still playing, stop it with `pkill -f 'omarchy-octo/(mpv|video)\.sock'`.

Your login, podcasts, episode progress and cached videos move to the new folders the first time it runs. Then change `octo` to `lexsound` in any keybinding or script of yours (see [Keybindings and scripts](#keybindings-and-scripts)). Widget settings start from the defaults: set the ones you noted again, under `lexcode.lexsound` in `~/.config/omarchy/shell.json`.

## Remove

Stop the plugin's player first (it keeps playing on its own after the shell restarts), then remove the plugin:

```bash
omarchy-shell lexsound stop
omarchy plugin remove lexcode.lexsound
```

Your server address and login, podcasts and episode progress stay in `~/.config/lexsound/` and covers in `~/.cache/lexsound/`, so reinstalling signs you straight back in. To delete them as well:

```bash
rm -rf ~/.config/lexsound ~/.cache/lexsound
```

## Use

Click the bar widget for the panel, middle-click to play or pause, scroll to skip.

| Key | Does |
| --- | --- |
| `1`–`6` | Now, Search, Library, Home, Explore, Podcasts |
| `/` | Search; on Podcasts, its field |
| `j` `k` / `↑` `↓`, `g` `G` | Move, first, last |
| `Enter` | Play the song (with the rest of its album or list), or open |
| `Space` | Play / pause |
| `h` `l` / `←` `→` | Seek 10 s on Now; switch list in Library |
| `n` / `a` | Play next / add to queue |
| `L` | Like; on a song found online, Keep (download it into your library; on a Stream only server, add it as a link). Not on an episode |
| `R` | Radio from the song |
| `A` / `o` | Go to artist / album; on an episode, `A` goes to its show |
| `m` or right click | The row's menu |
| `s` / `r` | Shuffle / repeat |
| `x`, `J` `K` | Remove from the queue, move it down / up |
| `y` | Queue or lyrics |
| `v` | Hide or show the video on Now |
| `[` / `]` | Move the video back / ahead half a second |
| `c` | Play here |
| `Esc` | Close the menu, go back, close |

Songs and albums found online carry a globe; one you kept shows a check until it lands in your library (on a Stream only server it is added as a link, and nothing is downloaded).

## Music videos

The widget looks for the song's own video on YouTube Music and plays it above the song on Now, muted, while the sound keeps coming from your server. It is fetched as the song starts, and the next one in the queue with it, so the video is ready by the time you open the panel.

- **The official one.** A video counts when YouTube Music marks it as an official music video, or its title says so ("Official Video", "Clipe Oficial"), from the artist's own channel (for a song by several artists, any one of theirs) and with the most views. Art tracks, a still cover over the song, are left out, as are live takes, covers, lyric videos and remixes. Every download is checked to be a moving picture; a still cover is dropped for the next best.
- **In step.** An official video is often another edit than the album's (a longer intro), so when the lengths differ the widget compares how the two recordings get louder and quieter and plays the video that many seconds ahead. It shows under the video ("lined up by 20.6 s"), or that it may be out of sync. Pause, seek and skip, and the video follows.
- **No video, nothing shown.** A song without an official video shows a line saying so, and the queue keeps the room.
- **Not the right one?** **Another video** (on hover, or beside "No official video") turns that one down for the next best. Once none is left it says so, and trying again starts over from the best.
- **Out of step?** The arrows on hover, or `[` and `]`, move the video back or ahead half a second, and the song keeps that. When the widget isn't sure it lined a video up, the controls stay up and say so.
- **On YouTube.** The YouTube button opens the clip in your browser, where the song is.
- **Hide it.** The video button beside the song's menu, or `v`, hides it for now; it is still fetched, so showing it again is instant.
- **Pin it.** The pin, on hover, puts the video in a corner of the screen, over every window, and it stays there when the panel closes. It plays each song's video as it starts and hides for a song that has none. On hover: the same controls, the next corner, and unpin. It goes away when the music stops. `omarchy-shell lexsound pinVideo` pins or unpins it from a keybinding, and `omarchy-shell lexsound videoCorner` moves it.

### Settings

The gear at the end of the panel's tabs opens Settings: music videos on or off, where they come from, their quality, and how many stay on disk, songs' and podcast episodes' apart. They are saved to the widget's entry in `~/.config/omarchy/shell.json`, where they can also be set by hand:

```json
{ "id": "lexcode.lexsound", "videos": false, "videoSource": "both", "videoHeight": 720, "videoKeep": 60, "episodeVideoKeep": 1 }
```

| Key | Default | |
| --- | --- | --- |
| `videos` | `true` | Off, nothing is looked up on YouTube or downloaded, and Now shows no video. |
| `videoSource` | `both` | Where videos come from. `download`: downloaded before they play; a watched podcast episode waits for its whole video. `both`: a watched episode's sound streams from YouTube at once while its picture downloads for Now; songs' videos download as with `download`, their sound coming from your server anyway. `stream`: nothing is downloaded; the video streams in a window of its own, floating over the others in the pinned video's corner, and a watched episode's sound streams too. A song's streamed video is still lined up with it (its sound is fetched for that and dropped) but can't be checked to be more than a still cover. A change applies to what plays next. |
| `videoHeight` | `480` | 240 to 1080. A video already downloaded at another quality is downloaded again at the new one when it plays next. |
| `videoKeep` | `60` | 5 to 500, the ones played most recently. |
| `episodeVideoKeep` | `1` | 1 to 20, the podcast episodes watched most recently. An hour-long one is about 170 MB at 480p. |

What leaves the computer: the artist and title, to YouTube Music, and the downloads or streams from YouTube that `yt-dlp` makes. The first time a song plays this takes 5 to 20 seconds; after that it plays from disk (streamed, a few seconds each time).

mpv runs `yt-dlp` only for the YouTube addresses the widget writes itself, from a video id it checked (`ytdl://https://www.youtube.com/watch?v=…`); every other address, a feed's included, is excluded from it.

### What stays on disk

- **Videos**, in `~/.cache/lexsound/videos/`, one `.mp4` a song (at 480p, no sound, about 10 MB; at 1080p about four times that). The 60 played most recently are kept (see [Settings](#settings)), about 600 MB at 480p: each time one plays it counts as new again, and when a song is looked up for the first time the rest are deleted. There is no time limit; a video you play often stays.
- **Dropped at once**: a download that turns out to be a still cover, and the sound fetched to line a video up, which only lives in a temporary folder.
- **Matches**, in `~/.cache/lexsound/videos.json`: for each song, which video it is (or that it has none) and how far it is lined up, a few hundred bytes each, never trimmed. A song whose video was deleted downloads it again without searching.

- **Podcast covers**, in `~/.cache/lexsound/covers/`, shared with song covers: the 800 most recently used are kept.
- **Podcast feeds**, in `~/.cache/lexsound/podcasts/`: a show you aren't subscribed to is dropped 30 days after it was last read.

To clear it all, delete `~/.cache/lexsound/videos/` and `videos.json`. Deleting just a song's entry from `videos.json` makes it search again.

## Podcasts

Neither Navidrome nor Octo implements podcasts, so the widget handles podcasts itself: it reads each show's feed (RSS or Atom) straight from where the show publishes it, and plays the episodes in the same player as your music. The server never hears of them: episodes are never liked, scrobbled, kept, or saved to its queue.

- **Subscribe.** On the Podcasts tab (`6`, then `/` for its field), paste a feed address (`https://…`) and press Enter. The feed is read first; an address that isn't a podcast is refused. Or type a podcast's name to search Apple's podcast directory, and open a result to subscribe from its page.
- **OPML.** Type the path of an OPML file (`~/Downloads/podcasts.opml`) and press Enter to subscribe to every feed in it. **Export OPML** saves yours to `~/podcasts.opml`.
- **New episodes**: the 50 newest across your shows, then your shows. A show's page has its description and its episodes, newest first, with the date and length; a check marks one you've played, and one under way shows the time left.
- **Play.** Enter plays an episode on its own; `n` and `a` put it next or at the end of the queue, songs and episodes mixed. Play on a show's page plays its newest episode you haven't played. On Now, the show stands where the artist would (click it for the show) and the episode's artwork is the cover.
- **Pick up where you left off.** Where you are in each episode is saved as it plays, on pause, on skip and on stop, and an episode starts from there next time, after a restart too. Past 95% it counts as played. The menu (`m`) marks one played or not played. This is kept on this computer only.
- **Feeds** are read again after an hour, or now with **Refresh all** or a show's menu. A feed that can't be read keeps the episodes read before and says so; the rest of the list is unaffected.
- **Watch video.** Many shows also post each episode on YouTube. **Watch video**, in an episode's menu or the YouTube button on Now, looks for it there: an upload with the episode's title, from a channel named like the show ("Byte Talk" for "Byte Talk - A Weekly Show About Code"), about as long as the episode. Its sound then plays in place of the feed's audio, from the same point. By default (**Both**, in [Settings](#settings)) the sound streams from YouTube within seconds and the picture shows on Now once it has downloaded, about half a minute for an hour at 480p; it can be hidden or pinned like a music video. With **Download** the whole video, picture and sound, downloads first, a few minutes for an hour-long one; with **Stream** nothing is downloaded and the picture plays in its own window. If YouTube won't stream it, the episode goes on in the feed's audio. The feed's audio and the video carry different ads, so the two can't be played in step: the video's sound is the one you hear. **Try another video** turns a wrong match down for the next best; **Back to audio** returns to the feed's audio, from the same point. The episode is watched each time it plays until then. Only asked for: no episode is looked up on its own.

What leaves the computer: requests to each show's feed host, for its feed, artwork and episodes, and the words you search for, to Apple (`itunes.apple.com`). Feed contents are treated as untrusted: only `http`/`https` addresses are followed or played, text is shown as plain text, and a feed or picture over a size limit is refused.

What leaves the computer for **Watch video**: the show's name and the episode's title, searched on YouTube, and the stream or download of the video found, all with `yt-dlp`.

On disk: your podcasts in `~/.config/lexsound/podcasts.json` and where you are in each episode in `~/.config/lexsound/podcast-progress.json` (both mode 600); read feeds in `~/.cache/lexsound/podcasts/`, and artwork with the covers. Episode videos are in `~/.cache/lexsound/episode-videos/` (at 480p, about 170 MB an hour for the picture alone, more with the sound), only the most recent (`episodeVideoKeep`), and which video each episode has in `episode-videos.json`.

## Keybindings and scripts

Omarchy's media keys control the player Omarchy's media switcher has picked, and the volume keys set the system volume. The plugin's own player isn't one of the players that switcher sees, so to control it from anywhere, bind its commands in `~/.config/hypr/bindings.lua`:

```lua
o.rebind("SUPER + SHIFT + M", "lexsound", { panel = "lexcode.lexsound" })  -- the panel, on Omarchy's Music key
o.bind("SUPER + CTRL + M", "lexsound play/pause", { ipc = "lexsound.playPause" }, { locked = true })
o.bind("SUPER + CTRL + BRACKETRIGHT", "lexsound volume up", { ipc = "lexsound.volumeUp" }, { locked = true, repeating = true })
o.bind("SUPER + CTRL + BRACKETLEFT", "lexsound volume down", { ipc = "lexsound.volumeDown" }, { locked = true, repeating = true })
```

Any key works; check what's free with `omarchy menu keybindings --print`. The same commands work from a script or a terminal:

```bash
omarchy-shell lexsound playPause          # also: next, previous, stop, shuffle, continueHere
omarchy-shell lexsound volumeUp           # or volumeDown: 5% a press
omarchy-shell lexsound setVolume 40       # 0-100
omarchy-shell lexsound pinVideo           # pin the music video to the screen, or unpin it
omarchy-shell lexsound videoCorner        # move the pinned video to the next corner
omarchy-shell lexsound status             # what plays, as JSON
```

## How it works

| File | What |
| --- | --- |
| `Service.qml` | All state: the local player, Octo Player found over MPRIS, the server's saved queue, and which one is in use. |
| `BarWidget.qml` | The bar icon and label. It loads the panel on first open and drops it a minute after it closes. |
| `Panel.qml`, `components/` | The panel: tabs, pages, row menu, keys. |
| `OctoModel.js` | Pure helpers (matching, rows, formatting), tested with node. |
| `backend/octo.py` | The only code that talks to the server, and to podcast feeds. A worker that starts on demand and exits after 3 idle minutes. Standard library only, with bounded responses, checked ids and plain text. |

Network use: your server, only when you use the panel or something plays; podcast feed hosts and Apple's directory, only from the Podcasts tab or while an episode plays (see [Podcasts](#podcasts)). While the panel is open and music plays elsewhere, it looks at the server's queue every 30 seconds; while Library → Downloads shows a download on its way, every 4 seconds. Nothing polls while the panel is closed. Covers are cached in `~/.cache/lexsound`.

## Troubleshooting

| You see | Try |
| --- | --- |
| **Can't reach the server.** | Open `http://<address>:<port>` in a browser on this computer. Check `http://` vs `https://` and the port (`:4533` or `:5274` unless a reverse proxy serves it). From outside your home network, connect Tailscale or use your public domain. A self-signed HTTPS certificate is refused: use plain `http://` on your LAN, or a real certificate. |
| **That address doesn't answer like a Navidrome or Octo server.** | The address reaches something else: the wrong port, a router page or a login page. Use the server's address, without a path such as `/app`. |
| **The server is behind a login page** (server redirected elsewhere) | A login proxy (Authelia, Authentik, Cloudflare Access…) sits in front of it. The plugin never follows a redirect to another host. Let `/rest/` through the proxy without its login. |
| **The server refused the username or password.** | Sign in with your Navidrome login, or your account on Octo's own server. If Navidrome checks passwords against a directory (LDAP, a reverse-proxy login), token sign-in can't work. |
| On Octo, search finds only your library and Home has no stations or charts | The address is Navidrome's (4533), not Octo's (5274), or Octo's online search is off. Connect again with Octo's address. |
| A kept song stays in Downloads as Failed | The row says why. Octo's dashboard (`/admin`) has its sources (Soulseek, YouTube, Lidarr) and each download's log. |
| **mpv didn't start.** / no sound | Run `mpv --version`. Check the output device with Omarchy's audio panel (`SUPER + CTRL + A`). |
| The widget doesn't follow Octo Player | It follows Octo Player on this computer. From another device, open the panel and press **Play here** (`c`). |
| Something else | Run any helper command from a terminal to see the full error, for example `python3 ~/.config/omarchy/plugins/lexcode.lexsound/backend/octo.py search '{"q": "love"}'`. |

## Develop

```bash
scripts/test.sh                                         # python + node tests
omarchy plugin validate .
python3 backend/octo.py search '{"q": "love"}'          # any helper command, from a terminal
```

## License

MIT.

lexsound is an independent project, not made or endorsed by the authors of Navidrome or Octo. Their names are used only to say which servers it works with.
