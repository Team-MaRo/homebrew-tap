# version + sha256 values are maintained by .github/workflows/bump-cc-statusline.yml.
cask "cc-statusline" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"
  libc = on_system_conditional linux: "-gnu"

  version "0.3.0"
  sha256 arm:          "0c85d52d753c627babf96a24460a0f4fb78c91ee88a671405684cfacc3a3e937",
         intel:        "b803d84a39db1f2e953242aece098f6d4cb51eb0ceb980843a5e066f9adcd0b9",
         arm64_linux:  "ee8dca478307da66067728d431322e739ba17c50c6aec65ca062ed597bf12a17",
         x86_64_linux: "3234248193bd5fe48417a0a085c29d014a0b922bf0b632e66bf68074272a4769"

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
