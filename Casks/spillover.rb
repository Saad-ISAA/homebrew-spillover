# Homebrew cask for Spillover. scripts/release.sh fills in the version and checksum and writes
# dist/release/spillover.rb; copy that file to Casks/spillover.rb in the tap repository
# (github.com/Saad-ISAA/homebrew-spillover).
cask "spillover" do
  version "0.1.30"
  sha256 "d263367635642ca612ac6b0c2d15cc7bb884767254e789af9830c4abfb728266"

  url "https://github.com/Saad-ISAA/spillover/releases/download/v#{version}/Spillover-#{version}.dmg"
  name "Spillover"
  desc "Gives each folder, window and terminal its own Claude subscription"
  homepage "https://github.com/Saad-ISAA/spillover"

  depends_on macos: :sonoma

  app "Spillover.app"
  binary "#{appdir}/Spillover.app/Contents/Helpers/spillover"

  uninstall quit: "app.spillover.menubar"

  zap trash: "~/Library/Preferences/app.spillover.menubar.plist"

  caveats <<~EOS
    Before uninstalling, open Spillover and choose Setup > Undo all changes so your editor and
    shell settings are restored. Your accounts in ~/.spillover are kept; delete that folder
    yourself if you no longer need them.
  EOS
end
