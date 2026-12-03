# typed: false
# frozen_string_literal: true

# version + sha256 values are maintained by
# .github/workflows/bump-cc-statusline.yml on each cc-statusline release. The
# download URLs interpolate #{version}, so a bump (which sets `version` to the
# source release's exact tag) moves the URL and its sha256 together — there's no
# `latest/download` window where the on-disk asset could mismatch the pinned sha.
#
# brew audit flags the explicit `version` as "redundant with version scanned
# from URL" on Linux (where the versionless asset name lets it read the version
# out of the URL path). The version is NOT redundant on macOS — the darwin asset
# names end in `arm64`/`amd64`, so URL scanning yields a wrong version (e.g.
# `64`) and the explicit stanza is required. The tap-syntax CI therefore audits
# with `--except=version` (see .github/workflows/tests.yml).
class CcStatusline < Formula
  desc "Customizable Claude Code statusline with rate-limit curves and context bar"
  homepage "https://github.com/Team-MaRo/cc-statusline"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Team-MaRo/cc-statusline/releases/download/#{version}/cc-statusline-darwin-arm64"
      sha256 "0c85d52d753c627babf96a24460a0f4fb78c91ee88a671405684cfacc3a3e937"
    end
    on_intel do
      url "https://github.com/Team-MaRo/cc-statusline/releases/download/#{version}/cc-statusline-darwin-amd64"
      sha256 "b803d84a39db1f2e953242aece098f6d4cb51eb0ceb980843a5e066f9adcd0b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Team-MaRo/cc-statusline/releases/download/#{version}/cc-statusline-linux-arm64-gnu"
      sha256 "ee8dca478307da66067728d431322e739ba17c50c6aec65ca062ed597bf12a17"
    end
    on_intel do
      url "https://github.com/Team-MaRo/cc-statusline/releases/download/#{version}/cc-statusline-linux-amd64-gnu"
      sha256 "3234248193bd5fe48417a0a085c29d014a0b922bf0b632e66bf68074272a4769"
    end
  end

  def install
    # The downloaded asset keeps its platform-suffixed name; install it as `cc-statusline`.
    bin.install Dir["cc-statusline-*"].first => "cc-statusline"
  end

  test do
    assert_match "cc-statusline", shell_output("#{bin}/cc-statusline --version")
  end
end
