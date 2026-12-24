class Orbel < Formula
  desc "Create Orbel API projects and run their commands"
  homepage "https://github.com/orbelhq/cli"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/orbelhq/cli/releases/download/v0.5.1/orbel-macos-aarch64"
      sha256 "8b8decdc66313df498ec03ac890a70764d306b278287da9a4c97bbf5e150d240"
    end
    on_intel do
      url "https://github.com/orbelhq/cli/releases/download/v0.5.1/orbel-macos-x86_64"
      sha256 "e0227e89ae1ff50a8b89b1366ecabd643fa36e612e539620d90993a39d7c6804"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orbelhq/cli/releases/download/v0.5.1/orbel-linux-aarch64"
      sha256 "6a077aa30c54a46d9ea0045658bcae8702fde3ad0331296491174c1e1b3ed863"
    end
    on_intel do
      url "https://github.com/orbelhq/cli/releases/download/v0.5.1/orbel-linux-x86_64"
      sha256 "dacd978a2256e420726182073c1d748719b5c157aa6062e405b4beba83b7eaed"
    end
  end

  def install
    bin.install Dir["orbel-*"].first => "orbel"
  end

  test do
    assert_match "Orbel CLI #{version}", shell_output("#{bin}/orbel --version")
  end
end
