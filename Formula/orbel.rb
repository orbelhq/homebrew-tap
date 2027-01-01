class Orbel < Formula
  desc "Create Orbel API projects and run their commands"
  homepage "https://github.com/orbelhq/cli"
  version "1.0.0-beta.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/orbelhq/cli/releases/download/v1.0.0-beta.1/orbel-macos-aarch64"
      sha256 "TO_FILL"
    end
    on_intel do
      url "https://github.com/orbelhq/cli/releases/download/v1.0.0-beta.1/orbel-macos-x86_64"
      sha256 "TO_FILL"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orbelhq/cli/releases/download/v1.0.0-beta.1/orbel-linux-aarch64"
      sha256 "TO_FILL"
    end
    on_intel do
      url "https://github.com/orbelhq/cli/releases/download/v1.0.0-beta.1/orbel-linux-x86_64"
      sha256 "TO_FILL"
    end
  end

  def install
    bin.install Dir["orbel-*"].first => "orbel"
  end

  test do
    assert_equal "orbel #{version}\n", shell_output("#{bin}/orbel --version")
  end
end
