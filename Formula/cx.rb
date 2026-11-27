# Formula/cx.rb — written by cx-private scripts/publish_packages.cx at each release; do not edit by hand.
class Cx < Formula
  desc "CX: one language for data, code and documents"
  homepage "https://github.com/cx-home/cx"
  version "0.18.0-pre.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/cx-home/cx/releases/download/v0.18.0-pre.1/cx-darwin-arm64.tar.gz"
      sha256 "1eb54be14fcfa03ea36ef2c4976b00fb508782e69b73829984f97404dd6b1c7d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cx-home/cx/releases/download/v0.18.0-pre.1/cx-linux-arm64.tar.gz"
      sha256 "8b5fefdc4602687181007d1c368daf8c945165fcfff4399b23cac48fa3989b0a"
    end
  end

  def install
    bin.install "cx"
    lib.install Dir["libcx.*"]
    include.install "cx.h"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cx --version")
  end
end
