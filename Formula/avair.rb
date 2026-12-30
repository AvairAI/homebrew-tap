class Avair < Formula
  desc "Command-line access to Avair campaigns, playbooks, tasks, and tools"
  homepage "https://www.avair.ai/resources/cli"
  url "https://registry.npmjs.org/@avair/cli/-/cli-0.2.5.tgz"
  sha256 "d8305228096075ef04bccb0e19c6ed5239f3c971f69a972751d9ef2a45bd445f"
  license "MIT"

  depends_on "node@22"

  def install
    system Formula["node@22"].opt_bin/"npm", "install", *std_npm_args
    (bin/"avair").write_env_script libexec/"bin/avair", PATH: "#{Formula["node@22"].opt_bin}:$PATH"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/avair --version")
  end
end
