class OpenconnectGui < Formula
  desc "Graphical OpenConnect VPN client"
  homepage "https://openconnect.github.io/openconnect-gui/"
  head do
    url "https://gitlab.com/openconnect/openconnect-gui.git", :branch => "main", :shallow => true
  end

  option "with-ini-settings", "Store the settings in INI files"

  depends_on :macos => :el_capitan

  depends_on :xcode => :build
  depends_on "pkg-config" => :build
  depends_on "cmake" => :build
  depends_on "qt6"
  depends_on "openconnect"

  def install
    ENV.deparallelize


    mkdir "build" do
      system "cmake", "-DQt6_DIR=$(brew --prefix qt6)/lib/cmake/Qt6", "../"
      system "cmake", "--build . "
    end
  end

  test do
    system "true"
  end
end
