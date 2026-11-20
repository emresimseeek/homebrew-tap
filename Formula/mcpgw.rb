class Mcpgw < Formula
  desc "Manage MCP servers across every client and gateway their traffic"
  homepage "https://kennywillbe.github.io/mcpgw/"
  version "0.5.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/kennywillbe/mcpgw/releases/download/v#{version}/mcpgw-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "f6c1c5165004ac6f1ddee9964f90cbf45009589389812321d3a3ef9d702e80ab"
    end
    on_intel do
      url "https://github.com/kennywillbe/mcpgw/releases/download/v#{version}/mcpgw-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "85860786bf6cb633fb68b303c76988e1eaa3265a5922c5c012f2fb217ce2640b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kennywillbe/mcpgw/releases/download/v#{version}/mcpgw-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a19ef412732921124885308e67b46e5e067f002536ef861b9187a6e6045b07b8"
    end
    on_arm do
      # 0.4.1 shipped no linux arm64 build; the release bumper fills this in at the next release.
      url "https://github.com/kennywillbe/mcpgw/releases/download/v#{version}/mcpgw-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1c9a6bf48cfb6bb14de236099dba9ebb5b1ae16f6cde35e1c105f49f94be0849"
    end
  end

  def install
    bin.install "mcpgw"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcpgw --version")
  end
end
