class Cjsh < Formula
  desc "POSIX shell with interactive completion and syntax highlighting"
  homepage "https://github.com/cjshell/cjsh"
  url "https://github.com/cjshell/cjsh/releases/download/v2.0.3/cjsh-v2.0.3-macos-universal2.tar.gz"
  sha256 "aea2a8505f7d26887040e73a3bb8e2e8de8a91eddbed6ea2ff6a33f79c22138d"
  license "MIT"

  head do
    url "https://github.com/cjshell/cjsh.git", branch: "master"

    depends_on "cmake" => :build
  end

  # Homebrew reads version 64 from the names of the Linux archives.
  on_linux do
    on_arm do
      url "https://github.com/cjshell/cjsh/releases/download/v2.0.3/cjsh-v2.0.3-linux-gnu-arm64.tar.gz"
      version "2.0.3"
      sha256 "ba512045482d7e9edb12eeabce52aa75763bc980e9aa698a3d822bf95bf30cba"
    end
    on_intel do
      url "https://github.com/cjshell/cjsh/releases/download/v2.0.3/cjsh-v2.0.3-linux-gnu-x86_64.tar.gz"
      version "2.0.3"
      sha256 "df3746f9c433d1fb5818693994a565cc801169cc96bbe4410b3ee96717d42e37"
    end
  end

  tap_name = Tap.from_path(__FILE__)&.name || "cjshell/tap"
  conflicts_with "#{tap_name}/cjsh-dev", because: "both install `cjsh` binaries"

  def install
    if build.head?
      system "cmake", "-S", ".", "-B", "build", "-DCJSH_BUILD_TESTS=OFF", *std_cmake_args
      system "cmake", "--build", "build"
      system "cmake", "--install", "build"
    else
      bin.install "cjsh"
      prefix.install "THIRD_PARTY_NOTICES"
    end
  end

  def caveats
    <<~EOS
      To make cjsh your login shell, run these commands:
        echo #{HOMEBREW_PREFIX}/bin/cjsh | sudo tee -a /etc/shells
        chsh -s #{HOMEBREW_PREFIX}/bin/cjsh
      Before you uninstall cjsh, change your login shell back.
    EOS
  end

  test do
    assert_match "cjsh v#{version}", shell_output("#{bin}/cjsh --version") unless head?
    assert_equal "hello\n", shell_output("#{bin}/cjsh -c 'echo hello'")
  end
end
