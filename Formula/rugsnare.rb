class Rugsnare < Formula
  desc "Detect changes to MCP tool contracts"
  homepage "https://rugsnare.com/"
  url "https://registry.npmjs.org/rugsnare/-/rugsnare-1.7.1.tgz"
  sha256 "2950ab1c1c44b1a382b308c4a12641abced9efffbabc8a2ab54b42319ef87bdb"
  license "Apache-2.0"

  depends_on "node"

  def install
    libexec.install "src", "package.json"
    (bin/"rugsnare").write <<~SH
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/src/cli.js" "$@"
    SH
  end

  test do
    assert_equal "rugsnare #{version}", shell_output("#{bin}/rugsnare --version").strip
  end
end
