class BrowserSync < Formula
  desc "Hyperself Browser History Collector (Chrome, Brave, Zen, Safari) for ClickHouse"
  homepage "https://hyperself.dev"
  version "2026.12.1"
  license "MIT"

  url "https://github.com/gustawdaniel/network-tracker/releases/download/v2026.12.1/browser_sync.py"
  sha256 "9b9baa219f2db4cd81d9760a14a3a5708a7f12764e53e0d565a2541895fbea14"

  def install
    bin.install "browser_sync.py" => "browser-sync"
  end

  service do
    run ["/usr/bin/python3", "-u", opt_bin/"browser-sync", "--daemon", "--interval", "180"]
    keep_alive true
    working_dir "#{Dir.home}/.local/share/network-tracker"
    log_path "#{Dir.home}/.local/share/network-tracker/sync.log"
    error_log_path "#{Dir.home}/.local/share/network-tracker/sync.err"
    environment_variables(
      PYTHONUNBUFFERED: "1"
    )
  end

  def post_install
    (Pathname.new(Dir.home)/".local/share/network-tracker").mkpath
    (Pathname.new(Dir.home)/".config/hyperself").mkpath
  end

  def caveats
    <<~EOS
      Upewnij się, że plik konfiguracyjny istnieje i zawiera dane ClickHouse:
        ~/.config/hyperself/browser-sync.env

      Uruchomienie synchronizacji historii przeglądarek w tle:
        brew services start browser-sync

      Podgląd logów:
        tail -f ~/.local/share/network-tracker/sync.err
    EOS
  end

  test do
    assert_predicate bin/"browser-sync", :exist?
    assert_predicate bin/"browser-sync", :executable?
  end
end
