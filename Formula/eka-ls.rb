# typed: strict
# frozen_string_literal: true

# Template of the Homebrew formula for eka-ls. The release workflow fills the
# @...@ fields with scripts/update-formula.sh and pushes the result to
# Formula/eka-ls.rb in alexlm78/homebrew-tap. The program installs as `eka`.
class EkaLs < Formula
  desc "Modern replacement for ls with GNU-compatible output"
  homepage "https://github.com/alexlm78/eka"
  version "0.5.19"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alexlm78/eka/releases/download/v0.5.19/eka-0.5.19-aarch64-apple-darwin.tar.gz"
      sha256 "89ebf26b2d5bf047c227e99009ea3cad93030b94f09ed5de138a0bf98a810855"
    end
    on_intel do
      url "https://github.com/alexlm78/eka/releases/download/v0.5.19/eka-0.5.19-x86_64-apple-darwin.tar.gz"
      sha256 "9ef27575b9a8774dfcf3976b0c9fe25ca1f7030232a6416a89ad9bbb095f4a21"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alexlm78/eka/releases/download/v0.5.19/eka-0.5.19-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "835de92e946e5c782dd14a9e58df2f74d677f16bbb54abb27445bd06db251ae2"
    end
    on_intel do
      url "https://github.com/alexlm78/eka/releases/download/v0.5.19/eka-0.5.19-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "129e5da4e966a4d83ec3c017fb369b72870b2c4905bf1543147eb02f75f52070"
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
