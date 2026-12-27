class Cjsh < Formula
  desc "POSIX shell with interactive completion and syntax highlighting"
  homepage "https://github.com/cjshell/cjsh"
  url "https://github.com/cjshell/cjsh/releases/download/v2.1.0/cjsh-v2.1.0-macos-universal2.tar.gz"
  sha256 "6e1ef9522be5e154d6f39946f95e1530b3b5dd2b473f9ec8aaaf8d7094f45c89"
  license "MIT"

  head do
    url "https://github.com/cjshell/cjsh.git", branch: "master"

    depends_on "cmake" => :build
  end

  on_linux do
    on_arm do
      url "https://github.com/cjshell/cjsh/releases/download/v2.1.0/cjsh-v2.1.0-linux-gnu-arm64.tar.gz"
      sha256 "5e216d225f814ee744fa363623f33854b65dd7c56d20aef752d491dca4890f06"
    end
    on_intel do
      url "https://github.com/cjshell/cjsh/releases/download/v2.1.0/cjsh-v2.1.0-linux-gnu-x86_64.tar.gz"
      sha256 "0044556b9b30c180f36b5fa67bc76a7e114f9829aa0cfc1f2c0b9472c475946e"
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
