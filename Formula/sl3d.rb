class Sl3d < Formula
  desc "3D steam locomotive that runs across your desktop"
  homepage "https://github.com/GeneralD/sl"
  version "0.2.0"
  url "https://github.com/GeneralD/sl/releases/download/v#{version}/sl-#{version}-macos-arm64.tar.gz"
  sha256 "333c39f69cb797f14a137bd29669f8abe51510690abce45a9984f2ca67c45348"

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
