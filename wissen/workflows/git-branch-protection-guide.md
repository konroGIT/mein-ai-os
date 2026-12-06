# 🔒 Interaktive Anleitung: Git Branch Protection für `main` einrichten

> **Ziel:** Direkte Pushes auf `main` verhindern → nur noch über Feature-Branches + Pull Requests (Merge Requests).
> **Repo:** `mein-AI-OS` (GitHub: `konroGIT/mein-ai-os`)

---

## 📋 Checkliste: Was soll geschützt werden?

- [ ] **Kein direkter Push** auf `main`
- [ ] **Pull Request Pflicht** vor Merge
- [ ] **Mind. 1 Review** (Approval) erforderlich
- [ ] **CI-Statuschecks** müssen grün sein (Tests, Lint, Build)
- [ ] **Konversationen aufgelöst** vor Merge
- [ ] **Lineare History** (keine Merge-Commits → Squash/Rebase)
- [ ] **Kein Bypass für Admins** (auch du nicht!)
- [ ] **Branch sperren** gegen Löschen

---

## 🎯 Methode 1: GitHub Web-UI (einmalig, empfohlen)

### Schritt-für-Schritt

1. **Repo öffnen:** https://github.com/konroGIT/mein-ai-os
2. **Settings** (Zahnrad oben rechts) → **Branches** (links im Menü)
3. **Branch protection rules** → **Add rule**
4. **Branch name pattern:** `main`
5. **Haken setzen** (Copy-Paste in Notizen):

```
☑ Require a pull request before merging
    ☑ Require approvals → 1 (oder 2)
    ☑ Dismiss stale PR approvals when new commits are pushed
    ☑ Require review from Code Owners (falls CODEOWNERS existiert)

☑ Require status checks to pass before merging
    → Wähle deine CI-Checks aus (z. B. lint, test, build)

☑ Require conversation resolution before merging
☑ Require signed commits (optional)
☑ Require linear history
☑ Do not allow bypassing the above settings
☑ Restrict who can push to matching branches → "No one"
☑ Lock branch
```

6. **Create** / **Save changes**

---

## 🛠️ Methode 2: GitHub CLI (`gh`) – für Automatisierung/Scripting

> Voraussetzung: `gh` installiert & authentifiziert (`gh auth login`)

### Einmaliger Befehl (alle Regeln auf einmal)

```bash
gh api --method PUT /repos/konroGIT/mein-ai-os/branches/main/protection \
  --field required_pull_request_reviews='{"required_approving_review_count":1,"dismiss_stale_reviews":true,"require_code_owner_reviews":false}' \
  --field enforce_admins=true \
  --field required_status_checks='{"strict":true,"contexts":["lint","test","build"]}' \
  --field required_conversation_resolution=true \
  --field required_linear_history=true \
  --field allow_force_pushes=false \
  --field allow_deletions=false \
  --field block_creations=false \
  --field required_signatures=false \
  --field restrictions='{"users":[],"teams":[],"apps":[]}'
```

> **Hinweis:** Passe `contexts` an deine tatsächlichen CI-Job-Namen an (in GitHub Actions: `jobs.<job_id>.name`).

### Einzelne Regeln setzen/prüfen

```bash
# Aktuelle Protection anzeigen
gh api /repos/konroGIT/mein-ai-os/branches/main/protection

# Nur "Require PR" aktivieren
gh api --method PUT /repos/konroGIT/mein-ai-os/branches/main/protection \
  --field required_pull_request_reviews='{"required_approving_review_count":1,"dismiss_stale_reviews":true}'

# Admin-Bypass deaktivieren (wichtig!)
gh api --method PUT /repos/konroGIT/mein-ai-os/branches/main/protection \
  --field enforce_admins=true
```

---

## 🧪 Testen: Funktioniert der Schutz?

```bash
# Auf main wechseln (falls nicht schon dort)
git checkout main

# Versuch: direkt pushen (sollte FEHLSCHLAGEN)
git commit --allow-empty -m "test: direct push attempt"
git push origin main
```

**Erwarteter Fehler:**
```
remote: error: GH006: Protected branch update failed for refs/heads/main.
remote: error: At least 1 approving review is required by reviewers with write access.
```

→ **Erfolg!** Der Schutz ist aktiv.

---

## 🔧 Lokaler Pre-Push Hook (Client-seitig, optional)

> Warnt/blockt *lokal* vor versehentlichem Push auf `main`.  
> **Nicht durchsetzbar** (jeder kann Hooks umgehen), aber nützlich als Erinnerung.

### Installation (einmalig pro Klon)

```bash
cat > .git/hooks/pre-push << 'EOF'
#!/bin/bash
# Verhindert direkten Push auf geschützte Branches
protected_branches=("main" "master" "release")

current_branch=$(git symbolic-ref HEAD | sed -e 's,.*/\(.*\),\1,')

for branch in "${protected_branches[@]}"; do
    if [ "$current_branch" = "$branch" ]; then
        echo "❌ DIREKTER PUSH AUF '$branch' BLOCKIERT (lokaler Hook)"
        echo "   Erstelle einen Feature-Branch: git checkout -b feature/dein-thema"
        echo "   Arbeite dort, pushe dorthin, öffne PR auf GitHub."
        exit 1
    fi
done

# Erlaube Push auf Feature-Branches
exit 0
EOF
chmod +x .git/hooks/pre-push
```

