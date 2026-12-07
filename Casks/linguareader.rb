cask "linguareader" do
  version "1.4.2"
  sha256 "83a28fbd7660804a858f15da79e14b488e3fa740d71859794e45c4a196425ca6"

  url "https://github.com/yusufdinc974/LinguaReader/releases/download/v#{version}/LinguaReader-#{version}-arm64.dmg"
  name "LinguaReader"
  desc "Read books, PDFs, manga and scans in a language you are learning"
  homepage "https://linguareader.com.tr/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "LinguaReader.app"

  # LinguaReader is ad-hoc signed but not notarized by Apple yet, so macOS
  # Gatekeeper refuses to open it while the download quarantine flag is set.
  # This removes that flag from LinguaReader.app only. It is the only command
  # this cask runs.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/LinguaReader.app"]
  end

  uninstall quit: "com.linguareader.app"

  zap trash: [
    "~/Library/Application Support/LinguaReader",
    "~/Library/Logs/LinguaReader",
    "~/Library/Preferences/com.linguareader.app.plist",
    "~/Library/Saved Application State/com.linguareader.app.savedState",
  ]

  caveats <<~EOS
    LinguaReader is not notarized by Apple yet. This cask removes the
    quarantine flag from LinguaReader.app so macOS lets it open.
  EOS
end
