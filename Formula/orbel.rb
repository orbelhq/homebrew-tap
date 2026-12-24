class Orbel < Formula
  desc "Create Orbel API projects and run their commands"
  homepage "https://github.com/orbelhq/cli"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/orbelhq/cli/releases/download/v0.5.0/orbel-macos-aarch64"
      sha256 "f2aed5dfd6b8fb27dde096073b5cadcaa59c8acfb50b16dc15eb192324fb8bba"
    end
    on_intel do
      url "https://github.com/orbelhq/cli/releases/download/v0.5.0/orbel-macos-x86_64"
      sha256 "427326d2e3dcd01dbd2aec0a23f6f438090b96bf7a93c179c97b8482e3e65838"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orbelhq/cli/releases/download/v0.5.0/orbel-linux-aarch64"
      sha256 "5323f57630e60e1982eca8ffa42a7e001a2b24df944be38010d535caeb1a6543"
    end
    on_intel do
      url "https://github.com/orbelhq/cli/releases/download/v0.5.0/orbel-linux-x86_64"
      sha256 "b109aaf40b720765616083079c32a2c911203dd78c3fda5cdb436db86b232b03"
    end
  end

  def install
    bin.install Dir["orbel-*"].first => "orbel"
  end

  test do
    assert_match "Orbel CLI #{version}", shell_output("#{bin}/orbel --version")
  end
end
