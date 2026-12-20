class Orbel < Formula
  desc "Create Orbel API projects and run their commands"
  homepage "https://github.com/orbelhq/cli"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/orbelhq/cli/releases/download/v0.2.0/orbel-macos-aarch64"
      sha256 "3d980b2da173eb88c37199904d115a6d686c158bf1580efb97e94a57a176a16a"
    end
    on_intel do
      url "https://github.com/orbelhq/cli/releases/download/v0.2.0/orbel-macos-x86_64"
      sha256 "308706c4437c5a031c785dc243d04dc098251288eb524986b3f419945c1ecddb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orbelhq/cli/releases/download/v0.2.0/orbel-linux-aarch64"
      sha256 "b8b4f553afa02257ba3e6abb9c918e7adcf17975255d89fab4d4fc29733d663c"
    end
    on_intel do
      url "https://github.com/orbelhq/cli/releases/download/v0.2.0/orbel-linux-x86_64"
      sha256 "e596d2767cb63f5dd4a368fff195eb7398d74d1c397faefccda204fcb0103fc4"
    end
  end

  def install
    bin.install Dir["orbel-*"].first => "orbel"
  end

  test do
    assert_match "Orbel CLI #{version}", shell_output("#{bin}/orbel --version")
  end
end
