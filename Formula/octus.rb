class Octus < Formula
  desc "Octus - Onboarding Buddy CLI"
  homepage "https://github.com/IsabelaValls14/octus-cli"
  version "0.1.3"

  on_macos do
    url "https://github.com/IsabelaValls14/homebrew-octus/releases/download/v0.1.3/octus-macos"
    sha256 "69918c71814258b75f92d96a930c8e6bf67d323ae128aa354abf8753e2b2f2b7"
  end

  on_linux do
    url "https://github.com/IsabelaValls14/homebrew-octus/releases/download/v0.1.3/octus-linux"
    sha256 "b01b81c1ab5f72b9c1dfa5a870581271820492d8d069d9259378a388b754deba"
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
