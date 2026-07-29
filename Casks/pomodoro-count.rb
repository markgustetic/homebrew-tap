# Template for the Homebrew cask. The release workflow substitutes 1.1.0
# and 268d247ce3de644e60286db7a6258ad1ad607f1ad7bf487f4ef80ac2b2865d54 and pushes the result to markgustetic/homebrew-tap as
# Casks/pomodoro-count.rb. Don't edit the copy in the tap by hand — edit this.
cask "pomodoro-count" do
  version "1.1.0"
  sha256 "268d247ce3de644e60286db7a6258ad1ad607f1ad7bf487f4ef80ac2b2865d54"

  url "https://github.com/markgustetic/pomodoro-count/releases/download/v#{version}/PomodoroCount-#{version}.zip"
  name "Pomodoro Count"
  desc "Menu bar app that counts pomodoros you finish on external hardware"
  homepage "https://github.com/markgustetic/pomodoro-count"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself through Sparkle. Without this, Homebrew also thinks
  # it owns upgrades: `brew upgrade` would reinstall over a copy Sparkle had
  # already moved on, and the two would fight. With it, brew leaves upgrades
  # alone unless asked with --greedy.
  auto_updates true

  depends_on macos: :sonoma

  app "Pomodoro Count.app"

  uninstall quit: "com.markg.pomodorocount"

  zap trash: [
    "~/Library/Application Support/PomodoroCount",
  ]

  caveats <<~EOS
    Pomodoro Count is not signed with an Apple Developer ID, so macOS quarantines
    it and refuses the first launch. Clear the quarantine flag once:

      xattr -dr com.apple.quarantine "/Applications/Pomodoro Count.app"

    Or install without quarantine in the first place:

      brew install --cask --no-quarantine markgustetic/tap/pomodoro-count

    The app lives in the menu bar and has no Dock icon — look top-right after
    launching it.
  EOS
end
