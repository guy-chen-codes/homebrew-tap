cask "dualsub" do
  version "2.0.2"
  sha256 "aa4bc6e7b12283c3f135fae8ac00d13f0a6db8a8d152588fa352f11c47018e9e"

  url "https://github.com/bonigarcia/dualsub/releases/download/v#{version}/DualSub-#{version}.dmg",
      verified: "github.com/bonigarcia/dualsub/"
  name "DualSub"
  desc "Bilingual subtitles maker"
  homepage "https://bonigarcia.dev/dualsub/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "DualSub.app"

  caveats <<~EOS
    #{token} is not signed with a paid certificate. If macOS blocks it on first launch, right-click the app and choose Open.
  EOS
end
