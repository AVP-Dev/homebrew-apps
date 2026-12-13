# Typed: false
# frozen_string_literal: true

class Akes < Formula
  desc "Self-hosted single-binary Personal AI Harness with memory, skills, MCP, and sandboxed execution"
  homepage "https://github.com/AVP-Dev/akes"
  version "0.9.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/AVP-Dev/akes/releases/download/v0.9.12/akes-darwin-arm64"
      sha256 "bf96a1a2d0f229ae75d63fccface12eba91c807ab64552e89a909f5e7927f862"

      def install
        bin.install "akes-darwin-arm64" => "akes"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/AVP-Dev/akes/releases/download/v0.9.12/akes-linux-arm64"
      sha256 "6cc37b69af3995afb06dbc556a073e9c3622db8cdfb315759b68941f7ae4ff09"

      def install
        bin.install "akes-linux-arm64" => "akes"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/AVP-Dev/akes/releases/download/v0.9.12/akes-linux-amd64"
      sha256 "5fedf4f3410c89e12bd546438ab1e1d814605669d12d73b0ea486a2d2a386024"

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
