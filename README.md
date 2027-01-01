# NovaWeb

NovaWeb runs on a computer and controls a Zaxcom Nova or Nova 2 recorder by touch: meters, receivers, scene and take, routing, inputs, tracks and a sound report. This page is where to get it.

![NovaWeb: the Classic view, with transport, timecode, meters and the next take](images/novaweb-classic.png)

> **Beta software.** NovaWeb controls a real recorder and can change its settings. It may have faults that affect your recorder or your recordings. Try it on your own setup before you rely on it, and never rely on it alone for a recording that matters. It comes with no warranty; you use it at your own risk. **NovaWeb is not a Zaxcom product.** See the [terms of use](TERMS.md) ([PDF](documents/NovaWeb_Terms_of_Use.pdf)).

## Downloads

Everything is on the [**latest release**](../../releases/latest). Older versions are on the [releases page](../../releases).

| You want | Download | Notes |
|---|---|---|
| **NovaWeb Beta for Windows** | `NovaWeb-Beta-<version>-Setup.exe` | The one to use with a recorder. Windows 10 or 11, 64-bit. |
| NovaWeb Beta for Windows, no installer | `novaweb-beta-<version>-windows-x64.zip` | Only if you cannot run the installer. It skips the FTDI driver and the USB power setting. |
| **NovaWeb Beta for Linux (experimental)** | `novaweb-beta-<version>-linux-x64.tar.gz` | See the warning below. Ubuntu 24.04, 64-bit. |
| **NovaWeb Beta for Mac (experimental)** | `novaweb-beta-<version>-macos.zip` | See the warning below. Intel and Apple Silicon. |
| **Emulator for Windows** | `NovaWeb-Emulator-<version>-Setup.exe` | No recorder needed: a simulated Nova, to learn the app and try layouts. |
| Emulator for Windows, no installer | `novaweb-emulator-<version>-windows-x64.zip` | |
| **Emulator in a browser** (Windows, Mac, Linux) | `novaweb-emulator-<version>-web.zip` | Unzip and run the launcher inside. The way to try NovaWeb on a Mac without a recorder. |
| Tester guide | `NovaWeb_Beta_Guide_<version>.pdf` | Read this first. Also in [guides/](guides/). |
| Emulator guide | `NovaWeb_Emulator_Guide_<version>.pdf` | For the emulator. Also in [guides/](guides/). |
| Overview video | `NovaWeb_Beta_<version>_Overview.mp4` | About five minutes. The same video plays from **What's New?** inside the app. |
| Checksums | `SHA256SUMS.txt` | To check a download. |


### Windows says "Windows protected your PC"

The installer is not signed by a certificate Windows knows. Choose **More info**, then **Run anyway**. The installer asks for administrator rights and shows the FTDI driver's licence.

### Linux is experimental

On Linux, finding the Nova, connecting and reading its settings have been tried on a real Nova 1 (firmware 5.30) through an Aria. **Changing settings and REC / STOP from Linux have not been tried on a real recorder.** The MP3 recorder is not available and the What's New video does not play. Read `README.txt` inside the download and run `./install.sh` **before** you plug the Aria in: it installs a rule that keeps the system's modem service from sending commands down the line to your recorder.

### Mac is experimental

The Mac version has been tested against a simulated port only. **It has not yet been tried on a real recorder: not connecting, not reading, not changing settings, not REC / STOP.** If you try it, do so on a recorder that is not recording anything that matters, and tell us what happens through Feedback.

- No driver is needed: macOS has its own for the Aria's and Oasis's USB chip.
- The app is not signed by an Apple developer certificate, so macOS refuses to open it at first. Right-click the app and choose **Open**, then **Open** again; or open **System Settings > Privacy & Security** and choose **Open Anyway**. `README.txt` in the download has the steps.
- To look at NovaWeb on a Mac without a recorder, use the emulator in a browser.

![NovaWeb: the Mix desk, a strip for each record track](images/novaweb-mix-desk.png)

## What you need (Beta)

- A Zaxcom Nova or Nova 2 with an Aria or Oasis control surface, and the surface's USB cable to the computer.
- **Never plug a computer, hub or charger straight into the Nova's RS-422 jack.** It is USB-shaped but it is not USB and can carry power.
- The [tester guide](guides/) has the rest.

## What is new

See the [changelog](CHANGELOG.md) ([PDF](documents/NovaWeb_Changelog.pdf)).

## Documents

Each opens as a page in your browser; the PDF is the same text to download or print.

| Document | Read here | PDF |
|---|---|---|
| Tester guide (Beta) | | [PDF](guides/NovaWeb_Beta_Guide_1.02.pdf) |
| Emulator guide | | [PDF](guides/NovaWeb_Emulator_Guide_1.0.2.pdf) |
| What is new | [Changelog](CHANGELOG.md) | [PDF](documents/NovaWeb_Changelog.pdf) |
| Terms of use | [Terms](TERMS.md) | [PDF](documents/NovaWeb_Terms_of_Use.pdf) |
| Third-party software and fonts | [Notices](THIRD-PARTY-NOTICES.md) | [PDF](documents/NovaWeb_Third_Party_Notices.pdf) |

## Problems and ideas

Use **Feedback** inside the app (on the side bar, or in the Menu). For a fault, press **Flag** when it happens and **Upload Logs** afterwards. Issues are not used on this page.

What an upload contains, and what never leaves your computer, is in the tester guide under "Sending logs". Your sound reports are never uploaded.

## Licences

- NovaWeb itself: [terms of use](TERMS.md) ([PDF](documents/NovaWeb_Terms_of_Use.pdf)).
- Software and fonts that come with it: [third-party notices](THIRD-PARTY-NOTICES.md) ([PDF](documents/NovaWeb_Third_Party_Notices.pdf)).

NovaWeb is made by Trionic Industries. Zaxcom, Nova, Aria and Oasis are names of Zaxcom's products and are used here only to say what NovaWeb works with.
