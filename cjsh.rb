class Cjsh < Formula
  desc "POSIX shell with interactive completion and syntax highlighting"
  homepage "https://github.com/cjshell/cjsh"
  url "https://github.com/cjshell/cjsh/releases/download/v2.2.1/cjsh-v2.2.1-macos-universal2.tar.gz"
  sha256 "c868535a24e687b5cba570dac1f281b6de4a9758ed980a1f16cf75e29c5f38ce"
  license "MIT"

  head do
    url "https://github.com/cjshell/cjsh.git", branch: "master"

    depends_on "cmake" => :build
  end

  on_linux do
    on_arm do
      url "https://github.com/cjshell/cjsh/releases/download/v2.2.1/cjsh-v2.2.1-linux-gnu-arm64.tar.gz"
      sha256 "135ea78efba20e2e4a8a8cb04fb696388eb4840b88a78b3fa5e06b07d8dcd65b"
    end
    on_intel do
      url "https://github.com/cjshell/cjsh/releases/download/v2.2.1/cjsh-v2.2.1-linux-gnu-x86_64.tar.gz"
      sha256 "a92da678bf1438c680ecff5d68702ee79f27153369b3507e8eb7186e4d9ec90e"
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
      man1.install "cjsh.1"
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
