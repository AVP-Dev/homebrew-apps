# Typed: false
# frozen_string_literal: true

class Akes < Formula
  desc "Self-hosted single-binary Personal AI Harness with memory, skills, MCP, and sandboxed execution"
  homepage "https://github.com/AVP-Dev/akes"
  version "0.4.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/AVP-Dev/akes/releases/download/v0.4.2/akes-darwin-arm64"
      sha256 "c74f6180d8bec3a91f969583e9f8f82508815f7f9eb33fe0afc5d2015d3c928b"

      def install
        bin.install "akes-darwin-arm64" => "akes"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/AVP-Dev/akes/releases/download/v0.4.2/akes-linux-arm64"
      sha256 "577e1bdb2099fee9ff7d3fb09798a7ef6d7170e3e65602ea1a1c5a3f38c41f2d"

      def install
        bin.install "akes-linux-arm64" => "akes"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/AVP-Dev/akes/releases/download/v0.4.2/akes-linux-amd64"
      sha256 "c4af4e7c51a14a9a3b0a91105c282fc59e28447011426bbc8e19fde8838e8269"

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
