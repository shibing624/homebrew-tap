cask "agentica" do
  arch arm: "arm64", intel: "x64"

  version "1.6.3"
  sha256 arm:   "8d481c9100864138667df3e9c79e891895540ae8876e89ab76feebe004c3cef4",
         intel: "6ab1fa388057417f2e193537bd2450ebc082d36eeedaeee3c1bc973bbba56424"

  url "https://github.com/shibing624/agentica/releases/download/v#{version}/agentica-desktop-darwin-#{arch}.dmg",
      verified: "github.com/shibing624/agentica/"
  name "Agentica"
  desc "Local AI agent workbench with bundled Python runtime"
  homepage "https://shibing624.github.io/agentica/desktop/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "Agentica.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args:         ["-dr", "com.apple.quarantine", "#{appdir}/Agentica.app"],
                   must_succeed: false
  end

  uninstall quit: "io.github.shibing624.agentica"

  zap trash: [
    "~/Library/Application Support/Agentica",
    "~/Library/Caches/io.github.shibing624.agentica",
    "~/Library/Caches/io.github.shibing624.agentica.ShipIt",
    "~/Library/Preferences/io.github.shibing624.agentica.plist",
    "~/Library/Saved Application State/io.github.shibing624.agentica.savedState",
  ]

  caveats <<~EOS
    Agentica Desktop is currently unsigned (without Apple notarization).
    Quarantine attributes are cleared automatically during installation.

    User data (~/.agentica) is shared with the CLI/Web gateway and is kept on uninstall.
  EOS
end
