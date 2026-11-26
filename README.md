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

Then link and push (replace `YOUR_USER` and `REPO_NAME`):

```bash
git branch -M main
git remote add origin https://github.com/YOUR_USER/REPO_NAME.git
git push -u origin main
```

If you use SSH:

```bash
git remote add origin git@github.com:YOUR_USER/REPO_NAME.git
git push -u origin main
```

With GitHub CLI:

```bash
gh repo create REPO_NAME --public --source=. --remote=origin --push
```

## Ideas to extend

- Persist “remember me” with `QSettings`
- Add a registration / forgot-password screen on the same `StackView`
- Replace demo check with a real REST call (`QNetworkAccessManager`)

## Author

Darshana — Qt/QML/C++ portfolio sample.