### Testen

```bash
git checkout main
git commit --allow-empty -m "test local hook"
git push origin main
# → Sollte mit Exit-Code 1 abbrechen und Meldung zeigen
```

---

## 📋 Empfohlener Git-Workflow (nach Schutz)

```bash
# 1. Immer von aktuellem main starten
git checkout main
git pull origin main

# 2. Feature-Branch erstellen (sprechender Name)
git checkout -b feature/schmerzmittel-vergleich-hinzufuegen
# oder: fix/typo-readme, chore/update-deps, docs/ausbildung-leitfaden

# 3. Arbeiten, committen (atomare, sinnvolle Commits)
git add wissen/gesundheit/schmerzmittel/ass-ibuprofen-paracetamol-vergleich-spiegel.md
git commit -m "feat(gesundheit): Schmerzmittel-Vergleich (SPIEGEL) hinzufügen

- Bereinigter Markdown-Artikel zu ASS, Ibuprofen, Paracetamol
- Entscheidungshilfen, Risiken, Dosierung, Kinder, Schwangerschaft
- Kombiprodukte-Bewertung, Faustregeln, seriöse Quellen"

# 4. Pushen auf Feature-Branch (NICHT main!)
git push -u origin feature/schmerzmittel-vergleich-hinzufuegen

# 5. Auf GitHub: Pull Request öffnen
#    - Titel: "feat(gesundheit): Schmerzmittel-Vergleich hinzufügen"
#    - Beschreibung: Was, Warum, Testing
#    - Reviewer zuweisen (optional)
#    - Labels setzen: feature, gesundheit, documentation

# 6. CI läuft → Reviews kommen → Approve → Merge (Squash & Merge empfohlen)

# 7. Nach Merge: lokal main aktualisieren & Feature-Branch löschen
git checkout main
git pull origin main
git branch -d feature/schmerzmittel-vergleich-hinzufuegen
git push origin --delete feature/schmerzmittel-vergleich-hinzufuegen  # optional: Remote-Branch löschen
```

---

## 🔗 Nützliche Aliases (in `~/.gitconfig`)

```ini
[alias]
    # Feature-Branch starten
    feature = "!f() { git checkout main && git pull && git checkout -b feature/$1; }; f"
    # PR-Vorbereitung: pushen + PR-URL öffnen (macOS)
    pr = "!f() { git push -u origin HEAD && gh pr create --web; }; f"
    # Nach Merge aufräumen
    cleanup = "!git checkout main && git pull && git branch --merged | grep -v '^\\*\\|main$' | xargs -r git branch -d && git remote prune origin"
```

Nutzung:
```bash
git feature "mein-neues-thema"
# ... arbeiten ...
git pr
# ... nach Merge ...
git cleanup
```

---

## 🚨 Troubleshooting

| Problem | Lösung |
|---------|--------|
| `gh` nicht installiert | `brew install gh` (macOS) / `sudo apt install gh` (Ubuntu) |
| `gh auth login` schlägt fehl | Token in GitHub Settings → Developer settings → Personal access tokens (classic) → `repo`, `admin:repo_hook` |
| CI-Statuschecks nicht gefunden | In GitHub Actions: `jobs.<job_id>.name` exakt in `contexts` eintragen |
| "Required status check not found" | CI muss **mindestens einmal** gelaufen sein, bevor es in der Liste erscheint |
| Admin kann trotzdem pushen | `enforce_admins: true` prüfen (in UI: "Do not allow bypassing...") |
| Merge-Button grau | Alle Haken prüfen: PR offen? Reviews? CI grün? Konversationen gelöst? |

---

## 📚 Weiterführende Links

- [GitHub Docs: Branch Protection Rules](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/managing-rulesets-for-a-repository)
- [GitHub Docs: Required Status Checks](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/collaborating-on-repositories-with-code-quality-features/about-status-checks)
- [GitHub CLI `gh api` Reference](https://cli.github.com/manual/gh_api)
- [Conventional Commits](https://www.conventionalcommits.org/) – für saubere Commit-Messages
- [GitHub Flow](https://docs.github.com/en/get-started/quickstart/github-flow) – offizieller Workflow

---

## 📝 Metadaten

- **Erstellt:** 06.12.2026
- **Repo:** `konroGIT/mein-ai-os`
- **Branch:** `main`
- **Tags:** #git #github #branch-protection #workflow #ci-cd #devops
- **Verwandt:** `wissen/workflows/` (n8n, Scripts)

---

## ✅ Quick-Action: Jetzt sofort einrichten

> **Klicke nicht nur – tu es jetzt.** 🚀

1. **Web-UI:** https://github.com/konroGIT/mein-ai-os/settings/branches → **Add rule** → `main` → Haken setzen → **Create**
2. **Testen:** `git push origin main` (sollte fehlschlagen)
3. **Workflow leben:** Nächstes Mal `git feature "thema"` → `git pr` → Review → Merge

---

*Diese Anleitung liegt in `wissen/workflows/git-branch-protection-guide.md` (nach Commit).*