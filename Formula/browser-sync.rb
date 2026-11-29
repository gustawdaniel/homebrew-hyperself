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
    (Dir.home/".local/share/network-tracker").mkpath
    (Dir.home/".config/hyperself").mkpath

    has_cert = system("security find-certificate -c 'Hyperself Code Signing' >/dev/null 2>&1")
    identity = has_cert ? "Hyperself Code Signing" : "-"
    system "codesign", "-s", identity, "--identifier", "dev.hyperself.browser-sync", "-f", opt_bin/"browser-sync" if (opt_bin/"browser-sync").exist?
  end

  def caveats
    <<~EOS
      Uruchomienie synchronizacji historii przeglądarek w tle:
        brew services start browser-sync

      Podgląd logów:
        tail -f ~/.local/share/network-tracker/sync.log
    EOS
  end

  test do
    assert_predicate bin/"browser-sync", :exist?
    assert_predicate bin/"browser-sync", :executable?
  end
end
