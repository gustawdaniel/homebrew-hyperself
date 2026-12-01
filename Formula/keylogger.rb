class Keylogger < Formula
  desc "Hyperself Keystroke Telemetry Daemon for macOS"
  homepage "https://hyperself.dev"
  version "2026.12.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gustawdaniel/key-logger/releases/download/v2026.12.1/keylogger-darwin-arm64"
      sha256 "38d63487aa852a7aad5f76f5429fbdc7664f72f2a876d0035aa0318187b42c40"
    end
    on_intel do
      url "https://github.com/gustawdaniel/key-logger/releases/download/v2026.12.1/keylogger-darwin-amd64"
      sha256 "f2fd92e0bc5f9a3c174988314362ece2eb4a6ad6310779f26bca3a232320e256"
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
    (Pathname.new(Dir.home)/".local/share/rust-keylogger").mkpath
    (Pathname.new(Dir.home)/".config/rust-keylogger").mkpath

    has_cert = system("security", "find-certificate", "-c", "Hyperself Code Signing",
                      out: File::NULL, err: File::NULL)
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
