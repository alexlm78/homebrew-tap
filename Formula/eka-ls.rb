# typed: strict
# frozen_string_literal: true

# Template of the Homebrew formula for eka-ls. The release workflow fills the
# @...@ fields with scripts/update-formula.sh and pushes the result to
# Formula/eka-ls.rb in alexlm78/homebrew-tap. The program installs as `eka`.
class EkaLs < Formula
  desc "Modern replacement for ls with GNU-compatible output"
  homepage "https://github.com/alexlm78/eka"
  version "0.5.25"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alexlm78/eka/releases/download/v0.5.25/eka-0.5.25-aarch64-apple-darwin.tar.gz"
      sha256 "25313efda24286b7874fcd4fa5dafd5c4cbc826559a9f50b10e18de180be8f21"
    end
    on_intel do
      url "https://github.com/alexlm78/eka/releases/download/v0.5.25/eka-0.5.25-x86_64-apple-darwin.tar.gz"
      sha256 "39ed9e06c9625a369f94c136a9216917c4e6376e9ae3ce411ff812437ab00772"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alexlm78/eka/releases/download/v0.5.25/eka-0.5.25-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b46de8cd1dee42868cb674279c10fba671ca91a063f95352bcf7df53e762dc7c"
    end
    on_intel do
      url "https://github.com/alexlm78/eka/releases/download/v0.5.25/eka-0.5.25-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4c624234fbf9690e474d31b3adaa8b93e4dd0f62b7c3ac0b86790ad3c5ed22af"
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
