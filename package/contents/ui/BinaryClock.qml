/*
 * Rewrite of the KDE4-Plasma Binary Clock for KF5/Plasma/QML
 *
 * SPDX-FileCopyrightText: 2014 Joseph Wenninger <jowenn@kde.org>
 * SPDX-FileCopyrightText: 2018 Piotr Kąkol <piotrkakol@protonmail.com>
 * SPDX-FileCopyrightText: 2023 Bharadwaj Raju <bharadwaj.raju777@protonmail.com>
 *
 * Original code (KDE4):
 * SPDX-FileCopyrightText: 2007 Riccardo Iaconelli <riccardo@kde.org>
 * SPDX-FileCopyrightText: 2007 Davide Bettio <davide.bettio@kdemail.net>
 *
 * Based on FuzzyClock.qml:
 * SPDX-FileCopyrightText: 2013 Heena Mahour <heena393@gmail.com>
 * SPDX-FileCopyrightText: 2013 Sebastian Kügler <sebas@kde.org>
 * SPDX-FileCopyrightText: 2013 Martin Klapetek <mklapetek@kde.org>
 * SPDX-FileCopyrightText: 2014 David Edmundson <davidedmundson@kde.org>
 * SPDX-FileCopyrightText: 2014 Kai Uwe Broulik <kde@privat.broulik.de>
 *
 * SPDX-License-Identifier: GPL-2.0-or-later
 *
 * Modified 2026-12-25 from kdeplasma-addons 6.8.4, see README.md
 */
pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Effects
import QtQuick.Layouts
import org.kde.plasma.core as PlasmaCore
import org.kde.kirigami as Kirigami
import org.kde.plasma.plasmoid

