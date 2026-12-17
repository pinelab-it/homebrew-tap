class Pcleaner < Formula
  desc "See and clean what developer tools, AI models and apps leave on your Mac"
  homepage "https://github.com/pinelab-it/pcleaner"
  version "0.1.0"
  license "GPL-3.0-or-later"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/pinelab-it/pcleaner/releases/download/v0.1.0/pcleaner-v0.1.0-aarch64-apple-darwin.tar.gz"
    sha256 "08e0d0c3e1a6d3aff6811ffbf03a74450a97eabe671bd58225d15db26b7dcb69"
  else
    url "https://github.com/pinelab-it/pcleaner/releases/download/v0.1.0/pcleaner-v0.1.0-x86_64-apple-darwin.tar.gz"
    sha256 "6b55c2699f0132e5eb51d63ced8b0e71fe12582f17995f99d93a8fac3d7baae0"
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
