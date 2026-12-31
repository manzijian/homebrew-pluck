cask "pluck" do
  version "1.0.2"
  sha256 "03aa79700cd9d9bd0b0dda7af9367591358ead7a356324e631332c636721a5d9"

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
