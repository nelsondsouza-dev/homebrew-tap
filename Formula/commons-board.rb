class CommonsBoard < Formula
  desc "Local-first coordination board for agents and teams with lease-fenced tasks"
  homepage "https://github.com/nelsondsouza-dev/commons-board"
  version "0.2.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nelsondsouza-dev/commons-board/releases/download/v0.2.3/commons-board-v0.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "dfef4a8713f3c0b2021b3a12be5a3756a58b85935c6c12f82bb4b735b98f50a5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nelsondsouza-dev/commons-board/releases/download/v0.2.3/commons-board-v0.2.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "001280030604e7fec8d526eb42a14294b223d8a9a46a4a419dfb0ebf29ee3f63"
    end
    on_arm do
      url "https://github.com/nelsondsouza-dev/commons-board/releases/download/v0.2.3/commons-board-v0.2.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "86a1481e078d1c16d3536905fa23ca768846050b53ab03765f0c6c07aee0a3f1"
    end
  end

  def install
    bin.install "commons"
    doc.install "README.md", "LICENSE", "NOTICE"
  end

  test do
    assert_match "Usage", shell_output("#{bin}/commons --help")
  end
end
