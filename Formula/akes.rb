# Typed: false
# frozen_string_literal: true

class Akes < Formula
  desc "Self-hosted single-binary Personal AI Harness with memory, skills, MCP, and sandboxed execution"
  homepage "https://github.com/AVP-Dev/akes"
  version "0.9.19"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/AVP-Dev/akes/releases/download/v0.9.19/akes-darwin-arm64"
      sha256 "77ff17fe72226a879cec50b9ae4b979f863c463572510bd3f7f98db502c28e31"

      def install
        bin.install "akes-darwin-arm64" => "akes"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/AVP-Dev/akes/releases/download/v0.9.19/akes-linux-arm64"
      sha256 "0ad23de62201b632023dbb32e1c2829637777bec1757b3009f714a7cf71a017a"

      def install
        bin.install "akes-linux-arm64" => "akes"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/AVP-Dev/akes/releases/download/v0.9.19/akes-linux-amd64"
      sha256 "73c9d2bbeb0abcba6c95e62a24d39c33db9e916be851e4f093d20781df34f7bd"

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
