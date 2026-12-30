# frozen_string_literal: true

# Experimental C++23 age v1 encryption engine with a POSIX CLI and stream library.
class BloomSeal < Formula
  desc "C++23 age v1 encryption engine with a POSIX CLI and stream library"
  homepage "https://github.com/Lbniese/bloom-seal"
  url "https://github.com/Lbniese/bloom-seal/releases/download/v0.1/bloom-seal-0.1.tar.gz"
  version "0.1"
  sha256 "e89baace0920c130c4dedbcc53958e2fdb293ffa4b045f6545157a3223397a88"
  license :cannot_represent # Owner license decision pending; replace with chosen SPDX identifier before publishing.

  depends_on "cmake" => :build
  depends_on "openssl@4"

  def install
    system "cmake", "-S", ".", "-B", "build",
           "-DBUILD_TESTING=OFF",
           "-DBLOOM_SEAL_BUILD_CLI=ON",
           "-DOPENSSL_ROOT_DIR=#{formula_opt_prefix("openssl@4")}",
           *std_cmake_args
    system "cmake", "--build", "build", "--parallel"
    system "cmake", "--install", "build"
    doc.install "README.md"
  end

  test do
    assert_match "bloom-seal 0.1", shell_output("#{bin}/bloom-seal --version")
    (testpath/"plain.txt").write "bloom-seal homebrew test payload\n"
    system bin/"bloom-seal", "keygen", "-o", testpath/"identity.txt"
    recipient = shell_output("#{bin}/bloom-seal recipient -i #{testpath}/identity.txt").strip
    assert_match "age1pq1", recipient
    system bin/"bloom-seal", "encrypt", "-r", recipient, "-o", testpath/"plain.age", testpath/"plain.txt"
    system bin/"bloom-seal", "decrypt", "-i", testpath/"identity.txt", "-o", testpath/"recovered.txt",
           testpath/"plain.age"
    assert_equal (testpath/"plain.txt").read, (testpath/"recovered.txt").read
  end
end
