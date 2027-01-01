"""Expand <pre class="scheme">…</pre> in src/*.html into highlighted blocks.
Lines beginning with "=> " are REPL results, set in italic like the book."""
import html, re, subprocess, sys, pathlib

root = pathlib.Path(__file__).resolve().parent.parent
hl = root / "tools" / "highlight.scm"

def highlight(code):
    return subprocess.run(["guile", "--no-auto-compile", str(hl)], input=code,
                          capture_output=True, text=True, check=True).stdout

def block(m):
    src = html.unescape(m.group(1)).strip("\n")
    out, chunk = [], []
    def flush():
        if chunk:
            out.append(highlight("\n".join(chunk)))
            chunk.clear()
    for line in src.split("\n"):
        if line.startswith("=> "):
            flush()
            out.append('<span class="repl-result">%s</span>' % html.escape(line[3:]))
        else:
            chunk.append(line)
    flush()
    return '<div class="lisp"><pre class="scheme"><code>%s</code></pre></div>' % "\n".join(out)

for f in sorted((root / "src").glob("*.html")):
    text = re.sub(r'<pre class="scheme">(.*?)</pre>', block, f.read_text(), flags=re.S)
    (root / f.name).write_text(text)
    print("built", f.name)
