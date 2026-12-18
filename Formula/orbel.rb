class Orbel < Formula
  desc "Create Orbel API projects and run their commands"
  homepage "https://github.com/orbelhq/cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/orbelhq/cli/releases/download/v0.1.0/orbel-macos-aarch64"
      sha256 "ddb9732955064a3339869189edf7df501b04bd6992fdb38a12f890450e59d797"
    end
    on_intel do
      url "https://github.com/orbelhq/cli/releases/download/v0.1.0/orbel-macos-x86_64"
      sha256 "7bd066f0d5a21de61a0025b454c69e67ff2dc325027d2360dd50b0d128707e0e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orbelhq/cli/releases/download/v0.1.0/orbel-linux-aarch64"
      sha256 "0686a26836b219aa5fb0516c88053a7116b20afde66abb9ce423a26f75be0049"
    end
    on_intel do
      url "https://github.com/orbelhq/cli/releases/download/v0.1.0/orbel-linux-x86_64"
      sha256 "8433a14d2af5f2a1ca42f84575dbf90fecd3b596d3fca695bbc674fa0006d790"
    end
  end

  def install
    bin.install Dir["orbel-*"].first => "orbel"
  end

  test do
    assert_match "Orbel CLI #{version}", shell_output("#{bin}/orbel --version")
  end
end
