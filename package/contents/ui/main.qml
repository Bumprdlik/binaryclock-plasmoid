/*
 * SPDX-FileCopyrightText: 2014 Joseph Wenninger <jowenn@kde.org>
 * SPDX-FileCopyrightText: 2018 Piotr Kąkol <piotrkakol@protonmail.com>
 *
 * Based on fuzzy-clock main.qml:
 * SPDX-FileCopyrightText: 2013 Heena Mahour <heena393@gmail.com>
 * SPDX-FileCopyrightText: 2013 Sebastian Kügler <sebas@kde.org>
 * SPDX-FileCopyrightText: 2014 Kai Uwe Broulik <kde@privat.broulik.de>
 *
 * SPDX-License-Identifier: GPL-2.0-or-later
 *
 * Modified 2026-12-25 from kdeplasma-addons 6.8.4, see README.md
 */
pragma ComponentBehavior: Bound

import QtQml
import QtQuick
import QtQuick.Layouts

import org.kde.plasma.plasmoid
import org.kde.kirigami as Kirigami
import org.kde.plasma.clock
import org.kde.plasma.core as PlasmaCore
import org.kde.plasma.workspace.calendar as PlasmaCalendar

PlasmoidItem {
    id: root

    // The date instead of the time, or only while the mouse is over the clock
    readonly property bool dateMode: Plasmoid.configuration.showDate
    readonly property bool hovered: compactRepresentationItem?.mouseArea.containsMouse ?? false
    readonly property bool hoverDate: !dateMode && Plasmoid.configuration.dateOnHover && hovered
    readonly property bool showToolTip: Plasmoid.configuration.showToolTip

    property bool showSeconds: Plasmoid.configuration.showSeconds
    property int hours: clockSource.dateTime.getHours()
    property int minutes: clockSource.dateTime.getMinutes()
    property int seconds: clockSource.dateTime.getSeconds()
    readonly property int day: clockSource.dateTime.getDate()
    readonly property int month: clockSource.dateTime.getMonth() + 1
    readonly property int year: clockSource.dateTime.getFullYear() % 100

    // "dmy", "mdy" or "ymd"
    readonly property string dateOrder: ["", "dmy", "mdy", "ymd"][Plasmoid.configuration.dateOrder] || regionOrder
    readonly property string regionOrder: {
        // Without the quoted texts that some regions have in the format
        const format = Qt.locale().dateFormat(Locale.ShortFormat).replace(/'[^']*'/g, "").toLowerCase();
        const order = [...format].filter((c, i, all) => "dmy".includes(c) && all.indexOf(c) === i).join("");
        return order.length === 3 ? order : "ymd";
    }

    width: Kirigami.Units.gridUnit * 10
    height: Kirigami.Units.gridUnit * 4

    Plasmoid.backgroundHints: PlasmaCore.Types.DefaultBackground | PlasmaCore.Types.ConfigurableBackground
    // Use the whole thickness of the panel, without the panel's own margins
    Plasmoid.constraintHints: Plasmoid.CanFillArea
    preferredRepresentation: compactRepresentation

    // keep this consistent with toolTipMainText and toolTipSubText in analog-clock
    // Two empty texts mean no tooltip
    toolTipMainText: !showToolTip ? "" : Qt.locale().toString(clockSource.dateTime, "dddd")
    toolTipSubText: !showToolTip ? "" : Qt.locale().toString(clockSource.dateTime, Qt.locale().timeFormat(Locale.LongFormat)) + "\n" + Qt.locale().toString(clockSource.dateTime, Qt.locale().dateFormat(Locale.LongFormat).replace(/(^dddd.?\s)|(,?\sdddd$)/, ""))

    // A tooltip that was shown once leaves its item behind in Plasma's ToolTipArea, which then
    // shows an empty tooltip in spite of the empty texts. Setting an item and taking it away again
    // clears that.
    onShowToolTipChanged: {
        if (!showToolTip) {
            toolTipItem = noToolTip;
            toolTipItem = null;
        }
    }
    Item {
        id: noToolTip
        visible: false
    }

    Clock {
        id: clockSource
        trackSeconds: (root.showSeconds && !root.dateMode) || (root.showToolTip && root.hovered)
    }

    compactRepresentation: BinaryClock { }

    fullRepresentation: PlasmaCalendar.MonthView {
        Layout.minimumWidth: Kirigami.Units.gridUnit * 20
        Layout.minimumHeight: Kirigami.Units.gridUnit * 20

        today: clockSource.dateTime
    }
}
