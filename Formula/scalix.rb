# typed: false
# frozen_string_literal: true

# Scalix Coder — AI-powered coding agent for the terminal. Version tracks the
# published npm package `scalix`; bump the version in the url + the sha256 on
# every release. (Homebrew DSL note: `url` must precede the version — declaring
# `version` before `url` trips FormulaAudit/ComponentsOrder, while declaring it
# after `url` silently interpolates `#{version}` to nil and 404s the tarball,
# so the version lives in the url itself and Homebrew derives it from there.)
class Scalix < Formula
  desc "AI-powered coding agent for the terminal"
  homepage "https://scalix.world"
  url "https://registry.npmjs.org/scalix/-/scalix-1.6.3.tgz"
  sha256 "510f6f29d4b307d64ad179adad65cafc4c6fb3658ca04375aad1c5041f854506"
  license :cannot_represent

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scalix --version 2>&1")
  end
end
