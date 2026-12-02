class Interseptor < Formula
  desc "Intercepting HTTP/HTTPS proxy + security toolkit (single static Go binary)"
  homepage "https://github.com/Veyal/interseptor"
  license "MIT"
  version "2.28.0"

  on_arm do
    url "https://github.com/Veyal/interseptor/releases/download/v2.28.0/interseptor_2.28.0_darwin_arm64.tar.gz"
    sha256 "b893d81e86828a46a6814c289007c0eeafa01f40464c2d744bca9b403b90c9fb"
  end
  on_intel do
    url "https://github.com/Veyal/interseptor/releases/download/v2.28.0/interseptor_2.28.0_darwin_amd64.tar.gz"
    sha256 "cc2823ab08bf27c3805e124ba1531837fe86790b8b10d3f7b04abdff3e09d075"
  end

  def install
    bin.install "interseptor"
  end

  test do
    assert_match "interseptor v", shell_output("#{bin}/interseptor version")
  end
end
