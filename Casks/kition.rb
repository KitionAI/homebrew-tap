cask "kition" do
  arch arm: "arm64", intel: "x64"

  version "0.2.2026122908"
  sha256 arm:   "776a81bbb020604c71436799ec973a58d0651ab3a5ec92e2f79a7a9c7e96c800",
         intel: "61232ff97aed9b546664db725065ff4b362498d2c54a4960a589daec2d392afa"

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
