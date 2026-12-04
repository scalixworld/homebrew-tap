# typed: false
# frozen_string_literal: true

# Scalix Coder — AI-powered coding agent for the terminal. Version tracks the
# published npm package `scalix`; bump version + sha256 on every release.
class Scalix < Formula
  desc "AI-powered coding agent for the terminal"
  homepage "https://scalix.world"
  version "1.6.3"
  url "https://registry.npmjs.org/scalix/-/scalix-#{version}.tgz"
  sha256 "510f6f29d4b307d64ad179adad65cafc4c6fb3658ca04375aad1c5041f854506"
  license "All rights reserved"

  depends_on "node"

  def install
    system "npm", "install", *Language::Node.std_npm_install_args(libexec)
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scalix --version 2>&1")
  end
end
