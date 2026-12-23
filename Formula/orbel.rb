class Orbel < Formula
  desc "Create Orbel API projects and run their commands"
  homepage "https://github.com/orbelhq/cli"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/orbelhq/cli/releases/download/v0.3.0/orbel-macos-aarch64"
      sha256 "93c2d78c4896459e9df8ef06dee1584dcd62d747514df45409a88053c9f58ac2"
    end
    on_intel do
      url "https://github.com/orbelhq/cli/releases/download/v0.3.0/orbel-macos-x86_64"
      sha256 "e7c82f71f9a208e458fa71f179cf2a4abdc7574796ed27bfd11a92b5b353c1ad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orbelhq/cli/releases/download/v0.3.0/orbel-linux-aarch64"
      sha256 "a17cb3a56a40216b7f29a1eab516e937dc53b862df2e63a32b8d21c1c5f91132"
    end
    on_intel do
      url "https://github.com/orbelhq/cli/releases/download/v0.3.0/orbel-linux-x86_64"
      sha256 "88d78f0e321d64a22a591a5c490a878edd70853eac026fa79cf34d6c920e4f26"
    end
  end

  def install
    bin.install Dir["orbel-*"].first => "orbel"
  end

  test do
    assert_match "Orbel CLI #{version}", shell_output("#{bin}/orbel --version")
  end
end
