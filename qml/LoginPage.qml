import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Material
import QtQuick.Layouts

Page {
    id: loginPage
    padding: 24
    background: Rectangle { color: Theme.bg }

    property int shakePhase: 0

    Connections {
        target: auth
        function onLoginFailed() {
            if (auth.errorMessage.length > 0)
                shakeAnim.start()
        }
    }

    SequentialAnimation {
        id: shakeAnim
        NumberAnimation { target: loginPage; property: "shakePhase"; to: 8; duration: 36 }
        NumberAnimation { target: loginPage; property: "shakePhase"; to: -8; duration: 36 }
        NumberAnimation { target: loginPage; property: "shakePhase"; to: 6; duration: 32 }
        NumberAnimation { target: loginPage; property: "shakePhase"; to: -6; duration: 32 }
        NumberAnimation { target: loginPage; property: "shakePhase"; to: 0; duration: 28 }
    }

    ColumnLayout {
        anchors.fill: parent
        spacing: 16

        Label {
            Layout.topMargin: 24
            text: "Welcome back"
            font.pixelSize: 28
            font.bold: true
            color: Theme.ink
        }
        Label {
            text: "Qt QML + C++ auth flow demo"
            color: Theme.muted
            font.pixelSize: 14
        }

        Rectangle {
            id: formCard
            Layout.fillWidth: true
            Layout.topMargin: 12
            radius: Theme.radius
            color: Theme.card
            border.color: auth.errorMessage ? Theme.danger : Theme.line
            border.width: auth.errorMessage ? 2 : 1
            implicitHeight: formCol.implicitHeight + 32
            x: loginPage.shakePhase

            Behavior on border.color {
                ColorAnimation { duration: 200 }
            }

            ColumnLayout {
                id: formCol
                anchors.fill: parent
                anchors.margins: 16
                spacing: 12

                TextField {
                    id: emailField
                    Layout.fillWidth: true
                    placeholderText: "Email"
                    text: "demo@example.com"
                    inputMethodHints: Qt.ImhEmailCharactersOnly
                    onTextChanged: auth.clearError()
                }

                TextField {
                    id: passwordField
                    Layout.fillWidth: true
                    placeholderText: "Password"
                    text: "demo1234"
                    echoMode: TextInput.Password
                    onTextChanged: auth.clearError()
                    Keys.onReturnPressed: tryLogin()
                }

                Label {
                    Layout.fillWidth: true
                    visible: auth.errorMessage.length > 0
                    text: auth.errorMessage
                    wrapMode: Text.WordWrap
                    color: Theme.danger
                    font.pixelSize: 13
                }

                Button {
                    Layout.fillWidth: true
                    Layout.topMargin: 4
                    text: auth.busy ? "Signing in…" : "Sign in"
                    enabled: !auth.busy
                    Material.background: Theme.brand
                    Material.foreground: "white"
                    onClicked: tryLogin()

                    BusyIndicator {
                        anchors.right: parent.right
                        anchors.rightMargin: 16
                        anchors.verticalCenter: parent.verticalCenter
                        running: auth.busy
                        visible: auth.busy
                        implicitWidth: 22
                        implicitHeight: 22
                    }
                }
            }
        }

        Rectangle {
            Layout.fillWidth: true
            radius: Theme.radius
            color: "#EEF2FF"
            implicitHeight: hintCol.implicitHeight + 20

            ColumnLayout {
                id: hintCol
                anchors.fill: parent
                anchors.margins: 12
                spacing: 4
                Label {
                    text: "Demo credentials"
                    font.bold: true
                    color: Theme.brandDark
                }
                Label {
                    text: "demo@example.com  •  demo1234"
                    color: Theme.ink
                    font.pixelSize: 13
                }
            }
        }

        Item { Layout.fillHeight: true }
    }

    function tryLogin() {
        auth.login(emailField.text, passwordField.text)
    }
}
