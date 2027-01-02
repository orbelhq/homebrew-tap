class Orbel < Formula
  desc "Create Orbel API projects and run their commands"
  homepage "https://github.com/orbelhq/cli"
  version "1.0.0-beta.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/orbelhq/cli/releases/download/v1.0.0-beta.2/orbel-macos-aarch64"
      sha256 "3af986f6aa13c3d5feffb1fa6af9a26e79e9d7783c14e14b8d8cd9d42ebb545d"
    end
    on_intel do
      url "https://github.com/orbelhq/cli/releases/download/v1.0.0-beta.2/orbel-macos-x86_64"
      sha256 "2df04d4135dee3b7c2a0d3a88b8e52a81c94a4edf2d029c2b15e1ef5847bbfbd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orbelhq/cli/releases/download/v1.0.0-beta.2/orbel-linux-aarch64"
      sha256 "ed0d4270fed0a128a3724153cb8c94068cc72ea742bc5576ed7a81f74be30e91"
    end
    on_intel do
      url "https://github.com/orbelhq/cli/releases/download/v1.0.0-beta.2/orbel-linux-x86_64"
      sha256 "9c6802c1cc8c2a6812a98d4be3c785ab18194b5be230ae19bebd9dc108ff93d4"
    end
  end

  def install
    bin.install Dir["orbel-*"].first => "orbel"
  end

  test do
    assert_equal "orbel #{version}\n", shell_output("#{bin}/orbel --version")
  end
end
