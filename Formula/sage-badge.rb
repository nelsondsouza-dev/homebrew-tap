class SageBadge < Formula
  desc "Standalone identity, capability, and client-bound session service"
  homepage "https://github.com/nelsondsouza-dev/sage-badge"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nelsondsouza-dev/sage-badge/releases/download/v0.2.1/sage-badge-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "56de58b8c15a12659e9e42855829f4d7f0e59cc0cd2e9a5e37dd02c56b550f63"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nelsondsouza-dev/sage-badge/releases/download/v0.2.1/sage-badge-v0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e33d737ee229287876d818d799095d476f8d21fe8cbe408f45937b36c6ede8df"
    end
    on_arm do
      url "https://github.com/nelsondsouza-dev/sage-badge/releases/download/v0.2.1/sage-badge-v0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6142a2e1c2203df9687abbc9ce848afc7c94791f08f0267989639d4530ade04d"
    end
  end

  def install
    bin.install "badge"
    doc.install "README.md", "LICENSE", "NOTICE"
  end

  test do
    assert_match "Usage", shell_output("#{bin}/badge --help")
  end
end
