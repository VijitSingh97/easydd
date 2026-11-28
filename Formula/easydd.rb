class Easydd < Formula
  desc "Write raw images to external macOS disks with a progress bar"
  homepage "https://github.com/VijitSingh97/easydd"
  url "https://github.com/VijitSingh97/easydd/archive/refs/tags/v0.0.5.tar.gz"
  sha256 "d062c0e46efa4c81cc2c1afdda1cb73430bdfdd385315a31c0ed8391186895ba"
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
    assert_match "easydd 0.0.5", shell_output("#{bin}/easydd --version")
    assert_match "Write a raw image", shell_output("#{bin}/easydd --help")
    (testpath/"invalid.txt").write "This is not a disk image."
    assert_match "Invalid file type", shell_output("#{bin}/easydd #{testpath}/invalid.txt 2>&1", 1)
  end
end
