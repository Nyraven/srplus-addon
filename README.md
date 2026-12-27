# SR+

Soft reserves with a plus, from [sr.plus](https://sr.plus), inside Gargul.

On sr.plus a raider keeps the same pick week after week. Every week they go without it lifts
their whole roll on that item: 1-100 becomes 30-130. The site works the shift out, this addon
hands it to Gargul so the loot master's roll window shows SR+ rolls in their lifted range, dropped
loot announces who reserved it, tooltips show reserves, and the night exports back to the site.

## Install

This addon does nothing on its own. It needs [Gargul](https://www.curseforge.com/wow/addons/gargul)
installed and enabled on the same character.

1. Download the latest `SRPlus-<version>-forever.zip` (or the `-classic` one for Era) from the [Releases](https://github.com/Nyraven/srplus-addon/releases) page.
2. Unzip it. You get one folder named `SRPlus`.
3. Move that folder into your game's `Interface\AddOns` folder, right next to the `Gargul` folder.
   On a default install that is `C:\Program Files (x86)\World of Warcraft\<flavor>\Interface\AddOns`,
   where `<flavor>` is the client you raid on. The easiest way to find it is to look for the `Gargul`
   folder and put `SRPlus` beside it.
4. If the game is open, type `/reload`. Otherwise just start it. `SR+` shows in the AddOns
   list on the character screen, and `/gl sr+` opens the import window.

The folder must be named exactly `SRPlus` and must hold `SRPlus.toc` directly inside it. If you
instead use GitHub's green Code button and Download ZIP, the folder unzips as `srplus-gargul-main`,
so rename it to `SRPlus` before moving it in.

## Use

- `/gl sr+` opens the import window, or the overview once a night is loaded.
- Paste the export string from your sr.plus raid night and import it. The loot master broadcasts
  it to the group; raiders also fetch it on their own when a roll starts.
- Raiders can whisper `!sr+` to the loot master to hear their reserves and roll ranges.
- After the raid, export the night from the overview and paste it into sr.plus to settle the plusses.

Settings live under Gargul's settings, section SR+.

## Help

Install trouble, bug reports and feature requests go to the [sr.plus Discord](https://discord.gg/2JuzFEdeAU).
The addon is also on [CurseForge](https://www.curseforge.com/wow/addons/soft-reserve-plus) and [Wago Addons](https://addons.wago.io/addons/soft-reserve-plus).

## How it attaches

Gargul exposes itself as the `Gargul` global for integrations. This addon stores its data in its own
saved variable, talks on its own addon channel, and wraps a handful of Gargul methods at load time.
It ships no Gargul code. If a Gargul update renames one of those methods the addon turns itself off
for that session and says so in chat.

## Test

Load a character with a few items in the bags and run:

```
/run Gargul.Tests.E2E.RollOffSRPlus:start()
```
