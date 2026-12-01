class AtuinForwarder < Formula
  desc "Hyperself Shell History OTLP Forwarder (Atuin SQLite to Ingest / ClickHouse)"
  homepage "https://hyperself.dev"
  version "2026.12.1"
  license "MIT"

  url "https://github.com/gustawdaniel/brain-agents/releases/download/v2026.12.1/atuin-otlp-forwarder.py"
  sha256 "8934745594dd62a0e9cd1e743c35ace2689cceed63968475f04c8cad03c1eb54"

  def install
    bin.install "atuin-otlp-forwarder.py" => "atuin-forwarder"
  end

  service do
    run ["/usr/bin/python3", "-u", opt_bin/"atuin-forwarder"]
    keep_alive true
    working_dir "#{Dir.home}/.local/share/atuin"
    log_path "#{Dir.home}/.local/share/atuin/forwarder.log"
    error_log_path "#{Dir.home}/.local/share/atuin/forwarder.err"
    environment_variables(
      PYTHONUNBUFFERED: "1"
    )
  end

  def post_install
    (Pathname.new(Dir.home)/".local/share/atuin").mkpath
    (Pathname.new(Dir.home)/".config/hyperself").mkpath
  end

  def caveats
    <<~EOS
      Uruchomienie serwisu forwardera historii powłoki w tle:
        brew services start atuin-forwarder

      Podgląd logów:
        tail -f ~/.local/share/atuin/forwarder.log
    EOS
  end

  test do
    assert_predicate bin/"atuin-forwarder", :exist?
    assert_predicate bin/"atuin-forwarder", :executable?
  end
end
