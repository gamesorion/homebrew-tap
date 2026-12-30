class Gamesorion < Formula
  desc "Upload browser games to Games Orion and prepare their releases"
  homepage "https://console.gamesorion.com/sdk/command-line"
  url "https://console.gamesorion.com/sdk/agent/orion-1.9.1.mjs"
  sha256 "88ba36497efe917717698da166d5e9e90c5d9d4aaf92a8fce32d794e8f13be16"

  depends_on "node"

  def install
    libexec.install "orion-#{version}.mjs" => "orion.mjs"
    (bin/"orion").write <<~SH
      #!/bin/sh
      exec "#{formula_opt_bin("node")}/node" "#{libexec}/orion.mjs" "$@"
    SH
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/orion --version").strip
  end
end
