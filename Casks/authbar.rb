cask "authbar" do
  version "1.4.0"
  sha256 "48acf96bba64218c2abef86c370f6bc663140c2f02f5d397bf560da6867b0f11"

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
