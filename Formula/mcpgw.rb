class Mcpgw < Formula
  desc "Manage MCP servers across every client and gateway their traffic"
  homepage "https://emresimseeek.github.io/mcpgw/"
  version "0.6.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/emresimseeek/mcpgw/releases/download/v#{version}/mcpgw-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "5ba87d76ba1bc2b8801bc40f9dc7d374d89f4e3f1190d2d51b155b73f02fef9d"
    end
    on_intel do
      url "https://github.com/emresimseeek/mcpgw/releases/download/v#{version}/mcpgw-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "919d145a934b4223dfcd462048f313667c4cb06e99f3b2e56d7cb1fd98925745"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/emresimseeek/mcpgw/releases/download/v#{version}/mcpgw-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d7f41a7e4c264f04c818468822aa08b7ffecd41bff27f451f0041beb5d156755"
    end
    on_arm do
      # 0.4.1 shipped no linux arm64 build; the release bumper fills this in at the next release.
      url "https://github.com/emresimseeek/mcpgw/releases/download/v#{version}/mcpgw-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "73d9e6b19ee162afe805e2251c910f05e9be46aae1c49e843aefe514b208c514"
    end
  end

  def install
    bin.install "mcpgw"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcpgw --version")
  end
end
