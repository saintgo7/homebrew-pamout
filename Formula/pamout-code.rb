# pamout-code Homebrew formula — 자체 LLM 게이트웨이용 터미널 코딩 에이전트
class PamoutCode < Formula
  desc "Terminal coding agent for your own OpenAI-compatible LLM gateway"
  homepage "https://signup.pamout.com/install.html"
  version "0.1.1"
  license "Apache-2.0"

  # Binaries are mirrored on signup.pamout.com (private GitHub repo workaround).
  # Override with HOMEBREW_PAMOUT_MIRROR env if needed.
  on_macos do
    on_arm do
      url "https://signup.pamout.com/bin/pamout-code-0.1.1-darwin-arm64"
      sha256 "1581e1883f9d5ddf6d5841dcd8f4725edd07f90b010b90568e07bab5365fef96"
    end

    # Intel macOS binary not yet published for v0.1.1.
    # on_intel do
    #   url "https://signup.pamout.com/bin/pamout-code-0.1.1-darwin-x64"
    #   sha256 "TODO"
    # end
  end

  # Linux x64 binary will be added once abada-66 build completes.
  # on_linux do
  #   on_intel do
  #     url "https://signup.pamout.com/bin/pamout-code-0.1.1-linux-x64"
  #     sha256 "TODO_FILL_AFTER_BUILD"
  #   end
  # end

  def install
    # The release asset is the raw binary, not an archive.
    downloaded = Dir["*"].first
    odie "Downloaded asset not found in #{Dir.pwd}" if downloaded.nil?
    bin.install downloaded => "pamout-code"
    chmod 0755, bin/"pamout-code"
  end

  def caveats
    <<~EOS
      Set your API key before first use:
        export PAMOUT_API_KEY=gem_live_...

      The installer does NOT create ~/.pamout-code/config.toml. Run
      `pamout-code` once — it will prompt for setup — or fetch the default:

        curl -fsSL https://signup.pamout.com/install.sh | bash

      Docs:    https://signup.pamout.com/install.html
      Issues:  https://github.com/saintgo7/pamout-code/issues
    EOS
  end

  test do
    assert_match "pamout-code 0.1.1", shell_output("#{bin}/pamout-code --version")
  end
end
