class Thumbgate < Formula
  desc "Pre-action checks that block known-bad tool calls from AI coding agents"
  homepage "https://thumbgate.ai/"
  url "https://github.com/IgorGanapolsky/ThumbGate/releases/download/channel-github/thumbgate-1.107.2.tgz"
  sha256 "64812efe64b6e499dbed40675d7981ed3c9ce01499fc93e76e636b36ca2936f7"
  license "MIT"

  depends_on "python" => :build
  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    # std_npm_args skips lifecycle scripts, so build the one native module ThumbGate needs.
    cd libexec/"lib/node_modules/thumbgate" do
      system "npm", "rebuild", "better-sqlite3", "--ignore-scripts=false"
    end
    bin.install_symlink libexec/"bin/thumbgate"
  end

  def caveats
    <<~EOS
      Turn it on for your agent (cursor or gemini):
        thumbgate init --agent <name> && ~/.thumbgate/bin/thumbgate-hook version
      The second half finishes the download, so do not skip it.
      Claude Code users can install the plugin instead:
        claude plugin install thumbgate --marketplace IgorGanapolsky/ThumbGate
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/thumbgate --version")
    cd libexec/"lib/node_modules/thumbgate" do
      system formula_opt_bin("node")/"node", "-e", "new (require('better-sqlite3'))(':memory:').close()"
    end
  end
end
