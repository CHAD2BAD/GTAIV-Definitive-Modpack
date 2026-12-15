# GTA IV Definitive Modpack

![Algonquin at sunset, with Solitude lighting](docs/screenshots/skyline-sunset.jpg)

GTA IV, The Lost and Damned and The Ballad of Gay Tony, set up the way they deserve to be played:

- **Downgraded to 1.0.8.0** with every cut radio song back.
- Built on Gillian's **Vanilla+** archive: FusionFix, DXVK, Liberty Tweaks, Potential Grim, restored pedestrians and props, and much more.
- **15 extra mods** on top: HD characters, Solitude lighting, animated weapons, better car handling, console HUD, HD loading screens, Beta Radio, the full-length TV shows, Discord status, and a GTA 6-style **Character Switch** between Niko, Johnny and Luis.
- Every overlap between those mods merged by hand, with the crashes found during long play sessions fixed.

The installer does all of it in **one click**, then checks every file it wrote against the tested setup.

> This repository contains **no mod files and no game files**. Those belong to their authors, and most of them don't allow re-uploads. You download each mod from its official page (links below). The installer then combines them on your PC, exactly as tested.

## Screenshots

Taken in the installed game at 2560×1440: Solitude lighting, FusionFix, rain droplets on the lens.

| | |
|---|---|
| ![Algonquin skyline at sunset, seen from across the river](docs/screenshots/bridge-sunset.jpg) | ![The same view in the rain](docs/screenshots/bridge-rain.jpg) |
| ![Algonquin at night](docs/screenshots/skyline-night.jpg) | ![Niko in Bohan at sunset](docs/screenshots/niko-bohan-sunset.jpg) |

![The 1.0.8.0 episode menu: GTA IV and Episodes from Liberty City](docs/screenshots/episode-menu.jpg)

---

## Contents

