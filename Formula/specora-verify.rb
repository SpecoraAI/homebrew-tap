# Homebrew formula for specora-verify — the independent verifier for AI systems.
# Installs the Sigstore-signed standalone binary from the GitHub release.
class SpecoraVerify < Formula
  desc "Independent, offline verifier for AI governance evidence bundles"
  homepage "https://github.com/SpecoraAI/specora-verify"
  version "2.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/SpecoraAI/specora-verify/releases/download/v2.0.0/specora-verify-darwin-arm64"
      sha256 "a866d047ad6dd6ad8e9eeca43625acd9509828edbcdc6c712d259292eca536e9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/SpecoraAI/specora-verify/releases/download/v2.0.0/specora-verify-linux-x86_64"
      sha256 "df034516e40315297bb14cecd28541c1e852bb935a7b58d3492bb151fb56053a"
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
