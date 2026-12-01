class KeystrokeForwarder < Formula
  desc "Hyperself Keystroke OTLP Forwarder (SQLite to Ingest / ClickHouse)"
  homepage "https://hyperself.dev"
  version "2026.12.1"
  license "MIT"

  url "https://github.com/gustawdaniel/key-logger/releases/download/v2026.12.1/keystroke-otlp-forwarder.py"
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
    (Pathname.new(Dir.home)/".local/share/rust-keylogger").mkpath
    (Pathname.new(Dir.home)/".config/hyperself").mkpath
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
