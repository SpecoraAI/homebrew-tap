# Homebrew formula for specora-verify, the independent verifier for AI systems.
# Installs the Sigstore-signed standalone binary from the GitHub release.
class SpecoraVerify < Formula
  desc "Independent, offline verifier for AI governance evidence bundles"
  homepage "https://github.com/SpecoraAI/specora-verify"
  version "2.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/SpecoraAI/specora-verify/releases/download/v2.2.0/specora-verify-darwin-arm64"
      sha256 "2ade899ab0ab7282c46e9f522b469303f334c8511d8cca21a2317a9430058f24"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/SpecoraAI/specora-verify/releases/download/v2.2.0/specora-verify-linux-x86_64"
      sha256 "6b28625237fe6bf9562a0fda25925cc610e37cbc3117061ba3eafc50bb4bf65b"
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
