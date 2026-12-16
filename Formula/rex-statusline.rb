class RexStatusline < Formula
  desc "Status line for Rex, rendered with Oh My Posh"
  homepage "https://github.com/kenbanks-peng/rex-statusline"
  version "1.0.7"

  depends_on "oh-my-posh"

  on_macos do
    on_arm do
      url "https://github.com/kenbanks-peng/rex-statusline/releases/download/v#{version}/rex-statusline-darwin-arm64.tar.gz"
      sha256 "894107253f84749b37169019810ea461bade63f7cf804de6b7335e5a7a924a8c"
    end
    on_intel do
      url "https://github.com/kenbanks-peng/rex-statusline/releases/download/v#{version}/rex-statusline-darwin-amd64.tar.gz"
      sha256 "02aba51ceac5cf719c15a33970f2a92a7caa31b4ad73bf0170dde67919ac32d1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kenbanks-peng/rex-statusline/releases/download/v#{version}/rex-statusline-linux-arm64.tar.gz"
      sha256 "456c4d6332e6137751c9ce515335fbc8c535f1c4150344c8e605a04c9e1a0f98"
    end
    on_intel do
      url "https://github.com/kenbanks-peng/rex-statusline/releases/download/v#{version}/rex-statusline-linux-amd64.tar.gz"
      sha256 "34c522b8a866c951e132638cb0cd5994b6396075048e9b0ca80d3916213b59e9"
    end
  end

  def install
    bin.install "rex-statusline"
  end

  def caveats
    <<~EOS
      Requires Rex: https://www.superlogical.com/rex/docs
      Ensure rex is on your PATH.

      Add shell integration to ~/.zshrc:
        eval "$(rex-statusline init zsh)"
      Or to ~/.bashrc:
        eval "$(rex-statusline init bash)"

      Start status lines and enable login startup:
        rex-statusline add
      Stop status lines (leaves login startup enabled):
        rex-statusline remove
    EOS
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/rex-statusline --version").strip
    assert_match "rex-statusline", shell_output("#{bin}/rex-statusline init bash")
    assert_match "rex-statusline", shell_output("#{bin}/rex-statusline init zsh")
  end
end
