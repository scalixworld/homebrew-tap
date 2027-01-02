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
  url "https://registry.npmjs.org/scalix/-/scalix-1.7.3.tgz"
  sha256 "bd4f0485916677fa30d09bf21fc69953e60486d9dfae0e617444371b7ee68155"
  license "BUSL-1.1"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scalix --version 2>&1")
  end
end
