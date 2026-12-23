class Mcpscanner < Formula
  desc "Security scanner for Model Context Protocol (MCP) servers"
  homepage "https://mcpscanner.dev"
  license "Apache-2.0"
  version "1.0.5"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mcpscanner/cli/releases/download/v1.0.5/mcpscanner-darwin-arm64"
      sha256 "160d5d06652ae2c7d8c190698501442ef153304478d62c3a45ea9df9d4873393"

      def install
        bin.install "mcpscanner-darwin-arm64" => "mcpscanner"
      end
    else
      url "https://github.com/mcpscanner/cli/releases/download/v1.0.5/mcpscanner-darwin-amd64"
      sha256 "06e766b3a71318b260d49f276111cf7ca4c0205d54090ed9fdfceb74215a3fe6"

      def install
        bin.install "mcpscanner-darwin-amd64" => "mcpscanner"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mcpscanner/cli/releases/download/v1.0.5/mcpscanner-linux-arm64"
      sha256 "db59102295316e60ac4b6ce4e1d9c5cdfdd6d9cc3cc2e62259b339d39f357265"

      def install
        bin.install "mcpscanner-linux-arm64" => "mcpscanner"
      end
    else
      url "https://github.com/mcpscanner/cli/releases/download/v1.0.5/mcpscanner-linux-amd64"
      sha256 "e15ca4b478c95279b846c366d2348d400db9d124c77bfeaacf5944c82299132c"

      def install
        bin.install "mcpscanner-linux-amd64" => "mcpscanner"
      end
    end
  end

  test do
    assert_match "MCP Scanner", shell_output("#{bin}/mcpscanner --version")
  end
end
