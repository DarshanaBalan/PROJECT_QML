import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Material

ApplicationWindow {
    id: window
    width: 420
    height: 780
    visible: true
    title: auth.authenticated ? "Home" : "Sign in"
    color: Theme.bg

    Material.theme: Material.Light
    Material.primary: Theme.brand
    Material.accent: Theme.brand
    Material.foreground: Theme.ink

    StackView {
        id: stack
        anchors.fill: parent
        initialItem: LoginPage {}
        replaceEnter: Transition {
            PropertyAnimation {
                property: "opacity"
                from: 0
                to: 1
                duration: 220
            }
        }
        replaceExit: Transition {
            PropertyAnimation {
                property: "opacity"
                from: 1
                to: 0
                duration: 180
            }
        }
    }

    Connections {
        target: auth
        function onLoginSucceeded() {
            stack.replace(Qt.resolvedUrl("HomePage.qml"))
            window.title = "Home"
        }
        function onAuthenticatedChanged() {
            if (!auth.authenticated && stack.depth > 0) {
                stack.replace(Qt.resolvedUrl("LoginPage.qml"))
                window.title = "Sign in"
            }
        }
    }
}