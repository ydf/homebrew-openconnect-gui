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
  depends_on "qt@6"
  depends_on "openconnect"

  def install
    ENV.deparallelize

    mkdir "build" do
      qt_prefix = Formula["qt@6"].opt_prefix
      args = std_cmake_args
      args << "-DCMAKE_PREFIX_PATH=#{qt_prefix}"
      args << "-DCMAKE_BUILD_TYPE=Release"

      system "cmake", "-S", "..", "-B", ".", *args
      system "cmake", "--build", ".", "--parallel", ENV.make_jobs.to_s
      system "cmake", "--install", "."
    end
  end

  test do
    system "true"
  end
end
