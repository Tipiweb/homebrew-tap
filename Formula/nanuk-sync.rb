class NanukSync < Formula
  desc "Sync, export and configure Polar watches over USB, without an account"
  homepage "https://github.com/Tipiweb/nanuk-sync"
  url "https://github.com/Tipiweb/nanuk-sync/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "a1f8ca4f12d9f6c71324567e2e6b2d52191ec9db152f8be71489bd3ee1fea1a1"
  license "MIT"

  # Linux needs a udev rule, which Homebrew cannot install: the .deb package has it.
  depends_on :macos
  depends_on "python@3.14"

  def install
    libexec.install "src/nanuk_sync"

    # `nanuk auto --install` writes the command to start at login: the path in opt stays the same after an upgrade.
    inreplace libexec/"nanuk_sync/auto.py" do |s|
      s.gsub! 'PACKAGED = Path("/usr/share/nanuk-sync")', "PACKAGED = Path(\"#{libexec}\")"
      s.gsub! 'PACKAGED_COMMAND = "/usr/bin/nanuk"', "PACKAGED_COMMAND = \"#{opt_bin}/nanuk\""
    end

    # Only the standard library is needed. -I keeps the environment out of Python's path.
    (bin/"nanuk").write <<~PYTHON
      #!#{Formula["python@3.14"].opt_bin}/python3.14 -I
      import sys

      sys.path.insert(0, "#{opt_libexec}")

      from nanuk_sync.cli import main

      sys.exit(main())
    PYTHON
    chmod 0755, bin/"nanuk"
  end

  def caveats
    <<~EOS
      Plug the watch in, then open the app in your browser:
        nanuk web
      Before you uninstall, stop the automatic copy if you turned it on:
        nanuk auto --uninstall
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nanuk --version")
    assert_match "Synchronise", shell_output("#{bin}/nanuk --lang fr --help")
    assert_match "nanuk sync", shell_output("#{bin}/nanuk --lang en --dir #{testpath}/none sessions 2>&1", 1)
  end
end
