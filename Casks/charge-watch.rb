cask "charge-watch" do
  version "0.3.1"
  sha256 "c45a1c55b3b51b5d68d5db592adb2a2b786e601308b26bd259919ca681ef538f"

  url "https://github.com/maksimovic/charge-watch/releases/download/v#{version}/ChargeWatch-#{version}.dmg"
  name "Charge Watch"
  desc "Menu bar app that warns when a Mac is plugged in but not really charging"
  homepage "https://github.com/maksimovic/charge-watch"

  depends_on macos: :ventura

  app "Charge Watch.app"

  uninstall quit: "io.github.maksimovic.chargewatch"

  zap trash: "~/Library/Containers/io.github.maksimovic.chargewatch"

  caveats <<~EOS
    Charge Watch is not signed with an Apple Developer ID, so macOS blocks its
    first open. Click Open Anyway under System Settings > Privacy & Security, or run:
      xattr -d com.apple.quarantine "#{appdir}/Charge Watch.app"
  EOS
end
