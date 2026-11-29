# typed: strict
# frozen_string_literal: true

# Template of the Homebrew formula for eka-ls. The release workflow fills the
# @...@ fields with scripts/update-formula.sh and pushes the result to
# Formula/eka-ls.rb in alexlm78/homebrew-tap. The program installs as `eka`.
class EkaLs < Formula
  desc "Modern replacement for ls with GNU-compatible output"
  homepage "https://github.com/alexlm78/eka"
  version "0.5.17"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alexlm78/eka/releases/download/v0.5.17/eka-0.5.17-aarch64-apple-darwin.tar.gz"
      sha256 "088224ba8ddeb2e49bcfe75586ecfcb033909ec3347c2684699494783654a134"
    end
    on_intel do
      url "https://github.com/alexlm78/eka/releases/download/v0.5.17/eka-0.5.17-x86_64-apple-darwin.tar.gz"
      sha256 "d0b2052207ef764cdef8237f91c56f807cc1aff2751bfaaaf24ce669a3771cec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alexlm78/eka/releases/download/v0.5.17/eka-0.5.17-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b6ac51421727810eb3423026d62c637feb203197be670af9568674a90523ce98"
    end
    on_intel do
      url "https://github.com/alexlm78/eka/releases/download/v0.5.17/eka-0.5.17-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a9089945c94234df67f10ceec509464aa965f4d5d76ecbd10bc468a07fa7297f"
    end
  end

  def install
    bin.install "eka"
    man1.install "eka.1"
    bash_completion.install "completions/eka.bash" => "eka"
    zsh_completion.install "completions/_eka"
    fish_completion.install "completions/eka.fish"
  end

  test do
    (testpath/"a.txt").write("x")
    assert_match version.to_s, shell_output("#{bin}/eka --version")
    assert_equal "a.txt\n", shell_output("#{bin}/eka -1 #{testpath}")
  end
end
