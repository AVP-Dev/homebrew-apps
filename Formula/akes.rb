# Typed: false
# frozen_string_literal: true

class Akes < Formula
  desc "Self-hosted single-binary Personal AI Harness with memory, skills, MCP, and sandboxed execution"
  homepage "https://github.com/AVP-Dev/akes"
  version "0.7.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/AVP-Dev/akes/releases/download/v0.7.5/akes-darwin-arm64"
      sha256 "e73cb7b3637fdaaf4158eb074fac5115e8ad45ff5ef32b16a035f78c57067373"

      def install
        bin.install "akes-darwin-arm64" => "akes"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/AVP-Dev/akes/releases/download/v0.7.5/akes-linux-arm64"
      sha256 "e012f9fa2bfd93b0eaaf4a78e25fcf28d39c228f69a1f5b28fc5070c8fd119dc"

      def install
        bin.install "akes-linux-arm64" => "akes"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/AVP-Dev/akes/releases/download/v0.7.5/akes-linux-amd64"
      sha256 "9721b6aaa620e573141bda416af871802453cd6179478a069fbdcee0d890a4b3"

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
