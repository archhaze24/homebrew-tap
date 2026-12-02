# Rendered by .github/scripts/render-packaging.sh from packaging/homebrew/kirby-ocpp.rb.in.
# Lives in the tap repo archhaze24/homebrew-tap as Formula/kirby-ocpp.rb.
# Linux uses the static musl builds, so no particular glibc is required.
class KirbyOcpp < Formula
  desc "OCPP 1.6J, 2.0.1 and 2.1 charge point emulator (kirby-ocpp) and central system (kirby-csms) for testing"
  homepage "https://github.com/archhaze24/kirby-ocpp"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/archhaze24/kirby-ocpp/releases/download/v0.9.0/kirby-ocpp-v0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "ee5f7ede2ea9137f0c54d611e2dadcb980a638b19b7b67e3b583b0e6ee8ea6a8"
    end
    on_intel do
      url "https://github.com/archhaze24/kirby-ocpp/releases/download/v0.9.0/kirby-ocpp-v0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "8a9c19893977b1c55c153922086cf25d2d8f4194b2804e9c32a96acaf564e2f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/archhaze24/kirby-ocpp/releases/download/v0.9.0/kirby-ocpp-v0.9.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "078919280869397bb95dbbf48b52627e5fe6ca76595641ca1b8d974d0eb68474"
    end
    on_intel do
      url "https://github.com/archhaze24/kirby-ocpp/releases/download/v0.9.0/kirby-ocpp-v0.9.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a73e27e97edb4856feb1b8f4418de37eb76fb13248763928dfaecfa3125cf478"
    end
  end

  def install
    bin.install "kirby-ocpp", "kirby-csms"
    man1.install Dir["man/man1/*.1"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kirby-ocpp --version")
    assert_match version.to_s, shell_output("#{bin}/kirby-csms --version")
  end
end
