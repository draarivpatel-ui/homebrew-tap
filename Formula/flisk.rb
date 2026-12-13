# Written by scripts/update-formula.sh. Do not edit by hand.
class Flisk < Formula
  desc "Run your whole app locally with one command"
  homepage "https://flisk.sh"
  version "1.4.85"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.85/flisk-darwin-arm64"
      sha256 "a7f40def911d245d9defcb631a4492a56afc11f8b1a504d6e4fc8e7d9dda7d48"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.85/flisk-darwin-amd64"
      sha256 "f1e6d5bd34d816003c10b35f6daabc6eeac3907754c7229259e151eed9fea2d2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.85/flisk-linux-arm64"
      sha256 "92afc9078758f5b0e7dda4e823d948d496d2813ceb08dbe6dea6ba4bd31dca25"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.85/flisk-linux-amd64"
      sha256 "3ee25bec0374abc20f750566403355685e91ee82cb4aa9adaae31c5aafb35d40"
    end
  end

  resource "engine" do
    url "https://github.com/flisk-sh/releases/releases/download/v1.4.85/flisk-cli-engine.tar.gz"
    sha256 "3b6699ed90686e423eef719946dd4df631cadd65b4fe91d952a4f196e6293e0a"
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
