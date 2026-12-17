# typed: false
# frozen_string_literal: true

# Formula for Dustbringer (bonjoski/dustbringer)
# Interactive counterfactual security fuzzer and regression test synthesizer
class Dustbringer < Formula
  desc "Interactive counterfactual security fuzzer and regression test synthesizer"
  homepage "https://github.com/bonjoski/dustbringer"
  url "https://github.com/bonjoski/dustbringer/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "d872e606ed4be533ccd2644eb9372bcc476382f8212b8c7477747dd749066d63"
  license "Apache-2.0"
  head "https://github.com/bonjoski/dustbringer.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = %W[
      -s -w
      -X github.com/bonjoski/dustbringer/pkg/version.Version=#{version}
    ]

    system "go", "build", *std_go_args(ldflags: ldflags.join(" ")), "./cmd/dustbringer"
  end

  test do
    assert_match "dustbringer v#{version}", shell_output("#{bin}/dustbringer --version")
  end
end
