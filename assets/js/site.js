'use strict';

(() => {
  const TOAST_MS    = 2400;
  const MAX_RESULTS = 60;

  const body = document.body;
  const base = body.dataset.base;
  const $    = selector => document.querySelector(selector);

  /* -------------------------------------------------------------------------------------------
     Navigation menu of a narrow screen
     ------------------------------------------------------------------------------------------- */

  const menuButton = $('.menu-button');
  const sidebar    = $('.sidebar');
  const backdrop   = $('.menu-backdrop');
  const menuClose  = $('.close-menu');

  const isMenuOpen = () => sidebar.classList.contains('open');

  function setMenu(open) {
    sidebar.classList.toggle('open', open);
    body.classList.toggle('menu-open', open);
    backdrop.hidden = !open;
    menuButton.setAttribute('aria-expanded', String(open));
    if (open) menuClose.focus();
  }

  // Close the menu and give the focus back to its button
  function closeMenu() {
    setMenu(false);
    menuButton.focus();
  }

  function initMenu() {
    menuButton.addEventListener('click', () => setMenu(!isMenuOpen()));
    menuClose.addEventListener('click', closeMenu);
    backdrop.addEventListener('click', closeMenu);

    matchMedia('(max-width: 720px)').addEventListener('change', event => {
      if (!event.matches && isMenuOpen()) setMenu(false);
    });

    document.addEventListener('keydown', e => {
      if (!isMenuOpen()) return;

      if (e.key === 'Escape') {
        closeMenu();
        return;
      }
      if (e.key !== 'Tab') return;

      // Tab goes round inside the open menu
      const focusable = [...sidebar.querySelectorAll('button, a[href]')];
      const first = focusable[0];
      const last  = focusable.at(-1);

      if (e.shiftKey && document.activeElement === first) {
        e.preventDefault();
        last.focus();
      }
      if (!e.shiftKey && document.activeElement === last) {
        e.preventDefault();
        first.focus();
      }
    });
  }

  /* -------------------------------------------------------------------------------------------
     Copy buttons of the code blocks
     ------------------------------------------------------------------------------------------- */

  function initCopyButtons() {
    const toast = $('.toast');
    let timer;

    function showToast(message) {
      toast.textContent = message;
      toast.classList.add('visible');

      clearTimeout(timer);
      timer = setTimeout(() => toast.classList.remove('visible'), TOAST_MS);
    }

    // Without access to the clipboard the code is only selected, for Ctrl+C
    function selectContents(element) {
      const range = document.createRange();
      range.selectNodeContents(element);

      const selection = getSelection();
      selection.removeAllRanges();
      selection.addRange(range);
    }

    for (const button of document.querySelectorAll('[data-copy]')) {
      button.addEventListener('click', async () => {
        const code = document.getElementById(button.dataset.copy);
        try {
          await navigator.clipboard.writeText(code.textContent);
          showToast('Code copied.');
        } catch {
          selectContents(code);
          showToast('Code selected. Press Ctrl+C to copy it.');
        }
      });
    }
  }

  /* -------------------------------------------------------------------------------------------
     Search dialog and keyboard shortcuts
     ------------------------------------------------------------------------------------------- */

  function initSearch() {
    const dialog  = $('.search-dialog');
    const input   = document.getElementById('doc-search');
    const results = $('.search-results');
    const status  = $('.search-status');

    let catalog;
    let links = [];
    let selected = -1;
    let returnFocus;

    // catalog.json is read once, at the first search
    async function loadCatalog() {
      if (catalog) return;

      const response = await fetch(base + 'catalog.json');
      if (!response.ok) throw new Error('Could not read the function catalog.');
      catalog = await response.json();
    }

    function clearResults() {
      results.replaceChildren();
      selected = -1;
      links = [];
    }

    // Mark a result as selected. The index wraps at both ends of the list
    function select(index, moveFocus = false) {
      if (!links.length) return;

      links[selected]?.removeAttribute('data-selected');
      selected = (index + links.length) % links.length;

      const link = links[selected];
      link.setAttribute('data-selected', '');
      if (moveFocus) link.focus({ preventScroll: true });
      link.scrollIntoView({ block: 'nearest' });
    }

    // Every word of the query must be in the name or in the description
    function matches(doc, words) {
      const text = [doc.name, doc.summary, doc.category].join(' ').toLowerCase();
      return words.every(word => text.includes(word));
    }

    // Names that start with the query go first
    function prefixFirst(docs, query) {
      const starts = doc => doc.name.toLowerCase().startsWith(query);
      return docs.sort((a, b) => Number(starts(b)) - Number(starts(a)));
    }

    function resultLink(doc) {
      const link = document.createElement('a');
      link.className = 'search-result';
      link.href = base + doc.url;

      const name = document.createElement('div');
      name.className = 'search-result-heading';
      const title = document.createElement('span');
      title.textContent = doc.name;

      const category = document.createElement('span');
      category.className = 'entry-category';
      category.textContent = doc.category;
      name.append(title, category);

      const summary = document.createElement('p');
      summary.textContent = doc.summary;

      link.append(name, summary);
      return link;
    }

    function showResults(docs) {
      clearResults();

      if (!docs.length)
        status.textContent = 'No functions found. Try a different name or part of a description.';
      else if (docs.length > MAX_RESULTS)
        status.textContent = 'Type more characters to narrow the results.';
      else
        status.textContent = '';

      for (const doc of docs.slice(0, MAX_RESULTS)) {
        const link = resultLink(doc);
        results.append(link);
        links.push(link);
      }
    }

    async function search() {
      status.textContent = 'Loading search index…';
      try {
        await loadCatalog();
      } catch {
        clearResults();
        status.textContent = 'Could not load the search index.';
        return;
      }

      const query = input.value.trim().toLowerCase();
      const words = query.split(/\s+/).filter(Boolean);
      const found = catalog.documents.filter(doc => matches(doc, words));

      showResults(prefixFirst(found, query));
    }

    function openSearch() {
      if (!dialog.open) {
        returnFocus = isMenuOpen() ? menuButton : document.activeElement;
        setMenu(false);
        dialog.showModal();
      }
      input.focus();
      search();
    }

    // A click on the backdrop has the dialog itself as its target
    function clickedOutside(e) {
      if (e.target !== dialog) return false;

      const box = dialog.getBoundingClientRect();
      return e.clientX < box.left || e.clientX > box.right || e.clientY < box.top || e.clientY > box.bottom;
    }

    const isTyping = element => /INPUT|TEXTAREA|SELECT/.test(element.tagName) || element.isContentEditable;

    $('.search-trigger').addEventListener('click', openSearch);
    $('.close-search').addEventListener('click', () => dialog.close());

    dialog.addEventListener('close', () => returnFocus?.focus());

    dialog.addEventListener('click', e => {
      if (clickedOutside(e)) dialog.close();
    });

    input.addEventListener('input', search);

    results.addEventListener('focusin', e => {
      const index = links.indexOf(e.target);
      if (index >= 0 && index !== selected) select(index);
    });

    dialog.addEventListener('keydown', e => {
      const inInput  = document.activeElement === input;
      const inResult = links.includes(document.activeElement);
      if (!inInput && !inResult) return;

      if (e.key === 'ArrowDown') {
        e.preventDefault();
        select(selected + 1, inResult);
      } else if (e.key === 'ArrowUp') {
        e.preventDefault();
        select(selected < 0 ? links.length - 1 : selected - 1, inResult);
      } else if (e.key === 'Enter' && inInput && links.length > 0) {
        e.preventDefault();
        links[Math.max(0, selected)].click();
      }
    });

    // Ctrl+K opens the search from anywhere, the slash only when it is not typed into a field
    document.addEventListener('keydown', e => {
      const ctrlK = (e.ctrlKey || e.metaKey) && e.key.toLowerCase() === 'k';
      const slash = e.key === '/' && !dialog.open && !isTyping(document.activeElement);

      if (ctrlK || slash) {
        e.preventDefault();
        openSearch();
      }
    });
  }

  initMenu();
  initCopyButtons();
  initSearch();
})();
