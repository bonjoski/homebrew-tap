# typed: false
# frozen_string_literal: true

class Locksmith < Formula
  desc "Secure keychain-backed secrets manager with biometric authentication"
  homepage "https://github.com/bonjoski/locksmith"
  version "3.6.5"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bonjoski/locksmith/releases/download/v3.6.5/locksmith-darwin-arm64"
      sha256 "ba0d98af1f4451311c742cc7595195f0f0f9b8bde0cbdc8768df8d246313750b"

      resource "summon-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.5/summon-locksmith-darwin-arm64"
        sha256 "0585943f45338919bb30195fc13b11470da2c9ff57da9df0a660acee98095f97"
      end

      resource "git-credential-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.5/git-credential-locksmith-darwin-arm64"
        sha256 "041f657d3a1b9c867e1fb3a8e6705a3ff6c0660f4339fa66c3e0ce771df26de0"
      end

      resource "cockpit-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.5/locksmith-cockpit-darwin-arm64"
        sha256 "546082706b1997bd9e6a8fe96ce6e16416b6de479f035f0c97a5c379fe86af00"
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
      url "https://github.com/bonjoski/locksmith/releases/download/v3.6.5/locksmith-darwin-amd64"
      sha256 "4f1d38f6f47d26b86b97d551314775a97def6e1fc6ef82e992b8234bda27060c"

      resource "summon-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.5/summon-locksmith-darwin-amd64"
        sha256 "aefc6c9f111a12871a9c0ebc3e7ad2829b1e7c497cd2646f91fa380463b91892"
      end

      resource "git-credential-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.5/git-credential-locksmith-darwin-amd64"
        sha256 "8073037d955513b1789f0817ef03a032383754210e6a05d2bfae074cc6f85eed"
      end

      resource "cockpit-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.5/locksmith-cockpit-darwin-amd64"
        sha256 "ce76e57b87308ae1144f9226eb3070447c5d813b376ffea13ac295cbf9e845ac"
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
      url "https://github.com/bonjoski/locksmith/releases/download/v3.6.5/locksmith-linux-arm64"
      sha256 "c23f8f42d9f97491ccd17432cff3fd8ea4906f857d95ef4003f2b83f7775b407"

      resource "git-credential-linux-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.5/git-credential-locksmith-linux-arm64"
        sha256 "591f496220a129d5c9ba5be25255e144832372782617588d34e8a5881b0d5e7b"
      end

      def install
        bin.install "locksmith-linux-arm64" => "locksmith"
        bin.install_symlink "locksmith" => "docker-credential-locksmith"
        resource("git-credential-linux-arm64").stage do
          bin.install "git-credential-locksmith-linux-arm64" => "git-credential-locksmith"
        end
      end
    else
      url "https://github.com/bonjoski/locksmith/releases/download/v3.6.5/locksmith-linux-amd64"
      sha256 "a2ebbe4ed2703f4a11afaffc6ec8c79ec437630f5c4825b920213e0c6649a033"

      resource "git-credential-linux-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.5/git-credential-locksmith-linux-amd64"
        sha256 "7d058b8ab82c9fbe5ce01929abbc4d027680458830025065be335b065d598904"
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
