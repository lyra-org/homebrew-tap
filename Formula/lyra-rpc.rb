class LyraRpc < Formula
  desc "Discord rich presence for the Lyra music server"
  homepage "https://github.com/lyra-org/lyra-rpc"
  url "https://github.com/lyra-org/lyra-rpc/archive/refs/tags/v0.0.1.tar.gz"
  sha256 "2d97ba484232b83811ff5e6e7e59748b4bf00ba15bfe12b26cc605940ff0dd53"
  license :cannot_represent
  head "https://github.com/lyra-org/lyra-rpc.git", branch: "main"

  bottle do
    root_url "https://github.com/lyra-org/homebrew-tap/releases/download/lyra-rpc-0.0.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "26a172c694422e017c36e1fa139d1291e270881815f6bfe4d1c976aed50bd9d7"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "681c103c1d818d88824ecc80c217bde33574187d2aa9810f3d3a968ce9da0f79"
  end

  depends_on "zig" => :build

  def install
    system "zig", "build", *std_zig_args(release_mode: :safe)
  end

  service do
    run opt_bin/"lyra-rpc"
    keep_alive crashed: true
    log_path var/"log/lyra-rpc.log"
    error_log_path var/"log/lyra-rpc.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lyra-rpc --version")
  end
end
