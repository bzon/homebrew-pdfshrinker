class Pdfshrinker < Formula
  desc "Fast CLI tool to compress and reduce PDF file sizes using Ghostscript"
  homepage "https://github.com/bzon/pdf-size-shrinker"
  version "1.0.0"

  depends_on "ghostscript"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bzon/pdf-size-shrinker/releases/download/v#{version}/pdfshrinker-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "284e1eb24345717b51a7358c3dce9feca80871e6d922865ab4799efe5b365f78"
    else
      url "https://github.com/bzon/pdf-size-shrinker/releases/download/v#{version}/pdfshrinker-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "42d3b72f8eb4b243d635235d9a5cf074aa4a216e86e8927150c096bee286aaa6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bzon/pdf-size-shrinker/releases/download/v#{version}/pdfshrinker-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4d3a64a5d012fb2748577465bd3a736373b4f9d7e574f8d5d5f05237e11ee3cc"
    else
      url "https://github.com/bzon/pdf-size-shrinker/releases/download/v#{version}/pdfshrinker-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "96c5721d40974e4b17d820f4b66400ba6ee072ce5f4b67c80358a9faa4f3e6dc"
    end
  end

  def install
    bin.install "pdfshrinker"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pdfshrinker --version")
  end
end
