"""Confere a procedência da paleta e se o tema usa só cores rats Original v1."""
import hashlib, pathlib, re, sys, tomllib

root = pathlib.Path(__file__).resolve().parent.parent
package = tomllib.loads((root / "package.toml").read_text())
palette_file = root / "palette" / "rats-original-v1.toml"
digest = hashlib.sha256(palette_file.read_bytes()).hexdigest()
if digest != package["palette_sha256"]:
    sys.exit(f"SHA-256 da paleta divergente: {digest}")
palette = tomllib.loads(palette_file.read_text())
allowed = {v.upper() for group in palette["roles"].values() for v in group.values()
           if isinstance(v, str) and v.startswith("#")}
theme = (root / "rats.zsh-theme").read_text()
used = {c.upper() for c in re.findall(r"%F\{(#[0-9A-Fa-f]{6})\}", theme)}
if not used:
    sys.exit("nenhuma cor encontrada no tema")
outside = sorted(used - allowed)
if outside:
    sys.exit(f"cores fora da paleta: {', '.join(outside)}")
if re.search(r"\$\{?fg(_bold)?\[", theme):
    sys.exit("o tema não deve usar as cores ANSI de fg[]/fg_bold[]")
print("cores ok:", ", ".join(sorted(used)))
