"""Move each cask to its app's latest release."""
import hashlib, pathlib, re, urllib.request


def get(url):
    with urllib.request.urlopen(url, timeout=120) as r:
        return r.read(), r.geturl()


for path in sorted(pathlib.Path("Casks").glob("*.rb")):
    text = path.read_text(encoding="utf-8")
    old = re.search(r'^  version "([^"]+)"', text, re.M).group(1)
    url = re.search(r'^  url "([^"]+)"', text, re.M).group(1)
    repo = url.split("/releases/")[0]
    latest = get(repo + "/releases/latest")[1].rsplit("/v", 1)[1]
    if latest == old:
        continue
    digest = hashlib.sha256(get(url.replace("#{version}", latest))[0]).hexdigest()
    text = text.replace(f'version "{old}"', f'version "{latest}"', 1)
    text = re.sub(r'^  sha256 "[0-9a-f]+"', f'  sha256 "{digest}"', text, count=1, flags=re.M)
    path.write_text(text, encoding="utf-8", newline="\n")
    print(f"{path.stem}: {old} -> {latest}")
