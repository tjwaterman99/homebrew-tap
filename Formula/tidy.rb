class Tidy < Formula
  desc "Keeps your home directory free of stray files, nightly"
  homepage "https://github.com/tjwaterman99/tidy"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tjwaterman99/tidy/releases/download/v0.2.0/tidy-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "c4d7fd0071aac051d108a5428435d4415418d7c93d68e11f3dc25c9ecfc4ccad"
    end
    on_intel do
      url "https://github.com/tjwaterman99/tidy/releases/download/v0.2.0/tidy-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "b1e922c928f60b99cd4824ca2ae1182f1f2673bcbfb1cefd43fa183a3d3d9d18"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tjwaterman99/tidy/releases/download/v0.2.0/tidy-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6aa5d40e89ac4bd362d2a879b0ffaf61fcb4a2df564e17e3bf7eaa8b23dc20a3"
    end
    on_intel do
      url "https://github.com/tjwaterman99/tidy/releases/download/v0.2.0/tidy-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "843cfc6f85184c20c96d95e4bb737fb5e93103001acb7420ca9479dd4e003938"
    end
  end

  def install
    bin.install "tidy"
  end

  # One run a night at 03:00. launchd runs a missed time on wake from sleep,
  # not after the machine was off. run_at_load false: starting the service
  # does not run it straight away.
  service do
    run [opt_bin/"tidy", "run"]
    run_type :cron
    cron "0 3 * * *"
    run_at_load false
    log_path var/"log/tidy.log"
    error_log_path var/"log/tidy.log"
    environment_variables PATH: std_service_path_env
  end

  def caveats
    <<~EOS
      tidy starts in report mode: it logs what it would move and changes nothing.
        tidy init               # writes ~/.config/tidy/config.toml
        tidy run --dry-run      # preview
        brew services start tidy
      Set mode = "move" in the config when the reports look right.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tidy --version")
  end
end
