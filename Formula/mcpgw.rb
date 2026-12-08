class Mcpgw < Formula
  desc "Manage MCP servers across every client and gateway their traffic"
  homepage "https://emresimseeek.github.io/mcpgw/"
  version "0.6.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/emresimseeek/mcpgw/releases/download/v#{version}/mcpgw-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "32b3f50322d01295a5f2d90cf2df0cb5d160734636122cc20b331215329b491b"
    end
    on_intel do
      url "https://github.com/emresimseeek/mcpgw/releases/download/v#{version}/mcpgw-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "35053fa2246a97481dce2bec66bf4c6a1330f7c6aff48384094828421890d58c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/emresimseeek/mcpgw/releases/download/v#{version}/mcpgw-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4ffdd1b1df751335cce148ecf59dff95fade58e95ce21ca4139a370c35038c8f"
    end
    on_arm do
      # 0.4.1 shipped no linux arm64 build; the release bumper fills this in at the next release.
      url "https://github.com/emresimseeek/mcpgw/releases/download/v#{version}/mcpgw-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "73181e96c80bc0f52b92a756aa0b789bd2700afc1a3d6d3afae5be2ff5ef3981"
    end
  end

  def install
    bin.install "mcpgw"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcpgw --version")
  end
end
