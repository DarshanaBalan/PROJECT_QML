# Git workflow — Auth flow (PROJECT_QML on GitHub)

Repo URL: https://github.com/DarshanaBalan/PROJECT_QML  
Local project folder: `qt-auth-flow/` (this is the folder you push from).

## One-time push (first time)

```bash
cd /home/darshana/darshana-ats-resume/qt-auth-flow
git remote -v
# Must show: origin  https://github.com/DarshanaBalan/PROJECT_QML.git

git status
git push -u origin main
```

Login when asked:

- **Username:** `DarshanaBalan`
- **Password:** GitHub **Personal Access Token** (not `demo1234`, not your GitHub password)  
  Create: https://github.com/settings/tokens → classic → scope `repo`

If GitHub shows **“rejected (fetch first)”** because a README was added on the website:

```bash
git pull origin main --rebase
git push -u origin main
```

---

## Every time you change code

```bash
cd /home/darshana/darshana-ats-resume/qt-auth-flow

# 1. See what changed
git status
git diff

# 2. Stage files (whole project)
git add .

# Or stage one file only:
# git add src/authcontroller.cpp

# 3. Commit with a short message
git commit -m "Fix login validation message"

# 4. Upload to GitHub
git push
```

---

## Useful commands

| Goal | Command |
|------|---------|
| Last commits | `git log --oneline -5` |
| Undo uncommitted edits in one file | `git checkout -- path/to/file` |
| See remote | `git remote -v` |
| Download others’ changes before push | `git pull --rebase` |

---

## Do not commit

- `build/` (already in `.gitignore`)
- `CMakeLists.txt.user`, `.qtc_*` (Qt Creator local files)

Always run `git status` before `git commit` to confirm.