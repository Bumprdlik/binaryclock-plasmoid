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
import QtQuick.Layouts
import org.kde.plasma.core as PlasmaCore
import org.kde.kirigami as Kirigami
import org.kde.plasma.plasmoid

Item {
    id: main

    // In a vertical panel the width is given and the height follows from it;
    // everywhere else it is the other way round, as in the upstream widget.
    readonly property bool vertical: formFactor === PlasmaCore.Types.Vertical

    readonly property int gap: vertical ? Math.max(Kirigami.Units.smallSpacing, Math.round(width * 0.05)) : Kirigami.Units.smallSpacing
    // Space left and right of the lights
    readonly property int sideMargin: vertical ? 3 : gap
    readonly property real w1: (main.height-5*gap)*dots/4

    Layout.minimumWidth: vertical ? 0 : Math.max(20, w1)
    Layout.maximumWidth: Infinity
    Layout.preferredWidth: Layout.minimumWidth

    Layout.minimumHeight: vertical ? 4 * dotSize + 5 * gap : 16 + 5 * gap
    Layout.preferredHeight: Layout.minimumHeight
    Layout.maximumHeight: vertical ? Layout.minimumHeight : Infinity

    readonly property int formFactor: Plasmoid.formFactor

    readonly property bool constrained: formFactor == PlasmaCore.Types.Vertical || formFactor == PlasmaCore.Types.Horizontal

    readonly property bool showSeconds: root.showSeconds

    readonly property int hours: root.hours
    readonly property int minutes: root.minutes
    readonly property int seconds: root.seconds

    readonly property int base: 10

    readonly property bool showOffLeds: Plasmoid.configuration.showOffLeds

    readonly property bool useGlyphs: Plasmoid.configuration.useGlyphs

    readonly property int dots: showSeconds ? 6 : 4

    readonly property color onColor: Plasmoid.configuration.useCustomColorForActive ? Plasmoid.configuration.customColorForActive : Kirigami.Theme.textColor
    readonly property color offColor: Plasmoid.configuration.useCustomColorForInactive ? Plasmoid.configuration.customColorForInactive : Qt.rgba(onColor.r, onColor.g, onColor.b, 0.2)

    readonly property int dotSizeForWidth: Math.max(0, (width - 2 * sideMargin - (dots - 1) * gap) / dots)
    readonly property int dotSize: vertical ? dotSizeForWidth : Math.min((height - 5 * gap) / 4, dotSizeForWidth)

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
