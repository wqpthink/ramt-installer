<div align="center">

# RAMT

**English** · [简体中文](README.zh-CN.md)

**One connection. One window. Terminal and files side by side.**

Cross-platform SSH client & SFTP file manager · Windows / macOS / Linux · Android app

Terminal · SFTP · Remote Desktop (RDP) · Local Terminal · Jump Hosts · SOCKS5 / HTTP Tunnels · Local Client Proxy · Server Monitor · Local API for Scripts & AI Agents

🔒 **Your data stays on your computer** · nothing uploaded, nothing collected · passwords and private keys encrypted by the operating system's credential protection

[![Release](https://img.shields.io/github/v/release/wqpthink/ramt-installer)](https://github.com/wqpthink/ramt-installer/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/wqpthink/ramt-installer/total)](https://github.com/wqpthink/ramt-installer/releases)
![Platform](https://img.shields.io/badge/platform-Windows%20%7C%20macOS%20%7C%20Linux%20%7C%20Android-blue)
![Arch](https://img.shields.io/badge/arch-x64%20%7C%20arm64-blue)
[![Data](https://img.shields.io/badge/data-stays%20on%20your%20computer-brightgreen)](#-data-and-key-security)

[Download](#-download) · [Get started](#-get-started-in-three-steps) · [Features](#-features) · [Data security](#-data-and-key-security) · [FAQ](#-faq) · [Changelog](https://github.com/wqpthink/ramt-installer/releases) · [License](#-license-agreement)

</div>

RAMT puts an interactive SSH terminal and an SFTP file manager in the same tab, sharing one connection; when you need a graphical interface, the same SSH connection also opens the server's remote desktop (RDP), embedded in a tab, without exposing port 3389. Built for developers, DevOps engineers and system administrators: SSH jump hosts (ProxyJump), SOCKS5 and HTTP proxy on a single port, a local client proxy that routes this computer's connections by program and destination, drag-and-drop transfers, server resource monitoring, and a local REST / WebSocket API that lets scripts and AI agents use the hosts you have already configured.

---

## Why RAMT

- 🔒 **Your data stays on your computer**: strictly no access to any private data, no server, nothing uploaded. Passwords and private keys are encrypted and kept only by the operating system's credential protection (Windows DPAPI / macOS Keychain / Linux Secret Service), never written to disk in plain text and never saved as separate key files; a changed server fingerprint shows a red warning and the connection is refused by default. See [Data and key security](#-data-and-key-security).
- 🪟 **Terminal and files in one view**: Terminal on the left, files on the right, in the same tab, with a draggable split. No more two programs and two sets of connections like **PuTTY + WinSCP** or **Xshell + Xftp**.
- 🪜 **Jump hosts, set up once**: give a target host its jump host chain (up to 5 hops) and just click the target to connect; terminal, files, transfers, proxy tunnels and remote desktop all go through the jump hosts automatically.
- 🖥️ **Remote desktop over SSH too**: choose "Open Remote Desktop" on a configured SSH host (jump hosts included) and the server's graphical desktop (GNOME Remote Desktop or xrdp on Linux, or Windows Remote Desktop) opens embedded in a tab, next to the File view if you like. RDP travels through the SSH tunnel, so the server does not expose port 3389 and you need no separate remote desktop client.
- 💻 **Local commands without switching windows**: click "Open local terminal" in the connections panel (or press `Ctrl+Shift+L`) and this computer's PowerShell, cmd, bash or zsh opens in a tab; in PowerShell on Windows, bash forms such as `ls -la`, `grep`, `rm -rf` and `touch` work as well.
- 🌐 **One port, two proxies**: when you reach an internal network through SSH, the same local port serves both **SOCKS5** and **HTTP** proxy - browsers, `curl`, `HTTPS_PROXY` and old tools that only speak HTTP proxy all work directly.
- 🧭 **Rules decide which programs and sites use a proxy**: the local client proxy sends this computer's connections to a SOCKS5 / HTTP / HTTPS proxy server, directly or nowhere, by program, domain / IP and port - programs without proxy settings included, no other proxy tool needed; the proxy server can be one of RAMT's own proxy tunnels. (Registered version)
- 🤖 **Usable by scripts and AI agents**: a built-in HTTP API (REST + WebSocket, listening on this computer only by default, optionally on the LAN) lets other programs use the hosts, jump hosts and credentials configured in RAMT to run commands, drive terminals, read and write files, and upload or download. Fingerprint confirmation and passwords are handled through the API, so nobody has to watch the window.
- 📱 **On your phone too**: the Android app brings the SSH terminal, SSH tunnels and remote desktop; the remote desktop reaches internal networks through an SSH tunnel and works like a touchpad - one finger is the mouse, two fingers sliding turn the wheel, spreading or pinching zooms the picture.
- 📊 **Server status at a glance**: the bottom right corner shows live CPU / GPU, memory and disk usage of the current server (Linux servers) and follows tab switches.
- 🔗 **Configure a host once**: the terminal, file browser, uploads, downloads and remote desktop share one SSH connection, so you enter the password once. When the server runs out of sessions, RAMT opens another connection without asking for the password again.
- 🖱️ **Drag in to upload, drag out to download**: drag files from File Explorer / Finder to upload; select remote files and drag them to the desktop to download (native drag and drop, not a "Save as" dialog).
- ♻️ **Close and reopen, everything is still there**: tab order, split ratio and the current folders are restored and reconnected automatically.
- 🧘 **Nothing extra**: no account, no cloud, no ads, no sidebar - your data stays on your computer.

---

## 📦 Download

Get the latest desktop version from the **[Releases page](https://github.com/wqpthink/ramt-installer/releases/latest)** (`x.y.z` is the version). Every platform has an installer and a portable version, for x64 and ARM64:

| System | Installer (recommended) | Portable (no installation) |
|---|---|---|
| **Windows 10 / 11** (x64) | `RAMT-x.y.z-win-x64-setup.exe` | `RAMT-x.y.z-win-x64-portable.zip` (unpack it and run `RAMT.exe` inside; data is kept in `ramt-data/` in the same folder, so the whole folder can live on a USB drive) |
| **Windows on ARM** (e.g. Snapdragon laptops) | `RAMT-x.y.z-win-arm64-setup.exe` | `RAMT-x.y.z-win-arm64-portable.zip` |
| **macOS** (Apple silicon, M series) | `RAMT-x.y.z-mac-arm64.dmg` | `RAMT-x.y.z-mac-arm64.zip` |
| **macOS** (Intel) | `RAMT-x.y.z-mac-x64.dmg` | `RAMT-x.y.z-mac-x64.zip` |
| **Linux** (x64, Debian / Ubuntu etc.) | `RAMT-x.y.z-linux-amd64.deb` | `RAMT-x.y.z-linux-x86_64.AppImage` (data is kept in `ramt-data/` next to it) |
| **Linux** (ARM64) | `RAMT-x.y.z-linux-arm64.deb` | `RAMT-x.y.z-linux-arm64.AppImage` |
| **Android 10 or later, HarmonyOS** (ARM64 phones and tablets) | [`RAMT-android-0.1.3-arm64.apk`](https://github.com/wqpthink/ramt-installer/releases/download/android-v0.1.3/RAMT-android-0.1.3-arm64.apk) | — |

The Android app is released on its own, with its own version: its releases are the ones tagged `android-v…` on the [Releases page](https://github.com/wqpthink/ramt-installer/releases); the newest is **[RAMT Android 0.1.3](https://github.com/wqpthink/ramt-installer/releases/tag/android-v0.1.3)**.

**Updates**: the Windows installer version and the Linux AppImage update with one click inside the app; macOS, deb and the Windows portable version open the download page - install the new version over the old one, your data is kept (for the Windows portable version, unpack the new zip over the old folder; `ramt-data/` stays). On Android, install the new APK over the old app; connections and settings on the phone are kept.

> **First start** (the packages are not code-signed yet)
> - **Windows**: if "Windows protected your PC" appears, click **More info → Run anyway**. Antivirus software on company computers may block it; ask your IT department to allow it.
> - **Windows portable**: first unpack the whole zip into a folder (e.g. `D:\Tools\RAMT`), then run `RAMT.exe` inside it; don't start it from within the zip.
> - **macOS**: drag RAMT into "Applications" and open it; if macOS says the developer cannot be verified, open **System Settings → Privacy & Security** and click **Open Anyway**. If it says the app "is damaged and can't be opened", run `xattr -dr com.apple.quarantine /Applications/RAMT.app` in Terminal and open it again.
> - **Linux deb**: `sudo apt install ./RAMT-x.y.z-linux-amd64.deb` (use the ARM64 file on ARM64).
> - **Linux AppImage**: run `chmod +x RAMT-*.AppImage` first, then double-click it or start it from a terminal.
> - **Android**: download the APK on the phone and open it to install; if the phone blocks apps from unknown sources, allow your browser (or file manager) to install apps when asked.

---

## 🚀 Get started in three steps

1. **New connection**: click the menu button at the top left and choose "Sessions" (or press `Ctrl+T`), click "New connection" in the panel toolbar, enter host and user name and choose password or private key authentication.
2. **Open**: double-click a connection to open its terminal; right-click for "Open Terminal", "Open File" or "Open Remote Desktop".
3. **Split view**: right-click a terminal tab and choose "Open File view" (on a file tab: "Open Terminal view"), or press `Ctrl+Shift+F` for the File view and `Ctrl+Shift+T` for the Terminal view - with both open you get the side-by-side split; "Close File view" / "Close Terminal view" in the same menu hides it again.

The first time you connect to a server, RAMT shows its host fingerprint; once you confirm it, it is remembered.

---

## ✨ Features

### Connections
- Nested groups, drag and drop to sort and move; fuzzy search finds a connection instantly, however many you have.
- Password / private key authentication; private keys in **OpenSSH, PEM and PPK (PuTTY)** format, including keys with a passphrase; keyboard-interactive authentication is supported too.
- Passwords can be left unsaved and asked for when connecting.
- **Jump hosts (ProxyJump)**: choose "Through jump hosts" as the connection mode and pick jump hosts from your existing connections in order (up to 5, reorderable; jump hosts can be created or edited right there). Every hop uses its own credentials and host fingerprint; several targets can share a jump host; when a connection fails, RAMT tells you which host failed. Jump hosts still in use cannot be deleted.
- "Open Terminal" and "Open File" open a new tab each time by default; to switch to an open tab instead, turn on "Reuse open Terminal and File tabs" in **Settings → Connection → Tabs** (it applies to local terminals too).
- Import / export connections to move to another computer in one step (including the group structure).

### Terminal
- Multiple tabs, the current one easy to spot; when there are too many, they move into a drop-down list on the right.
- Zoom the font of the current terminal only (`Ctrl +` / `Ctrl -` / `Ctrl+mouse wheel`), other tabs stay as they are.
- Search in the terminal, clickable links, full Unicode and CJK wide-character support.
- Right-click "Open current folder in files": the file view goes straight to the folder the shell is in (Linux servers; on other systems the shell has to report its folder with OSC 7), also on servers that limit the number of sessions per connection.
- Heavy output (such as `tail -f` or build logs) does not freeze the window: built-in back-pressure keeps continuous output arriving line by line in real time; dragging the split or resizing the window does not make full-screen programs such as vim or top redraw again and again.
- System text rendering by default, the same glyphs as your IDE; GPU acceleration can be switched on in Settings.
- Font, font size, cursor style, scrollback lines and light / dark / system theme are configurable.

### Local terminal
Open a shell of this computer in a tab, just like an SSH terminal: click the menu button at the top left → "Sessions", then **Open local terminal** next to "New connection" in the panel toolbar, or press `Ctrl+Shift+L`.

- **Shells**: on Windows PowerShell 7 (detected automatically when installed, and then the default), Windows PowerShell and cmd - pick one from the arrow next to the button; bash on Linux, zsh on macOS. Which shell opens by default on Windows and the folder it starts in are set in **Settings → Terminal → Local terminal**. Windows needs Windows 10 21H2 or later.
- **bash forms in PowerShell**: `ls -la`, `ll`, `grep -rn`, `cat`, `head` / `tail -f`, `rm -rf`, `cp -r`, `mkdir -p`, `touch`, `which`, `wc -l`, `find -name`, `ps aux`, `kill -9`, `df -h`, `export` and more just work; files are read as UTF-8 by default, so Chinese and other non-ASCII text shows correctly; PowerShell's own forms (such as `ls -Recurse`) keep working. This applies only to the PowerShells opened by RAMT and changes neither the system's execution policy nor your PowerShell profiles; switch it off in Settings if you don't want it. cmd stays as it is.
- **Tabs**: every local terminal gets its own tab, marked with a laptop icon; several of the same shell are numbered. After the shell exits, press Enter to start it again; after restarting RAMT, local terminal tabs come back with a freshly started shell.
- **Not a connection**: local terminals do not count towards the connection limit of the unregistered version, do not appear in the connection list, and the Local API cannot open or read them. WSL, Git Bash, custom shells and a split view with local files are not supported.

### File view (SFTP file manager)
- Browse, create, rename, delete, copy / cut / paste, show hidden files, copy path.
- Quick preview of text and images.
- "Open terminal here"; drag a file onto the terminal to insert its path.
- Upload files or whole folders; download to a chosen folder or drag straight to the desktop.
- Transfer panel: progress, cancel, retry; large files are streamed in chunks without using much memory; downloads go to a temporary file that is renamed only when complete, so no half-written files are left behind.
- On name conflicts choose overwrite / skip / keep both.

### Remote desktop (RDP)
Choose **Open Remote Desktop** in a connection's context menu or action list. The first time you enter the RDP user name and password (the default address is `127.0.0.1:3389`, the RDP service on the SSH host itself); afterwards it opens directly.

- **Through SSH**: the RDP connection is forwarded through the host's existing SSH connection (jump hosts included) and shares it with terminals and files; closing a remote desktop tab only ends that desktop.
- **Embedded**: each remote desktop has its own tab and can be split with the File view (uploads and downloads stay in the File view); desktops of different hosts can be open at once, while a host has a single remote desktop tab - opening it again returns to that tab instead of connecting twice.
- **Input**: mouse (left / right / middle button, wheel, drag) and keyboard (shortcuts, F1-F12, arrows...). Once you click the desktop it owns the keyboard: every key goes to the remote side, `Ctrl+W`, `Ctrl+Tab` and friends do nothing in RAMT, and clicking toolbar buttons does not take the keyboard away. Input methods (Chinese and others) are the remote desktop's own by default; switch on "Local input method" in the toolbar to type with this computer's input method, the text is then sent as Unicode. The Windows key, `Alt+Tab` and `Ctrl+Alt+Del` are taken by the local system first: in full screen they go to the remote side (when the system allows it), in a window send them with "Send keys" in the toolbar.
- **Full screen and resolution**: full screen (`Ctrl+Alt+Enter`), fit to window / actual size; "Fit to window" always fills the view (keeping the aspect ratio) and grows with it when the main window is maximized or full screen; the resolution is "Fit to window (auto)" or 1024×768 up to 1920×1080, changed live to the new window size when the server supports it (sharpest picture), otherwise the picture is scaled to the window and a hint offers to reconnect at the new size; high-DPI screens get the matching scale factor.
- **A toolbar that takes no room**: the toolbar floats over the top of the remote desktop; after connecting it shows for a few seconds and then slides away, so the desktop fills the whole tab. Move the pointer to the top edge of the desktop, or simply past it, to bring it back right away; it slides away again when you move off. While not connected the toolbar stays visible.
- **Clipboard**: text clipboard shared between this computer and the remote desktop when the server supports it (no files).
- **Security**: TLS (with Network Level Authentication), the server certificate is confirmed on first connect and a change is warned about; the RDP password is encrypted by the system's secure storage, or not saved at all if you prefer.
- **Disconnects**: the tab shows the state and the reason of errors; when SSH drops or the server ends the session it is marked disconnected and reconnects with one click. Remote desktop tabs come back after a restart but only connect when you click "Connect".
- **Server requirements**: an RDP service must already run on the remote side (GNOME Remote Desktop, xrdp or Windows Remote Desktop); RAMT never installs or changes anything on the server.

### SSH tunnels (dynamic port forwarding, like `ssh -D`)
Add them in **Manage → Proxy tunnels**: choose the connection to go through, the listen address and the port. The tunnel is active whenever that connection has an open session:

```bash
# SOCKS5 (host names resolved on the remote side)
curl --proxy socks5h://127.0.0.1:1080 http://intranet.example/
# HTTP proxy - same port
export HTTPS_PROXY=http://127.0.0.1:1080        # Linux / macOS
$env:HTTPS_PROXY = 'http://127.0.0.1:1080'      # Windows PowerShell
```

Browsers, database clients, Proxifier, Clash and similar tools can point to this port as well, and it can serve as a proxy server of the local client proxy below.

### Client proxy (registered version)
Open **Manage → Client proxy**. Set up Channels first, then Rules. Channel edits and list actions are saved automatically. Click **Save** in the rule editor. The switch next to the title turns the whole client proxy on or off.

- **Channels** — Click + below the list to add a SOCKS5, HTTP or HTTPS server. Edit it in place. You can use a RAMT tunnel such as 127.0.0.1:1080. To remove a channel, reassign any rules using it and click the trash icon on its row.
- **Rules** — Click + to add, double-click to edit, drag to reorder, or click the trash icon to delete. The first enabled match wins. Double-click the fixed Default row to change the action for unmatched connections.
- **Editing a rule**: name and whether it is enabled; the next three fields mean "any" when empty and take several values separated by semicolons:
  - Applications: a program name (e.g. `chrome.exe`, `curl`, `*` as wildcard) or a full path; "Browse…" picks a program;
  - Target hosts: domains (`example.com` includes its subdomains, `*` and `?` as wildcards), IP addresses, networks (`10.0.0.0/8`) or IP ranges (`10.0.0.1-10.0.0.9`);
  - Target ports: e.g. `22`, `8000-9000`;
  - Action: direct, block, or one of the proxy channels. Clicking **Save** checks the entries and points out a wrong value under its field.
- **Proxied domains are resolved by the proxy server**, never looked up on this computer. When rules cover only some destinations, only connections to them pass through the local client proxy; the rest of the network is left alone.
- **The system asks for administrator rights once, the first time you turn it on** (User Account Control on Windows, the password dialog on macOS, polkit on Linux) to install the local client proxy's system service; turning it on and off and changing rules never ask again, until an RAMT update changes the local client proxy.
- **Quitting RAMT stops it** and the network settings return to normal; if it was on, it turns on again the next time RAMT starts. Changes apply automatically to new connections.
- RAMT's own connections always go direct. Only TCP is proxied: UDP from proxied programs (such as QUIC) is dropped and browsers fall back to TCP. Linux needs systemd.

### Server resource monitor
Switch on "Server resource monitor" in **Settings → Extensions** to see the **CPU / GPU, memory and disk** usage of the current tab's server live in the bottom right corner of the window (refreshed every 2 seconds, highlighted when usage is high). The panel is semi-transparent and does not get in the way, follows tab switches, and stops collecting as soon as you switch it off. Works with Linux servers (GPU requires `nvidia-smi` from the NVIDIA driver); it only reads system information and leaves no files on the server.

### Local API (scripts / automation / AI agents)
**Manage → Local API** shows the address and lets you copy the access token (enabled by default, listening on this computer only at `127.0.0.1:18765`). Other programs use the hosts, jump hosts and credentials configured in RAMT directly over HTTP. The API is only for the SSH hosts saved in RAMT; it does not provide local terminals. Programs on this computer don't even need to copy the token: while RAMT runs, it writes the address and token to `~/.ramt/api.json`, readable only by the current OS user:

```bash
TOKEN=$(jq -r .token ~/.ramt/api.json)   # or: Manage → Local API → Copy token
curl -H "Authorization: Bearer $TOKEN" http://127.0.0.1:18765/api/v1/hosts
```

- Capabilities: host management, sessions, commands (output, exit code, timeout, cancel), interactive terminals (WebSocket), browsing, reading and writing files, background uploads and downloads with progress events.
- Completely separate from the window: the API uses its own connections and jobs, never takes over or interrupts the sessions in the window, and never shows prompts there - the host fingerprint confirmation on first connect and unsaved passwords are provided in the API requests themselves.
- In Settings you can switch the API off, change the port or open it to the LAN (`0.0.0.0`); changes apply immediately.

The full API reference is installed with the app: in **Manage → Local API → API reference**, click **Open** to read curl examples, parameters and real responses for every endpoint in your browser, or **Markdown file** to get the same content as Markdown, ready to hand to an AI agent. The machine-readable OpenAPI 3.1 document is served at `http://127.0.0.1:18765/api/v1/openapi.json` and can be imported into tools such as Postman or Apifox.

Ready-to-run examples are in [docs/example/ramt-agent-examples](docs/example/ramt-agent-examples/): `curl-example.sh` finds a connection by its name in RAMT, opens a session, runs a command, prints the result and closes the session; `ramt-deploy.md` is a deployment checklist template for an AI agent to follow - fill in the server, paths and stop/start commands.

**Let an AI agent deploy your backend and frontend**: RAMT comes with the agent skill ramt-deploy (standard Agent Skills layout). In **Manage → Local API → Agent skill**, click **Open folder**, copy the whole folder into your agent's skill directory - no configuration needed - then describe the task in one sentence, e.g. "build the backend service and release it to the lib directory of /opt/myapp on test-01, back it up and restart the service" or "build the frontend and publish it to the nginx on test-01". The agent looks at the directories, scripts and nginx configuration on the server, shows you a deployment checklist to confirm, then deploys: a backend is uploaded, backed up, restarted with the project's own stop and start scripts and checked; a frontend build is uploaded, the old site backed up, environment files on the server kept, the site directory switched in one step and the page checked. If the new version fails, the previous one is restored.

### Android app
The SSH terminal, SSH tunnels and remote desktop on an Android phone (see [Download](#-download)). The home screen has four entries - "SSH 终端" (SSH terminal), "隧道" (tunnels), "远程桌面" (remote desktop) and "设置" (settings) - each with its own page to add and edit connections. The app's interface is in Chinese.

- **SSH terminal**: sign in with a password or a private key (with or without a passphrase). The soft keyboard opens and closes only with the keyboard button in the menu, so tapping the terminal does not bring it up; a hardware keyboard works at any time.
- **SSH tunnels**: a SOCKS5 port on the phone that listens on `127.0.0.1` only (like `ssh -D`), for other apps on the phone and for the remote desktop.
- **Remote desktop**: pick a tunnel and enter the address of a computer the jump host can reach to open its remote desktop in an internal network through SSH - Windows, or Linux with xrdp or GNOME Remote Desktop (the graphics mode is picked automatically and remembered for each desktop); a tunnel that is not running is started for the connection and ends with it. When the phone can reach the computer directly (for example on the company VPN), choose a direct connection.
- **Touch**: the mouse acts where the finger touches. Tap for a left click, tap twice for a double click; drag with one finger to drag with the left button held (scroll bar thumbs, windows, selecting text); hold for half a second until the phone vibrates and lift for a right click; slide two fingers together to turn the mouse wheel - a quick flick keeps scrolling for a while; spread or pinch two fingers to zoom the picture. The question mark in the menu lists every gesture.
- **Menu**: the SSH terminal and the remote desktop share one floating menu on an edge of the screen (bottom in portrait, right in landscape). It folds into a short bar after a few seconds; tap the bar to open it, hold and drag it to move the menu to any edge. Sessions open in landscape. The menu has keyboard, Esc, Tab, Backspace, Enter, landscape / portrait and disconnect; the remote desktop adds Paste (sends Ctrl+V, pasting what was copied on the remote desktop), Fit to screen and the gesture guide.
- **Stays connected in the background**: while a connection is open the app runs as a foreground service, so the SSH terminal, remote desktop and tunnels stay connected when you switch to another app; if the phone's power saving still cuts the remote desktop, it connects again by itself once it is back on screen. The screen stays on during a session.
- **Less data**: the remote desktop connects as a slow link (no desktop wallpaper or menu animations; 16-bit colour for Windows and xrdp) to send less data over mobile networks.
- **Data and security**: connection profiles and fingerprints are kept in the app's private folder and passwords are encrypted with the Android Keystore; private keys are not stored - paste the key when you connect. On the first connection you check the SSH host fingerprint and the remote desktop certificate fingerprint. Profiles on the phone are not synced with your computer.
- **Requirements**: an ARM64 phone or tablet with Android 10 or later and the system WebView; Google Play services are not needed. It also installs on HarmonyOS versions that run Android apps, such as HarmonyOS 3; HarmonyOS NEXT is not supported yet. The Android app has no File view (SFTP), local terminal, local client proxy or Local API, and does not control the phone's VPN.

### Registration
- Without registration you can save **1 connection profile** (jump hosts count too); everything after opening a connection - terminal, File view, remote desktop, uploads and downloads, proxy tunnels, server resource monitor, Local API - works fully. The **local client proxy** is part of the registered version: without registration you can fill in its settings but not turn it on.
- **Apply for a registration code**: add the WeChat ID **`starsealun`** and include the machine code of your computer (see next item).
- A registration code is bound to one computer: copy the **machine code** in **Settings → Registration**, send it to the author via WeChat `starsealun`, and paste the registration code issued for that computer; the number of connection profiles is then unlimited. Codes are verified offline, without network access; the settings page shows the licensee and the expiry date (highlighted within 30 days of expiry).
- When a code expires or is removed, RAMT is unregistered again: existing connection profiles are all kept and keep working, you just cannot add new ones; a running local client proxy stops.

### Other
- **Run in the background**: the window's close button asks "Quit", "Run in background" or "Cancel". In the background the window is hidden and open connections, transfers, proxy tunnels and the Local API keep working; an RAMT icon appears in the system tray (the menu bar on macOS). Double-click it to open the window again (macOS: click it; Linux: choose "Open RAMT" in its menu); its menu also has "Quit". Starting RAMT again opens the window as well. `Cmd+Q` on macOS quits right away.
- **Start at login**: switch on "Start at login" in Settings → Startup and RAMT opens when you log in to the computer; with "Start in the background" as well, it shows no window then and runs in the background right away (as above). The setting lives in the system: on Windows it can also be switched off in Task Manager's "Startup apps", on macOS it is listed in System Settings → General → Login Items. Uninstalling the Windows installer version removes it.
- Chinese / English interface.
- Themes: Dark, Light, **Soft Aurora** (a light scheme with a warm misty white background and mint green accents; the terminal switches to the matching deep graphite Lumi Flow colors), or follow the system.
- Checks GitHub for new versions at startup: a new version opens a window with what changed, where you can update right away, choose "Later" or "Skip this version" (newer versions are offered again); the Windows installer version and the Linux AppImage update with one click ("Restart and install"), the other versions open the download page.

---

## ⌨️ Keyboard shortcuts

On macOS use `⌘` instead of `Ctrl`.

| Action | Shortcut |
|---|---|
| Open the connections panel (new window) | `Ctrl+T` |
| Close the current tab | `Ctrl+W` |
| Switch tabs | `Ctrl+Tab` / `Ctrl+Shift+Tab` |
| Show / hide the File view | `Ctrl+Shift+F` |
| Show / hide the Terminal view | `Ctrl+Shift+T` |
| Open a local terminal | `Ctrl+Shift+L` |
| Remote desktop full screen on / off | `Ctrl+Alt+Enter` (or the toolbar button) |
| Open Settings | `Ctrl+,` |
| Terminal copy / paste | `Ctrl+Shift+C` / `Ctrl+Shift+V` (`Ctrl+C` also copies when text is selected) |
| Terminal font larger / smaller / reset | `Ctrl +` / `Ctrl -` / `Ctrl 0` |
| Files: rename / delete / refresh / parent folder | `F2` / `Delete` / `F5` / `Backspace` |

> On Windows / Linux, while the cursor is in the terminal, `Ctrl+T` and `Ctrl+W` go to the shell (for example Bash's delete-word), so they never close a tab by accident. After you click into a remote desktop, every key (including the shortcuts above and `Alt+F4`) goes to the remote desktop.

---

## 🔐 Data and key security

> **RAMT is strictly forbidden from obtaining any private data of its users.** All data stays on your own computer and is never uploaded. RAMT has no server of its own and sends no data to the author or any third party.

### Everything stays on this computer

- Connection profiles, groups, passwords, private keys, host fingerprints, settings, session layout and logs are stored only in RAMT's data folder on this computer (installer: the system user data folder, e.g. `%APPDATA%\RAMT`; portable: `ramt-data/` next to the program).
- No account, no cloud sync, no analytics, no telemetry, no crash reporting.
- RAMT only goes online in these cases, and none of them sends your configuration or credentials:
  - **Connections you open**: terminal (SSH), File view (SFTP) and remote desktop data travels only between this computer and the servers you configured (and the jump hosts you configured).
  - **Local client proxy**: when on, it forwards connections of programs on this computer to the proxy servers you configured, as your rules say; RAMT does not record what they carry.
  - **Update checks**: only public version information is read from GitHub and installers are downloaded from there; turn off "Check for updates automatically at startup" in **Settings → About**.
- Registration codes are verified offline. The machine code is only used to check the registration code on this computer; it leaves your computer only when you send it to the author yourself to apply for a code.
- **The Android app** works the same way: connection profiles and fingerprints are kept only in RAMT's private folder on the phone and passwords are encrypted with the Android Keystore; it connects only to the servers you configured, with no update checks and no analytics ("设置 → 产品介绍" just opens this page in the browser).

### Passwords and private keys are kept by the operating system's credential protection

- Saved SSH passwords, private keys, key passphrases, remote desktop passwords, local client proxy channel passwords and the Local API token are all encrypted by the operating system's credential protection: Windows DPAPI, macOS Keychain, Linux Secret Service (GNOME Keyring / KWallet). While the Local API runs, its token is also written to `~/.ramt/api.json` in your home directory (readable only by the current OS user) so local scripts work without configuration; switch this off under **Manage → Local API → Token for local programs** and the file is deleted.
- The encrypted data is kept only in RAMT's data folder on this computer. Only the same operating system user on this computer can decrypt it; copied to another computer or user account it cannot be read.
- **Private keys are not stored separately**: RAMT never creates, copies or saves private key files of its own and never changes your original key file. Key content loaded from a file is kept only in the encrypted form described above.
- Never written to disk in plain text, and never written to logs, configuration or temporary files. Private keys are only used on this computer to sign the SSH authentication; the key itself is never sent to a server or anywhere else.
- Without usable secure storage (e.g. Linux without a keyring) RAMT saves nothing: passwords are asked for at every connection and private keys cannot be saved. With "Ask for passwords on every connection" as the credential storage setting in **Settings → Security**, passwords are not saved.
- **Settings → Security → Clear all saved credentials** removes them all at once.
- The Local API can connect with saved credentials, but no endpoint ever returns a password, private key or passphrase.

### The only exception: exports you make yourself

- For easy migration, **files created by "Export connections" contain passwords and private keys in plain text** (remote desktop passwords are not exported). The file is written only to the local place you choose and RAMT never uploads it. Keep it as safe as a password book and delete it when you no longer need it.

### Other safeguards

| Item | Details |
|---|---|
| Host fingerprints | Must be confirmed on first connect; a change shows a red warning and is refused by default; fingerprints in imported files are always ignored |
| Remote desktop | RDP only goes through the SSH tunnel; the temporary local port listens on `127.0.0.1` only and accepts nothing but its own session; the TLS certificate is confirmed on first use and changes are warned about; the RDP password is stored encrypted, never logged and not included in connection exports |
| Local API | Listens on `127.0.0.1` only by default; every request needs the access token (stored encrypted, can be regenerated at any time, the old token stops working immediately and open WebSocket connections are closed; while the API runs it is also written to `~/.ramt/api.json`, readable only by the current OS user, for local scripts - can be switched off in Settings); no endpoint hands out the token; requests from web pages are refused. When opened to the LAN (`0.0.0.0`) traffic is unencrypted, so only use that on trusted networks; switch the API off in Settings when you don't need it |
| Local terminal | Used in the RAMT window only; the Local API cannot open, list or read local terminals. The shell runs as the current OS user and RAMT does not store what is shown in it. The bash forms apply only to the PowerShells opened by RAMT and change neither the execution policy nor PowerShell profiles |
| Local client proxy | The system service runs as administrator (root) and takes orders only from RAMT run by the OS user who installed it (Windows named pipe / unix socket that other users cannot open); without a connection from RAMT it changes no network settings, and when RAMT quits or crashes it stops at once and restores the network; the Local API cannot control the local client proxy; proxy channel passwords are stored encrypted and not included in connection exports |
| Registration code | Stored in the local database and verified offline (signature and expiry) every time it is used; not included in connection exports, and importing a backup never overwrites it |

---

## 🤔 Is RAMT for you?

**A good fit if you:**
- SSH into servers every day and often upload configuration or download logs.
- Log in to servers with passwords or one-time codes and don't want to type them again and again.
- Need an SSH host to reach internal web pages, databases or APIs.
- Can only reach servers through one or more jump hosts.
- Occasionally need a server's graphical desktop without opening a remote desktop port to the outside.
- Want scripts or AI agents to use SSH, SFTP, terminals and file transfers through a local API.
- Run commands on this computer while working on servers and don't want to switch windows.
- Want only some programs or sites to use a proxy (for example to reach an internal network through an SSH host) while everything else goes direct.
- Want a clean tool that just works when you open it.

**Not a fit yet** (these features are missing; if you need them, try [Tabby](https://github.com/Eugeny/tabby), [electerm](https://github.com/electerm/electerm) or [WindTerm](https://github.com/kingToolbox/WindTerm)):
- Local and remote port forwarding (`-L` / `-R`), X11 forwarding, agent forwarding
- Other protocols such as Telnet, serial, VNC; the remote desktop transfers no files and no sound
- WSL, Git Bash, custom shells and split views in local terminals
- UDP proxying, proxy chains, subscriptions and other proxy protocols such as Shadowsocks in the local client proxy
- Syncing settings across devices, `rz` / `sz`, broadcast input to several terminals

---

## ❓ FAQ

**Saved passwords don't work on a new computer?**
Passwords are bound by the system's secure storage to the original computer and user, so copying the data folder cannot decrypt them. Export the connections on the old computer and import them on the new one.

**I used the single-exe portable version before - is my data still there with the zip?**
Up to 0.1.1 the Windows portable version was a single exe with its data in the `ramt-data` folder next to it. Copy that folder into the newly unpacked folder, next to `RAMT.exe`, and your connections, passwords and settings are back (same computer, same system user).

**Do the portable and installer versions share data?**
Not automatically - they use different data folders. Use export / import to move data between them.

**Why did "Open Terminal" open another tab?**
By default every open creates a new tab, so you can work in several terminals at once. To return to the open tab instead, turn on "Reuse open Terminal and File tabs" in **Settings → Connection → Tabs**; local terminals then return to the open tab of the same shell. Remote desktops are not affected: a host always has a single remote desktop tab.

**`ls -la` fails in a local terminal?**
The bash forms are provided only in the PowerShells opened by RAMT (not in cmd), and only in terminals opened after the setting was switched on. Check that **Settings → Terminal → Local terminal → bash-style commands in PowerShell** is on, then open a new local terminal. If you defined a command of the same name in your PowerShell profile, RAMT keeps your definition.

**A transfer was still running when I closed RAMT?**
Unfinished transfers show as "Interrupted" at the next start. They do not resume automatically; start them again manually.

**The remote desktop does not connect?**
First check that the RDP service runs on the server (GNOME Remote Desktop, for example, must be enabled on the server with `grdctl` including a user name and password) and that the address and port can be reached from the SSH host; the SSH server must allow TCP forwarding (`AllowTcpForwarding yes`). The error message tells whether SSH, the RDP port, the certificate or the user name / password is the problem.

**The remote desktop looks blurry?**
With "Fit to window", if the server cannot change its resolution to the window size, the picture is scaled and text looks slightly soft. Reconnect when RAMT offers it (the resolution is then requested for the current window size), or switch to "Actual size" in the toolbar for a one-to-one picture.

**A tunnel port fails to start?**
Usually the port is already in use: choose another port and click "Retry". The server must also allow TCP forwarding (OpenSSH allows it by default, `AllowTcpForwarding yes`).

**The Local API says the port is already in use?**
Usually another RAMT is running (for example the installer and the portable version at the same time). Choose another port in **Manage → Local API**, or switch the API off if you don't use it.

**"Registration required" - I cannot add more connections?**
Without registration only 1 connection profile can be saved (jump hosts count too). Paste a registration code in **Settings → Registration** to remove the limit; when the code expires the limit applies again, existing connections are not affected.

**New computer or reinstalled system - the registration code no longer works?**
A registration code only works on the computer it was issued for, and the machine code changes when you reinstall the system or switch computers. Send the new machine code (Settings → Registration) to the author via WeChat `starsealun` to get a new registration code.

**The registration code says "retired" or "revoked"?**
The author changed the signing key or revoked that license, so the old code is no longer valid. Add the WeChat ID `starsealun` to contact the author for a new code; entering it restores registration.

**A program does not use the proxy although the local client proxy is on?**
The first enabled rule that matches, from the top, decides - check whether a broader rule comes first; a program is named by its executable file (on Windows e.g. `chrome.exe`, see the "Details" tab of Task Manager). Rules apply to connections made after turning it on or saving, so long-lived connections of a program may need a restart of that program. Only TCP is proxied: UDP from proxied programs is dropped.

**How do I remove the local client proxy's system service after removing RAMT?**
The Windows installer version and the Linux deb package remove it when uninstalled (if the local client proxy was ever turned on, Windows asks for administrator rights once). The Windows portable version, macOS and the Linux AppImage have no uninstaller; remove it with:

```bash
# Windows (PowerShell)
& "$env:ProgramFiles\RAMT NetCore\ramt-netcore.exe" uninstall
# macOS
sudo /Library/PrivilegedHelperTools/com.ramt.netcore uninstall
# Linux
sudo /usr/local/lib/ramt-netcore/ramt-netcore uninstall
```

While idle the service changes no network settings, so leaving it on the system does not affect your connection.

**Dragging to the desktop says "Files are ready - drag them out again"?**
Larger files are first downloaded to a local temporary folder; drag them out once more when that is done. For files over 64 MB, right-click "Download to…" is recommended.

**RAMT froze or crashed - how do I report it?**
Unresponsive windows, crashed processes and similar events are written to `ramt.log` in the data folder (see "Everything stays on this computer" above). Attach this file when you report the problem: the log contains no passwords or private keys, but it can contain host names, user names and file paths, so you may want to look at it before sending it.

---

## 📄 License agreement

RAMT is closed-source software; only installation packages are published. It is free to use (up to 1 saved connection profile); after entering a registration code in **Settings → Registration** the number is unlimited. Installing and using RAMT means you accept the **[license agreement](LICENSE.txt)** (Chinese and English); the `LICENSE.txt` published in this repository is authoritative.

---

## 💬 Feedback

- Contact the author (apply for or replace a registration code, anything else): WeChat **`starsealun`**
- Bugs and feature requests: [open an issue](https://github.com/wqpthink/ramt-installer/issues)
- If RAMT helps you, a ⭐ Star is the best encouragement for the author.

<div align="center"><sub>Made with ❤️ by WQPTHINK</sub></div>
