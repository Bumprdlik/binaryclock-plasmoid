# Alien Binary Clock

A KDE Plasma 6 binary clock that fills the whole thickness of a panel, with its
lights drawn as alien glyphs or plain dots.

![Alien Binary Clock showing 19:57](images/hero.png)

It is a fork of KDE's own Binary Clock (kdeplasma-addons 6.8.4,
`applets/binary-clock`). The original's dots stay tiny in a vertical panel. Here the
lights are sized from the panel's thickness, vertical or horizontal, and the
widget's length follows. It also works on the desktop.

![In a vertical panel, a horizontal panel and on the desktop](images/panels.png)

![Screenshot of the widget in a panel and on the desktop](images/screenshot.png)

## Reading it

Each column is one digit of the time (HH MM, optionally SS). From top to bottom
the rows are worth 8, 4, 2 and 1; add up the lit ones. The glyph shapes are only
decoration. This is 19:57:

![How to read the clock, with 19:57 as the example](images/how-to-read.png)

The date reads the same way: DD MM, optionally YY, or in the order you choose.

![The mouse moves over the clock and the time changes to the date](images/date-on-hover.gif)

## Settings

![Colour variants, with and without glow, and dots](images/colours.png)

- the time or the date; for both, add the widget twice
- or the time, and the date while the mouse is over it, with its own colours if you
  like (with seconds on, the date includes the year)
- order of the day, month and year, by default as in the system's region
- inactive lights, seconds and the tooltip on or off
- alien glyphs or dots (panels thinner than about 40 px always get dots)
- optional glow around the lit lights
- lights fade in and out when they change, or switch at once
- margin between the lights and the edges of the panel, automatic by default
- custom colours for active and inactive lights

## Install

From the [KDE Store](https://store.kde.org/p/2385284/): right-click a panel → Add
or Manage Widgets → Get New Widgets…, and search for "Alien Binary Clock".

Or from this repository:

```
git clone https://github.com/Bumprdlik/binaryclock-plasmoid
cd binaryclock-plasmoid
./install.sh
```

The script links the widget into `~/.local/share/plasma/plasmoids`, so keep the
cloned folder. Then add "Alien Binary Clock" to a panel, or right-click an
existing clock → Show Alternatives….

After an update, log out and back in, or run `systemctl --user restart plasma-plasmashell`.
Until then Plasma keeps running the old version, so new settings have no effect.

## Changes

- **1.4**: lights fade in and out when they change (can be turned off); translated into Chinese
  (simplified), Czech, Esperanto, French, German, Japanese, Polish, Portuguese and Spanish
- **1.3**: the date, always or while the mouse is over the clock; the tooltip can be
  turned off; the bottom glyph of the third column fills its place better
- **1.2**: own preview picture in the widget list
- **1.1**: optional glow around the lit lights, adjustable edge margin
- **1.0**: first release

## Translations

English, Chinese (simplified), Czech, Esperanto, French, German, Japanese, Polish, Portuguese and Spanish. Except for English and Czech
no native speaker has checked them yet, so corrections are welcome: edit the file of your language in
`po/`, run `./build-translations.sh` (it needs gettext) and open a pull request. The script also says
how to start a new language.

## Support

If you like it, you can [buy me a coffee on Ko-fi](https://ko-fi.com/bumprdlik). The widget stays free either way.

## License

GPL-2.0-or-later, the same as the original; see [LICENSE](LICENSE).

The original is KDE's
[Binary Clock](https://invent.kde.org/plasma/kdeplasma-addons/-/tree/v6.8.4/applets/binary-clock)
by Joseph Wenninger, Piotr Kąkol and Bharadwaj Raju, based on earlier work by
Riccardo Iaconelli, Davide Bettio and other KDE developers. All of them are
credited in the file headers.

Changed in this fork: sizing for any panel, the alien glyphs, the glow, the date, and
the settings for them, the edge margin and the tooltip.
