class WindowTracker < Formula
  desc "Hyperself Window and Focus Telemetry Daemon for macOS"
  homepage "https://hyperself.dev"
  version "2026.12.1"
  license "MIT"

  url "https://github.com/gustawdaniel/window-tracker/releases/download/v2026.12.1/window_tracker.py"
  sha256 "3758849cb0ab7697c33590ab42e82d734dc51042b3801f8d03699d2839079f1e"

  resource "helper" do
    url "https://github.com/gustawdaniel/window-tracker/releases/download/v2026.12.1/mac_window_helper-darwin-universal"
    sha256 "f10367980bce6c0d586ece98eabb41e7ab5e9d9016cdbfc9ffcebc1f49b3a320"
  end

  def install
    bin.install "window_tracker.py" => "window-tracker"
    resource("helper").stage do
      (bin/"mac_window_helper").write File.binread("mac_window_helper-darwin-universal")
      chmod 0755, bin/"mac_window_helper"
    end
  end

  service do
    run ["/usr/bin/python3", "-u", opt_bin/"window-tracker"]
    keep_alive true
    working_dir "#{Dir.home}/.local/share/window-tracker"
    log_path "#{Dir.home}/.local/share/window-tracker/tracker.log"
    error_log_path "#{Dir.home}/.local/share/window-tracker/tracker.err"
    environment_variables(
      PYTHONUNBUFFERED: "1",
      WINDOW_TRACKER_DATA_DIR: "#{Dir.home}/.local/share/window-tracker",
      PATH: "#{HOMEBREW_PREFIX}/bin:/usr/bin:/bin:/usr/sbin:/sbin"
    )
  end

  def post_install
    (Pathname.new(Dir.home)/".local/share/window-tracker").mkpath
    (Pathname.new(Dir.home)/".config/hyperself").mkpath

    if (opt_bin/"mac_window_helper").exist?
      has_cert = system("security", "find-certificate", "-c", "Hyperself Code Signing",
                        out: File::NULL, err: File::NULL)
      identity = has_cert ? "Hyperself Code Signing" : "-"
      system "codesign", "-s", identity, "--identifier", "dev.hyperself.window-tracker", "-f", opt_bin/"mac_window_helper"
    end
  end

  def caveats
    <<~EOS
      ⚠️  UPRAWNIENIA macOS (Accessibility / Dostępność):
      Aby odczytywać tytuły aktywnych okien, dodaj uprawnienie w:
        Ustawienia systemowe ➜ Prywatność i ochrona ➜ Dostępność (Accessibility)
      Wskaż ścieżkę pomocnika:
        #{opt_bin}/mac_window_helper

      Uruchomienie serwisu w tle:
        brew services start window-tracker

      Podgląd logów:
        tail -f ~/.local/share/window-tracker/tracker.log
    EOS
  end

  test do
    assert_predicate bin/"window-tracker", :exist?
    assert_predicate bin/"mac_window_helper", :executable?
  end
end
