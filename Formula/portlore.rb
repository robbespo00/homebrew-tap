class Portlore < Formula
  desc "Home page for your localhost: what runs on which port, and what usually does"
  homepage "https://github.com/robbespo00/portlore"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/robbespo00/portlore/releases/download/v0.1.0/portlore_0.1.0_darwin_arm64.tar.gz"
      sha256 "caaf0da2fd2b304009aa46ec75a1cedb14b991be05277539853d54de0f5c5371"
    end
    on_intel do
      url "https://github.com/robbespo00/portlore/releases/download/v0.1.0/portlore_0.1.0_darwin_amd64.tar.gz"
      sha256 "7e46a87522554bdd1a188c1b10a94821edf6f1d833f350bc2e812515ba26af8c"
    end
  end

  on_linux do
    depends_on "lsof"

    on_arm do
      url "https://github.com/robbespo00/portlore/releases/download/v0.1.0/portlore_0.1.0_linux_arm64.tar.gz"
      sha256 "b2d173c3260feddc2849ca09abdfa8d4a061347fd2a3a871aef9f328c4c8a939"
    end
    on_intel do
      url "https://github.com/robbespo00/portlore/releases/download/v0.1.0/portlore_0.1.0_linux_amd64.tar.gz"
      sha256 "117319a5f21a4a4583f22e805963a213434546aeabcf30d74fa793e82a8efc4f"
    end
  end

  def install
    bin.install "portlore"
  end

  def caveats
    <<~EOS
      Run the dashboard now and at every login:
        portlore start

      Before uninstalling, stop it:
        portlore stop
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/portlore version")
    assert_match(/^\d+$/, shell_output("#{bin}/portlore free 8000").strip)
  end
end
