class Octus < Formula
  desc "Octus - Onboarding Buddy CLI"
  homepage "https://github.com/IsabelaValls14/octus-cli"
  version "0.2.0"

  on_macos do
    url "https://github.com/IsabelaValls14/homebrew-octus/releases/download/v0.2.0/octus-macos"
    sha256 "1a0dd8352a756427e80962b3a6ebd4a7b163e2b1221d9417c76dd2fe4018fec8"
  end

  on_linux do
    url "https://github.com/IsabelaValls14/homebrew-octus/releases/download/v0.2.0/octus-linux"
    sha256 "3835d6aed78bf38535a6f2275da51009ee712a6687ff97f9aea12d79c34b775d"
  end

  def install
    if OS.mac?
      bin.install "octus-macos" => "octus"
    else
      bin.install "octus-linux" => "octus"
    end
  end

  test do
    system "#{bin}/octus", "--version"
  end
end
