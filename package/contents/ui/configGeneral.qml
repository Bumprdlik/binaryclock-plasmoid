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
    property alias cfg_showOffLeds: showOffLedsCheckBox.checked
    property alias cfg_useGlyphs: useGlyphsCheckBox.checked
    property alias cfg_glow: glowCheckBox.checked
    property alias cfg_edgeMargin: edgeMarginSpinBox.value
    property alias cfg_showSeconds: showSecondsCheckBox.checked
    property alias cfg_useCustomColorForActive: useCustomColorForActiveCheckBox.checked
    property alias cfg_customColorForActive: customColorForActive.color
    property alias cfg_useCustomColorForInactive: useCustomColorForInactiveCheckBox.checked
    property alias cfg_customColorForInactive: customColorForInactive.color

    Kirigami.FormLayout {
        QtControls.CheckBox {
            id: showOffLedsCheckBox
            Kirigami.FormData.label: i18nc("@title:group The things being potentially shown are lights and seconds", "Show:")
            text: i18nc("@option:check", "Inactive lights")
        }

        QtControls.CheckBox {
            id: showSecondsCheckBox
            text: i18nc("@option:check", "Seconds")
        }

        QtControls.CheckBox {
            id: useGlyphsCheckBox
            text: i18nc("@option:check", "Alien glyphs instead of dots")
        }

        QtControls.CheckBox {
            id: glowCheckBox
            text: i18nc("@option:check", "Glow around active lights")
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
    }
}
