# Generated from apps/homebrew-tap/Formula/dednetsctl.rb.tmpl in the DedNets
# monorepo by scripts/sync-homebrew-tap.sh. Do not edit in the tap.
class Dednetsctl < Formula
  desc "Manage DedNets hosts, public URLs, and the MCP server for AI agents"
  homepage "https://dednets.com"
  version "0.14.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://releases.dednets.com/cli/v0.14.8/dednetsctl-0.14.8-darwin-arm64.tar.gz"
      sha256 "1539404d6d32e16fc3055f59e2f9fbcbab6c727a55e9262c2fb0e13a78de17a2"
    end
    on_intel do
      url "https://releases.dednets.com/cli/v0.14.8/dednetsctl-0.14.8-darwin-amd64.tar.gz"
      sha256 "9c0b68f2bb68e19266af03aedc5242e8181d6b0aa417f697c433bcf443632f43"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.dednets.com/cli/v0.14.8/dednetsctl-0.14.8-linux-arm64.tar.gz"
      sha256 "399491aecfb01ac746d0c2167415f2f7adf030f37ff42e9bcf170b389efdf691"
    end
    on_intel do
      url "https://releases.dednets.com/cli/v0.14.8/dednetsctl-0.14.8-linux-amd64.tar.gz"
      sha256 "05a4f26f1f0f84f606b80b488ed94305e7089b43c6896bb2d2d89c978d930ac8"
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
      Guide: https://docs.dednets.com/automation/ai-agent/

      This formula pins one CLI version. If the MCP server warns on stderr that
      the CLI and the Console disagree, run:  brew upgrade dednetsctl
      (or use "npx -y @dednets/mcp", which follows your Console automatically).
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dednetsctl version")
  end
end
