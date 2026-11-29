class Keylogger < Formula
  desc "Hyperself Keystroke Telemetry Daemon for macOS"
  homepage "https://hyperself.dev"
  version "2026.11.15"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gustawdaniel/key-logger/releases/download/v2026.11.15/keylogger-darwin-arm64"
      sha256 "574ba2f39733e1eef75bc5dedc385d2c7969e318d250208a20924ee465119f97"
    end
    on_intel do
      url "https://github.com/gustawdaniel/key-logger/releases/download/v2026.11.15/keylogger-darwin-amd64"
      sha256 "79630d193472bfc84d27c80f1859b3a01c6a6c33ec13c73c32260714247c53b5"
    end
  end

  def install
    binary_name = Hardware::CPU.intel? ? "keylogger-darwin-amd64" : "keylogger-darwin-arm64"
    bin.install binary_name => "rust-keylogger"
  end

  service do
    run [opt_bin/"rust-keylogger"]
    keep_alive true
    working_dir "#{Dir.home}/.local/share/rust-keylogger"
    log_path "#{Dir.home}/.local/share/rust-keylogger/keylogger.log"
    error_log_path "#{Dir.home}/.local/share/rust-keylogger/keylogger.err"
    environment_variables(
      KEYLOGGER_DB_PATH: "#{Dir.home}/.local/share/rust-keylogger/keylog.db",
      KEYLOGGER_BLACKLIST_PATH: "#{Dir.home}/.config/rust-keylogger/blacklist.txt"
    )
  end

  def post_install
    (Dir.home/".local/share/rust-keylogger").mkpath
    (Dir.home/".config/rust-keylogger").mkpath

    has_cert = system("security find-certificate -c 'Hyperself Code Signing' >/dev/null 2>&1")
    identity = has_cert ? "Hyperself Code Signing" : "-"
    system "codesign", "-s", identity, "--identifier", "dev.hyperself.keylogger", "-f", opt_bin/"rust-keylogger"
  end

  def caveats
    <<~EOS
      ⚠️  UPRAWNIENIA macOS (Wymagane jednorazowo):
      Aby keylogger mógł rejestrować klawisze w tle, musisz nadać mu uprawnienia w:
        Ustawienia systemowe ➜ Prywatność i ochrona ➜ Monitorowanie wprowadzania (Input Monitoring)
      Wskaż ścieżkę:
        #{opt_bin}/rust-keylogger

      Uruchomienie serwisu:
        brew services start keylogger

      Podgląd logów:
        tail -f ~/.local/share/rust-keylogger/keylogger.log
        tail -f ~/.local/share/rust-keylogger/keylogger.err
    EOS
  end

  test do
    assert_predicate bin/"rust-keylogger", :exist?
    assert_predicate bin/"rust-keylogger", :executable?
  end
end
