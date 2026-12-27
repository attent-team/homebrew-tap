cask "signalbox" do
  version "0.1.0,1840"
  sha256 "6534281a949710c23df335e08aa652729ece0c1bc3469b81c2bfb92812dd5cc2"

  url "https://github.com/signalbox-team/signalbox/releases/download/stable-#{version.csv.second}/signalbox-macos.zip"
  name "Signalbox"
  desc "Inbox for your notifications, tasks and code reviews"
  homepage "https://github.com/signalbox-team/signalbox"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Signalbox.app"

  caveats <<~EOS
    Signalbox isn't checked by Apple, so macOS blocks it the first time:
      1. Open Signalbox. macOS says it can't check it: press Done.
      2. Open System Settings > Privacy & Security and scroll down to Security.
      3. Next to Signalbox, press Open Anyway and confirm.
      4. Open Signalbox again. macOS doesn't ask next time.
  EOS
end
