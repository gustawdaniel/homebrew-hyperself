# 🍺 Homebrew Tap dla Hyperself (`hyperself.dev`)

Oficjalny tap Homebrew dla stacji roboczych macOS w ekosystemie **[hyperself.dev](https://hyperself.dev)**.

Umożliwia instalację demonów telemetrycznych, narzędzi CLI oraz aplikacji desktopowych zarządzanych natywnie przez `brew services` i `brew cask`.

---

## 🚀 Szybki start

```bash
# 1. Dodaj i zaufaj oficjalnemu tapowi
brew tap gustawdaniel/hyperself
brew trust gustawdaniel/hyperself

# 2. Zainstaluj wybrane narzędzia
brew install keylogger window-tracker hyperself
brew install --cask hyperself-companion

# 3. Uruchom usługi w tle (launchd)
brew services start keylogger
brew services start window-tracker
```

---

## 📦 Dostępne Pakiety

### ⚙️ Usługi w tle (`Formula` + `brew services`)

| Formuła | Opis | Uprawnienia macOS | Zarządzanie serwisem |
| :--- | :--- | :--- | :--- |
| `keylogger` | Demon rejestrujący telemetrię klawiatury (CGEventTap + SQLite WAL) z automatycznym maskowaniem pól haseł (`IsSecureEventInputEnabled`). | **Input Monitoring** | `brew services start/stop/restart keylogger` |
| `window-tracker` | Śledzenie aktywnego okna, aplikacji i czasu skupienia (Focus Time) z pomocnikiem `mac_window_helper`. | **Dostępność (Accessibility)** | `brew services start/stop/restart window-tracker` |
| `browser-sync` | Cykliczna synchronizacja historii przeglądarek (Chrome, Zen, Safari) do ClickHouse. | Brak | `brew services start/stop/restart browser-sync` |

### 🛠️ Narzędzia CLI

| Formuła | Opis | Komendy |
| :--- | :--- | :--- |
| `hyperself` | Oficjalny klient CLI ekosystemu `hyperself.dev` / Brain OS (zarządzanie sekretami, diagnostyka `doctor`). Dostarcza też alias `brain`. | `hyperself`, `brain` |

### 🖥️ Aplikacje Desktopowe GUI (`Homebrew Cask`)

| Cask | Opis | Instalacja |
| :--- | :--- | :--- |
| `hyperself-companion` | Aplikacja z menu bar z dyktafonem AI i mobilnym feedem notatek. | `brew install --cask hyperself-companion` |

---

## 🔒 Uprawnienia w macOS (TCC & Code Signing)

Wszystkie demony `hyperself.dev` używają spójnego identyfikatora `dev.hyperself.*` oraz certyfikatu podpisu `Hyperself Code Signing`.

Dzięki temu macOS wiąże uprawnienia z certyfikatem tożsamości, a **nie** z jednorazowym hashem pliku — kolejne aktualizacje (`brew upgrade`) nie powodują utraty uprawnień w systemie.

---

## 🛠️ Diagnostyka

```bash
# Podgląd działających usług
brew services list

# Podgląd logów
tail -f ~/.local/share/rust-keylogger/keylogger.log
tail -f ~/.local/share/window-tracker/tracker.log
tail -f ~/.local/share/network-tracker/sync.log
```
