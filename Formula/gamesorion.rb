class Gamesorion < Formula
  desc "Upload browser games to Games Orion and prepare their releases"
  homepage "https://console.gamesorion.com/sdk/command-line"
  url "https://console.gamesorion.com/sdk/agent/orion-1.4.0.mjs"
  sha256 "8890453f33a16d575318b1d2e67104384fea6ce3d0f3efce23cdaae123c15f5a"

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
