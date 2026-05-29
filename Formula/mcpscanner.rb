class Mcpscanner < Formula
  desc "Security scanner for Model Context Protocol (MCP) servers"
  homepage "https://mcpscanner.dev"
  license "Apache-2.0"
  version "1.0.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mcpscanner/cli/releases/download/v1.0.1/mcpscanner-darwin-arm64"
      sha256 "ebbd45258d9d9d46221c7b8389ebda043deb04792844678f923eaf965b730630"

      def install
        bin.install "mcpscanner-darwin-arm64" => "mcpscanner"
      end
    else
      url "https://github.com/mcpscanner/cli/releases/download/v1.0.1/mcpscanner-darwin-amd64"
      sha256 "c3385e233aaa02d1bf3754ca76f56c1f45cbfd3524cbbcaad4d64697e0176624"

      def install
        bin.install "mcpscanner-darwin-amd64" => "mcpscanner"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mcpscanner/cli/releases/download/v1.0.1/mcpscanner-linux-arm64"
      sha256 "aa08cb85856b744cec6ff9c0f5ad20e56fbf491ed2688aa8fca478e2c20d675e"

      def install
        bin.install "mcpscanner-linux-arm64" => "mcpscanner"
      end
    else
      url "https://github.com/mcpscanner/cli/releases/download/v1.0.1/mcpscanner-linux-amd64"
      sha256 "384f0b2d283dac9b70fa0c68bcc3c205c763c52ff02febf7b118d95a5b394b90"

      def install
        bin.install "mcpscanner-linux-amd64" => "mcpscanner"
      end
    end
  end

  test do
    assert_match "MCP Scanner", shell_output("#{bin}/mcpscanner --version")
  end
end
