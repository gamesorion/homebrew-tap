class Gamesorion < Formula
  desc "Upload browser games to Games Orion and prepare their releases"
  homepage "https://console.gamesorion.com/sdk/command-line"
  url "https://console.gamesorion.com/sdk/agent/orion-1.2.0.mjs"
  sha256 "b61ab934325f881e5f4b12b03e86e52a27bd5601c24cd1fe99cfd4f71aaebbab"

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
