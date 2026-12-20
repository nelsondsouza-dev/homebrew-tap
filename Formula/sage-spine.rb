class SageSpine < Formula
  desc "Usage ledger, redacted telemetry spans, and degraded-turn alert outbox CLI"
  homepage "https://github.com/nelsondsouza-dev/sage-spine"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nelsondsouza-dev/sage-spine/releases/download/v0.2.1/sage-spine-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "1f2e6392b0a797a3ba609d9c4dfb9460dbb0500f6bea48cf9f9f8357b929352a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nelsondsouza-dev/sage-spine/releases/download/v0.2.1/sage-spine-v0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0c33e055623371cdd83b1cb3a1ce313245aeaa0d65ab67054161ac5aff6f94a7"
    end
    on_arm do
      url "https://github.com/nelsondsouza-dev/sage-spine/releases/download/v0.2.1/sage-spine-v0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2e2853016fd0658682ac6bea94c21b921c516ac5dc8b371aa412209c0d92f520"
    end
  end

  def install
    bin.install "spine"
    doc.install "README.md", "LICENSE", "NOTICE"
  end

  test do
    assert_match "Usage", shell_output("#{bin}/spine --help")
  end
end
