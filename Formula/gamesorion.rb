class Gamesorion < Formula
  desc "Upload browser games to Games Orion and prepare their releases"
  homepage "https://console.gamesorion.com/sdk/command-line"
  url "https://console.gamesorion.com/sdk/agent/orion-1.3.0.mjs"
  sha256 "14fbf4b6dbff339b42355fd715b2cbcdeed809a644e5499f2a98e4290ee87d7c"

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
