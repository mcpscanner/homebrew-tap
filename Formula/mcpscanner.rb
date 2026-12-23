class Mcpscanner < Formula
  desc "Security scanner for Model Context Protocol (MCP) servers"
  homepage "https://mcpscanner.dev"
  license "Apache-2.0"
  version "1.0.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mcpscanner/cli/releases/download/v1.0.2/mcpscanner-darwin-arm64"
      sha256 "554e81a9e8d45a0d9c5f111e69d166788eeab7fc45aaf50e7c64811fbf9ffd37"

      def install
        bin.install "mcpscanner-darwin-arm64" => "mcpscanner"
      end
    else
      url "https://github.com/mcpscanner/cli/releases/download/v1.0.2/mcpscanner-darwin-amd64"
      sha256 "95dfd604d1f81f91b52ebba2af96598e563ec44d16b8c4532d3a277ac0b509d4"

      def install
        bin.install "mcpscanner-darwin-amd64" => "mcpscanner"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mcpscanner/cli/releases/download/v1.0.2/mcpscanner-linux-arm64"
      sha256 "6dfc9b17613767b06861657184394e719c60d65a9eafd2d2dace6ea3cffbd5b9"

      def install
        bin.install "mcpscanner-linux-arm64" => "mcpscanner"
      end
    else
      url "https://github.com/mcpscanner/cli/releases/download/v1.0.2/mcpscanner-linux-amd64"
      sha256 "e8dcbd644e30d80d496bc416117e644da39d21694da08f4c3f3e74ffc38e8f08"

      def install
        bin.install "mcpscanner-linux-amd64" => "mcpscanner"
      end
    end
  end

  test do
    assert_match "MCP Scanner", shell_output("#{bin}/mcpscanner --version")
  end
end
