class Sl3d < Formula
  desc "3D steam locomotive that runs across your desktop"
  homepage "https://github.com/GeneralD/sl"
  version "0.2.1"
  url "https://github.com/GeneralD/sl/releases/download/v#{version}/sl-#{version}-macos-arm64.tar.gz"
  sha256 "fb1e778dadeeae5b4d8f2d9f8616f336f0a23ba9e2acd4a606afc2f279c78cfa"

  # The binary keeps the name `sl`; the core `sl` formula owns that name.
  conflicts_with "sl"

  def install
    bin.install "sl"
    man1.install "sl.1"
    (share/"sl"/"audio").install Dir["share/sl/audio/*"]
    (share/"sl"/"models").install Dir["share/sl/models/*"]
  end

  test do
    system "#{bin}/sl", "-v"
  end
end
