require "download_strategy"

class FactoryReleaseDownloadStrategy < CurlDownloadStrategy
  private

  def resolve_url_basename_time_file_size(url, timeout: nil)
    [url, File.basename(url), nil, nil, nil, false]
  end

  def _fetch(url:, resolved_url:, timeout:)
    gh = ::Utils::Shell.which("gh", ORIGINAL_PATHS)
    raise CurlDownloadStrategyError.new(url, "Install GitHub CLI and run `gh auth login`.") unless gh

    tag, asset = url.split("/").last(2)
    system_command! gh,
                    args: ["release", "download", tag, "--repo", "github.com/khaiql/herdr-software-factory",
                           "--pattern", asset, "--output", temporary_path, "--clobber"],
                    timeout:
  end
end

cask "factory" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.2.0"
  sha256 arm:          "4d0c3f4bd83b47f572ba6d45573864eea0500232f87e9c3c1933db604b2a51cd",
         intel:        "32b161e9e3ea6b8a40f1c958774ceb94b43257256056c3fb679bdd626fe9fe2e",
         arm64_linux:  "d53d981a42245554759344d51db403e68704dc0f5ff06495c906c7acd6df4150",
         x86_64_linux: "37bbc038f31f3fd9fb17290894982264b4f45fbc3e6b71de8623c082f2f32cc1"

  url "https://github.com/khaiql/herdr-software-factory/releases/download/v#{version}/factory_#{version}_#{os}_#{arch}.tar.gz",
      using: FactoryReleaseDownloadStrategy
  name "Herdr Software Factory"
  desc "Run agent-driven Kanban workflows in Herdr"
  homepage "https://github.com/khaiql/herdr-software-factory"

  binary "factory"
end
