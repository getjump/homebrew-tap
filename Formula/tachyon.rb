class Tachyon < Formula
  desc "Latency-first LLM inference engine and server"
  homepage "https://github.com/getjump/tachyon"
  version "0.0.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getjump/tachyon/releases/download/v0.0.2/tachyon-0.0.2-aarch64-apple-darwin.tar.gz"
      sha256 "76680118374bce005d7aee6bc9b8b8dd6c6dfb54d33662b51399610d675843af"
    end
    on_intel do
      url "https://github.com/getjump/tachyon/releases/download/v0.0.2/tachyon-0.0.2-x86_64-apple-darwin.tar.gz"
      sha256 "16998761bbc80077bff2e68c02051b7b3f5d8da2952628ef55c7d344e5156f19"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getjump/tachyon/releases/download/v0.0.2/tachyon-0.0.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "50425bdf47b6aa95342544ef545d2280bb8f42897142d310944760591bd0381a"
    end
    on_intel do
      url "https://github.com/getjump/tachyon/releases/download/v0.0.2/tachyon-0.0.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b7504a3570aebf2cde0eff32ec4eeb8f833cd186903d35c736f2cc6a57ba41e4"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/tachyon-cli", libexec/"bin/tachyon-worker"
  end

  test do
    assert_equal "tachyon-cli #{version}", shell_output("#{bin}/tachyon-cli --version").strip
  end
end
