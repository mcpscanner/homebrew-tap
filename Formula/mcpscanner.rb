class Mcpscanner < Formula
  desc "Security scanner for Model Context Protocol (MCP) servers"
  homepage "https://mcpscanner.dev"
  license "Apache-2.0"
  version "1.0.4"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mcpscanner/cli/releases/download/v1.0.4/mcpscanner-darwin-arm64"
      sha256 "6a242978216a3806ac6c49c90d85a15f7d8dd84d7a1b4e074a1a8de1cfa82e3b"

      def install
        bin.install "mcpscanner-darwin-arm64" => "mcpscanner"
      end
    else
      url "https://github.com/mcpscanner/cli/releases/download/v1.0.4/mcpscanner-darwin-amd64"
      sha256 "39ee4068e0e62943eb340dcc5953a6c1f3c47da4b4b1fee4b5d994fe94a06964"

      def install
        bin.install "mcpscanner-darwin-amd64" => "mcpscanner"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mcpscanner/cli/releases/download/v1.0.4/mcpscanner-linux-arm64"
      sha256 "c39501b38b691ce6b7fee96e6f10bdb331abd9678ef70491eee303b1b9594937"

      def install
        bin.install "mcpscanner-linux-arm64" => "mcpscanner"
      end
    else
      url "https://github.com/mcpscanner/cli/releases/download/v1.0.4/mcpscanner-linux-amd64"
      sha256 "d1c4b6af9fc6296c5dcedc0806733cadd1ee36d8224807dffc51cfa94bf15caa"

      def install
        bin.install "mcpscanner-linux-amd64" => "mcpscanner"
      end
    end
  end

  test do
    assert_match "MCP Scanner", shell_output("#{bin}/mcpscanner --version")
  end
end
