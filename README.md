# 🍺 Homebrew Tap dla Hyperself (`hyperself.dev`)

Oficjalny tap Homebrew dla stacji roboczych macOS w ekosystemie **[hyperself.dev](https://hyperself.dev)**.

Umożliwia instalację demonów telemetrycznych i narzędzi peryferyjnych zarządzanych natywnie przez `brew services` (launchd).

---

## 🚀 Szybki start

```bash
# 1. Dodaj tap do Homebrew
brew tap gustawdaniel/hyperself

# 2. Zainstaluj keylogger
brew install keylogger

# 3. Uruchom jako serwis w tle (launchd)
brew services start keylogger
```

---

## 📦 Dostępne Formuły

| Formuła | Opis | Zarządzanie serwisem |
| :--- | :--- | :--- |
| `keylogger` | Demon rejestrujący telemetrię klawiatury (macOS CGEventTap + SQLite WAL) z automatycznym maskowaniem pól haseł (`IsSecureEventInputEnabled`). | `brew services start/stop/restart keylogger` |

---

## 🔒 Uprawnienia w macOS (TCC & Code Signing)

W systemie macOS demon klawiatury wymaga jednorazowego zatwierdzenia uprawnień:
1. Otwórz: **Ustawienia systemowe ➜ Prywatność i ochrona ➜ Monitorowanie wprowadzania (Input Monitoring)**.
2. Dodaj / włącz:
   `/opt/homebrew/opt/keylogger/bin/rust-keylogger` *(Apple Silicon)*  
   lub `/usr/local/opt/keylogger/bin/rust-keylogger` *(Intel)*.

### Bezproblemowe aktualizacje (`brew upgrade`)
Aby kolejne aktualizacje przez `brew upgrade` nie resetowały uprawnień TCC, utwórz w Keychain certyfikat podpisujący o nazwie `Hyperself Code Signing`. Formuła automatycznie podpisze nowo pobraną binarkę tą tożsamością podczas `post_install`.

---

## 🛠️ Diagnostyka

```bash
# Sprawdzenie statusu serwisu
brew services info keylogger

# Podgląd logów na żywo
tail -f ~/.local/share/rust-keylogger/keylogger.log
tail -f ~/.local/share/rust-keylogger/keylogger.err
```
