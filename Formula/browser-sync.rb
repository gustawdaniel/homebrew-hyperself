class BrowserSync < Formula
  desc "Hyperself Browser History Collector (Chrome, Zen, Safari) for ClickHouse"
  homepage "https://hyperself.dev"
  version "2026.11.15"
  license "MIT"

  url "https://github.com/gustawdaniel/network-tracker/archive/refs/tags/v2026.11.15.tar.gz"
  sha256 "619b7cc43357859ebb7dde9b239d136dc91622f3c8df717182970bb9673717ab"

  def install
    bin.install "src/browser_sync.py" => "browser-sync"
  end

  service do
    run ["/usr/bin/python3", "-u", opt_bin/"browser-sync"]
    run_type :interval
    interval 300
    working_dir "#{Dir.home}/.local/share/network-tracker"
    log_path "#{Dir.home}/.local/share/network-tracker/sync.log"
    error_log_path "#{Dir.home}/.local/share/network-tracker/sync.err"
    environment_variables(
      PYTHONUNBUFFERED: "1",
      ENV_FILE: "#{Dir.home}/.config/brain/browser-sync.env"
    )
  end

  def post_install
    (Dir.home/".local/share/network-tracker").mkpath
    (Dir.home/".config/brain").mkpath
  end

  def caveats
    <<~EOS
      Upewnij się, że plik konfiguracyjny istnieje i zawiera hasło do ClickHouse:
        ~/.config/brain/browser-sync.env

      Uruchomienie okresowej synchronizacji (co 5 minut):
        brew services start browser-sync
    EOS
  end
end
