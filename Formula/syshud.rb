class Syshud < Formula
  desc "Minimal macOS system monitor: menu bar or desktop overlay HUD"
  homepage "https://github.com/deltabydelta/syshud"
  url "https://github.com/deltabydelta/syshud/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "b2bb8e4d6f7343c07e4eac20fa93bc07f432632a3db572cd1989cd785dd8ea74"
  license "MIT"

  def install
    system "swiftc", "-O", "-o", "syshud", "syshud.swift"
    bin.install "syshud"
  end

  service do
    run [opt_bin/"syshud", "menubar"]
    keep_alive false
  end

  test do
    assert_match(/CPU .+GPU .+RAM /, shell_output("#{bin}/syshud --sample"))
  end
end
