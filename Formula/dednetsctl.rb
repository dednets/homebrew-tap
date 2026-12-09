# Generated from apps/homebrew-tap/Formula/dednetsctl.rb.tmpl in the DedNets
# monorepo by scripts/sync-homebrew-tap.sh. Do not edit in the tap.
class Dednetsctl < Formula
  desc "Manage DedNets hosts, public URLs, and the MCP server for AI agents"
  homepage "https://dednets.com"
  version "0.17.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://releases.dednets.com/cli/v0.17.0/dednetsctl-0.17.0-darwin-arm64.tar.gz"
      sha256 "2d7284fff4343b9fe4966998387f6400ce322df73dc9fe9ee633deb7da0ca556"
    end
    on_intel do
      url "https://releases.dednets.com/cli/v0.17.0/dednetsctl-0.17.0-darwin-amd64.tar.gz"
      sha256 "220bf96784988f971ff44d2f812ba1907c3c9781ca0ff31b402e9086f0503ef2"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.dednets.com/cli/v0.17.0/dednetsctl-0.17.0-linux-arm64.tar.gz"
      sha256 "4e1dccc0945a3ef9964ef61eb4245eb38707c6d698e3c57ee4b9e0370e1afcbd"
    end
    on_intel do
      url "https://releases.dednets.com/cli/v0.17.0/dednetsctl-0.17.0-linux-amd64.tar.gz"
      sha256 "0a3178e3db8d20ed7fc0509ed2f578414af0e83dc6b1335195cb58ffe4064787"
    end
  end

  def install
    bin.install "dednetsctl"
  end

  def caveats
    <<~EOS
      Point dednetsctl at your Console and give it a token:

        export DEDNETS_CONSOLE=https://console.dednets.com
        export DEDNETS_TOKEN=...   # Console > Settings > API tokens

      Then wire an AI agent to it with:  dednetsctl mcp
      Guide: https://dednets.com/automation/ai-agent/

      This formula pins one CLI version. If the MCP server warns on stderr that
      the CLI and the Console disagree, run:  brew upgrade dednetsctl
      (or use "npx -y @dednets/mcp", which follows your Console automatically).
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dednetsctl version")
  end
end
