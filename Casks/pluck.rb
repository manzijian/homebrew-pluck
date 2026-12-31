cask "pluck" do
  version "1.0.3"
  sha256 "4ef6b20578cd53a7dfa0e4a2b9d18fab4cd0acc0ed0803a5017119226181ec00"

  url "https://github.com/manzijian/Pluck/releases/download/v#{version}/Pluck-v#{version}-macOS.zip"
  name "Pluck"
  desc "Lightweight native macOS clipboard history, screenshot & pin, offline OCR/translation, and MCP server"
  homepage "https://github.com/manzijian/Pluck"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Pluck.app"

  zap trash: [
    "~/Library/Application Support/Pluck",
  ]

  caveats <<~EOS
    Pluck uses ad-hoc signing for open-source distribution.
    If macOS blocks the first launch, install with --no-quarantine or run:
      xattr -cr /Applications/Pluck.app
  EOS
end
