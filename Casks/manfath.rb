cask "manfath" do
  version "1.0.0"
  sha256 "0fc7e5d61236335fe7eac9b1054fed395e74c238dece53a665fcafcf62271644"

  url "https://github.com/Dnymte/manfath/releases/download/v#{version}/Manfath-#{version}.dmg",
      verified: "github.com/Dnymte/manfath/"
  name "Manfath"
  desc "Menu bar app for monitoring localhost ports"
  homepage "https://manfath.dev"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Manfath.app"

  zap trash: [
    "~/Library/Application Support/Manfath",
    "~/Library/Caches/com.manfath.app",
    "~/Library/HTTPStorages/com.manfath.app",
    "~/Library/Preferences/com.manfath.app.plist",
    "~/Library/Saved Application State/com.manfath.app.savedState",
  ]
end
