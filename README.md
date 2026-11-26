# Qt Auth Flow

A small **login → home** sample built with **Qt 6.8**, **QML**, and **C++** — intended for GitHub / portfolio review.

## Build and run

```bash
cmake -S . -B build -DCMAKE_PREFIX_PATH="$HOME/Qt/6.8.0/gcc_64"
cmake --build build
./build/qtauthflow
```

**Demo login:** `demo@example.com` / `demo1234`

## App flow

1. **Login** — email/password fields, client-side validation, simulated network delay (~900 ms).
2. **Home** — profile summary and session token after successful sign-in.
3. **Sign out** — returns to the login screen via `StackView` + `authenticatedChanged`.

## Qt concepts demonstrated

| Topic | Location |
| --- | --- |
| `Q_PROPERTY` (`busy`, `authenticated`, `errorMessage`, user fields) | `src/authcontroller.h` |
| Signals (`loginSucceeded`, `loginFailed`, `authenticatedChanged`) | `src/authcontroller.h`, `qml/Main.qml` `Connections` |
| `QObject::connect` | `src/authcontroller.cpp` (`QTimer` → login completion) |
| `Q_INVOKABLE` | `login`, `logout`, `clearError`, `isValidEmail` |
| Context property | `src/main.cpp` — `auth` |
| UI feedback | Shake animation + border color on error (`qml/LoginPage.qml`) |
| Navigation | `StackView.replace` (`qml/Main.qml`) |

## Upload to GitHub

From the project folder (`qt-auth-flow`):

```bash
cd /path/to/qt-auth-flow
git init
git add .
git commit -m "Add Qt QML login to home auth flow demo"
```

Create a new repository on [GitHub](https://github.com/new) (empty, no README).

This project is pushed to **one** GitHub repo (not `qt-auth-flow` as a separate repo name):

```bash
cd /home/darshana/darshana-ats-resume/qt-auth-flow
git branch -M main
git remote set-url origin https://github.com/DarshanaBalan/PROJECT_QML.git
# If you have no remote yet: git remote add origin https://github.com/DarshanaBalan/PROJECT_QML.git
git remote -v
git push -u origin main
```

Use a GitHub **Personal Access Token** as the password when prompted (not `YOUR_USERNAME` in the URL, and not the app’s `demo1234` password).

## Ideas to extend

- Persist “remember me” with `QSettings`
- Add a registration / forgot-password screen on the same `StackView`
- Replace demo check with a real REST call (`QNetworkAccessManager`)

## Author

Darshana — Qt/QML/C++ portfolio sample.