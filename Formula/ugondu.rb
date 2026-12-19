# typed: false
# frozen_string_literal: true

# ==============================================================================
# Project        : Ugondu — Universal Deployment Intelligence Platform
# Module         : Homebrew Tap Formula Template (CH-02)
# Author         : Ignatus Chika Ujomor / Ujomor Systems Engineering Authority
# Organization   : Air Roofers SASU
# ==============================================================================
class Ugondu < Formula
  desc "Ugondu — Universal Deployment Intelligence Platform CLI"
  homepage "https://products.airroofers.eu/ugondu"
  version "1.0.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/Chicitadel/ugondu/releases/download/v1.0.0/ugondu_Darwin_x86_64.tar.gz"
      sha256 "6dbdbfd3baf1de03f21eb7e76c2efef45425ceef32179eab8cb609acd926319a"

      def install
        bin.install "ugondu"
        pkgshare.install "assets/brand/web/ugondu-logo.svg" if File.exist?("assets/brand/web/ugondu-logo.svg")
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/Chicitadel/ugondu/releases/download/v1.0.0/ugondu_Darwin_arm64.tar.gz"
      sha256 "53882e63d68175238002e425f136d4114bd9b2dcfab09580a9c309bb3f43cdc5"

      def install
        bin.install "ugondu"
        pkgshare.install "assets/brand/web/ugondu-logo.svg" if File.exist?("assets/brand/web/ugondu-logo.svg")
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/Chicitadel/ugondu/releases/download/v1.0.0/ugondu_Linux_x86_64.tar.gz"
      sha256 "a05fa6945b85f8b2f6d5af55f723368a67fcfb7d47e32ead31087c351d39ad95"

      def install
        bin.install "ugondu"
        pkgshare.install "assets/brand/web/ugondu-logo.svg" if File.exist?("assets/brand/web/ugondu-logo.svg")
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/Chicitadel/ugondu/releases/download/v1.0.0/ugondu_Linux_arm64.tar.gz"
      sha256 "3491222970086bdcd39c688f902fae78136d101b3fd2ce9e5964b6724aec81a9"

      def install
        bin.install "ugondu"
        pkgshare.install "assets/brand/web/ugondu-logo.svg" if File.exist?("assets/brand/web/ugondu-logo.svg")
      end
    end
  end

  test do
    assert_match "Ugondu", shell_output("#{bin}/ugondu version")
    assert_match "ugondu", shell_output("#{bin}/ugondu --help")
  end
end
