class Avair < Formula
  desc "Command-line access to Avair campaigns, playbooks, tasks, and tools"
  homepage "https://www.avair.ai/resources/cli"
  url "https://registry.npmjs.org/@avair/cli/-/cli-0.2.3.tgz"
  sha256 "2921013841bae5496abc8f041204c77b7741ca5cc2ae8bc3d91e1a7bd8582398"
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
