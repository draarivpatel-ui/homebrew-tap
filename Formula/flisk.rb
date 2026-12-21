# Written by scripts/update-formula.sh. Do not edit by hand.
class Flisk < Formula
  desc "Run your whole app locally with one command"
  homepage "https://flisk.sh"
  version "1.4.88"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.88/flisk-darwin-arm64"
      sha256 "070ce6cf5ae1d1be1d7b6eace33f9930d0b30d0b02cab5be5d50bab1ab0b6201"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.88/flisk-darwin-amd64"
      sha256 "eed458d98a44a2e7559df6a0c4499e6b43ef5cf553741df75285405218ca6b1e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.88/flisk-linux-arm64"
      sha256 "c2dc383d96f2bc0e17ac92f7391187e390b89807b85501e247d624c83605be12"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.88/flisk-linux-amd64"
      sha256 "4342b0fa07eb24ae59858374409f81ea2bfbd4093ab64acb6c77e2faca7701e2"
    end
  end

  resource "engine" do
    url "https://github.com/flisk-sh/releases/releases/download/v1.4.88/flisk-cli-engine.tar.gz"
    sha256 "2de15e8e08d67f19dceb48830789f38131ec3788a99badb1041cfaabd24f2f28"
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
