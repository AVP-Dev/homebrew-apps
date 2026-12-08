# Typed: false
# frozen_string_literal: true

class Akes < Formula
  desc "Self-hosted single-binary Personal AI Harness with memory, skills, MCP, and sandboxed execution"
  homepage "https://github.com/AVP-Dev/akes"
  version "0.6.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/AVP-Dev/akes/releases/download/v0.6.2/akes-darwin-arm64"
      sha256 "1c1571a750fd6d64ec4679b17b472484d9663ea823b9522681e34390cad3c6bf"

      def install
        bin.install "akes-darwin-arm64" => "akes"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/AVP-Dev/akes/releases/download/v0.6.2/akes-linux-arm64"
      sha256 "02310cf56aaa1ceb9e94e3af61a4896ffb5e1be592dfa97e29c2bc2c52c9fd23"

      def install
        bin.install "akes-linux-arm64" => "akes"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/AVP-Dev/akes/releases/download/v0.6.2/akes-linux-amd64"
      sha256 "333d228b400e15a2f42a8d2e39dc1d4e7841cdc051ce3cf7b7946b512cade8dc"

      def install
        bin.install "akes-linux-amd64" => "akes"
      end
    end
  end

  def caveats
    <<~EOS
      Quick start:
        akes doctor --config akes.yaml
        akes serve --config akes.yaml
    EOS
  end

  test do
    (testpath/"akes.yaml").write <<~YAML
      server:
        listen_addr: "127.0.0.1:0"
      storage:
        db_path: "#{testpath}/data/akes.db"
    YAML
    assert_match "AKES Doctor v#{version}", shell_output("#{bin}/akes doctor --config #{testpath}/akes.yaml")
  end
end
