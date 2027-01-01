// Footnote popups, after the behaviour of the HTML edition of SICP:
// clicking a footnote number shows the note just below the paragraph,
// clicking anywhere else closes it. Without JS, the links jump to the notes.
document.addEventListener("click", (event) => {
  const old = document.getElementById("footnote_popup");
  const link = event.target.closest("a.footnote_link");
  if (old) old.remove();
  if (!link) return;

  const note = document.querySelector(link.getAttribute("href"));
  if (!note) return;
  event.preventDefault();

  const popup = document.createElement("div");
  popup.id = "footnote_popup";
  popup.innerHTML = note.innerHTML;

  const block = link.closest("p, li, blockquote") || link;
  const main = document.querySelector("main");
  main.style.position = "relative";
  popup.style.top = (block.getBoundingClientRect().bottom - main.getBoundingClientRect().top + 8) + "px";
  main.appendChild(popup);
});
