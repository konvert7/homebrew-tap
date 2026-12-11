# typed: false
# frozen_string_literal: true

class Klint < Formula
  desc "Architecture-as-Code linter: layer boundaries, imports and forbidden patterns"
  homepage "https://klint.dev"
  version "1.15.1"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/konvert7/klint/releases/download/v1.15.1/klint-1.15.1-darwin-arm64.tar.gz"
    sha256 "cd843d05ab5fc78bdd9aa1f43149611beabacc447d19e91b5e7d1603679bd3dc"
  elsif OS.mac?
    url "https://github.com/konvert7/klint/releases/download/v1.15.1/klint-1.15.1-darwin-x64.tar.gz"
    sha256 "46b80e227a26f725dec077fd92731c22ddf05b9f4952209961f57b701e828fa4"
  elsif Hardware::CPU.arm?
    url "https://github.com/konvert7/klint/releases/download/v1.15.1/klint-1.15.1-linux-arm64.tar.gz"
    sha256 "97ae642d61876c462233b0e431df890e2d30365dbdaae9be3a93cfa180653eb2"
  else
    url "https://github.com/konvert7/klint/releases/download/v1.15.1/klint-1.15.1-linux-x64.tar.gz"
    sha256 "a3ba2e7fc297c5ab216e88518024990eed2ede5894f7c818a351f83a0cae5232"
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
