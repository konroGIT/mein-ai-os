# 🔒 Interaktive Anleitung: Git Branch Ruleset für `main` einrichten

> **Ziel:** Direkte Pushes auf `main` verhindern → nur noch über Feature-Branches + Pull Requests (Merge Requests).  
> **Repo:** `mein-AI-OS` (GitHub: `konroGIT/mein-ai-os`)

---

## 📋 Checkliste: Was soll geschützt werden?

- [ ] **Kein direkter Push** auf `main` (nur über Pull Requests)
- [ ] **Pull Request Pflicht** vor Merge
- [ ] **Review-Regel passend zum Team:** `0` Approvals für Solo-Repos (sonst sperrst du dich selbst aus!) oder `1` für Teams
- [ ] **Konversationen aufgelöst** vor Merge
- [ ] **Lineare History** (keine Merge-Commits → Squash/Rebase)
- [ ] **Force Pushes & Löschen blockieren** (statt `Lock branch`, da `Lock branch` auch PRs blockiert!)
- [ ] **Kein Bypass für Admins** (Bypass-Liste leer lassen)
- [ ] *(Optional)* **CI-Statuschecks**, sobald GitHub Actions eingerichtet sind

---

## 🎯 Methode 1: GitHub Web-UI über Rulesets (empfohlen)

> **Wichtig:** Du musst auf GitHub eingeloggt sein, sonst ist der Reiter **Settings** unsichtbar. GitHub nutzt heute **Rulesets** statt der veralteten *Branch protection rules*.

### Schritt-für-Schritt

1. **Repo öffnen & einloggen:** https://github.com
2. **Settings** (oben rechts in der Repo-Leiste) → links im Menü **Rules** → **Rulesets**
3. **New ruleset** → **New branch ruleset**
4. **Basis-Einstellungen ausfüllen:**
   * **Ruleset Name:** `Protect main`
   * **Enforcement status:** `Active`
   * **Bypass list:** leer lassen *(damit auch Admins nicht versehentlich direkt pushen)*
5. **Ziel-Branch festlegen:**
   * Unter **Target branches** → **Add target** → **Include default branch** *(wählt automatisch `main`)*
6. **Branch rules aktivieren** (Copy-Paste-Checkliste):

```text
☑ Restrict deletions
☑ Require a pull request before merging
    → Required approvals: 0 (für Solo-Repo) | 1 (wenn zweiter Account/Reviewer existiert)
    ☑ Dismiss stale pull request approvals when new commits are pushed (optional)
    ☑ Require conversation resolution before merging
    → Allowed merge methods: ☑ Squash (optional: ☑ Rebase) – für lineare History
☑ Block force pushes

☐ NICHT anhaken: "Lock branch" (macht den Branch komplett Read-Only, blockiert auch PRs!)
☐ NICHT anhaken: "Require status checks to pass" (solange noch keine CI/Actions im Repo existieren)
```

7. Ganz unten auf **Create** klicken.

---

## 🛠️ Methode 2: GitHub CLI (`gh`) – Ruleset per API anlegen

> Voraussetzung: `gh` installiert & authentifiziert (`gh auth login`)

### Einmaliger Befehl (aktuelles Ruleset-API-Format)

```bash
gh api --method POST /repos/konroGIT/mein-ai-os/rulesets \
  --input - << 'EOF'
{
  "name": "Protect main",
  "target": "branch",
  "enforcement": "active",
  "conditions": {
    "ref_name": {
      "include": ["~DEFAULT_BRANCH"],
      "exclude": []
    }
  },
  "rules": [
    { "type": "deletion" },
    { "type": "non_fast_forward" },
    { "type": "required_linear_history" },
    {
      "type": "pull_request",
      "parameters": {
        "required_approving_review_count": 0,
        "dismiss_stale_reviews_on_push": true,
        "require_code_owner_review": false,
        "require_last_push_approval": false,
        "required_review_thread_resolution": true,
        "allowed_merge_methods": ["squash", "rebase"]
      }
    }
  ],
  "bypass_actors": []
}
EOF
```

> **Hinweis:** Wenn du später mit einem zweiten Account/Reviewer arbeitest, ändere `"required_approving_review_count"` von `0` auf `1`.

### Rulesets per CLI prüfen oder verwalten

```bash
# Alle Rulesets im Repo anzeigen
gh api /repos/konroGIT/mein-ai-os/rulesets

# Details eines bestimmten Rulesets abrufen (<RULESET_ID> aus obiger Ausgabe)
gh api /repos/konroGIT/mein-ai-os/rulesets/<RULESET_ID>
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
```text
remote: error: GH013: Repository rule violations found for refs/heads/main.
remote: - Changes must be made through a pull request.
```

*(Danach den lokalen leeren Test-Commit wieder entfernen: `git reset --hard origin/main`)*

---

## 🔧 Lokaler Pre-Push Hook (Client-seitig, optional)

> Warnt/blockt *lokal* vor versehentlichem Push auf `main`.  
> **Nicht durchsetzbar** (jeder kann Hooks umgehen), aber nützlich als sofortige Erinnerung im Terminal.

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
# Danach aufräumen:
git reset --hard origin/main
```

