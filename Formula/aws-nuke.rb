class AwsNuke < Formula
  desc "Remove all the resources from an AWS account"
  homepage "https://ekristen.github.io/aws-nuke/"
  version "3.70.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/ekristen/aws-nuke/archive/refs/tags/v3.70.0.tar.gz"
      sha256 "2c6cd2d730a0d81a318aa10959fdc837e8c3d32f095d99f41f3b5351dbd9f400"

      def install
        bin.install "aws-nuke"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/ekristen/aws-nuke/releases/download/v3.70.0/aws-nuke-v3.70.0-darwin-arm64.tar.gz"
      sha256 "dcb1a9ad8b70ad24a89930ec25a2e1053eb7ff6fa24ed60ee53367361ac0fc7a"

      def install
        bin.install "aws-nuke"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/ekristen/aws-nuke/releases/download/v3.70.0/aws-nuke-v3.70.0-linux-amd64.tar.gz"
      sha256 "2a4937f877659a847304af51134f2834644b66b2043b9b1060c3d19433d19c52"

      def install
        bin.install "aws-nuke"
      end
    end
    if Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      url "https://github.com/ekristen/aws-nuke/releases/download/v3.70.0/aws-nuke-v3.70.0-linux-arm7.tar.gz"
      sha256 "1a2dfb0e2dd4ca58998fb247065efa282da400e2c9728c4a0bc26b79f6eed8a2"

      def install
        bin.install "aws-nuke"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/ekristen/aws-nuke/releases/download/v3.70.0/aws-nuke-v3.70.0-linux-arm64.tar.gz"
      sha256 "09dad3e2ac600a5d42579cfffb73db72e286ad3e02016a144869dfe49fc3cc14"

      def install
        bin.install "aws-nuke"
      end
    end
  end
end
