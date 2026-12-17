class Rugsnare < Formula
  desc "Detect changes to MCP tool contracts"
  homepage "https://rugsnare.com/"
  url "https://registry.npmjs.org/rugsnare/-/rugsnare-1.7.3.tgz"
  mirror "https://github.com/Paraphern/rugsnare/releases/download/v1.7.3/rugsnare-1.7.3.tgz"
  sha256 "45cb45e3b44f34e1899573871479fa2756b96c6538a8ebeb5009ebbaa033bcba"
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
