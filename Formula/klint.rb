# typed: false
# frozen_string_literal: true

class Klint < Formula
  desc "Architecture-as-Code linter: layer boundaries, imports and forbidden patterns"
  homepage "https://klint.dev"
  version "1.14.0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/konvert7/klint/releases/download/v1.14.0/klint-1.14.0-darwin-arm64.tar.gz"
    sha256 "39d2e7784c1a42870d452648dd554c3693286814203b9c6c22884c3a544c0a45"
  elsif OS.mac?
    url "https://github.com/konvert7/klint/releases/download/v1.14.0/klint-1.14.0-darwin-x64.tar.gz"
    sha256 "ec4081aea4176d15595f5f39f97469618768d3962981e98468e1e81bf1471677"
  elsif Hardware::CPU.arm?
    url "https://github.com/konvert7/klint/releases/download/v1.14.0/klint-1.14.0-linux-arm64.tar.gz"
    sha256 "16ed2d1da6550e130c16c700d9a8f96a34ef699aab9d372a0898ca2684332853"
  else
    url "https://github.com/konvert7/klint/releases/download/v1.14.0/klint-1.14.0-linux-x64.tar.gz"
    sha256 "6fa13b5c4778f336f07d5cae150bfd7ea33ff4d424836d175f48887db9068d93"
  end

  def install
    binary = File.exist?("klint") ? "klint" : Dir["klint-*/klint"].first
    odie "klint binary not found" unless binary
    bin.install binary => "klint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/klint --version")
  end
end
