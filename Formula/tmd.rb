class Tmd < Formula
  desc "Modern parser, CLI, and multi-format music rendering toolkit for TMD"
  homepage "https://github.com/TMDLang/TmdSwift"
  url "https://github.com/TMDLang/TmdSwift/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "a06ab4482ca24f00b1aca2ffc040ea66ff7aa12d9531f919ea7bace9f40d191d"
  license "MIT"
  head "https://github.com/TMDLang/TmdSwift.git", branch: "main"

  on_macos do
    depends_on xcode: ["16.0", :build]
  end

  on_linux do
    depends_on "swift" => :build
  end

  def install
    system "swift", "build",
      "--configuration", "release",
      "--disable-sandbox",
      "--product", "tmd"

    bin.install ".build/release/tmd"
  end

  test do
    assert_match "TMD (Timebase Mark Down)", shell_output("#{bin}/tmd --help")
    assert_equal "0.3.0", shell_output("#{bin}/tmd --version").strip
  end
end
