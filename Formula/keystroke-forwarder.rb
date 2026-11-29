class KeystrokeForwarder < Formula
  desc "Hyperself Keystroke OTLP Forwarder (SQLite to Ingest / ClickHouse)"
  homepage "https://hyperself.dev"
  version "2026.11.15"
  license "MIT"

  url "https://github.com/gustawdaniel/key-logger/releases/download/v2026.11.15/keystroke-otlp-forwarder.py"
  sha256 "6f04fe012eb30dd6d89e59c24be1732a673eb34026e83dcc6b91676543754ba5"

  depends_on "keylogger"

  def install
    bin.install "keystroke-otlp-forwarder.py" => "keystroke-forwarder"
  end

  service do
    run ["/usr/bin/python3", "-u", opt_bin/"keystroke-forwarder"]
    keep_alive true
    working_dir "#{Dir.home}/.local/share/rust-keylogger"
    log_path "#{Dir.home}/.local/share/rust-keylogger/forwarder.log"
    error_log_path "#{Dir.home}/.local/share/rust-keylogger/forwarder.err"
    environment_variables(
      PYTHONUNBUFFERED: "1"
    )
  end

  def post_install
    (Dir.home/".local/share/rust-keylogger").mkpath
    (Dir.home/".config/hyperself").mkpath

    has_cert = system("security find-certificate -c 'Hyperself Code Signing' >/dev/null 2>&1")
    identity = has_cert ? "Hyperself Code Signing" : "-"
    system "codesign", "-s", identity, "--identifier", "dev.hyperself.keystroke-forwarder", "-f", opt_bin/"keystroke-forwarder" if (opt_bin/"keystroke-forwarder").exist?
  end

  def caveats
    <<~EOS
      Uruchomienie serwisu forwardera klawiszy w tle:
        brew services start keystroke-forwarder

      Podgląd logów:
        tail -f ~/.local/share/rust-keylogger/forwarder.log
    EOS
  end

  test do
    assert_predicate bin/"keystroke-forwarder", :exist?
    assert_predicate bin/"keystroke-forwarder", :executable?
  end
end
