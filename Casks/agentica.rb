cask "agentica" do
  arch arm: "arm64", intel: "x64"

  version "1.6.6"
  sha256 arm:   "ccf20b1a3b390a10a5ec6699ea3e447e8e0adc29a6f34ec0ef5c5a3e2598d3e2",
         intel: "740390b5dab64d8084a8346e60402a232c9d92ec2dcd39dd08bf4c43d0454f68"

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
