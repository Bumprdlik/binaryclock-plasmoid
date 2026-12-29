/*
 *  SP9X-FileCopyrightText: 2014 Joseph Wenninger <jowenn@kde.org>
 *  SPDX-FileCopyrightText: 2018 Piotr Kąkol <piotrkakol@protonmail.com>
 *
 *  Based on analog-clock configGeneral.qml:
 *  SPDX-FileCopyrightText: 2013 David Edmundson <davidedmundson@kde.org>
 *
 *  SPDX-License-Identifier: GPL-2.0-or-later
 *
 * Modified 2026-12-25 from kdeplasma-addons 6.8.4, see README.md
 */

import QtQuick
import QtQuick.Controls as QtControls
import QtQuick.Layouts
import org.kde.kquickcontrols as KQuickControls
import org.kde.kirigami as Kirigami
import org.kde.kcmutils as KCM

KCM.SimpleKCM {
    property alias cfg_showDate: showDateRadio.checked
    property alias cfg_showYear: showYearCheckBox.checked
    property alias cfg_dateOnHover: dateOnHoverCheckBox.checked
    property alias cfg_dateOrder: dateOrderComboBox.currentIndex
    property alias cfg_showToolTip: showToolTipCheckBox.checked
    property alias cfg_useCustomColorForActiveDate: useCustomColorForActiveDateCheckBox.checked
    property alias cfg_customColorForActiveDate: customColorForActiveDate.color
    property alias cfg_useCustomColorForInactiveDate: useCustomColorForInactiveDateCheckBox.checked
    property alias cfg_customColorForInactiveDate: customColorForInactiveDate.color
    property alias cfg_showOffLeds: showOffLedsCheckBox.checked
    property alias cfg_useGlyphs: useGlyphsCheckBox.checked
    property alias cfg_glow: glowCheckBox.checked
    property alias cfg_fade: fadeCheckBox.checked
    property alias cfg_edgeMargin: edgeMarginSpinBox.value
    property alias cfg_showSeconds: showSecondsCheckBox.checked
    property alias cfg_useCustomColorForActive: useCustomColorForActiveCheckBox.checked
    property alias cfg_customColorForActive: customColorForActive.color
    property alias cfg_useCustomColorForInactive: useCustomColorForInactiveCheckBox.checked
    property alias cfg_customColorForInactive: customColorForInactive.color

    Kirigami.FormLayout {
        QtControls.RadioButton {
            Kirigami.FormData.label: i18nc("@title:group The time or the date", "Show:")
            text: i18nc("@option:radio", "Time")
            checked: !showDateRadio.checked
        }

        QtControls.RadioButton {
            id: showDateRadio
            text: i18nc("@option:radio", "Date")
        }

        QtControls.CheckBox {
            id: dateOnHoverCheckBox
            visible: !showDateRadio.checked
            text: i18nc("@option:check", "Date while the mouse is over the clock")
        }

        QtControls.ComboBox {
            id: dateOrderComboBox
            visible: showDateRadio.checked || dateOnHoverCheckBox.checked
            Kirigami.FormData.label: i18nc("@label:listbox The order of the day, month and year", "Date order:")
            model: [
                i18nc("@item:inlistbox", "As in the system's region"),
                i18nc("@item:inlistbox", "Day, month, year"),
                i18nc("@item:inlistbox", "Month, day, year"),
                i18nc("@item:inlistbox", "Year, month, day")
            ]
        }

        Item {
            Kirigami.FormData.isSection: true
        }

        QtControls.CheckBox {
            id: showSecondsCheckBox
            visible: !showDateRadio.checked
            text: dateOnHoverCheckBox.checked ? i18nc("@option:check", "Seconds, and the year in the date") : i18nc("@option:check", "Seconds")
        }

        QtControls.CheckBox {
            id: showYearCheckBox
            visible: showDateRadio.checked
            text: i18nc("@option:check", "Year")
        }

        QtControls.CheckBox {
            id: showOffLedsCheckBox
            text: i18nc("@option:check", "Inactive lights")
        }

        QtControls.CheckBox {
            id: useGlyphsCheckBox
            text: i18nc("@option:check", "Alien glyphs instead of dots")
        }

        QtControls.CheckBox {
            id: glowCheckBox
            text: i18nc("@option:check", "Glow around active lights")
        }

        QtControls.CheckBox {
            id: fadeCheckBox
            text: i18nc("@option:check", "Lights fade in and out")
        }

        QtControls.CheckBox {
            id: showToolTipCheckBox
            text: i18nc("@option:check", "Tooltip with the time and date")
        }

        Item {
            Kirigami.FormData.isSection: true
        }

        QtControls.SpinBox {
            id: edgeMarginSpinBox
            Kirigami.FormData.label: i18nc("@label:spinbox Space between the lights and the edges of the panel", "Edge margin:")
            from: -1
            to: 50
            textFromValue: value => value < 0 ? i18nc("@item:valuesuffix automatic margin", "Automatic") : i18nc("@item:valuesuffix pixels", "%1 px", value)
            valueFromText: text => {
                const number = parseInt(text);
                return isNaN(number) ? -1 : number;
            }
        }

        Item {
            Kirigami.FormData.isSection:true
        }

        RowLayout {
            Kirigami.FormData.label:i18n("Use custom color for:")

            QtControls.CheckBox {
                id: useCustomColorForActiveCheckBox
                text: i18nc("@option:check", "Active lights")
            }

            KQuickControls.ColorButton {
                id: customColorForActive
                enabled: useCustomColorForActiveCheckBox.checked
            }
        }

        RowLayout {

            QtControls.CheckBox {
                id: useCustomColorForInactiveCheckBox
                text: i18nc("@option:check", "Inactive lights")
            }

            KQuickControls.ColorButton {
                id:customColorForInactive
                enabled: useCustomColorForInactiveCheckBox.checked
            }
        }

        // Only for the date on hover; a widget that always shows the date uses the two above
        RowLayout {
            visible: !showDateRadio.checked && dateOnHoverCheckBox.checked

            QtControls.CheckBox {
                id: useCustomColorForActiveDateCheckBox
                text: i18nc("@option:check", "Active lights of the date")
            }

            KQuickControls.ColorButton {
                id: customColorForActiveDate
                enabled: useCustomColorForActiveDateCheckBox.checked
            }
        }

        RowLayout {
            visible: !showDateRadio.checked && dateOnHoverCheckBox.checked

            QtControls.CheckBox {
                id: useCustomColorForInactiveDateCheckBox
                text: i18nc("@option:check", "Inactive lights of the date")
            }

            KQuickControls.ColorButton {
                id: customColorForInactiveDate
                enabled: useCustomColorForInactiveDateCheckBox.checked
            }
        }
    }
}
