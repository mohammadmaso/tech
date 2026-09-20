// The only first-party JavaScript on the site: ~40 lines, no dependencies.
// Fetches /index.json once, then filters it in memory on every keystroke.
(function () {
  const input = document.getElementById('q');
  const list = document.getElementById('results');
  const status = document.getElementById('search-status');
  let docs = null;

  fetch('/index.json')
    .then((r) => r.json())
    .then((d) => {
      docs = d;
      status.textContent = `${docs.length} entries indexed.`;
      if (input.value) render(input.value);
    })
    .catch(() => { status.textContent = 'could not load the search index.'; });

  // A document matches when every whitespace-separated term appears somewhere in
  // its title, tags, section or body. Title hits rank above body hits.
  function score(doc, terms) {
    const title = doc.t.toLowerCase();
    const hay = (doc.t + ' ' + doc.g.join(' ') + ' ' + doc.s + ' ' + doc.b).toLowerCase();
    let s = 0;
    for (const term of terms) {
      if (!hay.includes(term)) return 0;
      s += title.includes(term) ? 10 : 1;
    }
    return s;
  }

  function render(query) {
    const terms = query.toLowerCase().split(/\s+/).filter(Boolean);
    list.replaceChildren();
    if (!docs || !terms.length) {
      status.textContent = docs ? `${docs.length} entries indexed.` : status.textContent;
      return;
    }
    const hits = docs
      .map((d) => [score(d, terms), d])
      .filter(([s]) => s > 0)
      .sort((a, b) => b[0] - a[0] || (b[1].d > a[1].d ? 1 : -1))
      .slice(0, 50);

    status.textContent = hits.length
      ? `${hits.length} result${hits.length === 1 ? '' : 's'}.`
      : 'no results.';

    for (const [, d] of hits) {
      const li = document.createElement('li');
      const time = document.createElement('time');
      time.textContent = d.d || d.s;
      const a = document.createElement('a');
      a.href = d.u;
      a.textContent = d.t;
      li.append(time, a);
      list.append(li);
    }
  }

  input.addEventListener('input', () => render(input.value));

  // Support /search/?q=term so results can be linked to.
  const q = new URLSearchParams(location.search).get('q');
  if (q) { input.value = q; render(q); }
})();
