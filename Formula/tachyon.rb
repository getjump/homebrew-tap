class Tachyon < Formula
  desc "Latency-first LLM inference engine and server"
  homepage "https://github.com/getjump/tachyon"
  version "0.0.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getjump/tachyon/releases/download/v0.0.1/tachyon-0.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "661a800734786194af76074fc1013ac78044ed0d2409de75d3ee0a0b63ca0e23"
    end
    on_intel do
      url "https://github.com/getjump/tachyon/releases/download/v0.0.1/tachyon-0.0.1-x86_64-apple-darwin.tar.gz"
      sha256 "3db3d10a386ca45e51e0c0f6d661cee34a6a6e3717c5f96115f68d288fb862cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getjump/tachyon/releases/download/v0.0.1/tachyon-0.0.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8e8283a838e6cdc621ccb5a0fb3bd33edd9d33724ffd42f822b5c4d32604dcb9"
    end
    on_intel do
      url "https://github.com/getjump/tachyon/releases/download/v0.0.1/tachyon-0.0.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5afef99654f7bb97c843f923e0adbc3606b4f46f74b25a61c4676a3177fb240d"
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
