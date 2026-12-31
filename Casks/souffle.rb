cask "souffle" do
  version "0.24.0"
  sha256 "656dc4159f76a7120bb96a2f2e569791fcab082d83d0fe92b2980501f7a2559f"

  url "https://github.com/damione1/souffle/releases/download/v#{version}/Souffle.dmg"
  name "Soufflé"
  desc "Private, local, on-device speech-to-text app"
  homepage "https://github.com/damione1/souffle"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  depends_on macos: :ventura
  depends_on arch: :arm64

  app "Soufflé.app"
  binary "#{appdir}/Soufflé.app/Contents/MacOS/souffle"

  zap trash: [
    "~/Library/Application Support/com.souffle.desktop",
    "~/Library/Caches/com.souffle.desktop",
    "~/Library/HTTPStorages/com.souffle.desktop",
    "~/Library/Preferences/com.souffle.desktop.plist",
    "~/Library/Saved Application State/com.souffle.desktop.savedState",
    "~/Library/WebKit/com.souffle.desktop",
  ]
end
