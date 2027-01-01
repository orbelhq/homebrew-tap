class Orbel < Formula
  desc "Create Orbel API projects and run their commands"
  homepage "https://github.com/orbelhq/cli"
  version "1.0.0-beta.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/orbelhq/cli/releases/download/v1.0.0-beta.1/orbel-macos-aarch64"
      sha256 "821a8d105bc9ff67432544a9472718aa0898ce98399dcc70284ced7eeb8abf0e"
    end
    on_intel do
      url "https://github.com/orbelhq/cli/releases/download/v1.0.0-beta.1/orbel-macos-x86_64"
      sha256 "962dac8d13cfa654c942b833bf24ecd486fd62c196149a78e64cbc41d324373a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/orbelhq/cli/releases/download/v1.0.0-beta.1/orbel-linux-aarch64"
      sha256 "89aba7800464de3857991de7c7b0ac6401fd0501f5dd21f4a0b77d4994049f8f"
    end
    on_intel do
      url "https://github.com/orbelhq/cli/releases/download/v1.0.0-beta.1/orbel-linux-x86_64"
      sha256 "ee4547760b78517b8091abf14bbb659db14a9d7808a09ecb273dcb122fc7d5d9"
    end
  end

  def install
    bin.install Dir["orbel-*"].first => "orbel"
  end

  test do
    assert_equal "orbel #{version}\n", shell_output("#{bin}/orbel --version")
  end
end
