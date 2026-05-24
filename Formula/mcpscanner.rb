class Mcpscanner < Formula
  desc "Security scanner for Model Context Protocol (MCP) servers"
  homepage "https://mcpscanner.dev"
  license "Apache-2.0"
  version "0.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mcpscanner/cli/releases/download/v#{version}/mcpscanner-darwin-arm64"
      sha256 "PLACEHOLDER"

      def install
        bin.install "mcpscanner-darwin-arm64" => "mcpscanner"
      end
    else
      url "https://github.com/mcpscanner/cli/releases/download/v#{version}/mcpscanner-darwin-amd64"
      sha256 "PLACEHOLDER"

      def install
        bin.install "mcpscanner-darwin-amd64" => "mcpscanner"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mcpscanner/cli/releases/download/v#{version}/mcpscanner-linux-arm64"
      sha256 "PLACEHOLDER"

      def install
        bin.install "mcpscanner-linux-arm64" => "mcpscanner"
      end
    else
      url "https://github.com/mcpscanner/cli/releases/download/v#{version}/mcpscanner-linux-amd64"
      sha256 "PLACEHOLDER"

      def install
        bin.install "mcpscanner-linux-amd64" => "mcpscanner"
      end
    end
  end

  test do
    assert_match "MCP Scanner", shell_output("#{bin}/mcpscanner --version")
  end
end
