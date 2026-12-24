class AmpliDev < Formula
  desc "The Ampli CLI (Dev)"
  homepage "https://amplitude.com"
  url "https://github.com/amplitude/homebrew-ampli/releases/download/v1.36.12-master-20261224182047.0/ampli-v1.36.12-master-20261224182047.0.tar.gz"
  version "1.36.12-master-20261224182047.0"
  sha256 "f070ef2c48256b2a44307d6dd4e475b741bd1c00931fa4451f9b72bd7b0943a9"
  revision 1

  depends_on "node@26"

  def install
    inreplace "bin/ampli", /^CLIENT_HOME=/, "export AMPLI_OCLIF_CLIENT_HOME=#{lib/"client"}\nCLIENT_HOME="
    inreplace "bin/ampli", "\"$DIR/node\"", "#{Formula["node@26"].bin}/node"
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/ampli" => "ampli-dev"
  end

  test do
    system bin/"ampli-dev", "version"
  end
end
