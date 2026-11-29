cask "hyperself-companion" do
  version "2026.11.13"
  sha256 "39e8e640dd0a467b5e16a7486e05fcf88e3df94eef702d5d02c3b357e89dacc3"

  url "https://github.com/gustawdaniel/brain-companion/releases/download/v#{version}/Brain.Companion_#{version}_universal.dmg",
      verified: "github.com/gustawdaniel/brain-companion/"
  name "Hyperself Companion"
  desc "Voice recording and telemetry companion for hyperself.dev"
  homepage "https://hyperself.dev"

  app "Brain Companion.app", target: "Hyperself Companion.app"

  zap trash: [
    "~/Library/Application Support/dev.hyperself.companion",
    "~/Library/Preferences/dev.hyperself.companion.plist",
  ]
end
