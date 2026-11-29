cask "factory" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.2.0"
  sha256 arm:          "500179cce7233d0351c011a94dc21c35a2aeb1d0556de86d66eb91e97e13ba3f",
         intel:        "3eba094e4c30eef786e2cd20d0b0c80efca59f7c47b66a429997d979fa98d200",
         arm64_linux:  "6c21ebb7c9d61174692ff8df436404b6534a131feee97fd4887f630804d9a9a2",
         x86_64_linux: "6ea05b84eb643809943ce376feedff0a3fa17115dfee4732967169e4025d3226"

  url "https://github.com/khaiql/homebrew-factory/releases/download/v#{version}/factory_#{version}_#{os}_#{arch}.tar.gz"
  name "Herdr Software Factory"
  desc "Run agent-driven Kanban workflows in Herdr"
  homepage "https://github.com/khaiql/homebrew-factory"

  binary "factory"
end
