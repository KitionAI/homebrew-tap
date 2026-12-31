cask "kition" do
  arch arm: "arm64", intel: "x64"

  version "0.2.2026123007"
  sha256 arm:   "beae664356c28bbbc2be683c466ccb236c19f0897bcac599888544985e17c2ee",
         intel: "c5708dc499ab9613283811dc47b3cde412507748268f1eb53cfc0f41ebb41fbd"

  url "https://github.com/KitionAI/kition/releases/download/v#{version}/Kition-#{version}-macos-#{arch}.dmg"
  name "Kition"
  desc "Documents, data tables, and AI agents in one workspace"
  homepage "https://kition.ai/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Kition.app"

  uninstall quit: "com.kition.desktop"

  # `~/Library/Application Support/Kition` also has the person's own files (`workspace`, `uploads`,
  # `exports`), so the folder itself is not listed.
  zap trash: [
    "~/.kition/desktop",
    "~/.kition/kits/host.json",
    "~/Library/Application Support/Kition/data",
    "~/Library/Application Support/Kition/installation.json",
    "~/Library/Application Support/Kition/kition.desktop.state.v1.json",
    "~/Library/Application Support/Kition/kition.desktop.state.v1.lock",
    "~/Library/Application Support/Kition/open-windows",
    "~/Library/Application Support/Kition/secrets",
    "~/Library/Application Support/Kition/view-state",
    "~/Library/Application Support/Kition/workspace-window-profiles",
    "~/Library/Application Support/Kition/workspaces.json",
    "~/Library/Caches/com.kition.desktop",
    "~/Library/Caches/Kition",
    "~/Library/Logs/Kition",
    "~/Library/Preferences/com.kition.desktop.plist",
    "~/Library/WebKit/com.kition.desktop",
  ]
end
