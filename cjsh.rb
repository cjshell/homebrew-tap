class Cjsh < Formula
  desc "POSIX shell with interactive completion and syntax highlighting"
  homepage "https://github.com/cjshell/cjsh"
  url "https://github.com/cjshell/cjsh/releases/download/v2.2.0/cjsh-v2.2.0-macos-universal2.tar.gz"
  sha256 "66adf9ec851038bbc53dbe654111cf0f7eaa961a791a47fc6a0c645ec921c68d"
  license "MIT"

  head do
    url "https://github.com/cjshell/cjsh.git", branch: "master"

    depends_on "cmake" => :build
  end

  on_linux do
    on_arm do
      url "https://github.com/cjshell/cjsh/releases/download/v2.2.0/cjsh-v2.2.0-linux-gnu-arm64.tar.gz"
      sha256 "909dd8b746a6aa8a9de97df8f4db514a4c21dfc9842ed34eb480766e1edc9792"
    end
    on_intel do
      url "https://github.com/cjshell/cjsh/releases/download/v2.2.0/cjsh-v2.2.0-linux-gnu-x86_64.tar.gz"
      sha256 "fea1dce3db75139a0e40b6876d735b14fa4bb2db510a72886ff82b33cf120c19"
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
