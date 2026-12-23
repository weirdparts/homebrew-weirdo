"""Generate the tap after verifying the published downloads."""
from hashlib import sha256
from pathlib import Path
import re
import sys
from urllib.request import urlopen

ROOT = Path(__file__).resolve().parents[1]
BASE = "https://github.com/weirdparts/weirdo/releases/download"
MAC = ("aarch64-apple-darwin", "x86_64-apple-darwin")
LINUX = ("aarch64-unknown-linux-gnu", "x86_64-unknown-linux-gnu")


def hashes(version):
    prefix = f"{BASE}/v{version}/"
    with urlopen(prefix + "SHA256SUMS", timeout=60) as response:
        sums = {name: digest for digest, name in
                (line.split() for line in response.read().decode("ascii").splitlines() if line)}
    result = {}
    for product, hosts, suffix in [("weirdo", MAC + LINUX, "tar.xz"), ("Weirdware", MAC, "zip")]:
        for host in hosts:
            name = f"{product}-{version}-{host}.{suffix}"
            digest = sha256()
            with urlopen(prefix + name, timeout=120) as response:
                for block in iter(lambda: response.read(1024 * 1024), b""):
                    digest.update(block)
            if digest.hexdigest() != sums[name]:
                raise ValueError(f"Digest mismatch for {name}")
            result[product, host] = digest.hexdigest()
    return result


def generate(version, sums, root):
    formula = ['class Weirdo < Formula',
               '  desc "Build and upload projects for Weirdware boards"',
               '  homepage "https://docs.weirdware.net/"',
               f'  version "{version}"',
               '  license any_of: ["MIT", "Apache-2.0"]']
    for os, hosts in [("macos", MAC), ("linux", LINUX)]:
        formula += ["", f"  on_{os} do"]
        for cpu, host in zip(("arm", "intel"), hosts):
            formula += [f"    on_{cpu} do",
                        f'      url "{BASE}/v#{{version}}/weirdo-#{{version}}-{host}.tar.xz"',
                        f'      sha256 "{sums["weirdo", host]}"',
                        "    end", ""]
        formula[-1] = "  end"
    formula += ["", "  def install", '    bin.install "weirdo"', "  end", "",
                "  test do", '    system bin/"weirdo", "init", "blink", "--board", "chiare", "--runtime", "rust"',
                '    assert_path_exists testpath/"blink/weird.toml"', "  end", "end"]
    cask = f'''cask "weirdo-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "{version}"
  sha256 arm:   "{sums["Weirdware", MAC[0]]}",
         intel: "{sums["Weirdware", MAC[1]]}"

  url "{BASE}/v#{{version}}/Weirdware-#{{version}}-#{{arch}}-apple-darwin.zip",
      verified: "github.com/weirdparts/weirdo/"
  name "Weirdware"
  desc "Desktop IDE for Weirdware boards"
  homepage "https://app.weirdware.net/"

  auto_updates true
  depends_on macos: :ventura

  app "Weirdware.app"
end
'''
    for path, data in [("Formula/weirdo.rb", "\n".join(formula) + "\n"), ("Casks/weirdo-desktop.rb", cask)]:
        (root / path).parent.mkdir(exist_ok=True, parents=True)
        (root / path).write_text(data)


if __name__ == "__main__":
    if len(sys.argv) != 2 or not re.fullmatch(r"\d+\.\d+\.\d+", sys.argv[1]):
        raise SystemExit("Usage: python3 scripts/update.py 0.1.0")
    generate(sys.argv[1], hashes(sys.argv[1]), ROOT)
