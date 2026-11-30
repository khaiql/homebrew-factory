cask "factory" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.2.3"
  sha256 arm:          "06f3f672bec9604005058187e578f9f60f0ed4ff9d7241c3b5f146c497d2634f",
         intel:        "15f4802a23c4aeade5f9fadb3d1ad8bb456ca7f06e3847404154abc088b584f1",
         arm64_linux:  "8dfe2fa44128387ed4fda5b253ecc341bcfef3860ac81f70230bce68131b44cd",
         x86_64_linux: "087dbf984b0f45396cf92d8caf6c41665133b1bc2901aa397cba5659273c2412"

  url "https://github.com/khaiql/homebrew-factory/releases/download/v#{version}/factory_#{version}_#{os}_#{arch}.tar.gz"
  name "Herdr Software Factory"
  desc "Run agent-driven Kanban workflows in Herdr"
  homepage "https://github.com/khaiql/homebrew-factory"

  binary "factory"
end
