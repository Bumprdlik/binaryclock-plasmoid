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

## Settings

![Colour variants, with and without glow, and dots](images/colours.png)

- inactive lights and seconds on or off
- alien glyphs or dots (panels thinner than about 40 px always get dots)
- optional glow around the lit lights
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

- **1.2**: own preview picture in the widget list
- **1.1**: optional glow around the lit lights, adjustable edge margin
- **1.0**: first release

## License

GPL-2.0-or-later, the same as the original; see [LICENSE](LICENSE).

The original is KDE's
[Binary Clock](https://invent.kde.org/plasma/kdeplasma-addons/-/tree/v6.8.4/applets/binary-clock)
by Joseph Wenninger, Piotr Kąkol and Bharadwaj Raju, based on earlier work by
Riccardo Iaconelli, Davide Bettio and other KDE developers. All of them are
credited in the file headers.

Changed in this fork: sizing for any panel, the alien glyphs, the glow, and the
settings for them and for the edge margin.
