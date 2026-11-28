class Easydd < Formula
  desc "Write raw images to external macOS disks with a progress bar"
  homepage "https://github.com/VijitSingh97/easydd"
  url "https://github.com/VijitSingh97/easydd/archive/refs/tags/v0.0.3.tar.gz"
  sha256 "9a67d34d4530ebf06318ad45ad5dcadebc44c9623d4ab8fae95aa84cefe20c0a"
  license "MIT"

  depends_on macos: :sonoma
  depends_on "pv"
  depends_on "python@3.13"

  def install
    inreplace "bin/easydd", "#!/usr/bin/env python3",
              "#!#{formula_opt_bin("python@3.13")}/python3.13"
    bin.install "bin/easydd"
    zsh_completion.install "completions/_easydd"
  end

  test do
    assert_match "easydd 0.0.3", shell_output("#{bin}/easydd --version")
    assert_match "Write a raw image", shell_output("#{bin}/easydd --help")
    (testpath/"invalid.txt").write "This is not a disk image."
    assert_match "Invalid file type", shell_output("#{bin}/easydd #{testpath}/invalid.txt 2>&1", 1)
  end
end
