import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Material
import QtQuick.Layouts

Page {
    padding: 24
    background: Rectangle { color: Theme.bg }

    header: ToolBar {
        Material.background: Theme.brand
        Material.foreground: "white"
        Label {
            anchors.centerIn: parent
            text: "Home"
            font.pixelSize: 18
            font.bold: true
            color: "white"
        }
    }

    ColumnLayout {
        anchors.fill: parent
        spacing: 16

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 120
            radius: Theme.radius
            color: Theme.card
            border.color: Theme.line

            gradient: Gradient {
                GradientStop { position: 0; color: "#EEF2FF" }
                GradientStop { position: 1; color: Theme.card }
            }

            RowLayout {
                anchors.fill: parent
                anchors.margins: 16
                spacing: 14

                Rectangle {
                    width: 56
                    height: 56
                    radius: 28
                    color: Theme.brand
                    Label {
                        anchors.centerIn: parent
                        text: auth.userName.length > 0 ? auth.userName.charAt(0).toUpperCase() : "?"
                        font.pixelSize: 22
                        font.bold: true
                        color: "white"
                    }
                }

                ColumnLayout {
                    spacing: 4
                    Label {
                        text: auth.userName
                        font.pixelSize: 20
                        font.bold: true
                        color: Theme.ink
                    }
                    Label {
                        text: auth.userEmail
                        color: Theme.muted
                        font.pixelSize: 13
                    }
                }
            }
        }

        Rectangle {
            Layout.fillWidth: true
            radius: Theme.radius
            color: Theme.card
            border.color: Theme.line
            implicitHeight: detailsCol.implicitHeight + 24

            ColumnLayout {
                id: detailsCol
                anchors.fill: parent
                anchors.margins: 16
                spacing: 10

                Label {
                    text: "Session"
                    font.bold: true
                    color: Theme.ink
                }
                Label {
                    Layout.fillWidth: true
                    wrapMode: Text.WordWrap
                    text: "Status: signed in"
                    color: Theme.ok
                    font.pixelSize: 14
                }
                Label {
                    Layout.fillWidth: true
                    wrapMode: Text.WordWrap
                    text: "Token: " + auth.sessionToken
                    font.family: "monospace"
                    color: Theme.muted
                    font.pixelSize: 12
                }
                Label {
                    Layout.fillWidth: true
                    wrapMode: Text.WordWrap
                    text: "Login is validated in C++ (Q_INVOKABLE login). Navigation uses StackView replace on loginSucceeded signal."
                    color: Theme.muted
                    font.pixelSize: 12
                }
            }
        }

        Button {
            Layout.fillWidth: true
            text: "Sign out"
            flat: true
            Material.foreground: Theme.danger
            onClicked: auth.logout()
        }

        Item { Layout.fillHeight: true }
    }
}