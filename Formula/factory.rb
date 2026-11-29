class FactoryReleaseDownloadStrategy < CurlDownloadStrategy
  private

  def resolve_url_basename_time_file_size(url, timeout: nil)
    [url, File.basename(url), nil, nil, nil, false]
  end

  def _fetch(url:, resolved_url:, timeout:)
    tag, asset = url.split("/").last(2)
    system_command! "gh",
                    args: ["release", "download", tag, "--repo", "github.com/khaiql/herdr-software-factory",
                           "--pattern", asset, "--output", temporary_path, "--clobber"],
                    timeout:
  end
end

class Factory < Formula
  desc "Run agent-driven Kanban workflows in Herdr"
  homepage "https://github.com/khaiql/herdr-software-factory"
  version "0.2.0"

  release = "#{homepage}/releases/download/v#{version}"

  on_macos do
    on_arm do
      url "#{release}/factory_#{version}_darwin_arm64.tar.gz", using: FactoryReleaseDownloadStrategy
      sha256 "4d0c3f4bd83b47f572ba6d45573864eea0500232f87e9c3c1933db604b2a51cd"
    end
    on_intel do
      url "#{release}/factory_#{version}_darwin_amd64.tar.gz", using: FactoryReleaseDownloadStrategy
      sha256 "32b161e9e3ea6b8a40f1c958774ceb94b43257256056c3fb679bdd626fe9fe2e"
    end
  end

  on_linux do
    on_arm do
      url "#{release}/factory_#{version}_linux_arm64.tar.gz", using: FactoryReleaseDownloadStrategy
      sha256 "d53d981a42245554759344d51db403e68704dc0f5ff06495c906c7acd6df4150"
    end
    on_intel do
      url "#{release}/factory_#{version}_linux_amd64.tar.gz", using: FactoryReleaseDownloadStrategy
      sha256 "37bbc038f31f3fd9fb17290894982264b4f45fbc3e6b71de8623c082f2f32cc1"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"factory"
  end

  test do
    assert_match "factory #{version}", shell_output("#{bin}/factory --version")
    assert_match "name: setup-software-factory", shell_output("#{bin}/factory skill setup")
  end
end
