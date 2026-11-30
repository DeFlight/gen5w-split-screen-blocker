# Gen5W Split Screen Blocker

Removes the right-hand split screen from your car's head unit, along with the slide-out tab on the right edge of the screen and the split screen's pop-ups over CarPlay and Android Auto, as an [HMG-API](https://github.com/Open-HMG/HMG-API) mod or as a NEMESIS package on its own. On the car it's called **Gen5W Split Screen Blocker**.

By DeFlight, LLC.

[![Donate with PayPal](https://img.shields.io/badge/Donate-PayPal-0070BA?logo=paypal&logoColor=white)](https://paypal.me/deflight) [![Sponsor on GitHub](https://img.shields.io/badge/Sponsor-GitHub-EA4AAA?logo=githubsponsors&logoColor=white)](https://github.com/sponsors/DeFlight)

> [!IMPORTANT]
> **Made for every Gen5W car. Tested on the Hyundai Ioniq 6, Hyundai Sonata and Kia Sportage Hybrid (US); other cars are unconfirmed, so please report how it goes.** See [Compatibility](#compatibility).

> [!NOTE]
> **Two versions, same Split Screen Blocker.** Install **one**, not both:
> - **With HMG-API:** the HMG-API mod, with an on/off switch in the HMG-API app.
> - **NEMESIS only:** a NEMESIS package that needs no HMG-API. It's on while installed.
>
> See [Install](#install).

## Contents

- [What it does](#what-it-does)
- [Turning it on and off](#turning-it-on-and-off)
- [Good to know](#good-to-know)
- [Requirements](#requirements) · [Compatibility](#compatibility) · [Install](#install)
- [How it works](#how-it-works)
- [Building](#building)
- [Support](#support)

## What it does

| On the car | With Split Screen Blocker |
|---|---|
| Slide-out tab on the right edge | Gone from every screen |
| Right-hand split screen | Never opens |
| Split-screen pop-ups (over CarPlay, Android Auto and the car's screens) | Never show |
| Everything else on the head unit | Unchanged |

There's nothing to set up. Neither version has a settings page or a tile in the app menu.

## Turning it on and off

### With HMG-API

Use the mod's switch in the HMG-API app.

**To turn it off:**

1. In HMG-API, open **Mods** and pick **Gen5W Split Screen Blocker**.
2. Switch it off and tap **Apply changes**.

The split screen comes back at the next screen change, even if HMG-API shows **Restart needed**.

**To turn it back on:**

1. Switch it on and tap **Apply changes**.
2. Tap **Restart unit**.

### NEMESIS only

There's no switch: it's on while installed. To turn it off, uninstall **Gen5W Split Screen Blocker** in NEMESIS Manager and restart the head unit. To turn it back on, install it again and restart.

## Good to know

- **The car's split-screen settings** are still in the car's menus, but they have no effect while the mod is on.
- **Side panel pages from other HMG-API mods** live in the split screen, so they can't be seen while Split Screen Blocker is on.
- **After a car software update,** HMG-API or NEMESIS has to be installed again, and then Split Screen Blocker.
- **Removing it** (the mod in the HMG-API app, or the package in NEMESIS Manager) brings the split screen and its tab back after a restart.
- **Only one version at a time.** Remove the HMG-API version before installing the NEMESIS-only one, and the other way round.
- **With HMG-API also on the car,** the NEMESIS-only version still works on its own. HMG-API then turns off its own split-screen hook points, which only add pages to the split screen.

## Requirements

- A car with a **Gen5W** navigation head unit. Tested on the cars listed under [Compatibility](#compatibility); unconfirmed on other cars.
- **Either** [HMG-API](https://github.com/Open-HMG/HMG-API) ([Installing HMG-API](https://github.com/Open-HMG/HMG-API/wiki/Installing-HMG-API)), with its hooks on for your car (the top bar of the HMG-API app shows whether they are), **or** NEMESIS 1.17.1 or later for the NEMESIS-only version.

## Compatibility

**Tested:**

| Car | Firmware | Version |
|---|---|---|
| 2025 Hyundai Ioniq 6 Limited (US) | CEEV.USA.0000.V015.012.260507 | With HMG-API, NEMESIS only |
| 2023 Kia Sportage Hybrid (US) | NQ5HEV.USA.0000.V015.012.260507 | With HMG-API |
| 2022 Hyundai Sonata Limited (US) | DN8_22.USA.S5W_M.V016.010.260903 | With HMG-API |

The Sportage's split-screen build is shared with these Kia US 260507 cars: Sportage (incl. Hybrid and Plug-in Hybrid), Niro Hybrid and Plug-in Hybrid, Forte, Soul, Seltos, Telluride and Carnival.

**Unconfirmed on other cars.**

The car's split-screen app is built a little differently for each car and software version, and the names inside it change between builds. So neither version depends on a list of builds. The HMG-API version reads the car's own split-screen app when the car starts and finds each part it needs by what that part does; anything it can't find is left alone, and the mod's log names it. The NEMESIS-only version is fitted to the car's own build by NEMESIS when it installs; if the car's split-screen app is too different, NEMESIS refuses the install and changes nothing.

Tried it on another car or software version, or something doesn't work? Please [open an issue](../../issues/new?template=bug-report.yml). The form asks for your car and its software, the versions, what happened, and the log: a screenshot of the mod's log from the HMG-API app, or `livepatch-deflight.split-screen-blocker.log` from NEMESIS's logs with the NEMESIS-only version.

## Install

Pick **one** version. Download its files from [Releases](../../releases).

| File | Version | For |
|---|---|---|
| `gen5w-split-screen-blocker-v<version>-hmgapi-usb.zip` | With HMG-API | installing from the HMG-API app with a USB drive |
| `gen5w-split-screen-blocker-v<version>.zip` | With HMG-API | the signed mod on its own |
| `gen5w-split-screen-blocker-v<version>-nemesis-only-usb.zip` | NEMESIS only | installing from NEMESIS with a USB drive |
| `gen5w-split-screen-blocker-v<version>-nemesis-only-package.zip` | NEMESIS only | the NEMESIS package itself, for the Package Store or `nemesis install`. Not for unzipping onto a drive |

### With HMG-API

Install [HMG-API](https://github.com/Open-HMG/HMG-API/wiki/Installing-HMG-API) first.

1. Unzip `gen5w-split-screen-blocker-v<version>-hmgapi-usb.zip` onto the top level of a FAT32 or exFAT USB drive, so the drive has `HMGAPI/updates/gen5w-split-screen-blocker-v<version>.zip`.
2. Plug the drive into the car and install the mod from the updates page in the HMG-API app.
3. Tap **Apply changes**.

To remove it, use **Remove** on Gen5W Split Screen Blocker in the HMG-API app.

### NEMESIS only

No HMG-API needed. If the HMG-API version is installed, remove it first. Needs NEMESIS 1.17.1 or later.

1. Unzip `gen5w-split-screen-blocker-v<version>-nemesis-only-usb.zip` onto the top level of a FAT32 or exFAT USB drive, so the drive has `NEMESIS.data` and the `packages` folder at its top level. Keep only one NEMESIS package on the drive.
2. Once Android is up, plug the drive into the car and confirm the install of "Gen5W Split Screen Blocker".
3. Restart when NEMESIS Manager counts down, then take the drive out.

To remove it, uninstall the package in NEMESIS Manager and restart.

### After installing

**Restart the head unit.** The tab and the split screen are gone once it's back up.

## How it works

Both versions change the same four things in the car's split-screen app (`com.mobis.splitscreen.right`), and the app keeps running, because the car's other apps talk to it:

- **The panel:** requests to open it are dropped. Requests to close it run as usual.
- **The pop-ups** (Now Playing and the like): the app's single check for whether a pop-up may show in the split-screen area always answers no, and the pop-up window itself (`SS_OSD_Window`) is kept hidden.
- **The tab:** every request to show it becomes the car's own request to hide it, and its window (`SS_Button_Window`) is kept hidden.

**With HMG-API,** these are hooks set while the app runs. The mod finds the app's parts by the log text each one holds, which stays the same between software builds even when the names change.

**NEMESIS only,** these are changes to the app's code, made with NEMESIS LivePatch. NEMESIS fits them to the car's own build when it installs and mounts the changed copy over the app at start-up; the car's own file is never written. The package carries only the changes and fingerprints of the stock code, none of the car's own code.

Either way, removing Split Screen Blocker is all it takes to go back.

## Building

`gen5w-split-screen-blocker/build.sh` builds both versions and all the release files into `gen5w-split-screen-blocker/out/`. It needs a JDK, Android build-tools, an API 19 `android.jar`, HMG-API's mod SDK, and your own author key; the variables are listed at the top of the script. The NEMESIS-only version's changes are in `gen5w-split-screen-blocker/nemesis/patch.py`, which says how to make `nemesis/porter/` again with NEMESIS's porter. A build signed with a different author key installs as a different author, so it can't update an install of the official release.

## Support

Gen5W Split Screen Blocker is free. If it's useful to you, you can leave a tip to support DeFlight's work on it and future mods: **[PayPal](https://paypal.me/deflight)** (one-time, no account needed) or **[GitHub Sponsors](https://github.com/sponsors/DeFlight)** (one-time or monthly, with a GitHub account). Tips are optional and don't unlock anything.

[![Donate with PayPal](https://img.shields.io/badge/Donate-PayPal-0070BA?logo=paypal&logoColor=white)](https://paypal.me/deflight) [![Sponsor on GitHub](https://img.shields.io/badge/Sponsor-GitHub-EA4AAA?logo=githubsponsors&logoColor=white)](https://github.com/sponsors/DeFlight)

## Credits

- [Open-HMG/HMG-API](https://github.com/Open-HMG/HMG-API), the mod platform this runs on.

## Disclaimer

Not affiliated with or endorsed by Hyundai, Kia or Genesis. Modifying your car's head unit is at your own risk.

## License

MIT, see [LICENSE](LICENSE).
