import QtQuick 2.0
import Sailfish.Silica 1.0

Page {
    allowedOrientations: Orientation.All

    SilicaFlickable {
        anchors.fill: parent
        contentHeight: column.height + Theme.paddingLarge

        Column {
            id: column
            width: parent.width
            spacing: Theme.paddingLarge

            PageHeader {
                title: qsTr("Compatibility note")
            }

            Label {
                width: parent.width - 2 * Theme.horizontalPageMargin
                x: Theme.horizontalPageMargin
                horizontalAlignment: Text.AlignHCenter
                text: qsTr("Compatibility note")
                color: Theme.highlightColor
                font.pixelSize: Theme.fontSizeLarge
            }

            Label {
                width: parent.width - 2 * Theme.horizontalPageMargin
                x: Theme.horizontalPageMargin
                wrapMode: Text.WordWrap
                text: qsTr("Bluetooth devices come in many different configurations, and it is not possible for us to test every available model.")
                color: Theme.primaryColor
            }

            Label {
                width: parent.width - 2 * Theme.horizontalPageMargin
                x: Theme.horizontalPageMargin
                wrapMode: Text.WordWrap
                text: qsTr("Battery information, including separate values for the left and right earbuds and charging case, depends on the individual device and on what the system Bluetooth stack exposes through BlueZ.")
                color: Theme.primaryColor
            }

            Label {
                width: parent.width - 2 * Theme.horizontalPageMargin
                x: Theme.horizontalPageMargin
                wrapMode: Text.WordWrap
                text: qsTr("Felis BT Battery Audio displays only values actually reported by the Bluetooth device and system stack. It never estimates battery levels.")
                color: Theme.secondaryColor
                font.pixelSize: Theme.fontSizeSmall
            }

            Label {
                width: parent.width - 2 * Theme.horizontalPageMargin
                x: Theme.horizontalPageMargin
                wrapMode: Text.WordWrap
                text: qsTr("We welcome feedback on GitHub about any Bluetooth device, whether it works correctly or not. Please include the device model, Sailfish OS version and which battery values are displayed.")
                color: Theme.highlightColor
                font.pixelSize: Theme.fontSizeSmall
            }

            Button {
                anchors.horizontalCenter: parent.horizontalCenter
                text: qsTr("Open GitHub issues")
                onClicked: Qt.openUrlExternally("https://github.com/MiPal666/FelisBTBattery/issues")
            }

            SectionHeader {
                text: qsTr("Tested environment")
            }

            Label {
                width: parent.width - 2 * Theme.horizontalPageMargin
                x: Theme.horizontalPageMargin
                wrapMode: Text.WordWrap
                text: qsTr("Primary test scope: Bluetooth audio devices on Jolla Phone 2026 / Sailfish OS with BlueZ 5.87.")
                color: Theme.secondaryColor
                font.pixelSize: Theme.fontSizeSmall
            }

            SectionHeader {
                text: qsTr("Multiple batteries")
            }

            Label {
                width: parent.width - 2 * Theme.horizontalPageMargin
                x: Theme.horizontalPageMargin
                wrapMode: Text.WordWrap
                text: qsTr("The GUI can display multiple BlueZ Battery1 components (for example left, right and case), but this has not been verified on physical hardware. On the tested BlueZ 5.87 stack, TWS audio devices normally expose only a single HFP or aggregate battery value.")
                color: Theme.secondaryColor
                font.pixelSize: Theme.fontSizeSmall
            }

            SectionHeader {
                text: qsTr("Non-audio devices")
            }

            Label {
                width: parent.width - 2 * Theme.horizontalPageMargin
                x: Theme.horizontalPageMargin
                wrapMode: Text.WordWrap
                text: qsTr("Suitable non-audio hardware reporting a battery through BlueZ was not available for testing. Devices exposing the standard org.bluez.Battery1 interface are intended to be displayed, but this is currently unverified on real hardware.")
                color: Theme.secondaryColor
                font.pixelSize: Theme.fontSizeSmall
            }
        }

        VerticalScrollDecorator {}
    }
}
