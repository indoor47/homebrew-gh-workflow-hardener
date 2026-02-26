class GhWorkflowHardener < Formula
  desc "GitHub Actions security scanner - pins actions to SHA, detects permissions, flags injection"
  homepage "https://github.com/indoor47/gh-workflow-hardener"
  url "https://github.com/indoor47/gh-workflow-hardener/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "4b26b6bb57c6cf2fb328cb1c089ad13575f86a02fd4f60cd63e32769458787de"
  license "Apache-2.0"

  depends_on "python@3"

  def install
    virtualenv = venv = Language::Python.virtualenv_create(libexec, "python3")
    venv.pip_install_and_link resources
    venv.pip_install_and_link buildpath / "."
  end

  test do
    system bin / "gh-workflow-hardener", "--help"
  end
end
