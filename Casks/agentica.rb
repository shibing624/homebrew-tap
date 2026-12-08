cask "agentica" do
  arch arm: "arm64", intel: "x64"

  version "1.6.4"
  sha256 arm:   "4499c8303540fc3a66696ead701e41ff38e82697d608c77fca82ffb2254dc9a2",
         intel: "22592f9fdf7918bb9de776d87c108ab1c4cf671fa30913ca118a76fc38cc9076"

  url "https://github.com/shibing624/agentica/releases/download/v#{version}/agentica-desktop-darwin-#{arch}.dmg"
  name "Agentica"
  desc "Local AI agent workbench with bundled Python runtime"
  homepage "https://shibing624.github.io/agentica/desktop/"

  livecheck do
    url :url
    strategy :github_latest
  end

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
