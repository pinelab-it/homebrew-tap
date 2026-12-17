class Pcleaner < Formula
  desc "See and clean what developer tools, AI models and apps leave on your Mac"
  homepage "https://github.com/pinelab-it/pcleaner"
  version "0.2.0"
  license "GPL-3.0-or-later"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/pinelab-it/pcleaner/releases/download/v0.2.0/pcleaner-v0.2.0-aarch64-apple-darwin.tar.gz"
    sha256 "6031fb772c76b7107e74267797a6783b66dc6859011c0e2c196216f71a08bac7"
  else
    url "https://github.com/pinelab-it/pcleaner/releases/download/v0.2.0/pcleaner-v0.2.0-x86_64-apple-darwin.tar.gz"
    sha256 "040c28fa3863a612265bdde05d3dc52271333673f16d5022f2d9ebc033945b9a"
  end

  def install
    bin.install "pcleaner"
    pkgshare.install "skill"
  end

  def caveats
    <<~TEXT
      Run `pcleaner` for the interactive screen, or `pcleaner --help`.

      Claude Code skill (optional):
        mkdir -p ~/.claude/skills && ln -sfn #{opt_pkgshare}/skill/pcleaner ~/.claude/skills/pcleaner
    TEXT
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pcleaner --version")
  end
end
