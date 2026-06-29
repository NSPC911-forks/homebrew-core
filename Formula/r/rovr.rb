class Rovr < Formula
  include Language::Python::Virtualenv

  desc "Stylish, batteries-included terminal file manager"
  homepage "https://github.com/NSPC911/rovr"
  url "https://files.pythonhosted.org/packages/81/ec/feafc9a2e1ca7603c1d40f44b87e1025c78e9561b399668aee75cf350cdc/rovr-0.9.2-py3-none-any.whl"
  sha256 "6ccfcd6a75441e8e8025b75015f313df95d5d4cf01b5b257efc1d2d1fb3657b3"
  license "MIT"

  bottle do
    sha256 cellar: :any_skip_relocation, all: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    system bin/"rovr", "--version"
  end
end
