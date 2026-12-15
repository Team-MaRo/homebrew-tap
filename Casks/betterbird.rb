# version + sha256 values are maintained by .github/workflows/bump-betterbird.yml.
cask "betterbird" do
  arch arm: "-arm64"

  version "153.9.0esr-bb15"
  sha256 arm:   "9b6302babbdd0988145fa3e9d099d1149aab7e9e12ad57ebcd725ca4c9ad5a0f",
         intel: "3c6940b9419f2904339c0768423c04dd4bf89e8728e93ab69b78a2a08cc7077a"

  url "https://www.betterbird.eu/downloads/MacDiskImage/betterbird-#{version}.en-US.mac#{arch}.dmg"
  name "Betterbird"
  desc "Fine-tuned version of Mozilla Thunderbird"
  homepage "https://www.betterbird.eu/"

  depends_on :macos

  app "Betterbird.app"

  # Betterbird is not signed by Apple, so macOS would refuse to start it.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Betterbird.app"]
  end

  # Without ~/Library/Thunderbird: it holds the mail, and Thunderbird uses it too.
  zap trash: [
    "~/Library/Preferences/eu.betterbird.betterbird.plist",
    "~/Library/Preferences/org.mozilla.betterbird.plist", # up to 140
  ]
end
