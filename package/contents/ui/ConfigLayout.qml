import QtQuick
import QtQuick.Controls as QQC2
import org.kde.kirigami as Kirigami
import org.kde.kcmutils as KCM

KCM.SimpleKCM {
    property alias cfg_menuWidth: menuWidth.value
    property alias cfg_menuHeight: menuHeight.value
    property alias cfg_showSearch: showSearch.checked
    property alias cfg_searchAtBottom: searchBottom.checked
    property alias cfg_searchPlaceholder: placeholder.text
    property alias cfg_showPinned: showPinned.checked
    property alias cfg_pinnedColumns: pinnedColumns.value
    property alias cfg_pinnedRows: pinnedRows.value
    property alias cfg_pinnedIconSize: pinnedIconSize.value
    property alias cfg_showPinnedLabels: showLabels.checked
    property alias cfg_listIconSize: listIconSize.value
    property alias cfg_allAppsView: allAppsView.currentIndex
    property alias cfg_categoriesExpanded: catsExpanded.checked
    property alias cfg_showFooter: showFooter.checked
    property alias cfg_showSettingsButton: showSettings.checked
    property alias cfg_showFilesButton: showFiles.checked
    property alias cfg_showLock: showLock.checked
    property alias cfg_showSleep: showSleep.checked
    property alias cfg_showLogout: showLogout.checked
    property alias cfg_showRestart: showRestart.checked
    property alias cfg_showShutdown: showShutdown.checked

    Kirigami.FormLayout {
        // ---- Size ----
        Item { Kirigami.FormData.isSection: true; Kirigami.FormData.label: i18n("Size") }
        QQC2.SpinBox {
            id: menuWidth
            Kirigami.FormData.label: i18n("Width (px):")
            from: 300; to: 3000; stepSize: 10
        }
        QQC2.SpinBox {
            id: menuHeight
            Kirigami.FormData.label: i18n("Height (px):")
            from: 320; to: 3000; stepSize: 10
        }

        // ---- Search ----
        Item { Kirigami.FormData.isSection: true; Kirigami.FormData.label: i18n("Search") }
        QQC2.CheckBox { id: showSearch; text: i18n("Show search box") }
        QQC2.CheckBox { id: searchBottom; text: i18n("Put search box at the bottom"); enabled: showSearch.checked }
        QQC2.TextField {
            id: placeholder
            Kirigami.FormData.label: i18n("Placeholder:")
            placeholderText: i18n("Search for apps, settings and documents")
        }

        // ---- Pinned ----
        Item { Kirigami.FormData.isSection: true; Kirigami.FormData.label: i18n("Pinned") }
        QQC2.CheckBox { id: showPinned; text: i18n("Show pinned apps") }
        QQC2.SpinBox {
            id: pinnedColumns
            Kirigami.FormData.label: i18n("Columns:")
            from: 2; to: 12
        }
        QQC2.SpinBox {
            id: pinnedRows
            Kirigami.FormData.label: i18n("Visible rows:")
            from: 1; to: 10
        }
        QQC2.SpinBox {
            id: pinnedIconSize
            Kirigami.FormData.label: i18n("Icon size:")
            from: 16; to: 128; stepSize: 4
        }
        QQC2.CheckBox { id: showLabels; text: i18n("Show app names under icons") }

        // ---- All apps ----
        Item { Kirigami.FormData.isSection: true; Kirigami.FormData.label: i18n("All apps") }
        QQC2.ComboBox {
            id: allAppsView
            Kirigami.FormData.label: i18n("Show apps:")
            model: [i18n("Alphabetically (A–Z)"), i18n("By category")]
        }
        QQC2.CheckBox {
            id: catsExpanded
            text: i18n("Expand all categories when opening")
            enabled: allAppsView.currentIndex === 1
        }
        QQC2.SpinBox {
            id: listIconSize
            Kirigami.FormData.label: i18n("List icon size:")
            from: 16; to: 64; stepSize: 2
        }

        // ---- Footer ----
        Item { Kirigami.FormData.isSection: true; Kirigami.FormData.label: i18n("Footer") }
        QQC2.CheckBox { id: showFooter; text: i18n("Show footer bar") }
        QQC2.CheckBox { id: showFiles; text: i18n("File manager button"); enabled: showFooter.checked }
        QQC2.CheckBox { id: showSettings; text: i18n("Settings button"); enabled: showFooter.checked }
        QQC2.Label { text: i18n("Power menu entries:"); enabled: showFooter.checked }
        QQC2.CheckBox { id: showLock; text: i18n("Lock"); enabled: showFooter.checked }
        QQC2.CheckBox { id: showSleep; text: i18n("Sleep"); enabled: showFooter.checked }
        QQC2.CheckBox { id: showLogout; text: i18n("Sign out"); enabled: showFooter.checked }
        QQC2.CheckBox { id: showRestart; text: i18n("Restart"); enabled: showFooter.checked }
        QQC2.CheckBox { id: showShutdown; text: i18n("Shut down"); enabled: showFooter.checked }
    }
}
