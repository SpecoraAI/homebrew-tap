# Homebrew formula for specora-verify — the independent verifier for AI systems.
# Installs the Sigstore-signed standalone binary from the GitHub release.
class SpecoraVerify < Formula
  desc "Independent, offline verifier for AI governance evidence bundles"
  homepage "https://github.com/SpecoraAI/specora-verify"
  version "1.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/SpecoraAI/specora-verify/releases/download/v1.0.0/specora-verify-darwin-arm64"
      sha256 "ec87829374840a426eda0e0f304347b87c1fcdd7ca81abab9066a8b942cbaf86"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/SpecoraAI/specora-verify/releases/download/v1.0.0/specora-verify-linux-x86_64"
      sha256 "7e2b48635b153e00e7722b189a60c0770f268cc7f247e30074dfa4dc277ad46d"
    end
  end

  def install
    # Each platform downloads a single self-contained binary; install it as
    # `specora-verify`. The golden vectors are bundled inside the binary.
    bin.install Dir["specora-verify-*"].first => "specora-verify"
  end

  test do
    assert_match "specora-verify #{version}", shell_output("#{bin}/specora-verify --version")
    # The bundled golden-vector self-test must pass from the installed binary.
    assert_match "PASS", shell_output("#{bin}/specora-verify vectors verify")
  end
end