---

## 📋 Empfohlener Git-Workflow (nach Schutz)

```bash
# 1. Immer von aktuellem main starten
git checkout main
git pull origin main

# 2. Feature-Branch erstellen (sprechender Name)
git checkout -b feature/mein-neues-thema
# oder: fix/typo-readme, chore/update-deps, docs/git-ruleset-guide

# 3. Arbeiten, committen (atomare, sinnvolle Commits)
git add wissen/workflows/git-branch-protection-guide.md
git commit -m "docs(workflows): Git-Ruleset-Anleitung für main aktualisieren"

# 4. Pushen auf Feature-Branch (NICHT main!)
git push -u origin feature/mein-neues-thema

# 5. Auf GitHub: Pull Request öffnen
#    - Titel: "docs(workflows): Git-Ruleset-Anleitung für main aktualisieren"
#    - Beschreibung: Was, Warum, Testing
#    - Labels setzen: documentation, workflow

# 6. Prüfen → Konversationen auflösen → Merge (Squash & Merge)

# 7. Nach Merge: lokal main aktualisieren & Feature-Branch löschen
git checkout main
git pull origin main
git branch -d feature/mein-neues-thema
git push origin --delete feature/mein-neues-thema  # optional: Remote-Branch löschen
```

---

## 🔗 Nützliche Aliases (in `~/.gitconfig`)

```ini
[alias]
    # Feature-Branch starten
    feature = "!f() { git checkout main && git pull && git checkout -b feature/$1; }; f"
    # PR-Vorbereitung: pushen + PR-URL öffnen
    pr = "!f() { git push -u origin HEAD && gh pr create --web; }; f"
    # Nach Merge aufräumen (macOS- & Linux-kompatibel)
    cleanup = "!git checkout main && git pull && git branch --merged | grep -vE '^\\*|main|master' | xargs -n 1 git branch -d && git remote prune origin"
```

Nutzung:
```bash
git feature "mein-neues-thema"
# ... arbeiten & committen ...
git pr
# ... nach Merge ...
git cleanup
```

---

## 🚨 Troubleshooting

| Problem | Lösung |
|---------|--------|
| **Settings**-Tab fehlt auf GitHub | Oben rechts über **Sign in** in deinen Account (`konroGIT`) einloggen |
| `gh` nicht installiert | `brew install gh` (macOS) / `sudo apt install gh` (Ubuntu) |
| `gh auth login` schlägt fehl | Token unter GitHub → Settings → Developer settings → Personal access tokens (Fine-grained: *Administration: Read & Write* für dieses Repo) |
| Du kannst deinen eigenen PR nicht approven | GitHub verbietet Self-Approvals: **Required approvals** im Ruleset auf `0` setzen (reicht für PR-Pflicht völlig aus) |
| Merge-Button bleibt trotz PR grau | Prüfen, ob **Lock branch** versehentlich aktiv ist (deaktivieren) oder ungelöste Review-Kommentare offen sind |
| Admin kann trotzdem direkt pushen | Im Ruleset sicherstellen, dass die **Bypass list** komplett leer ist |

---

## 📚 Weiterführende Links

- [GitHub Docs: Managing Rulesets for a Repository](https://github.com)
- [GitHub Docs: About Status Checks](https://github.com)
- [GitHub CLI `gh api` Reference](https://github.com)
- [Conventional Commits](https://conventionalcommits.org) – für saubere Commit-Messages
- [GitHub Flow](https://github.com) – offizieller Workflow

---

## 📝 Metadaten

- **Erstellt:** 06.12.2026
- **Aktualisiert:** 06.12.2026 (umgestellt auf GitHub Rulesets & Solo-Repo-Kompatibilität)
- **Repo:** `konroGIT/mein-ai-os`
- **Branch:** `main`
- **Tags:** #git #github #rulesets #branch-protection #workflow #ci-cd #devops
- **Verwandt:** `wissen/workflows/` (n8n, Scripts)

---

## ✅ Quick-Action: Jetzt sofort einrichten

> **Klicke nicht nur – tu es jetzt.** 🚀

1. **Web-UI:** https://github.com → Name `Protect main` → **Enforcement: Active** → **Target: Include default branch** → Haken setzen → **Create**
2. **Testen:** `git commit --allow-empty -m "test" && git push origin main` (muss `GH013` liefern) → danach `git reset --hard origin/main`
3. **Workflow leben:** Nächstes Mal `git feature "thema"` → `git pr` → Merge

---

*Diese Anleitung liegt in `wissen/workflows/git-branch-protection-guide.md` (nach Commit).*
