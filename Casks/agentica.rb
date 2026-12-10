cask "agentica" do
  arch arm: "arm64", intel: "x64"

  version "1.6.5"
  sha256 arm:   "20e6ce8612b0cf918dae1ca900b05044d1f51e23b9cd22b7f7f0e09988fda7b5",
         intel: "fd23506d45da46f817cac35eb71dbdda5a952b51bb272792a7c307a9bf00e9c2"

  url "https://github.com/shibing624/agentica/releases/download/v#{version}/agentica-desktop-darwin-#{arch}.dmg"
  name "Agentica"
  desc "Local AI agent workbench with bundled Python runtime"
  homepage "https://shibing624.github.io/agentica/desktop/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Agentica.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Agentica.app"],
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
