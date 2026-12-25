# Alien Binary Clock

A KDE Plasma 6 binary clock that fills the whole thickness of a panel, with its
lights drawn as alien glyphs or plain dots.

![The clock in a vertical and a horizontal panel](screenshot.png)

It is a fork of KDE's own Binary Clock (kdeplasma-addons 6.8.4,
`applets/binary-clock`). The original's dots stay tiny in a vertical panel. Here the
lights are sized from the panel's thickness, vertical or horizontal, and the
widget's length follows. It also works on the desktop.

## Reading it

Each column is one digit of the time (HH MM, optionally SS). From top to bottom
the rows are worth 8, 4, 2 and 1; add up the lit ones. The glyph shapes are only
decoration.

## Settings

- inactive lights and seconds on or off
- alien glyphs or dots (panels thinner than about 40 px always get dots)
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

## License

GPL-2.0-or-later, the same as the original; see [LICENSE](LICENSE).

The original is KDE's
[Binary Clock](https://invent.kde.org/plasma/kdeplasma-addons/-/tree/v6.8.4/applets/binary-clock)
by Joseph Wenninger, Piotr Kąkol and Bharadwaj Raju, based on earlier work by
Riccardo Iaconelli, Davide Bettio and other KDE developers. All of them are
credited in the file headers.

Changed in this fork: sizing for any panel, the alien glyphs, and the setting to
switch between glyphs and dots.
