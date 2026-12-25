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

    readonly property bool showSeconds: root.showSeconds

    readonly property int hours: root.hours
    readonly property int minutes: root.minutes
    readonly property int seconds: root.seconds

    readonly property int base: 10

    readonly property bool showOffLeds: Plasmoid.configuration.showOffLeds

    // Glyphs smaller than this are unreadable, so thin panels get dots
    readonly property bool useGlyphs: Plasmoid.configuration.useGlyphs && dotSize >= 8

    // The software renderer has no shader effects and would not draw the lit lights at all
    readonly property bool glow: Plasmoid.configuration.glow && GraphicsInfo.api !== GraphicsInfo.Software

    readonly property int dots: showSeconds ? 6 : 4

    readonly property color onColor: Plasmoid.configuration.useCustomColorForActive ? Plasmoid.configuration.customColorForActive : Kirigami.Theme.textColor
    readonly property color offColor: Plasmoid.configuration.useCustomColorForInactive ? Plasmoid.configuration.customColorForInactive : Qt.rgba(onColor.r, onColor.g, onColor.b, 0.2)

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
        columns: main.showSeconds ? 6 : 4
        rowSpacing: main.gap
        columnSpacing: main.gap
        Repeater {
            model: [8, 4, 2, 1]
            Repeater {
                id: bitRepeater
                required property var modelData
                required property int index
                model: [main.hours/main.base, main.hours%main.base, main.minutes/main.base, main.minutes%main.base, main.seconds/main.base, main.seconds%main.base]
                property var bit: modelData
                Item {
                    id: light
                    required property var modelData
                    required property int index
                    property var timeVal: modelData
                    visible: main.dotSize >= 0 && (main.showSeconds || index < 4)
                    implicitWidth: main.dotSize
                    implicitHeight: main.dotSize

                    readonly property bool lit: timeVal & bitRepeater.bit
                    readonly property color lightColor: lit ? main.onColor : (main.showOffLeds ? main.offColor : "transparent")

                    // Two wide blurred copies and a narrow one under the light; the numbers are
                    // blur radii relative to its size. One copy is too faint for thin strokes.
                    Repeater {
                        model: main.glow && light.lit ? [1.5, 1.5, 0.7] : []
                        MultiEffect {
                            required property real modelData
                            readonly property real radius: main.dotSize * modelData
                            anchors.fill: parent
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
                            lit: light.lit
                            color: light.lightColor
                        }
                    }
                }
            }
        }
    }
}