1. [What you get](#what-you-get)
2. [What you need](#what-you-need)
3. [Install (one click)](#install-one-click)
4. [After installing](#after-installing)
5. [About the downgrade](#about-the-downgrade)
6. [About the radio (and TV)](#about-the-radio-and-tv)
7. [Character Switch](#character-switch)
8. [Mission checklist: all three stories in order](#mission-checklist-all-three-stories-in-order)
9. [Merges and fixes made by this modpack](#merges-and-fixes-made-by-this-modpack)
10. [Known issues](#known-issues)
11. [Optional tweaks](#optional-tweaks)
12. [Uninstall](#uninstall)
13. [Troubleshooting](#troubleshooting)
14. [Manual install](#manual-install)
15. [Credits and licence](#credits-and-licence)

---

## What you get

### The base: Vanilla+ 1.0.8.0 (Gillian's drag-and-drop archive)

[gillian-guide.github.io/drag-and-drop-archive](https://gillian-guide.github.io/drag-and-drop-archive)

- **Downgrade** of the Steam game to 1.0.8.0, the version most mods are made for.
- **Radio Restoration**: the songs Rockstar removed in 2018 are back.
- **FusionFix**, **DXVK** (Vulkan), **DLSS-IV**, **OpenPreCEPatch**, **XLiveless**, **SISCO** (memory).
- **Liberty Tweaks**, **BetterRace**, **Project Thunder**, **VAmbience**, **CloudFixIV**, **Drive-By Pre-Aim**, **City Plates**, **Sensible Rival Cars**.
- **Potential Grim**, Restored Pedestrians, Various Pedestrian Actions, Props / Vegetation / Graffiti restoration.
- **Higher Resolution Misc Pack**, Project Glass, Better Vegetation, More Visible Interiors, and many character and vehicle fixes.

### The extras added by this modpack

| Mod | Version | What it does |
|---|---|---|
| [Proper Grass](https://www.nexusmods.com/gta4/mods/1660) | 1.2.1 | Grass that looks like the console version, at any frame rate |
| [HQ Map](https://www.nexusmods.com/gta4/mods/356) | 1.1 | Sharp map and radar (made for 1440p and up) |
| [Longer Loading Screen](https://www.nexusmods.com/gta4/mods/1394) | 1.1 | Lets the loading artwork show for longer instead of flashing past |
| [Correction of Physical Parameters of Transport](https://www.nexusmods.com/gta4/mods/714) | 2.0.1 | Realistic vehicle handling (+ City Plates compatibility addon) |
| [Animated Weapons](https://www.nexusmods.com/gta4/mods/641) + [WeaponAnimations_preCE.asi](https://github.com/ImpossibleEchoes/WeaponAnimations/releases) | 3.0 / 3.0.2 | Weapons with moving parts: slides, bolts, magazines |
| [Solitude 3](https://www.nexusmods.com/gta4/mods/417) | 1.1.5 | Lighting, weather and colour overhaul with volumetric light |
| [Console Visuals](https://github.com/Tomasak/Console-Visuals/releases) | 2.1.2 | Console HUD; console loading screens for TBoGT |
| [HD Xbox 360 Loading Screens](https://www.nexusmods.com/gta4/mods/329) | 1.0 | HD versions of the Xbox 360 loading artwork for GTA IV |
| [Restored & Extra Pedestrians](https://www.nexusmods.com/gta4/mods/911) (optional content) | 2.1 | Street sweeper, Glat Lo 02 props, nurse voice, Maisonette 9 club guard |
| [GTA IV Trilogy HD Protagonists](https://www.nexusmods.com/gta4/mods/258) | 1.0 | HD Niko, Johnny and Luis |
| [All Story Mod Characters Upscaled](https://www.nexusmods.com/gta4/mods/674) | 2.0.1 | HD story characters (115 of 146, see below) |
| [IV-Presence](https://github.com/ClonkAndre/IV-Presence/releases) | 1.5.1 | Shows what you're doing in the game on your Discord profile |
| [Beta Radio](https://gtaforums.com/topic/1007007-/) | - | An extra radio station built from beta and cut material |
| [TV Restoration](https://www.nexusmods.com/gta4/mods/815) (High quality) | 1.0 | The full-length TV programmes, in high quality |
| [Character Switch](https://www.nexusmods.com/gta4/mods/1799) | 1.0.2 (ported) | Switch live between Niko, Johnny and Luis, GTA V/VI style |

---

## What you need

- **GTA IV: The Complete Edition on Steam**, installed and **clean**: never modded, or reinstalled. The installer checks this.
- **Windows 10 or 11.** The installer uses Windows' own `tar` to unpack. If it can't (some Windows 10 builds can't read `.rar` or `.7z`), install [7-Zip](https://www.7-zip.org/) and the installer uses that instead.
- **About 22 GB free** on the game's drive (12 GB stays, the rest is temporary), plus **about 15 GB** for the downloads.
- A free [Nexus Mods](https://www.nexusmods.com/) account. Nexus only lets signed-in users download.

---

## Install (one click)

### 1. Start from a clean game

If the game was ever modded, uninstall it in Steam, delete what's left of its folder (`...\steamapps\common\Grand Theft Auto IV`), and install it again. Start it once from Steam, then close it.

### 2. Get this repository

Download **[the GTAIV-Definitive-Modpack ZIP](https://github.com/CHAD2BAD/GTAIV-Definitive-Modpack/releases/latest)** from the latest release and unpack it anywhere (for example your Desktop). Code > Download ZIP or `git clone` work too.

### 3. Download the mods

Download each file below and leave it in your normal **Downloads** folder. The installer finds it there. You can also put the files in the `downloads` folder inside this repository.

On Nexus, open the **Files** tab and use **Manual download**. Get exactly these versions: the installer checks every file and tells you if one is different.

| # | Download | Where | File (as it downloads) |
|---|---|---|---|
| 1 | Vanilla+ archive, 5.4 GB | [MediaFire](https://www.mediafire.com/file/1zl2qkagyvtvlf4/1.0_archive.7z/file) or [Buzzheavier](https://buzzheavier.com/hzahe9njqoep) | `1.0 archive.7z` |
| 2 | Proper Grass 1.2.1 | [Nexus 1660](https://www.nexusmods.com/gta4/mods/1660?tab=files) | `GTAIV.ProperGrass 1.2.1 ...zip` |
| 3 | HQ Map 1.1 | [Nexus 356](https://www.nexusmods.com/gta4/mods/356?tab=files) | `HQ Map ... 1.1 ...zip` |
| 4 | Longer Loading Screen 1.1 | [Nexus 1394](https://www.nexusmods.com/gta4/mods/1394?tab=files) | `IVLongerLoadingScreen ... 1.1 ...rar` |
| 5 | Correction of Physical Parameters of Transport 2.0.1 (**main file**) | [Nexus 714](https://www.nexusmods.com/gta4/mods/714?tab=files) | `Correction Of Physical Parameters Of Transport ... 2.0.1 ...zip` |
| 6 | Same mod, **Optional Content** 2.0.1 | [Nexus 714](https://www.nexusmods.com/gta4/mods/714?tab=files) | `CoPPoT 2.0.1 Optional Content ...zip` |
| 7 | Animated Weapons 3.0 **(Fusion Overloader)** | [Nexus 641](https://www.nexusmods.com/gta4/mods/641?tab=files) | `Animated Weapons 3.0 (Fusion Overloader)-641-3-0-....7z` |
| 8 | Solitude 3, 1.1.5 | [Nexus 417](https://www.nexusmods.com/gta4/mods/417?tab=files) | `Solitude 3-417-1-1-5-....rar` |
| 9 | HD Xbox 360 Loading Screens | [Nexus 329](https://www.nexusmods.com/gta4/mods/329?tab=files) | `HD Xbox 360 Loading Screens for GTA IV-329-1-0-....zip` |
| 10 | Restored & Extra Pedestrians 2.1: **Installation through Fusion Overloader** | [Nexus 911](https://www.nexusmods.com/gta4/mods/911?tab=files) | `Installation through Fusion Overloader ... 2.1 ...zip` |
| 11 | Same mod, **Optional Content** 2.1 | [Nexus 911](https://www.nexusmods.com/gta4/mods/911?tab=files) | `Optional Content ... 2.1 ...zip` |
| 12 | GTA IV Trilogy HD Protagonists | [Nexus 258](https://www.nexusmods.com/gta4/mods/258?tab=files) | `GTA IV Trilogy HD Protagonists-258-1-0-....7z` |
| 13 | GTA 4 All Story Mod Characters Upscaled 2.0.1 | [Nexus 674](https://www.nexusmods.com/gta4/mods/674?tab=files) | `GTA 4 All Story Mod Characters Upscaled ... 2.0.1 ...rar` |
| 14 | Beta Radio | [GTAForums topic](https://gtaforums.com/topic/1007007-/) (download link in the first post) | `Beta_Radio.zip` |
| 15 | TV Restoration, **High quality** version, 4.7 GB | [Nexus 815](https://www.nexusmods.com/gta4/mods/815?tab=files) | `TV Restoration-815-1-0-....zip` |
| 16 | Character Switch 1.0.2 | [Nexus 1799](https://www.nexusmods.com/gta4/mods/1799?tab=files) | `Character Switch 1.0.2 ...zip` |

The installer downloads these four from GitHub by itself: **WeaponAnimations_preCE.asi**, **Console.HUD.zip**, **Console.Loading.Screens.zip** and **IV-Presence**.

To check your downloads before installing, run `Install.bat -CheckOnly` from a Command Prompt in the repository folder. Missing files are listed with their links, and the installer offers to open the pages for you.

### 4. Run `Install.bat`

Double-click **`Install.bat`**. It:

1. Finds your Steam copy of the game, or asks for the folder.
2. Checks all the downloads (SHA-256) and that the game is clean.
3. **Backs up** every game file it will replace, to `Grand Theft Auto IV\GTAIV-modpack-backup`.
4. Installs the Visual C++ 2005 (x86) runtime if missing. The downgraded game needs it, and Windows will ask for admin rights.
5. Unpacks the Vanilla+ archive into the game folder, which **downgrades it and restores the radio**.
6. Adds every extra mod, the merges and the fixes, and builds the Character Switch port with the C# compiler that comes with Windows.
7. **Checks every file** it wrote against the tested setup, then deletes its temporary files.

It takes 10–30 minutes, mostly unpacking. If anything fails it stops and tells you what went wrong. `Uninstall.bat` puts everything back.

---

## After installing

1. **Start the game from Steam** (or `PlayGTAIV.exe` in the game folder). **Never through the Rockstar Games Launcher.**
2. **Settings > Graphics > Graphics API: Vulkan.** If the game crashes after that, delete `d3d9.cfg` in the game folder and leave the setting alone.
3. **Traffic Density: 100.** This is the archive author's recommendation. If you get frame drops in busy areas, try Vehicle Density 30 and View/Detail Distance 35.
4. **Start a new game** if you can. Saves now live in `GTAIV\Savefiles`. A save from the Steam version (1.2) has to be [downgraded first](https://gillian-guide.github.io/downgrading/downgrading-the-game/#downgrading-the-savefile).
5. In the FusionFix menu, leave **Check For Fusion Fix Updates** off. An update would break the downgrade.
6. **Never run Steam "Verify integrity of game files".** It puts the 1.2.0.59 files back and breaks the setup. To remove the modpack, use `Uninstall.bat`.

GTA IV rarely gets Steam updates. If one ever arrives, it would undo the downgrade, and you'd need to run `Uninstall.bat`, let Steam update, then install again.

Quick save is **F5** (Liberty Tweaks).

---

## About the downgrade

**What it is.** The Steam "Complete Edition" (1.2.0.59) is a 2020 rebuild of the game. Most of the big PC mods (Fusion Overloader, ScriptHook, older ASI plugins) were made for **1.0.8.0**, the last version of the original PC release. A downgraded game is also smoother: it is the version FusionFix, DXVK and SISCO were tuned on. On 1.0.8.0, GTA IV, TLAD and TBoGT are separate episodes again, picked from the episode menu.

**How it's done here.** The Vanilla+ archive contains a full downgrader: the 1.0.8.0 executable and its files, the XLive replacement (so no Games for Windows Live), and the files that let the old version run on the Steam install. Unpacking it over a **clean** 1.2.0.59 folder does the whole job. Don't downgrade by hand as well: the archive author says it already handles that.

**Doing it without this installer.** Follow [Gillian's downgrading guide](https://gillian-guide.github.io/downgrading/downgrading-the-game/), or unpack the Vanilla+ archive into the game folder yourself (the folder that contains `GTAIV.exe`). Then install the Visual C++ 2005 x86 runtime (`winget install Microsoft.VCRedist.2005.x86`, or from Microsoft). Without it, `PlayGTAIV.exe` only shows "Error".

**Undoing it.** Run `Uninstall.bat`, which restores the backed-up 1.2.0.59 files. Or uninstall the game in Steam, delete the folder and reinstall.

**Achievements** still work: OpenPreCEPatch handles them. **Multiplayer** doesn't (it's gone on both versions).

## About the radio (and TV)

**Restored songs.** In 2018, when licences for some music ran out, Rockstar removed dozens of songs from the radio, and the Steam version still lacks them. The Vanilla+ archive includes **Radio Restoration** (with the Radio Downgrader), which puts the removed songs back on their stations, in GTA IV and both episodes. The installer does this as part of the Vanilla+ step; there's nothing to set up.

**Beta Radio** is an extra station made from beta and cut radio content. It's installed as an add-on episode (`GTAIV\Episode4`, loaded by XLiveless) and replaces no files, so the normal stations are untouched. Scroll through the stations in a car to find it.

**Your own music** (Independence FM) now lives in the `GTAIV\Savefiles` folder instead of Documents, as the archive author notes.

**TV Restoration (HQ)** replaces the six TV video files with full-length, higher-quality versions. The new TBoGT Weazel file is 22 minutes instead of 10, because it adds a Republican Space Rangers episode at the start.

## Character Switch

Switch between **Niko (GTA IV)**, **Johnny (TLAD)** and **Luis (TBoGT)** at any moment, GTA V-style. Each character keeps his own story, money, weapons and progress.

![The Character Switch wheel: hold Left Alt, pick Niko, Johnny or Luis, let go](docs/screenshots/character-switch.jpg)


- **Hold Left Alt** (keyboard) or **D-pad Down** (controller) to open the switch wheel.
- Each character is saved into his own slot when you switch away: **slots 10, 11 and 12** of the load menu (files `SGTA409/410/411`). Don't overwrite those slots by hand.
- **A character with no save yet:** switching to him starts his story from the beginning (the same as the pause menu's *Game > New*), after the man you were is saved as usual. Once he is free to roam after his first mission, he is saved into his switch slot and switches normally from then on.

| 1. Niko switches to Luis | 2. Luis has no save: his story loads | 3. It starts from the beginning |
|---|---|---|
| ![Holding Left Alt as Niko, with Luis picked on the switch wheel](docs/screenshots/new-game-1-switch.jpg) | ![The Ballad of Gay Tony loading screen right after the switch](docs/screenshots/new-game-2-loading.jpg) | ![The opening cutscene of The Ballad of Gay Tony: Luis on the floor of the bank](docs/screenshots/new-game-3-intro.jpg) |

The original mod is for the 1.2 Complete Edition and switches itself off on 1.0.8.0. This modpack **ports it to 1.0.8.0**:

- the ScriptHookDotNet script becomes an IV-SDK .NET script, patched from the original download and compiled on your PC;
- the plugin is binary-patched for 1.0.8.0.

The port also fixes three crashes and leaks found while testing, and speeds switching up (in memory only; no game files change):

- a crash when a session ends while a collision sound is playing;
- OpenPreCEPatch keeping model numbers between stories, which crashed the first cutscene after a switch;
- the old character's face and clothes textures (about 22 MB each with the HD pack) never being freed after a save load, until the streets stopped streaming;
- on a switch (not on normal loads), Liberty Tweaks' slow fade-in and "back in your saved car" are skipped, so switching is quick.

All credit for Character Switch goes to its author (Nexus mod 1799). This repository holds only the changes, as a patch.

---

## Mission checklist: all three stories in order

GTA IV, The Lost and Damned and The Ballad of Gay Tony take place at the same time in the same city, and their stories cross several times. With Character Switch you can play them **as one story in chronological order**. The checklist lists all **136 story missions** in that order, with who to play as and who gives each mission.

**Open it: https://chad2bad.github.io/GTAIV-Definitive-Modpack/checklist/** (works on a phone; add it to your home screen).

- The top of the page always shows **the next mission**, who to play it as, and who gives it, in that character's colour. **Mark done** ticks it off.
- Filter by **Niko**, **Johnny** or **Luis**, hide finished missions, and undo any tick.
- **Already part-way through?** Pick a mission and press **Tick everything before it**.
- Crossover missions (the same event seen by two characters) are marked.
- Ticks are saved **in that browser only**: no account, nothing sent anywhere. Use the same browser on the same device each time.

Without internet, open `checklist/index.html` from this repository in any browser.

## Merges and fixes made by this modpack

The installer rebuilds these from your downloads. Each result is checked against the tested setup.

- **Animated Weapons** merged with the Vanilla+ weapon files (three-way merge of `animgrp.dat`, `default.ide`, `WeaponInfo.xml`). The M4 keeps the archive's stats with the new animation.
- **Animated Weapons crash fix:** removed the `EPISODIC_15` sniper (`w_e2_dsr1`) from `WeaponInfo.xml`. Its model exists only in TBoGT and crashed GTA IV when a session ended.
- **Solitude** installed without its `frontend_menus.xml` and `stipple.wtd`: they use an older FusionFix menu numbering and break the settings menu. The archive's lamppost and LOD fixes are merged into Solitude's `lamppost.ide`. Visual settings are merged for all three episodes. Sun Shafts Decay is 0.86 (Solitude's value).
- **Handling:** the City Plates compatibility versions of the transport mod, so number plates still work.
- **Restored & Extra Pedestrians** optional content: added as new image files with an `Ambient.dat` merge. It doesn't replace the archive's Potential Grim / Various Pedestrian Actions setup. Optional parts that clash with it are left out.
- **HD protagonists** merged into the archive's own player models (`playerped.rpf` for all three episodes), so the archive's model fixes stay.
- **HD story characters:** 115 of 146 characters. The other 31 are missing textures or are lower quality than what the archive already has.
- **Loading screens:** Xbox 360 HD screens for GTA IV, Console Visuals screens for TBoGT, Console HUD.
- **Liberty Tweaks crash fix:** `Personal Vehicles - Basic Vehicles = false`. The feature released your last car through a pointer to an already deleted vehicle, which crashed the game after about 15 minutes of play.
- `commandline.txt`: `-norestrictions -nomemrestrict`.

Left out on purpose: console clothing (it would overwrite the archive's player models), the Snow Mod addons (they replace normal files all year; snow itself is phone code 766-555-0100 anyway), and **Toggleable Gloves**. Gloves needs ScriptHookDotNet scripts, and with IV-SDK .NET's reload setting, `.net.dll` scripts crash the game on save load. **Don't add `.net.dll` / ScriptHookDotNet scripts to this setup**, only `.asi` and `.ivsdk.dll` mods.

---

## Known issues

- **The game crashes when you quit.** This is harmless and happens with the plain archive too: it's after the game has saved and closed. You'll find dumps in `GTAIV\CrashDumps`; ignore the ones from quitting.
- **Launching straight into TBoGT can look frozen** on the first start: FusionFix shows a hidden "Error building shader!" box behind the game window. Press **Enter**.
- **Memory:** with everything installed the game uses most of its 4 GB of address space. SISCO handles it, but very long sessions (3 h+) can stutter. Restart the game now and then.
- Frame rate is limited by the CPU's main thread in dense traffic, not by the GPU. Lower Vehicle Density first if you see drops.

## Optional tweaks

My own preferences, not part of the install:

- FusionFix menu: **Depth of Field off**, **Motion Blur off**, **Always Run on** (with Sprint = Hold on the keyboard page).
- Liberty Tweaks (`GTAIV\IVSDKDotNet\scripts\LibertyTweaks.ini`) has dozens of options. `First Time Tutorial = false` once you've seen it.
- Potential Grim is off in TLAD/TBoGT by default. To turn it on, remove the `_` from `RenameToEnable.img_` in `update\1 Potential Grim\TBoGT` (or `TLAD`).
- Snow: phone code **766-555-0100**. Halloween: **266-555-0100**.

## Uninstall

Double-click **`Uninstall.bat`**. It deletes every file the modpack added and puts back every file it replaced. Your saves in `GTAIV\Savefiles` stay. The game is then 1.2.0.59 again.

## Troubleshooting

| Problem | Fix |
|---|---|
| "download(s) missing" although you have the file | The mod was updated and the file is different. Get the exact version in the table (Nexus: Files tab > Old files), or open an issue so the modpack can be updated. |
| "GTAIV.exe is not the current Steam version" | The game isn't clean. Reinstall it (see step 1). |
| `PlayGTAIV.exe` says just "Error" | Install the Visual C++ 2005 x86 runtime: `winget install Microsoft.VCRedist.2005.x86` |
| Crash right after choosing Vulkan | Delete `GTAIV\d3d9.cfg`, start again, leave the API setting alone. |
| Colours look wrong | FusionFix menu > Screen Filter: TBoGT. |
| Guns look wrong | Move `update\4 Higher Resolution Misc Pack\weapons_HQspec*.img` out of the `update` folder. |
| TBoGT TV shows the wrong programme | Put the original `TBoGT\movies\weazelep2.bik` back from `GTAIV-modpack-backup`. |
| Something else | Open an issue with the installer's output and the newest file in `GTAIV\CrashDumps`. |

## Manual install

If you'd rather do it by hand, follow the order in `installer/files.json`. Every installed file is listed there with its source (archive and path inside it) and its SHA-1.

- `patches/*.json` are line patches. Each one lists the base file and its hash, the changed lines, and the hash of the result.
- `recipes/*.json` describe a built file as pieces copied from your downloads, plus a few KB of headers and tables.

`installer/install.ps1` is plain PowerShell. It's the easiest way to see exactly what happens.

## Credits and licence

All mods belong to their authors. Please endorse them on Nexus and support them:

- **Gillian** and everyone credited in the [Vanilla+ archive](https://gillian-guide.github.io/drag-and-drop-archive): FusionFix (ThirteenAG and the Fusion team), ItsClonkAndre, catsmackaroo, Ushan27, Lord Criminal and many more.
- paulopatine (Proper Grass), Alkimical (HQ Map), excinus (Longer Loading Screen), Ushan27 (transport physics), ImpossibleEchoes and Spartan112 (Animated Weapons), Chunk (Solitude), Tomasak and contributors (Console Visuals).
- The authors of the Xbox 360 loading screens, Restored & Extra Pedestrians, HD Protagonists, Story Characters Upscaled, Beta Radio, TV Restoration and Character Switch (see each mod page).
- ItsClonkAndre (IV-Presence, IV-SDK .NET).

This repository holds only the installer, the patches and the recipes, written for this modpack. They're released under the MIT licence (see `LICENSE`). They're of no use without the original downloads, and they don't grant any rights to the mods themselves. Not affiliated with Rockstar Games or Take-Two Interactive.
