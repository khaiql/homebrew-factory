cask "factory" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.2.2"
  sha256 arm:          "2e7aec6022532ae512cae828703e943d117259a50188fe13cfdf132adffe5819",
         intel:        "847efbf24b21df0b0ba43f0b594db587518d40058941343fa396961b81a67b2b",
         arm64_linux:  "777bbbede37b66fee12056a3e59614404924bc3fbbdb4c2378eaa3970789ab0e",
         x86_64_linux: "951a14981d661b9bc8c35a62ca214145063f3142892110ae632b3bd5f948b6cc"

  url "https://github.com/khaiql/homebrew-factory/releases/download/v#{version}/factory_#{version}_#{os}_#{arch}.tar.gz"
  name "Herdr Software Factory"
  desc "Run agent-driven Kanban workflows in Herdr"
  homepage "https://github.com/khaiql/homebrew-factory"

  binary "factory"
end
