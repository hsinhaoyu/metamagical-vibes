// Typeset ```math blocks with KaTeX. Without JS, the TeX source shows.
document.addEventListener("DOMContentLoaded", () => {
  for (const pre of document.querySelectorAll("pre.math")) {
    const div = document.createElement("div");
    div.className = "math";
    katex.render(pre.textContent, div, { displayMode: true, throwOnError: false });
    pre.replaceWith(div);
  }
});
