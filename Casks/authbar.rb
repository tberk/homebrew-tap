cask "authbar" do
  version "1.0.0"
  sha256 "5c405780cdbdc4c0257d02b4655c29dafbdf647117e03767d2900f2336c7120f"

  url "https://github.com/tberk/authbar/releases/download/v#{version}/AuthBar-#{version}.zip"
  name "AuthBar"
  desc "Menu bar TOTP authenticator with Touch ID and Google Authenticator import"
  homepage "https://github.com/tberk/authbar"

  # Updates come through `brew upgrade`; the app has no network access.
  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :golden_gate

  app "AuthBar.app"

  uninstall quit: "dev.tberk.AuthBar"

  # Secrets are in the Keychain and are intentionally not removed by zap.
  zap trash: [
    "~/Library/Application Scripts/dev.tberk.AuthBar",
    "~/Library/Containers/dev.tberk.AuthBar",
  ]
end
