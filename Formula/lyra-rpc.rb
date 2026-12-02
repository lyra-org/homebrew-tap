class LyraRpc < Formula
  desc "Discord rich presence for the Lyra music server"
  homepage "https://github.com/lyra-org/lyra-rpc"
  url "https://github.com/lyra-org/lyra-rpc/archive/refs/tags/v0.0.1.tar.gz"
  sha256 "2d97ba484232b83811ff5e6e7e59748b4bf00ba15bfe12b26cc605940ff0dd53"
  license :cannot_represent
  head "https://github.com/lyra-org/lyra-rpc.git", branch: "main"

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
