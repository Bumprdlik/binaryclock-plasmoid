/*
 * One alien glyph, redrawn from the author's own Xiaomi Smart Band 8 watch face
 *
 * SPDX-License-Identifier: GPL-2.0-or-later
 */
import QtQuick
import QtQuick.Shapes

Shape {
    id: glyph

    required property int row
    required property int column
    // 0 = off, 1 = lit
    property real level: 0
    property color color: "white"

    // Paths in a 100x100 box
    readonly property var paths: ({
        corner: "M12 11 H88 V85",
        tee: "M10 14 H90 M50 14 V51 M26 50 L50 94",
        less: "M76 6 L23 50 L76 94",
        shi: "M12 13 L32 30 M56 8 L76 28 M18 56 L78 99",
        tsu: "M12 11 L30 26 M64 8 L81 24 M78 37 L18 96",
        box: "M18 20 H82 V80 H18 Z",
        u: "M24 5 V94 L58 75 M71 12 V95",
        so: "M14 23 L33 38 M76 13 L30 94",
        fork: "M25 14 L56 28 M75 7 L56 28 V95 M10 63 L56 57",
        ho: "M24 5 V95 M3 37 L84 27 M52 51 L75 93",
        dai: "M3 37 H97 M66 0 L42 99 M50 67 L90 94",
        caret: "M10 65 L50 25 L91 71",
        mu: "M54 4 L20 82 L86 76 M66 50 L92 97"
    })

    // Columns 0-3 (hours, minutes) match the watch face, except for "mu": the watch has a caret
    // there, which fills only half of the height. It has no seconds, so 4-5 are made up.
    readonly property var layout: [
        ["corner", "tee", "less", "shi", "fork", "box"],
        ["shi", "tsu", "box", "tee", "corner", "caret"],
        ["u", "so", "fork", "ho", "less", "corner"],
        ["dai", "ho", "mu", "fork", "tee", "u"]
    ]

    preferredRendererType: Shape.CurveRenderer

    // Draw opaque and fade the whole glyph, otherwise crossing strokes of dim glyphs add up
    opacity: color.a
    layer.enabled: color.a < 1

    ShapePath {
        scale: Qt.size(glyph.width / 100, glyph.height / 100)
        strokeColor: Qt.rgba(glyph.color.r, glyph.color.g, glyph.color.b, 1)
        // Lit strokes are bolder, as on the watch face
        strokeWidth: glyph.width * (0.104 + 0.056 * glyph.level)
        fillColor: "transparent"
        capStyle: ShapePath.FlatCap
        joinStyle: ShapePath.MiterJoin
        PathSvg { path: glyph.paths[glyph.layout[glyph.row][glyph.column]] }
    }
}
