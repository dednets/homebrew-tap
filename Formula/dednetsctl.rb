# Generated from apps/homebrew-tap/Formula/dednetsctl.rb.tmpl in the DedNets
# monorepo by scripts/sync-homebrew-tap.sh. Do not edit in the tap.
class Dednetsctl < Formula
  desc "Manage DedNets hosts, public URLs, and the MCP server for AI agents"
  homepage "https://dednets.com"
  version "0.14.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://releases.dednets.com/cli/v0.14.9/dednetsctl-0.14.9-darwin-arm64.tar.gz"
      sha256 "3a162dde5e6666bd41bc448f41338379ff68066f979a37ce52d5e8af22fb32ef"
    end
    on_intel do
      url "https://releases.dednets.com/cli/v0.14.9/dednetsctl-0.14.9-darwin-amd64.tar.gz"
      sha256 "895399c6549891c6fe1fbfaf44a5613b604bba283b64064ada9512720fcc85af"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.dednets.com/cli/v0.14.9/dednetsctl-0.14.9-linux-arm64.tar.gz"
      sha256 "07b0065b379f007f4a4d01e35d2e6946f816bf23600c79545062f8bccdc8ef80"
    end
    on_intel do
      url "https://releases.dednets.com/cli/v0.14.9/dednetsctl-0.14.9-linux-amd64.tar.gz"
      sha256 "2129d7e2649fd85fad401e75b7409b8704d85893cb904bf93a034b48fe58b908"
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
