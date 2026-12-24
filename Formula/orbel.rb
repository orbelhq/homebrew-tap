class Orbel < Formula
  desc "Create Orbel API projects and run their commands"
  homepage "https://github.com/orbelhq/cli"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/orbelhq/cli/releases/download/v0.4.0/orbel-macos-aarch64"
      sha256 "cc9f472090ab2fa6707377c23c3bcc9fea1b8afcc978a7c34e474de83aa793ad"
    end
    on_intel do
      url "https://github.com/orbelhq/cli/releases/download/v0.4.0/orbel-macos-x86_64"
      sha256 "7241c93bd892aea68ee5f3fd575c5be367571d0aec575b7e3614a140ca555979"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orbelhq/cli/releases/download/v0.4.0/orbel-linux-aarch64"
      sha256 "ce6355e3c827322f40e54d1c847c24738ff9be50361576b48a447a472c385aa9"
    end
    on_intel do
      url "https://github.com/orbelhq/cli/releases/download/v0.4.0/orbel-linux-x86_64"
      sha256 "bc0a0a567a84ede606283df797bfd7242c0bfc50840fb52eda3a7006d4fc2373"
    end
  end

  def install
    bin.install Dir["orbel-*"].first => "orbel"
  end

  test do
    assert_match "Orbel CLI #{version}", shell_output("#{bin}/orbel --version")
  end
end
