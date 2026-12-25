# Binary Clock (responsive)

A KDE Plasma 6 binary clock that fills the whole width of a vertical panel, with
its lights drawn as alien glyphs or plain dots.

![The clock in a vertical panel, showing 04:14](screenshot.png)

It is a fork of KDE's own Binary Clock (kdeplasma-addons 6.8.4,
`applets/binary-clock`). The original sizes its dots from the height, which makes
them tiny in a vertical panel. Here, in a vertical panel, they are sized from the
panel width and the widget's height follows.

## Reading it

Each column is one digit of the time (HH MM, optionally SS). From top to bottom
the rows are worth 8, 4, 2 and 1; add up the lit ones. The glyph shapes are only
decoration.

## Settings

- inactive lights and seconds on or off
- alien glyphs or dots
- custom colours for active and inactive lights

## Install

```
git clone https://github.com/Bumprdlik/binaryclock-plasmoid
cd binaryclock-plasmoid
./install.sh
```

The script links the widget into `~/.local/share/plasma/plasmoids`, so keep the
cloned folder. Then add "Binary Clock (responsive)" to a panel, or right-click an
existing clock → Show Alternatives….

## License

GPL-2.0-or-later, like the original. The upstream authors are listed in the file
headers.
