cask "factory" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.2.1"
  sha256 arm:          "8a1aa53298dedbe2ce2c55f20a1dffa76940b85c41dec28bc331df5f14373145",
         intel:        "6707833ca95077c90dd273287db0e0ce87e4f2a4f39f4151aa58010aa93290a7",
         arm64_linux:  "5ecc20d7a79d8cf436ef8d559435e5c6890e330425ad8b466e0b28157facd742",
         x86_64_linux: "50c549d30cf4ed8e487b33e777fe9eca48d71e6aec81b0de28a6aa2ced19bdfb"

  url "https://github.com/khaiql/homebrew-factory/releases/download/v#{version}/factory_#{version}_#{os}_#{arch}.tar.gz"
  name "Herdr Software Factory"
  desc "Run agent-driven Kanban workflows in Herdr"
  homepage "https://github.com/khaiql/homebrew-factory"

  binary "factory"
end
