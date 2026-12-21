# version + sha256 values are maintained by .github/workflows/bump-cc-statusline.yml.
cask "cc-statusline" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"
  libc = on_system_conditional linux: "-gnu"

  version "0.4.1"
  sha256 arm:          "13b19ac0242ed3a599dbc5457afb09fe43fc8e37d317613a52f3c6f1bae7db9d",
         intel:        "ab1d9da0544ccfbd066b8c24e953b9790a40e0a14c781c682f9be526bb4f6497",
         arm64_linux:  "4ebdcd364b77f9f9fa6b612ff1fc4aa8118a287bfbb1804620379ecb87eb773a",
         x86_64_linux: "9fe210aacb7ccb0d1d691ab7b7fd72a07a01f0d418b5acc83c3b841be47a877e"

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
