cask "promptpad" do
  version "0.3.0"
  sha256 "45155120286b1566c2b0468d77b9a2c28d5fe768453b87e5583a46486b1fa926"

  url "https://github.com/aaravchour/PromptPad/releases/download/v#{version}/PromptPad-#{version}-macos-universal.dmg"
  name "PromptPad"
  desc "Native Markdown editor for prompts to coding agents"
  homepage "https://aaravchour.github.io/PromptPad/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "PromptPad.app"
  binary "#{appdir}/PromptPad.app/Contents/MacOS/promptpad"

  zap trash: "~/Library/Application Support/PromptPad"

  caveats <<~EOS
    PromptPad is not notarised yet. The first time you open it, macOS blocks it:
    open System Settings › Privacy & Security and choose Open Anyway.

    To use it as your agent's editor (Ctrl+G in Claude Code), add to ~/.zshrc:
      export VISUAL="promptpad --wait"
  EOS
end
