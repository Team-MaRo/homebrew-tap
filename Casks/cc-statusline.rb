# version + sha256 values are maintained by .github/workflows/bump-cc-statusline.yml.
cask "cc-statusline" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"
  libc = on_system_conditional linux: "-gnu"

  version "0.4.0"
  sha256 arm:          "d8182c85b8dca341c2af8364d29c20e451242292f9243913ec2a351eaa7fd1ed",
         intel:        "7985527116e73e24e73c2abaea7788098e87d51a6a05834b4410a81b37a0c902",
         arm64_linux:  "7b7b4aecac23b2982243c5a206ada64612e6a9dee32a81d16512607530aae7e5",
         x86_64_linux: "71b8b37b6bbcd20c0d5541a3cedf10499fa30c4630ce265fbb2b7e682d7238dd"

  # The binary is not notarized by Apple, so macOS would refuse to start it.
  on_macos do
    postflight_steps do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
    end
  end

  url "https://github.com/Team-MaRo/cc-statusline/releases/download/#{version}/cc-statusline-#{os}-#{arch}#{libc}"
  name "cc-statusline"
  desc "Customizable Claude Code statusline with rate-limit curves and context bar"
  homepage "https://github.com/Team-MaRo/cc-statusline"

  binary "cc-statusline-#{os}-#{arch}#{libc}", target: "cc-statusline"
end
