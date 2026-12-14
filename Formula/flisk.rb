# Written by scripts/update-formula.sh. Do not edit by hand.
class Flisk < Formula
  desc "Run your whole app locally with one command"
  homepage "https://flisk.sh"
  version "1.4.86"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.86/flisk-darwin-arm64"
      sha256 "766e9062b0da67dc22fa0b1e2770261377fbd1c8d2e9b46acdad3e0703cf5f28"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.86/flisk-darwin-amd64"
      sha256 "12ced51064e965ccb98de4e5c88dcfb8738b803189e758b21b81de0b2f94fce1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.86/flisk-linux-arm64"
      sha256 "3bdcac056cc93ff8206ae8e4e857baa9e4d0da0577d257ccdcff0a31e380a1ab"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.86/flisk-linux-amd64"
      sha256 "430887d0dfb58e2eeed4bfb4341c3c708cea4f69eee89dba986cd5d4e14090e8"
    end
  end

  resource "engine" do
    url "https://github.com/flisk-sh/releases/releases/download/v1.4.86/flisk-cli-engine.tar.gz"
    sha256 "6bff9b09fd02f5c60ebcb60bfc175f0caee4e7eae852615db6bacba26dda6ae2"
  end

  # The binary carries its program after the executable, so it must not be stripped.
  skip_clean "libexec"

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    libexec.install "flisk-#{os}-#{arch}" => "flisk"
    chmod 0755, libexec/"flisk"
    (libexec/"flisk-cli").install resource("engine")
    # A wrapper, not a symlink: the binary finds flisk-cli next to its own path.
    bin.write_exec_script libexec/"flisk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flisk --version")
    assert_path_exists libexec/"flisk-cli/shared-platform-engineering/docker-templates"
  end
end
