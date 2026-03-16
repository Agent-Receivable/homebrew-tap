class AgentReceivable < Formula
  desc "Accounts receivable for AI agents — invoicing, collections, and payments. Built for agents like Claude Code, OpenClaw, and others."
  homepage "https://agentreceivable.com"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Agent-Receivable/cli/releases/download/v0.1.0/agent-receivable-0.1.0-darwin-arm64.tar.gz"
      sha256 "5db4469486314bc94fb8b017ec1506499229e0e02a0a37fc94cbf8a7421a0f59"
    end
    on_intel do
      url "https://github.com/Agent-Receivable/cli/releases/download/v0.1.0/agent-receivable-0.1.0-darwin-amd64.tar.gz"
      sha256 "c382f0b7fead48bab953fc8b070c154c14cd0d4c162622722ade3235c1d23dd0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Agent-Receivable/cli/releases/download/v0.1.0/agent-receivable-0.1.0-linux-arm64.tar.gz"
      sha256 "c0022c25923dd48b159fccd24875b60cf58955e50d0827e2e17fe6679094c0ee"
    end
    on_intel do
      url "https://github.com/Agent-Receivable/cli/releases/download/v0.1.0/agent-receivable-0.1.0-linux-amd64.tar.gz"
      sha256 "8fb1360b659088cd504e15d59854dccb4bcdd7033f8fc555f7b3a84ba8a998dc"
    end
  end

  def install
    bin.install "agent-receivable"
  end

  test do
    system "#{bin}/agent-receivable", "version"
  end
end
