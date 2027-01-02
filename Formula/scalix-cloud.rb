# typed: false
# frozen_string_literal: true

# Scalix Cloud CLI — the platform CLI for Scalix Cloud (scalix.world).
# Prebuilt binaries from the public distribution repo; source lives in the
# private platform monorepo. Version tracks the npm `scalix-cloud` package:
# bump the tag in BASE (the version stanza is deliberately absent — Homebrew
# scans 1.6.1 from the release url, and an explicit stanza here is flagged as
# redundant by `brew audit --new`).
class ScalixCloud < Formula
  desc "CLI for Scalix Cloud — database, functions, AI, storage, one API key"
  homepage "https://scalix.world"
  license "BUSL-1.1"

  BASE = "https://github.com/scalixworld/scalix-cloud-cli/releases/download/v1.6.4"

  on_macos do
    on_arm do
      url "#{BASE}/scalix-cloud-aarch64-apple-darwin"
      sha256 "46e5a8e284d0d1677d443f859f4c635b06d50f7a1ffa6d7772c36328444dadbd"
    end
    on_intel do
      url "#{BASE}/scalix-cloud-x86_64-apple-darwin"
      sha256 "28672579d9e2b434627121f223b7689376b8f8fcb1f784f3f3601aeb4cc4c026"
    end
  end

  on_linux do
    on_arm do
      url "#{BASE}/scalix-cloud-aarch64-unknown-linux-gnu"
      sha256 "064961120d6f1484a46c85a7432529c272cc62fd91b99599c3d00b6fa325a462"
    end
    on_intel do
      url "#{BASE}/scalix-cloud-x86_64-unknown-linux-gnu"
      sha256 "dd6ce739cb21f494b258afb74fc78855d24a665669367e46c3b4de7818c20da9"
    end
  end

  def install
    binary = Dir["scalix-cloud*"].first
    bin.install binary => "scalix-cloud"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scalix-cloud --version")
  end
end
