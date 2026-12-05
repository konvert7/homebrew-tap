# typed: false
# frozen_string_literal: true

class Klint < Formula
  desc "Architecture-as-Code linter: layer boundaries, imports and forbidden patterns"
  homepage "https://klint.dev"
  version "1.14.1"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/konvert7/klint/releases/download/v1.14.1/klint-1.14.1-darwin-arm64.tar.gz"
    sha256 "17331f84a3ce636e06b28c88e4329f139011867bdde762f12048057c398f979c"
  elsif OS.mac?
    url "https://github.com/konvert7/klint/releases/download/v1.14.1/klint-1.14.1-darwin-x64.tar.gz"
    sha256 "5f9853b5111b5bdb0af88f73cedf3773667aa19f7d9b964241252aeea1fa1d38"
  elsif Hardware::CPU.arm?
    url "https://github.com/konvert7/klint/releases/download/v1.14.1/klint-1.14.1-linux-arm64.tar.gz"
    sha256 "741f0a3bd82666778322f0b8d41d407a7c88e9228e2f8b924e6b4900fdd09020"
  else
    url "https://github.com/konvert7/klint/releases/download/v1.14.1/klint-1.14.1-linux-x64.tar.gz"
    sha256 "06f5d1ec6316df2d6a108ed9a283e59edad9a0cb134749dc14da8e463d7ad07f"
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
