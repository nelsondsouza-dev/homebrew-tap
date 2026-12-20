class CommonsBoard < Formula
  desc "Local-first coordination board for agents and teams with lease-fenced tasks"
  homepage "https://github.com/nelsondsouza-dev/commons-board"
  version "0.2.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nelsondsouza-dev/commons-board/releases/download/v0.2.2/commons-board-v0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "3f3aaf0aad2666634a359a00e0a70a81fc832a7b671baf336295d6cc8c3a95a9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nelsondsouza-dev/commons-board/releases/download/v0.2.2/commons-board-v0.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2ba78266ec66cda4cfdf4f7229714dac6b33f1315ed618c401394648b4e0a5c7"
    end
    on_arm do
      url "https://github.com/nelsondsouza-dev/commons-board/releases/download/v0.2.2/commons-board-v0.2.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9459bb3466bfb314fe358151d4f0cdfc2bcb2de54a48973b38297ed86a0686c4"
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
