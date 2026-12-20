class SageDocket < Formula
  desc "Local-first work tracker for projects, tickets, dependencies, and sprints"
  homepage "https://github.com/nelsondsouza-dev/sage-docket"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nelsondsouza-dev/sage-docket/releases/download/v0.2.1/sage-docket-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "7876cb6ea0b1efb134b21e9ad4f7f482b1eb53206142c5e458849abb6bbd34b2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nelsondsouza-dev/sage-docket/releases/download/v0.2.1/sage-docket-v0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6b064ec66b8920287b93b609d216da9b24ebf92f6880377d8c0aa76e49d082db"
    end
    on_arm do
      url "https://github.com/nelsondsouza-dev/sage-docket/releases/download/v0.2.1/sage-docket-v0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "747f250b9c6a02fbc1687648b955fbe99b5d68d91be4dbbf7b6d6de3f6a3991d"
    end
  end

  def install
    bin.install "docket"
    doc.install "README.md", "LICENSE", "NOTICE"
  end

  test do
    assert_match "Usage", shell_output("#{bin}/docket --help")
  end
end
