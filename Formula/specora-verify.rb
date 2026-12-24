# Homebrew formula for specora-verify, the independent verifier for AI systems.
# Installs the Sigstore-signed standalone binary from the GitHub release.
class SpecoraVerify < Formula
  desc "Independent, offline verifier for AI governance evidence bundles"
  homepage "https://github.com/SpecoraAI/specora-verify"
  version "2.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/SpecoraAI/specora-verify/releases/download/v2.3.0/specora-verify-darwin-arm64"
      sha256 "63b7f18bc6b4ad1a9b6d27bd6e80608a90a09d6e25a28ff8ed4daceb4d0f6648"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/SpecoraAI/specora-verify/releases/download/v2.3.0/specora-verify-linux-x86_64"
      sha256 "875013d174ef66dff2daed7784ef34dcf1be6a13052c81c7c6008eaf27889e3e"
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
    assert_match "Verdict: VERIFIED", shell_output("#{bin}/specora-verify vectors verify")
  end
end
