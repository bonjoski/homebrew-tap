# typed: false
# frozen_string_literal: true

class Locksmith < Formula
  desc "Secure keychain-backed secrets manager with biometric authentication"
  homepage "https://github.com/bonjoski/locksmith"
  version "3.6.4"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bonjoski/locksmith/releases/download/v3.6.4/locksmith-darwin-arm64"
      sha256 "cb200e586c75354619e069ca14b6da76caf8361815abdf0f05659ff3e782cdf4"

      resource "summon-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.4/summon-locksmith-darwin-arm64"
        sha256 "bfd945e386cb533d31dca7d646bd6d0e8c950a9700eda1bfda08ddca07c2629f"
      end

      resource "git-credential-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.4/git-credential-locksmith-darwin-arm64"
        sha256 "5aa1188df9953c0ee4001d630bc4da81b17a68ab11355ef93ed3aaa8c7a0ecec"
      end

      resource "cockpit-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.4/locksmith-cockpit-darwin-arm64"
        sha256 "6f497538f2aaa48b7c51290f69e0815c2658991b61b0a52a4f537fb19b24247e"
      end

      def install
        bin.install "locksmith-darwin-arm64" => "locksmith"
        bin.install_symlink "locksmith" => "docker-credential-locksmith"
        resource("summon-arm64").stage do
          bin.install "summon-locksmith-darwin-arm64" => "summon-locksmith"
        end
        resource("git-credential-arm64").stage do
          bin.install "git-credential-locksmith-darwin-arm64" => "git-credential-locksmith"
        end
        resource("cockpit-arm64").stage do
          bin.install "locksmith-cockpit-darwin-arm64" => "locksmith-cockpit"
        end
      end
    else
      url "https://github.com/bonjoski/locksmith/releases/download/v3.6.4/locksmith-darwin-amd64"
      sha256 "83b0a057fedac4b3ee0c99b0c5f703afe6f96bcb8b5badde29c9aecef206f537"

      resource "summon-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.4/summon-locksmith-darwin-amd64"
        sha256 "b2ade7e7d89f16e4f95d7db5033930644836643b25a08d75f50fbef125461236"
      end

      resource "git-credential-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.4/git-credential-locksmith-darwin-amd64"
        sha256 "20ce31622d62ee4dc53dbcb9377bc5d756287e2035e8c95e0dd8c866b16e255c"
      end

      resource "cockpit-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.4/locksmith-cockpit-darwin-amd64"
        sha256 "803fd5cb42768a846db8162faa2932f88f0a55c3cf1ccde7f42e209fd6709580"
      end

      def install
        bin.install "locksmith-darwin-amd64" => "locksmith"
        bin.install_symlink "locksmith" => "docker-credential-locksmith"
        resource("summon-amd64").stage do
          bin.install "summon-locksmith-darwin-amd64" => "summon-locksmith"
        end
        resource("git-credential-amd64").stage do
          bin.install "git-credential-locksmith-darwin-amd64" => "git-credential-locksmith"
        end
        resource("cockpit-amd64").stage do
          bin.install "locksmith-cockpit-darwin-amd64" => "locksmith-cockpit"
        end
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bonjoski/locksmith/releases/download/v3.6.4/locksmith-linux-arm64"
      sha256 "ee6da086122fb9086bbcc54f4e235241299cb29fd02dcc994fd7023a4bf354fe"

      resource "git-credential-linux-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.4/git-credential-locksmith-linux-arm64"
        sha256 "c624faf520c7f5fd0a46f3fec5f5481a81026cc78de652fbacb3fe70dcbe64d9"
      end

      def install
        bin.install "locksmith-linux-arm64" => "locksmith"
        bin.install_symlink "locksmith" => "docker-credential-locksmith"
        resource("git-credential-linux-arm64").stage do
          bin.install "git-credential-locksmith-linux-arm64" => "git-credential-locksmith"
        end
      end
    else
      url "https://github.com/bonjoski/locksmith/releases/download/v3.6.4/locksmith-linux-amd64"
      sha256 "8bab34c283aeedc4e286e725d6522186593180ee94f64b749f3927019afaf919"

      resource "git-credential-linux-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.4/git-credential-locksmith-linux-amd64"
        sha256 "a2ac17b5c2befe312f5cccfbffda2f09c6fb73e42dc4ae34c1a3c118d0431b90"
      end

      def install
        bin.install "locksmith-linux-amd64" => "locksmith"
        bin.install_symlink "locksmith" => "docker-credential-locksmith"
        resource("git-credential-linux-amd64").stage do
          bin.install "git-credential-locksmith-linux-amd64" => "git-credential-locksmith"
        end
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/locksmith --version 2>&1")
    assert_predicate bin/"git-credential-locksmith", :exist?
    assert_predicate bin/"docker-credential-locksmith", :exist?
    assert_predicate bin/"locksmith-cockpit", :exist? if OS.mac?
  end
end