Item {
    id: main

    // A panel fixes one dimension (its thickness) and the other follows from it.
    // On the desktop both are free and the lights fit into whatever they get.
    readonly property bool vertical: formFactor === PlasmaCore.Types.Vertical
    readonly property bool horizontal: formFactor === PlasmaCore.Types.Horizontal

    readonly property real thickness: vertical ? width : horizontal ? height : Math.min(width * 4 / dots, height)
    readonly property int gap: Math.max(1, Math.round(thickness * 0.05))
    // Space between the lights and the edges of the panel (-1 = automatic). A quarter of the
    // thickness is the limit, so that a large setting cannot make the lights disappear.
    readonly property int autoEdgeMargin: vertical || horizontal ? Math.min(3, gap) : gap
    readonly property int edgeMargin: Plasmoid.configuration.edgeMargin < 0 ? autoEdgeMargin : Math.min(Plasmoid.configuration.edgeMargin, thickness / 4)

    readonly property int dotSizeForWidth: Math.max(0, (width - 2 * edgeMargin - (dots - 1) * gap) / dots)
    readonly property int dotSizeForHeight: Math.max(0, (height - 2 * edgeMargin - 3 * gap) / 4)
    readonly property int dotSize: vertical ? dotSizeForWidth : horizontal ? dotSizeForHeight : Math.min(dotSizeForWidth, dotSizeForHeight)

    // Length along the panel
    readonly property int panelLength: (vertical ? 4 : dots) * (dotSize + gap) + gap

    Layout.minimumWidth: vertical ? 0 : horizontal ? panelLength : Kirigami.Units.gridUnit * 2
    Layout.preferredWidth: horizontal ? panelLength : -1
    Layout.maximumWidth: horizontal ? panelLength : Infinity

    Layout.minimumHeight: horizontal ? 0 : vertical ? panelLength : Kirigami.Units.gridUnit * 2
    Layout.preferredHeight: vertical ? panelLength : -1
    Layout.maximumHeight: vertical ? panelLength : Infinity

    readonly property int formFactor: Plasmoid.formFactor

    // Two digits per number. The number of columns never depends on the mouse, so the date
    // shown on hover has the year in place of the seconds, or no year at all.
    readonly property int dots: (root.dateMode ? Plasmoid.configuration.showYear : root.showSeconds) ? 6 : 4
    readonly property var numbers: {
        if (!root.dateMode && !root.hoverDate) {
            return [root.hours, root.minutes, root.seconds];
        }
        const order = dots === 6 ? root.dateOrder : root.dateOrder.replace("y", "");
        return [...order].map(part => part === "d" ? root.day : part === "m" ? root.month : root.year);
    }

    readonly property bool showOffLeds: Plasmoid.configuration.showOffLeds

    // Glyphs smaller than this are unreadable, so thin panels get dots
    readonly property bool useGlyphs: Plasmoid.configuration.useGlyphs && dotSize >= 8

    // The software renderer has no shader effects and would not draw the lit lights at all
    readonly property bool glow: Plasmoid.configuration.glow && GraphicsInfo.api !== GraphicsInfo.Software

    // The date shown on hover can have its own colours. A widget that always shows the date has
    // its own settings anyway, so it uses the normal ones.
    readonly property bool ownActive: root.hoverDate && Plasmoid.configuration.useCustomColorForActiveDate
    readonly property bool ownInactive: root.hoverDate && Plasmoid.configuration.useCustomColorForInactiveDate
    readonly property color onColor: ownActive ? Plasmoid.configuration.customColorForActiveDate
        : Plasmoid.configuration.useCustomColorForActive ? Plasmoid.configuration.customColorForActive : Kirigami.Theme.textColor
    readonly property color offColor: ownInactive ? Plasmoid.configuration.customColorForInactiveDate
        : Plasmoid.configuration.useCustomColorForInactive && !ownActive ? Plasmoid.configuration.customColorForInactive : Qt.rgba(onColor.r, onColor.g, onColor.b, 0.2)

    // How long a light fades in or out; nothing when the animations are turned off in the system
    readonly property int fadeTime: Plasmoid.configuration.fade ? Math.round(Kirigami.Units.longDuration * 1.25) : 0
    component Fade: Behavior {
        enabled: main.fadeTime > 0
        ColorAnimation { duration: main.fadeTime }
    }
    // The date shown on hover may have other colours
    property color shownOnColor: onColor
    Fade on shownOnColor { }
    property color shownOffColor: offColor
    Fade on shownOffColor { }

    property bool wasExpanded: false

    readonly property alias mouseArea: mouseArea

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        onPressed: wasExpanded = root.expanded
        onClicked: root.expanded = !wasExpanded
    }

    GridLayout {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.verticalCenter: parent.verticalCenter
        columns: main.dots
        rowSpacing: main.gap
        columnSpacing: main.gap
        Repeater {
            model: [8, 4, 2, 1]
            Repeater {
                id: bitRepeater
                required property var modelData
                required property int index
                model: 6
                property var bit: modelData
                Item {
                    id: light
                    required property int index
                    readonly property int number: main.numbers[Math.floor(index / 2)] ?? 0
                    readonly property int digit: index % 2 ? number % 10 : Math.floor(number / 10)
                    visible: main.dotSize >= 0 && index < main.dots
                    implicitWidth: main.dotSize
                    implicitHeight: main.dotSize

                    readonly property bool lit: digit & bitRepeater.bit
                    // 0 = off, 1 = lit, and between them while it changes
                    property real level: lit ? 1 : 0
                    Behavior on level {
                        enabled: main.fadeTime > 0
                        NumberAnimation { duration: main.fadeTime; easing.type: Easing.InOutQuad }
                    }
                    readonly property color lightColor: {
                        const on = main.shownOnColor, off = main.shownOffColor;
                        // An invisible light only gets fainter, its colour does not change
                        const from = main.showOffLeds ? off : Qt.rgba(on.r, on.g, on.b, 0);
                        return level >= 1 ? on : level <= 0 ? from : Qt.rgba(from.r + (on.r - from.r) * level,
                            from.g + (on.g - from.g) * level, from.b + (on.b - from.b) * level, from.a + (on.a - from.a) * level);
                    }
                    readonly property bool glowing: main.glow && level > 0

                    // Two wide blurred copies and a narrow one under the light; the numbers are
                    // blur radii relative to its size. One copy is too faint for thin strokes.
                    Repeater {
                        model: light.glowing ? [1.5, 1.5, 0.7] : []
                        MultiEffect {
                            required property real modelData
                            readonly property real radius: main.dotSize * modelData
                            anchors.fill: parent
                            opacity: light.level
                            source: shape
                            blurEnabled: true
                            blur: 1
                            blurMax: Math.max(2, Math.min(64, radius))
                            blurMultiplier: Math.max(0, radius / 64 - 1)
                        }
                    }

                    Item {
                        id: shape
                        anchors.fill: parent

                        Rectangle {
                            anchors.fill: parent
                            visible: !main.useGlyphs
                            radius: width/2
                            color: light.lightColor
                        }
                        Glyph {
                            anchors.fill: parent
                            visible: main.useGlyphs
                            row: bitRepeater.index
                            column: light.index
                            level: light.level
                            color: light.lightColor
                        }
                    }
                }
            }
        }
    }
}
