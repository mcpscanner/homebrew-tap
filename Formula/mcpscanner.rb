class Mcpscanner < Formula
  desc "Security scanner for Model Context Protocol (MCP) servers"
  homepage "https://mcpscanner.dev"
  license "Apache-2.0"
  version "1.0.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mcpscanner/cli/releases/download/v1.0.3/mcpscanner-darwin-arm64"
      sha256 "980f4da0b15890062e0608abd90273dd1c28807a3caf139df7ca91503e61a48e"

      def install
        bin.install "mcpscanner-darwin-arm64" => "mcpscanner"
      end
    else
      url "https://github.com/mcpscanner/cli/releases/download/v1.0.3/mcpscanner-darwin-amd64"
      sha256 "89c1ed44dafdc4d398a09eeab9f8ae9541f747f1855622cee793fdf8ca6d1f56"

      def install
        bin.install "mcpscanner-darwin-amd64" => "mcpscanner"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mcpscanner/cli/releases/download/v1.0.3/mcpscanner-linux-arm64"
      sha256 "67f05ad26330c0ce5cd168ce34729718994930f3f216f1384c7fea9b67602786"

      def install
        bin.install "mcpscanner-linux-arm64" => "mcpscanner"
      end
    else
      url "https://github.com/mcpscanner/cli/releases/download/v1.0.3/mcpscanner-linux-amd64"
      sha256 "977a5fa6a2076793e250a1661137f58c22fd5315457eb303cf5890bc94694d72"

      def install
        bin.install "mcpscanner-linux-amd64" => "mcpscanner"
      end
    end
  end

  test do
    assert_match "MCP Scanner", shell_output("#{bin}/mcpscanner --version")
  end
end
