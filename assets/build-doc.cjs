'use strict';

const fs = require('node:fs');
const http = require('node:http');
const path = require('node:path');
const ROOT = path.resolve(__dirname, '..');
const referenceUrl = 'reference/index.html';
const buildUrl = 'reference/build/index.html';
const logo = 'assets/images/logo-xdev.svg';
const interFont = 'assets/fonts/InterVariable.woff2';
const siteTitle = 'xDev Documentation';

const CATEGORIES = [
  { id: 'functions', folder: 'Functions', name: 'Functions', url: referenceUrl, description: 'Functions of the xDev runtime.' },
  { id: 'curl', folder: 'user-lib/curl', name: 'CURL', group: 'User libraries', description: 'HTTP and network transfer bindings.' },
  { id: 'fonts', folder: 'user-lib/fonts', name: 'Fonts', group: 'User libraries', description: 'Fonts of the screen and of GUI controls, and the built-in 9x18 bitmap font.', landing: 'Fonts' },
  {
    id: 'gtglfw',
    folder: 'user-lib/gtglfw',
    name: 'GTGLFW',
    group: 'User libraries',
    description: 'GLFW and OpenGL terminal driver for Windows and Linux.',
    landing: 'GTGLFW',
    details: `GTGLFW is the xDev terminal window driver for Windows and Linux, built on GLFW and OpenGL. It provides a UTF-8 text screen in its own resizable window. Standard screen functions such as DispOutAt(), Inkey(), SetColor() and DispBox() work through the driver.

It supports resizing, maximization, Alt+Enter full screen, monitor DPI scaling, keyboard and mouse input, the clipboard, a blinking cursor, window titles and icons, images, message boxes and file dialogs. The built-in 9x18 bitmap font means that no font file is required.

Supported platforms are Windows, Linux X11 and Linux Wayland. macOS is not supported. Build with make. Use REQUEST GTGLFW to link the driver.`,
  },
  { id: 'gtsdl3', folder: 'user-lib/gtsdl3', name: 'GTSDL3', group: 'User libraries', description: 'SDL3 terminal driver for Windows and Linux.', landing: 'GTSDL3', details: 'GTSDL3 is the xDev terminal window driver built on SDL3. It provides a UTF-8 text screen, resizing, full screen, DPI scaling, keyboard and mouse input, clipboard text, images, sound, message boxes and file dialogs on Windows, Linux X11 and Linux Wayland. It includes a 9x18 bitmap font. Build with make. The build finds SDL3 through pkg-config.' },
  { id: 'gtwvt', folder: 'user-lib/gtwvt', name: 'GTWVT', group: 'User libraries', description: 'Windows terminal driver.', landing: 'GTWVT', details: 'GTWVT is the xDev terminal window driver for Windows. It provides a UTF-8 text screen, resizing, full screen, DPI scaling, selectable font properties, keyboard and mouse input, clipboard text, message boxes and file dialogs. Build with make.' },
  { id: 'gtxwc', folder: 'user-lib/gtxwc', name: 'GTXWC', group: 'User libraries', description: 'X11 terminal driver for Linux.', landing: 'GTXWC', details: 'GTXWC is the xDev terminal window driver for Linux, built on Xlib. It supports X11 and Wayland through XWayland, UTF-8 text, resizing, full screen, keyboard and mouse input, clipboard text, images, sound, message boxes and file dialogs. It uses the fixed 9x18 font from xfonts-base.' },
  { id: 'gui', folder: 'user-lib/gui', name: 'GUI', group: 'User libraries', description: 'Windows graphical user interface bindings.' },
  { id: 'hpdf', folder: 'user-lib/hpdf', name: 'HPDF', group: 'User libraries', description: 'PDF generation with libHaru.' },
  { id: 'json', folder: 'user-lib/json', name: 'JSON', group: 'User libraries', description: 'Encode and decode UTF-8 JSON and inspect errors.', details: 'JSON is available on Windows and Linux. In the xDev source tree, make builds libxjson.a. xDev links libraries in lib/xdev automatically.' },
  { id: 'mytiff', folder: 'user-lib/mytiff', name: 'MyTiff', group: 'User libraries', description: 'Widget toolkit and application event handling.' },
  { id: 'openssl', folder: 'user-lib/openssl', name: 'OpenSSL', group: 'User libraries', description: 'Cryptography and TLS bindings.' },
  { id: 'qrcode', folder: 'user-lib/qrcode', name: 'QRCode', group: 'User libraries', description: 'QR code generation.' },
  { id: 'rdd', folder: 'Function-RDD', name: 'RDD', group: 'User libraries', description: 'Database areas, records and database-driver interfaces.' },
  {
    id: 'svg',
    folder: 'user-lib/svg',
    name: 'SVG',
    group: 'User libraries',
    description: 'Write SVG shapes, paths and text from xDev programs.',
    details: `Open a drawing with svgInit(), pass the handle to the drawing routines and finish with svgClose(). The output width and height are in pixels. The optional nViewSize sets a separate square coordinate system. For example, use 24 drawing units on each axis for an icon written as 512 × 512 pixels.

Each drawing starts with a black pen one unit wide and flat ends. Use svgPen() to set the width, color and round ends and joins for subsequent outlines and lines. An outline is centered on the shape boundary. Filled shapes and text take their own color. In inline SVG on a web page, "currentColor" uses the inherited CSS text color.

Draw lines, rectangles, circles, ellipses and polygons. Rectangles and polygons accept a corner radius. Arcs and circular sectors use degrees, with 0 pointing right and 90 pointing down. Use svgPath() or svgFilledPath() to draw from SVG path commands for lines, arcs and curves. Text is UTF-8 and XML-escaped. Include svg.ch for the font-weight and alignment constants.

The library is available on Windows and Linux and has no additional library dependencies. Run make in the xDev source tree to build libxsvg.a. xDev links the libraries in lib/xdev automatically.`,
  },
  { id: 'tui', folder: 'user-lib/tui', name: 'TUI', group: 'User libraries', description: 'Text user interface controls.' },
  { id: 'webgui', folder: 'user-lib/webgui', name: 'WebGUI', group: 'User libraries', description: 'Windows desktop interfaces rendered by WebView2.', details: 'Create windows, controls and layouts in xDev, or open a local HTML page and exchange JSON messages with it. The WebGUI entry covers requirements, building and a first program.' },
  { id: 'xml', folder: 'user-lib/xml', name: 'XML', group: 'User libraries', description: 'XML parsing and document operations.' },
  { id: 'zlib', folder: 'user-lib/zlib', name: 'Zlib', group: 'User libraries', description: 'Compression and decompression bindings.' },
  {
    id: 'classes',
    folder: 'Classes',
    name: 'Classes',
    group: 'Language',
    description: 'Classes of the xDev runtime.',
    guides: ['Classes in C', 'Classes in PRG'],
    details: `xDev lets you write a class in two ways: in .prg code with CREATE CLASS, or in C with the runtime API of classes.h. The program uses both the same way. The class function, such as Point(), returns a new object, Point():New( 1, 2 ) sets its variables, and oPoint:Move( 1, 1 ) sends it a message.

A class in .prg is the usual choice. It has typed variables (DATA x AS FLOAT), class variables, methods, properties with ACCESS and ASSIGN, inheritance with FROM and Super, scopes (EXPORTED, PROTECTED, HIDDEN, READONLY), operators, DELEGATE, ON ERROR and destructors. xdev compiles it to machine code like any other .prg code.

A class in C fits where the work is done in C anyway: a wrapper of a C library, a data structure that must be fast, or code that talks to the operating system. Its methods are C functions; the class is made once at run time and then behaves like a .prg class, with typed variables and checked arguments. The C file is compiled with exception support and linked with the program, either as an object file or in a static library.

Classes in PRG shows a complete class with inheritance. Classes in C shows the Point class in C, ready to compile, and the program that uses it.`,
  },
  { id: 'directives', folder: 'Directives', name: 'Directives', group: 'Language', description: 'Preprocessor directives and compile-time definitions.' },
  { id: 'operators', folder: 'Operators', name: 'Operators', group: 'Language', description: 'Expressions, comparisons and logical operations.' },
  { id: 'statements', folder: 'Statements', name: 'Statements', group: 'Language', description: 'Declarations, control flow and program structure.' },
  { id: 'build', folder: 'Build', name: 'Building', group: 'Build', description: 'Building programs and libraries with xdev.' },
];

const KNOWN_SECTIONS = [
  'TEMPLATE',
  'NAME',
  'CATEGORY',
  'ONELINER',
  'SYNTAX',
  'ARGUMENTS',
  'RETURNS',
  'DESCRIPTION',
  'VARIABLES',
  'METHODS',
  'NOTES',
  'EXAMPLES',
  'OUTPUT',
  'IMAGE',
  'HEADER',
  'SEEALSO',
];

const HTML_ESCAPES = {
  '&': '&amp;',
  '<': '&lt;',
  '>': '&gt;',
  '"': '&quot;',
  "'": '&#39;',
};

function escapeHtml(value) {
  return String(value ?? '').replace(
    /[&<>"']/g,
    (character) => HTML_ESCAPES[character],
  );
}

function inlineMarkdown(value) {
  return String(value ?? '')
    .split(/(`[^`]+`)/g)
    .map((part) => {
      if (part.startsWith('`') && part.endsWith('`')) {
        return `<code>${escapeHtml(part.slice(1, -1))}</code>`;
      }

      return escapeHtml(part)
        .replace(/\[([^\]\n]+)\]\((https:\/\/[^\s)]+|#[\w-]+)\)/g, '<a href="$2">$1</a>')
        .replace(/\*\*([^*]+)\*\*/g, '<strong>$1</strong>')
        .replace(/\*([^*]+)\*/g, '<em>$1</em>');
    })
    .join('');
}

function docBlocks(source) {
  const blocks = [];

  for (const match of String(source).matchAll(/\/\*[\s\S]*?(?:\*\/|$)/g)) {
    if (/\$DOC\$/.test(match[0])) {
      blocks.push({
        text: match[0],
        start: match.index,
        end: match.index + match[0].length,
      });
    }
  }

  return blocks;
}

function trimBlock(value, dedent = true) {
  const lines = value.replace(/\r\n?/g, '\n').split('\n');

  while (lines.length > 0 && !lines[0].trim()) {
    lines.shift();
  }

  while (lines.length > 0 && !lines.at(-1).trim()) {
    lines.pop();
  }

  let indentation = 0;

  if (dedent) {
    indentation = Math.min(
      ...lines
        .filter((line) => line.trim())
        .map((line) => line.match(/^\s*/)[0].length),
    );

    if (!Number.isFinite(indentation)) {
      indentation = 0;
    }
  }

  return lines.map((line) => line.slice(indentation)).join('\n');
}

function unwrapDocComment(docBlock) {
  return String(docBlock)
    .replace(/^\/\*/, '')
    .replace(/\*\/$/, '')
    .replace(/\r\n?/g, '\n')
    .split('\n')
    .map((line) => line.replace(/^[\t ]*\*(?: )?/, ''));
}

function parseSections(docBlock, diagnostics) {
  const lines = unwrapDocComment(docBlock);
  const sections = {};

  let active = false;
  let currentSection;

  for (const line of lines) {
    const marker = line.match(/^\s*\$([A-Z][A-Z0-9_]*)\$(.*)$/);

    if (marker) {
      const [, name, inlineText] = marker;

      if (inlineText.trim() && (active || name === 'DOC')) {
        diagnostics.push(`Documentation marker $${name}$ must be on a line by itself.`);
      }

      if (name === 'DOC') {
        active = true;
        continue;
      }

      if (name === 'DOCEND' || name === 'END') {
        break;
      }

      if (active) {
        currentSection = name;
        sections[currentSection] ??= [];
      }

      continue;
    }

    if (active && currentSection) {
      sections[currentSection].push(line);
    }
  }

  return Object.fromEntries(
    Object.entries(sections).map(([name, sectionLines]) => [
      name,
      trimBlock(sectionLines.join('\n'), name !== 'OUTPUT'),
    ]),
  );
}

function parseSource(source) {
  const text = String(source);
  const blocks = docBlocks(text);
  const diagnostics = [];
  const documents = [];

  for (const [index, block] of blocks.entries()) {
    if (!block.text.endsWith('*/')) {
      diagnostics.push('Documentation comment is missing its closing */.');
      continue;
    }

    if (!/\$(?:DOCEND|END)\$/.test(block.text)) {
      diagnostics.push('Documentation block is missing $DOCEND$.');
      continue;
    }

    const sections = parseSections(block.text, diagnostics);

    for (const key of ['NAME', 'ONELINER']) {
      if (!sections[key]) diagnostics.push(`Documentation block is missing $${key}$.`);
    }

    for (const key of Object.keys(sections)) {
      if (!KNOWN_SECTIONS.includes(key)) {
        diagnostics.push(`Unknown documentation section: ${key}.`);
      }
    }

    const nextBlockStart = blocks[index + 1]?.start ?? text.length;
    const sourceExample = trimBlock(text.slice(block.end, nextBlockStart));

    documents.push({
      sections,
      sourceExample,
      example: sections.EXAMPLES || sourceExample,
    });
  }

  return { documents, diagnostics };
}

function slug(value) {
  return (
    value
      .normalize('NFKD')
      .replace(/[\u0300-\u036f]/g, '')
      .toLowerCase()
      .replace(/[^a-z0-9_-]+/g, '-')
      .replace(/^-|-$/g, '') || 'entry'
  );
}

function toPosixPath(relativePath) {
  return relativePath.split(path.sep).join('/');
}

function encodePathSegments(relativePath) {
  return relativePath.split('/').map(encodeURIComponent).join('/');
}

const SOURCE_COLLECTIONS = [
  { id: 'examples', name: 'Examples', directory: 'examples' },
  { id: 'tests', name: 'Tests', directory: 'tests' },
];

function documentImages(root, sourcePath, sections, diagnostics) {
  const images = [];
  const names = (sections.IMAGE || '').split('\n').map((line) => line.trim()).filter(Boolean);

  for (const name of new Set(names)) {
    if (!/\.png$/i.test(name) || /[\\/:\x00-\x1f]/.test(name)) {
      diagnostics.push(`${sourcePath}: $IMAGE$ requires a PNG filename without a directory: ${name}`);
      continue;
    }

    const relativePath = toPosixPath(path.join(path.dirname(sourcePath), 'images', name));
    const filePath = path.join(root, relativePath);
    if (!fs.existsSync(filePath) || !fs.statSync(filePath).isFile()) {
      diagnostics.push(`${sourcePath}: $IMAGE$ file not found: ${relativePath}`);
      continue;
    }

    const imageDirectory = fs.realpathSync(path.dirname(filePath)) + path.sep;
    const outsideImages = !fs.realpathSync(filePath).startsWith(imageDirectory);
    const outsideProject = !imageDirectory.startsWith(fs.realpathSync(root) + path.sep);
    if (outsideImages || outsideProject) {
      diagnostics.push(`${sourcePath}: $IMAGE$ must stay inside its local images directory: ${name}`);
      continue;
    }

    const signature = fs.readFileSync(filePath).subarray(0, 8);
    if (!signature.equals(Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]))) {
      diagnostics.push(`${sourcePath}: $IMAGE$ is not a PNG file: ${relativePath}`);
      continue;
    }

    images.push({ name, path: relativePath, url: encodePathSegments(relativePath) });
  }
  return images;
}

function buildSourceCollection(collection, root) {
  const files = [];
  const diagnostics = [];

  function walk(directory) {
    if (!fs.existsSync(directory)) {
      return;
    }

    for (const entry of fs.readdirSync(directory, { withFileTypes: true })) {
      const filePath = path.join(directory, entry.name);
      const relativePath = toPosixPath(path.relative(root, filePath));

      if (entry.isDirectory()) {
        walk(filePath);
        continue;
      }

      if (!entry.isFile()) {
        continue;
      }

      const isPrg = /\.prg$/i.test(entry.name);
      const isUtf8Demo = relativePath === 'examples/UTF-8-demo.txt';

      if (!isPrg && !isUtf8Demo) {
        continue;
      }

      const source = fs.readFileSync(filePath, 'utf8');
      const kind = isPrg ? 'prg' : 'text';
      const parsed = kind === 'prg'
        ? parseSource(source)
        : { documents: [], diagnostics: [] };

      for (const message of parsed.diagnostics) {
        diagnostics.push(`${relativePath}: ${message}`);
      }

      const document = parsed.documents[0];
      const sections = document?.sections || {};

      const reference = (sections.EXAMPLES || '')
        .trim()
        .replace(/\\/g, '/')
        .replace(/^\.\//, '');
      const ownSource =
        !reference || reference === relativePath || reference === entry.name;

      let example;
      if (!document) {
        example = source;
      } else if (ownSource) {
        example = document.sourceExample;
      } else {
        example = sections.EXAMPLES;
      }

      const viewPath = relativePath.replace(/\.[^/.]+$/, '.html');

      files.push({
        path: relativePath,
        name: relativePath.slice(collection.directory.length + 1),
        url: encodePathSegments(relativePath),
        viewPath,
        viewUrl: encodePathSegments(viewPath),
        title: sections.NAME || entry.name,
        summary: (sections.ONELINER || '').replace(/\s+/g, ' ').trim(),
        sections,
        images: documentImages(root, relativePath, sections, diagnostics),
        kind,
        source,
        example,
      });
    }
  }

  walk(path.join(root, collection.directory));

  files.sort((a, b) => a.name.localeCompare(b.name, 'en', { sensitivity: 'base' }));

  return {
    ...collection,
    url: `${collection.directory}/index.html`,
    files,
    diagnostics,
  };
}

function loadCatalog(root = ROOT) {
  const documents = [];
  const diagnostics = [];

  for (const category of CATEGORIES) {
    const directory = path.join(root, 'content', category.folder);

    if (!fs.existsSync(directory)) {
      continue;
    }

    const prgFiles = fs
      .readdirSync(directory)
      .filter((file) => file.toLowerCase().endsWith('.prg'))
      .sort();

    for (const file of prgFiles) {
      const source = fs.readFileSync(path.join(directory, file), 'utf8');

      const parsed = parseSource(source);

      if (!parsed.documents.length && !parsed.diagnostics.length) {
        parsed.diagnostics.push('No $DOC$ documentation block found.');
      }

      for (const { sections } of parsed.documents) {
        if (/^[A-Za-z_]\w*\(\)$/.test(sections.NAME) && !sections.SYNTAX) {
          parsed.diagnostics.push(sections.NAME + ': documentation block is missing $SYNTAX$.');
        }
      }

      for (const message of parsed.diagnostics) {
        diagnostics.push(`${category.folder}/${file}: ${message}`);
      }

      parsed.documents.forEach((doc, index) => {
        const base = slug(path.basename(file, path.extname(file)));
        const id = index > 0 ? `${base}-${index + 1}` : base;
        const name = doc.sections.NAME || path.basename(file, '.prg');

        documents.push({
          ...doc,
          id,
          category: category.id,
          name,
          summary: (doc.sections.ONELINER || '').replace(/\s+/g, ' ').trim(),
          url: `reference/${category.id}/${id}.html`,
          sourceUrl: `content/${encodePathSegments(category.folder)}/${encodeURIComponent(file)}`,
          sourceFile: file,
          images: documentImages(root, `content/${category.folder}/${file}`, doc.sections, diagnostics),
        });
      });
    }
  }

  // Names that do not start with a letter, such as __Eject(), come after Z
  const isSymbol = (entry) => Number(!/^[a-z]/i.test(entry.name));

  documents.sort((a, b) => isSymbol(a) - isSymbol(b)
    || a.name.localeCompare(b.name, 'en', { sensitivity: 'base' }));

  const categories = CATEGORIES.map((category) => ({
    ...category,
    url: category.url ?? `reference/${category.id}/index.html`,
  }));

  const collections = SOURCE_COLLECTIONS.map((collection) => buildSourceCollection(collection, root));

  for (const collection of collections) {
    diagnostics.push(...collection.diagnostics);
  }

  const images = new Map();
  const entries = [
    ...documents,
    ...collections.flatMap((collection) => collection.files),
  ];
  for (const entry of entries) {
    for (const image of entry.images) {
      images.set(image.path, image);
    }
  }

  return {
    documents,
    categories,
    collections,
    images: [...images.values()],
    diagnostics,
  };
}

function page(file, title, content, catalog, options = {}) {
  const base = '../'.repeat(file.split('/').length - 1);
  const active = options.active ?? file;
  const sidebarLink = (url, text) => {
    const on = active === url;
    return '<a class="sidebar-link' + (on ? ' active' : '') + '" href="' + base + url + '"' +
      (on ? ' aria-current="page"' : '') + '>' + escapeHtml(text) + '</a>';
  };
  return `<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="description" content="${escapeHtml(options.description ?? (title === siteTitle ? 'The xDev language documentation.' : title + ' in the xDev documentation.'))}">
  <meta name="color-scheme" content="light">
  <title>${title === siteTitle ? siteTitle : escapeHtml(title) + ' · ' + siteTitle}</title>
  <link rel="icon" href="${base + logo}" type="image/svg+xml">
  <link rel="preload" href="${base + interFont}" as="font" type="font/woff2" crossorigin>
  <link rel="stylesheet" href="${base}assets/css/site.css">
  <script src="${base}assets/js/syntax.js" defer></script>
  <script src="${base}assets/js/site.js" defer></script>
</head>
<body data-base="${base}"${file.startsWith('reference/') ? ' class="api-reference"' : ''}>
  <a class="skip-link" href="#main-content">Skip to content</a>
  <header class="site-header">
    <button class="menu-button" type="button" aria-label="Open navigation" aria-controls="site-navigation" aria-expanded="false">☰</button>
    <div class="header-actions">
      <button class="search-trigger" type="button" aria-label="Search documentation" aria-haspopup="dialog">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" aria-hidden="true"><circle cx="10.5" cy="10.5" r="6.5"/><path d="m16 16 4 4"/></svg>
        <span>Search documentation</span><kbd>Ctrl+K</kbd>
      </button>
      <a class="github-link" href="https://github.com/xDev-Language/xDev" aria-label="xDev on GitHub">
        <svg viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M12 .9A11.1 11.1 0 0 0 8.5 22.5c.6.1.8-.2.8-.5v-2c-3.4.7-4.1-1.4-4.1-1.4-.6-1.4-1.4-1.8-1.4-1.8-1.1-.7.1-.7.1-.7 1.2.1 1.8 1.2 1.8 1.2 1.1 1.8 2.8 1.3 3.6 1 .1-.8.4-1.3.8-1.6-2.7-.3-5.6-1.4-5.6-6.1 0-1.3.5-2.4 1.2-3.3-.1-.3-.5-1.6.2-3.3 0 0 1-.3 3.4 1.3a11.8 11.8 0 0 1 6.2 0C18 3.7 19 4 19 4c.7 1.7.3 3 .2 3.3.8.9 1.2 2 1.2 3.3 0 4.7-2.9 5.8-5.6 6.1.4.4.8 1.1.8 2.2V22c0 .3.2.6.8.5A11.1 11.1 0 0 0 12 .9Z"/></svg>
      </a>
    </div>
  </header>
  <div class="site-layout">
    <aside class="sidebar" id="site-navigation">
      <div class="sidebar-top"><button class="close-menu" type="button" aria-label="Close navigation">×</button></div>
      <nav aria-label="Table of contents">
        ${sidebarLink('index.html', 'Home')}
        ${sidebarLink(referenceUrl, 'Functions')}
        ${['Language', 'User libraries'].map(group => `<div class="sidebar-collection">
          <h2 class="sidebar-group-title">${group}</h2>
          ${catalog.categories.filter(category => category.group === group)
            .map(category => sidebarLink(category.url, category.name)).join('\n          ')}
        </div>`).join('\n        ')}
        <div class="sidebar-collection">
          ${catalog.collections.map(collection => sidebarLink(collection.url, collection.name)).join('\n          ')}
          ${sidebarLink(buildUrl, 'Building')}
        </div>
      </nav>
    </aside>
    <main id="main-content" class="main-content${options.overview ? ' overview' : ''}" tabindex="-1">
      ${content}
      <footer class="site-footer">
        <span>Copyright © 2024-2026 xDev-Language</span>
        <span>Created by the xDev community.</span>
      </footer>
    </main>
  </div>
  <div class="menu-backdrop" hidden></div>
  <dialog class="search-dialog" aria-labelledby="search-label">
    <div class="search-input-row">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" aria-hidden="true"><circle cx="10.5" cy="10.5" r="6.5"/><path d="m16 16 4 4"/></svg>
      <label class="sr-only" for="doc-search" id="search-label">Search documentation</label>
      <input id="doc-search" type="search" placeholder="Function name or part of a description…" autocomplete="off" spellcheck="false" autofocus>
      <button class="close-search" type="button" aria-label="Close search">Esc</button>
    </div>
    <p class="search-status" role="status" aria-live="polite"></p>
    <div class="search-results" id="search-results"></div>
  </dialog>
  <div class="toast" role="status" aria-live="polite"></div>
</body>
</html>
`;
}

function heading(title, lead = '') {
  return '<header class="page-heading"><h1>' + escapeHtml(title) + '</h1>' +
    (lead ? '<p>' + escapeHtml(lead) + '</p>' : '') + '</header>';
}

function codeBlock(code, title, id, language = 'prg') {
  return `<div class="code-block">
    <div class="code-toolbar">${title ? `<span>${escapeHtml(title)}</span>` : ''}
      <button type="button" class="copy-button" data-copy="${id}" aria-label="Copy code" title="Copy code">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" aria-hidden="true"><rect x="8" y="8" width="12" height="12" rx="2"/><path d="M16 8V6a2 2 0 0 0-2-2H6a2 2 0 0 0-2 2v8a2 2 0 0 0 2 2h2"/></svg>
      </button>
    </div>
    <pre tabindex="0"><code id="${id}" class="language-${language}">${escapeHtml(code)}</code></pre>
  </div>`;
}

function tableCells(line) {
  return line.trim().replace(/^\|/, '').replace(/\|$/, '').split('|').map((cell) => cell.trim());
}

// A Markdown pipe table: a header row, a |---| separator row and body rows.
function renderTable(lines) {
  const header = tableCells(lines[0])
    .map((cell) => `<th>${inlineMarkdown(cell)}</th>`)
    .join('');
  const rows = lines
    .slice(2)
    .map((line) => `<tr>${tableCells(line).map((cell) => `<td>${inlineMarkdown(cell).replaceAll('--&gt;', '<span class="arrow">--&gt;</span>')}</td>`).join('')}</tr>`)
    .join('');

  return `<div class="table-wrap"><table><thead><tr>${header}</tr></thead><tbody>${rows}</tbody></table></div>`;
}

function prose(text) {
  return text
    .split(/\n\s*\n/)
    .filter(Boolean)
    .map((paragraph) => {
      const lines = paragraph.split('\n');
      // An indented line without a marker goes on with the item above it
      const isItem = (line) => /^\s*[-*]\s/.test(line);
      const isList = isItem(lines[0]) && lines.every((line) => isItem(line) || /^\s/.test(line));
      const isTable =
        lines.length >= 2 &&
        lines.every((line) => /^\s*\|.*\|\s*$/.test(line)) &&
        /^\s*\|(?:\s*:?-{3,}:?\s*\|)+\s*$/.test(lines[1]);

      if (isTable) {
        return renderTable(lines);
      }

      if (isList) {
        const texts = [];

        for (const line of lines) {
          if (isItem(line)) {
            texts.push(line.replace(/^\s*[-*]\s+/, ''));
          } else {
            texts[texts.length - 1] += ' ' + line.trim();
          }
        }

        const items = texts.map((text) => `<li>${inlineMarkdown(text)}</li>`).join('');

        return `<ul>${items}</ul>`;
      }

      return `<p>${inlineMarkdown(lines.join(' '))}</p>`;
    })
    .join('');
}


function entryRow(url, title, summary, category = '') {
  return `<a class="entry-row" href="${escapeHtml(url)}">
    <div><h3>${escapeHtml(title)}</h3>${summary ? `<p>${escapeHtml(summary)}</p>` : ''}</div>
    ${category ? `<span class="entry-category">${escapeHtml(category)}</span>` : ''}
  </a>`;
}

function entryList(entries, base, categoryNames) {
  if (!entries.length) return '<p>No entries yet.</p>';

  const groups = Map.groupBy(entries, entry => /^[a-z]/i.test(entry.name) ? entry.name[0].toUpperCase() : '#');
  const anchor = letter => letter === '#' ? 'letter-symbols' : 'letter-' + letter;
  const alphabet = Array.from(groups.keys(), letter => `<a href="#${anchor(letter)}">${letter}</a>`);
  const sections = Array.from(groups, ([letter, entries]) => `
    <section id="${anchor(letter)}" class="letter-group">
      <h2>${letter}</h2>
      <div>${entries.map(entry => entryRow(base + entry.url, entry.name, entry.summary,
        categoryNames?.get(entry.category))).join('\n')}</div>
    </section>`);

  return '<nav class="alphabet" aria-label="Jump to letter">' + alphabet.join('') + '</nav>' + sections.join('\n');
}

// Libraries left out of the Functions list
const unlistedLibraries = [
  'fonts', 'gtglfw', 'gtsdl3', 'gtwvt', 'gtxwc', 'gui', 'hpdf', 'json', 'mytiff', 'openssl', 'qrcode',
];

function functionsPage(catalog) {
  const categoryNames = new Map(catalog.categories
    .filter(category => category.group === 'User libraries' && !unlistedLibraries.includes(category.id))
    .map(category => [category.id, category.name]));
  const entries = catalog.documents.filter(entry => entry.category === 'functions' || categoryNames.has(entry.category));
  return page(referenceUrl, 'Functions', heading('Functions') + entryList(entries, '../', categoryNames), catalog);
}

// The entries of a category, its guides last
function categoryEntries(catalog, category) {
  const entries = catalog.documents.filter(entry => entry.category === category.id);
  const isGuide = entry => Boolean(category.guides?.includes(entry.name));
  return [...entries.filter(entry => !isGuide(entry)), ...entries.filter(isGuide)];
}

function categoryPage(catalog, category) {
  const entries = categoryEntries(catalog, category);
  if (category.guides) {
    const rows = guides => '<div class="example-list">' + entries
      .filter(entry => category.guides.includes(entry.name) === guides)
      .map(entry => entryRow('../../' + entry.url, entry.name, entry.summary)).join('') + '</div>';
    return page(category.url, category.name, heading(category.name) + rows(false) +
      docSection('guides', 'Writing your own classes', prose(category.details) + rows(true)), catalog);
  }

  const landing = entries.find(entry => entry.name === category.landing);
  if (landing) {
    return page(category.url, landing.name,
      heading(landing.name, landing.summary) + documentSections(landing, catalog, '../../'), catalog);
  }

  return page(category.url, category.name, heading(category.name, entries.length ? '' : category.description) +
    (category.details ? `<div class="doc-section">${prose(category.details)}</div>` : '') +
    entryList(entries, '../../'), catalog);
}

function navigation(previous, next, base) {
  const item = (peer, direction, label) => peer
    ? `<a class="entry-nav-button" rel="${direction}" href="${escapeHtml(base + (peer.viewUrl ?? peer.url))}" title="${escapeHtml(peer.title ?? peer.name)}">${label}</a>`
    : `<button class="entry-nav-button" type="button" disabled>${label}</button>`;
  return '<nav class="entry-navigation" aria-label="Navigate between entries">' +
    item(previous, 'prev', 'Previous entry') + item(next, 'next', 'Next entry') + '</nav>';
}

function entryHeading(title, summary, category, previous, next, base) {
  return `<header class="page-heading doc-heading">
    <div class="doc-heading-copy">
      <a class="eyebrow" href="${base + category.url}">${escapeHtml(category.name)}</a>
      <h1>${escapeHtml(title)}</h1>
      ${summary ? `<p>${escapeHtml(summary)}</p>` : ''}
    </div>
    ${navigation(previous, next, base)}
  </header>`;
}

function renderArguments(value, syntax = '') {
  if (/^(?:None|No arguments)\.?$/i.test(value)) return '';

  const parameters = new Set(syntax.match(/\b[A-Za-z_]\w*\b/g) ?? []);
  const introduction = [];
  const args = [];

  for (const line of value.split('\n')) {
    const quoted = line.match(/^\s*\x60([^\x60]+)\x60\s*(.*)$/);
    const bare = line.match(/^\s*([A-Za-z_]\w*)(?:\s*[:–—-]\s+(.+))?\s*$/);
    const inline = line.match(/^\s*([A-Za-z_]\w*)[\t ]+((?:is|are|defaults|must|can|may|specifies|selects|gives|names)\b.*)$/);
    const argument = quoted || bare || (parameters.has(inline?.[1]) ? inline : null);
    if (argument) {
      args.push({ name: argument[1], description: [argument[2] ?? ''] });
    } else {
      (args.at(-1)?.description ?? introduction).push(line);
    }
  }

  if (!args.length) return prose(value);
  const items = args.map(({ name, description }) => {
    const text = description.join('\n').trim().replace(/^(?:[:–—-]\s*|$)/, '');
    return `<div class="argument-item">
      <dt class="argument-name"><code>${escapeHtml(name)}</code></dt>
      <dd class="argument-description">${text
        ? '<span class="argument-dash" aria-hidden="true">-</span><div>' + prose(text) + '</div>'
        : ''}</dd>
    </div>`;
  });
  return prose(introduction.join('\n')) + '<dl class="argument-list">' + items.join('') + '</dl>';
}

function normalizeName(name) {
  return name.replace(/\(.*?\)/g, '').replace(/[\x60\s]/g, '').toLowerCase();
}

function seeAlso(value, entry, catalog, base) {
  const links = value.split(/[,\n]/).map(name => name.trim()).filter(Boolean).map(name => {
    const key = normalizeName(name);
    const peers = catalog.documents.filter(doc => normalizeName(doc.name) === key);
    const doc = peers.find(doc => doc.category === entry.category) ?? peers[0];
    const topic = catalog.categories.find(category => normalizeName(category.name) === key);
    const example = catalog.collections.flatMap(collection => collection.files)
      .find(file => [file.title, file.name, path.posix.parse(file.name).name].some(title => normalizeName(title) === key));
    const url = doc?.url ?? topic?.url ?? example?.viewUrl;
    return url
      ? `<a href="${escapeHtml(base + url)}">${escapeHtml(name)}</a>`
      : `<span class="unlinked-reference">${escapeHtml(name)}</span>`;
  });
  return '<div class="related-links">' + links.join('') + '</div>';
}

function exampleImages(images, base, title) {
  return images.map(image => `<img class="example-image" src="${escapeHtml(base + image.url)}"
    alt="${escapeHtml('Screenshot of ' + title)}" loading="lazy" decoding="async">`).join('');
}

function examples(entry) {
  const codes = [entry.example];
  if (entry.sections.EXAMPLES && entry.sourceExample && entry.sourceExample !== entry.example) {
    codes.push(entry.sourceExample);
  }
  return codes.map((code, index) => {
    const file = code.match(/^\/\/\s*([\w.-]+\.(?:c|h|prg|ch|rmk))\b/i)?.[1] ??
      (entry.category === 'build' ? 'example.rmk' : entry.sourceFile ?? entry.name);
    const language = /\.(?:c|h)$/i.test(file) ? 'c' : /\.rmk$/i.test(file) ? 'text' : 'prg';
    return codeBlock(code, file, 'code-example-' + (index + 1), language);
  }).join('');
}

function docSection(id, label, content) {
  return `<section class="doc-section" id="${id}"><h2>${label}</h2>${content}</section>`;
}

function plainBlock(value, output = false) {
  return `<div class="code-block${output ? ' output-block' : ''}"><pre tabindex="0"><code>${escapeHtml(value)}</code></pre></div>`;
}

function documentSections(entry, catalog, base) {
  const sections = entry.sections;
  const images = exampleImages(entry.images, base, entry.title ?? entry.name);
  const blocks = [
    ['syntax', 'Syntax', sections.SYNTAX && codeBlock(sections.SYNTAX, null, 'code-syntax',
      entry.category === 'build' ? 'text' : 'prg')],
    ['arguments', 'Arguments', sections.ARGUMENTS && renderArguments(sections.ARGUMENTS, sections.SYNTAX)],
    ['returns', 'Return value', sections.RETURNS && prose(sections.RETURNS)],
    ['description', 'Description', sections.DESCRIPTION && prose(sections.DESCRIPTION)],
    ['variables', 'Exported instance variables', sections.VARIABLES && prose(sections.VARIABLES)],
    ['methods', 'Exported methods', sections.METHODS && prose(sections.METHODS)],
    ['notes', 'Notes', sections.NOTES && prose(sections.NOTES)],
    ['header', 'Header', sections.HEADER && prose(sections.HEADER)],
    ['examples', 'Example', (entry.example ? examples(entry) : '') + images],
    ['output', 'Output', sections.OUTPUT && plainBlock(sections.OUTPUT, true)],
    ['seealso', 'See also', sections.SEEALSO && seeAlso(sections.SEEALSO, entry, catalog, base)],
  ];
  return blocks.map(([id, label, content]) => content ? docSection(id, label, content) : '').join('');
}

function entryPage(catalog, entry) {
  const category = catalog.categories.find(category => category.id === entry.category);
  const entries = categoryEntries(catalog, category);
  const index = entries.indexOf(entry);
  const base = '../../';
  const top = entryHeading(entry.name, entry.summary, category, entries[index - 1], entries[index + 1], base);
  return page(entry.url, entry.name, top + documentSections(entry, catalog, base), catalog,
    { active: category.url, description: entry.summary });
}

function collectionPage(collection, catalog) {
  const entries = collection.files.map(file => entryRow('../' + file.viewUrl, file.name, file.summary));
  return page(collection.url, collection.name,
    heading(collection.name) + (entries.length ? '<div class="example-list">' + entries.join('') + '</div>' : '<p>No files yet.</p>'),
    catalog);
}

function sourcePage(collection, file, catalog) {
  const index = collection.files.indexOf(file);
  const base = '../'.repeat(file.viewUrl.split('/').length - 1);
  const top = entryHeading(file.title, file.summary, collection, collection.files[index - 1],
    collection.files[index + 1], base);
  const body = file.kind === 'text' ? plainBlock(file.source, true) : documentSections(file, catalog, base);
  return page(file.viewUrl, file.title, top + body, catalog, { active: collection.url });
}

function home(catalog) {
  const hero = `<section class="hero">
    <div class="hero-copy"><h1>xDev<br>Documentation</h1></div>
    <img class="hero-logo" src="${logo}" alt="xDev" width="512" height="512">
  </section>`;
  return page('index.html', siteTitle, hero, catalog, { overview: true });
}

function building(catalog, root) {
  const source = fs.readFileSync(path.join(root, 'content/Build/Building.md'), 'utf8').replace(/\r\n/g, '\n');
  const blocks = source.trim().split(/^```(\w*)\n([\s\S]*?)^```[ \t]*$/m);
  const body = [];
  for (let index = 0; index < blocks.length; index += 3) {
    for (const block of blocks[index].trim().split(/\n\s*\n/).filter(Boolean)) {
      if (block.startsWith('## ')) {
        const title = block.slice(3).trim();
        body.push(`<h2 id="${slug(title)}">${escapeHtml(title)}</h2>`);
      } else {
        body.push(prose(block));
      }
    }
    if (index + 1 < blocks.length) {
      const language = blocks[index + 1] === 'prg' ? 'prg' : 'text';
      body.push(`<div class="code-block"><pre tabindex="0"><code class="language-${language}">${escapeHtml(blocks[index + 2].trimEnd())}</code></pre></div>`);
    }
  }
  const rmk = catalog.documents.find(doc => doc.url === 'reference/build/rmk.html');
  if (rmk) body.push(`<h2 id="rmk">.rmk files</h2><p>Use a <code>.rmk</code> file to build a project with several files.</p>
    <div class="example-list">${entryRow('rmk.html', rmk.name, rmk.summary)}</div>`);

  return page(buildUrl, 'Building',
    heading('Building') + '<div class="doc-section build-content">' + body.join('\n') + '</div>', catalog);
}

const mime = {
  '.css': 'text/css; charset=utf-8',
  '.html': 'text/html; charset=utf-8',
  '.js': 'text/javascript; charset=utf-8',
  '.json': 'application/json; charset=utf-8',
  '.png': 'image/png',
  '.prg': 'text/plain; charset=utf-8',
  '.svg': 'image/svg+xml',
  '.txt': 'text/plain; charset=utf-8',
  '.woff2': 'font/woff2',
};

const assets = [
  'assets/css/site.css',
  'assets/js/site.js',
  'assets/js/syntax.js',
  interFont,
  'assets/fonts/Inter-OFL.txt',
  logo,
];

const redirects = new Map([
  ['reference/build.html', buildUrl],
  ...['index', 'array_class_hash_struct', 'types']
    .map(name => [`reference/comparisons/${name}.html`, 'index.html']),
  ...['cdpexists', 'cdplist', 'cdpterm', 'strtoutf8', 'translate', 'utf8tostr']
    .map(name => [`reference/core/${name}.html`, null]),
  ['reference/core/error.html', 'reference/classes/error.html'],
  ['reference/core/isdir.html', null],
  ['reference/core/isdirectory.html', null],
  ['reference/core/renamefile.html', null],
  ['reference/core/uchars.html', null],
  ['reference/core/upeek.html', 'reference/functions/strpeek.html'],
  ['reference/core/upoke.html', 'reference/functions/strpoke.html'],
  ['reference/core/urat.html', null],
  ['reference/core/utf8asc.html', 'reference/functions/asc.html'],
  ['reference/core/utf8chr.html', 'reference/functions/chr.html'],
  ...[
    'index', 'gti_altenter', 'gti_cargo', 'gti_clipboarddata', 'gti_clipboardpaste', 'gti_closable',
    'gti_closemode', 'gti_compatbuffer', 'gti_contentscale', 'gti_cursorblinkrate',
    'gti_desktopcols', 'gti_desktopdepth', 'gti_desktopheight', 'gti_desktoprows',
    'gti_desktopwidth', 'gti_dispimage', 'gti_displayscale', 'gti_errorfd', 'gti_exposearea',
    'gti_filedialog', 'gti_fonta_clrbkg', 'gti_fonta_ctrlchars', 'gti_fonta_drawbox',
    'gti_fonta_fixmetric', 'gti_fonta_nostretch', 'gti_fontattribute', 'gti_fontname',
    'gti_fontq_draft', 'gti_fontq_high', 'gti_fontq_normal', 'gti_fontquality', 'gti_fontsel',
    'gti_fontsize', 'gti_fontw_bold', 'gti_fontw_normal', 'gti_fontw_thin', 'gti_fontweight',
    'gti_fontwidth', 'gti_fullscreen', 'gti_getwin', 'gti_iconfile', 'gti_iconres',
    'gti_inkeyfilter', 'gti_inkeyread', 'gti_inputfd', 'gti_isctwin', 'gti_isfullscreen',
    'gti_isgraphic', 'gti_ismultiwin', 'gti_isscreenpos', 'gti_isunicode', 'gti_kbd_alt',
    'gti_kbd_capslock', 'gti_kbd_ctrl', 'gti_kbd_insert', 'gti_kbd_keypad', 'gti_kbd_lalt',
    'gti_kbd_lctrl', 'gti_kbd_lshift', 'gti_kbd_lwin', 'gti_kbd_menu', 'gti_kbd_numlock',
    'gti_kbd_ralt', 'gti_kbd_rctrl', 'gti_kbd_rshift', 'gti_kbd_rwin', 'gti_kbd_scrolock',
    'gti_kbd_shift', 'gti_kbdshifts', 'gti_kbdsupport', 'gti_logicalheight', 'gti_logicalwidth',
    'gti_maximized', 'gti_minimized', 'gti_mousepos_xy', 'gti_mousestatus', 'gti_msgbox',
    'gti_newwin', 'gti_online', 'gti_openurl', 'gti_outputfd', 'gti_outputheight',
    'gti_outputwidth', 'gti_palette', 'gti_pixeldensity', 'gti_redrawmax', 'gti_renderername',
    'gti_resizable', 'gti_resizeblock', 'gti_resizefont', 'gti_resizestep', 'gti_screendepth',
    'gti_screenheight', 'gti_screensize', 'gti_screenwidth', 'gti_selectcopy', 'gti_setpos_rowcol',
    'gti_setpos_xy', 'gti_setwin', 'gti_sound', 'gti_stderrcon', 'gti_stdoutcon', 'gti_sysmenuadd',
    'gti_systemtheme', 'gti_version', 'gti_viewmaxheight', 'gti_viewmaxwidth', 'gti_viewportheight',
    'gti_viewportwidth', 'gti_windowalwaysontop', 'gti_windowbordered', 'gti_windowheight',
    'gti_windowopacity', 'gti_windowwidth', 'gti_winhandle', 'gti_wintitle', 'gtinfo', 'gtversion',
  ].map(name => [`reference/gt/${name}.html`, null]),
  ...[
    'index', 'gfx_acquirescreen', 'gfx_circle', 'gfx_clipbottom', 'gfx_clipleft', 'gfx_clipright',
    'gfx_cliptop', 'gfx_drawingmode', 'gfx_ellipse', 'gfx_filledcircle', 'gfx_filledellipse',
    'gfx_filledrect', 'gfx_floodfill', 'gfx_getpixel', 'gfx_line', 'gfx_makecolor', 'gfx_putpixel',
    'gfx_rect', 'gfx_releasescreen', 'gfx_setclip', 'gfxprimitive', 'gfxtext',
  ].map(name => [`reference/gfx/${name}.html`, null]),
  ...[
    'index', 'aadd', 'abs', 'achoice', 'aclone', 'acopy', 'acos', 'adel', 'adir', 'aeval', 'afill',
    'afteratnum', 'ains', 'alert', 'alltrim', 'altd', 'aparams', 'argc', 'argv', 'array',
    'arrayblock', 'arrayid', 'asc', 'ascan', 'asin', 'asize', 'asort', 'at', 'atadjust', 'atail',
    'atan', 'atn2', 'atnum', 'atrepl', 'atskipstrings', 'attoken', 'beforatnum', 'bitrotate',
    'blank', 'bom', 'boq', 'boy', 'builddate', 'ceiling', 'celsius', 'center', 'charadd', 'charand',
    'chareven', 'charhist', 'charlist', 'charmirr', 'charmix', 'charnolist', 'charnot', 'charodd',
    'charone', 'charonly', 'charor', 'charpack', 'charrela', 'charrelrep', 'charrem', 'charrepl',
    'charrll', 'charrlr', 'charshl', 'charshr', 'charslist', 'charsort', 'charspread', 'charsub',
    'charswap', 'charunpack', 'charwin', 'charxor', 'checksum', 'chr', 'cleareol', 'clearwin',
    'cleol', 'clrarea', 'clwin', 'cmdargargv', 'colorindex', 'colorton', 'colorwin', 'compiler',
    'complement', 'cos', 'cosh', 'cot', 'countleft', 'countright', 'crc32', 'ctobit', 'ctodow',
    'ctomonth', 'cton', 'days', 'daysinmonth', 'daystomonth', 'default', 'defpath', 'deletefile',
    'dirname', 'diskfree', 'disktotal', 'diskused', 'dmy', 'doy', 'dtor', 'elaptime', 'enhanced',
    'eol', 'eom', 'eoq', 'eoy', 'exename', 'expand', 'exponent', 'fact', 'fahrenheit',
    'fcharcount', 'fclose', 'fcommit', 'fcreate', 'ferror', 'fileappend', 'fileattr', 'fileclose',
    'filecommit', 'filedate', 'filedelete', 'fileerror', 'filehandleeof', 'fileopen', 'fileparse',
    'fileread', 'filereadini', 'fileseek', 'filesetinicomment', 'filesize', 'filestats', 'filestr',
    'filetemp', 'filetexteof', 'filetextgobottom', 'filetextgoto', 'filetextgotop', 'filetextinfo',
    'filetextlastrec', 'filetextreadandskip', 'filetextreadln', 'filetextrecno', 'filetextselect',
    'filetextskip', 'filetextuse', 'filetime', 'filevalid', 'filewrite', 'filewriteini',
    'flinecount', 'floor', 'fnamemerge', 'fopen', 'fparseline', 'fread', 'freadline', 'fseek',
    'ftempcreate', 'fv', 'fwordcount', 'fwrite', 'getcleara', 'getclearb', 'getclrback',
    'getclrfore', 'getclrpair', 'getpairlen', 'getpairpos', 'getprec', 'hextonum', 'iif',
    'invertattr', 'invertwin', 'isaffirm', 'isalnum', 'isascii', 'iscntrl', 'isdefcolor', 'isdisk',
    'isgraph', 'isleap', 'isnegative', 'isprint', 'ispunct', 'isspace', 'isxdigit', 'justleft',
    'justright', 'keyput', 'lastdayom', 'lennum', 'log10', 'ltoc', 'lton', 'mantissa', 'maxline',
    'md5', 'md5file', 'mdy', 'millisec', 'milliseconds', 'modulecall', 'moduleload', 'moduleunload',
    'nationmsg', 'ntoc', 'ntocdow', 'ntocmonth', 'ntocolor', 'numat', 'numbuttons', 'numcount',
    'numhigh', 'numline', 'numlow', 'nummirr', 'nummirrx', 'numtoken', 'occurs', 'osdriveseparator',
    'osnewline', 'ospathdelimiters', 'ospathlistseparator', 'padleft', 'padright', 'payment',
    'pcount', 'periods', 'pi', 'posalpha', 'poschar', 'posdel', 'posdiff', 'posequal', 'posins',
    'poslower', 'posrange', 'posrepl', 'posupper', 'procline', 'procname', 'pv', 'quarter',
    'rangerem', 'rangerepl', 'rascan', 'rate', 'readline', 'remall', 'remleft', 'remright',
    'replall', 'replleft', 'replright', 'resttoken', 'rtod', 'savetoken', 'sclone', 'screenattr',
    'secondscpu', 'secondssleep', 'secs', 'sectotime', 'setcleara', 'setclearb', 'setclrpair',
    'setcolor', 'setfattr', 'setfdati', 'setkeyarray', 'setkeycheck', 'setkeyget', 'setkeysave',
    'setposbs', 'setprec', 'sign', 'sin', 'sinh', 'standard', 'stod', 'strdel', 'strdiff',
    'strfile', 'stringtoliteral', 'strisutf8', 'strpeek', 'strpoke', 'strswap', 'tabexpand',
    'tabpack', 'tan', 'tanh', 'timetosec', 'timevalid', 'token', 'tokenat', 'tokenend', 'tokenexit',
    'tokeninit', 'tokenlower', 'tokennext', 'tokennum', 'tokensep', 'tokenupper', 'transform',
    'truename', 'tstring', 'unselected', 'unused', 'uudecode', 'uudecodefile', 'uuencode',
    'uuencodefile', 'valpos', 'w2bin', 'week', 'wildmatch', 'wom', 'xtoc',
  ].map(name => [`reference/core/${name}.html`, `reference/functions/${name}.html`]),
  ...[
    'index', 'clearbit', 'clearslow', 'colorrepl', 'csetcent', 'csetcurs', 'intneg', 'intpos',
    'isbit', 'kbdstat', 'ksetcaps', 'ksetins', 'ksetnum', 'ksetscroll', 'nul_', 'numand', 'numnot',
    'numor', 'numrol', 'numxor', 'restcursor', 'restsetkey', 'savecursor', 'savesetkey', 'saydown',
    'saymovein', 'sayscreen', 'sayspread', 'screenmark', 'setbit', 'setdate', 'setlastkey',
    'settime', 'waclose', 'waitperiod', 'wboard', 'wbox', 'wcenter', 'wclose', 'wcol', 'wfcol',
    'wflastcol', 'wflastrow', 'wformat', 'wfrow', 'wlastcol', 'wlastrow', 'wmode', 'wmove', 'wnum',
    'wopen', 'wrow', 'wselect', 'wsetmove', 'wsetshadow', 'wstep',
  ].map(name => [`reference/ct/${name}.html`, `reference/functions/${name}.html`]),
]);

function relativeTarget(from, to) {
  return path.posix.relative(path.posix.dirname(from), to);
}

function redirectPage(from, to) {
  const href = escapeHtml(relativeTarget(from, to));
  return `<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>Page moved · ${siteTitle}</title>
  <link rel="canonical" href="${href}">
  <script>location.replace(document.querySelector('link[rel=canonical]').href + location.search + location.hash);</script>
  <meta http-equiv="refresh" content="0; url=${href}">
</head>
<body><a href="${href}">Continue to the documentation</a></body>
</html>
`;
}

function createRoutes(root) {
  const catalog = loadCatalog(root);
  if (catalog.diagnostics.length) throw new Error(catalog.diagnostics.join('\n'));
  if (!catalog.documents.length) throw new Error('No documentation entries found.');

  const routes = new Map();
  function add(url, render, target) {
    const name = decodeURIComponent(url);
    if (routes.has(name)) throw new Error('Duplicate documentation URL: ' + url);
    routes.set(name, { render, target });
  }
  function file(name) {
    add(encodePathSegments(name), () => fs.readFileSync(path.join(root, name)));
  }

  add('index.html', () => home(catalog));
  add(referenceUrl, () => functionsPage(catalog));
  add(buildUrl, () => building(catalog, root));
  for (const category of catalog.categories) {
    if (![referenceUrl, buildUrl].includes(category.url)) add(category.url, () => categoryPage(catalog, category));
  }
  for (const entry of catalog.documents) add(entry.url, () => entryPage(catalog, entry));
  for (const collection of catalog.collections) {
    add(collection.url, () => collectionPage(collection, catalog));
    for (const entry of collection.files) {
      add(entry.viewUrl, () => sourcePage(collection, entry, catalog));
    }
  }

  add('catalog.json', () => JSON.stringify({
    documents: catalog.documents.map(({ name, summary, category, url }) => ({
      name, summary, url, category: catalog.categories.find(item => item.id === category).name,
    })),
  }));

  for (const name of new Set([
    ...assets,
    ...catalog.images.map(image => image.path),
    ...catalog.documents.map(entry => decodeURIComponent(entry.sourceUrl)),
    ...catalog.collections.flatMap(collection => collection.files.map(entry => entry.path)),
  ])) file(name);
  add('.nojekyll', () => '');

  for (const [from, successor] of redirects) {
    const category = catalog.categories.find(category => from.startsWith('reference/' + category.id + '/'));
    const target = routes.has(successor) ? successor : category?.url ?? referenceUrl;
    add(from, () => redirectPage(from, target), target);
  }
  return routes;
}

function resolveRoute(routes, name) {
  if (!name || name.endsWith('/')) return name + 'index.html';
  if (routes.has(name)) return name;
  if (routes.has(name + '.html')) return name + '.html';
  if (routes.has(name + '/index.html')) return name + '/index.html';
  return name;
}

function createDocServer(root = ROOT) {
  return http.createServer((request, response) => {
    function send(status, type, body) {
      response.writeHead(status, {
        'Content-Type': type,
        'Cache-Control': 'no-store',
        'X-Content-Type-Options': 'nosniff',
      });
      response.end(request.method === 'HEAD' ? undefined : body);
    }

    if (request.method !== 'GET' && request.method !== 'HEAD') {
      response.setHeader('Allow', 'GET, HEAD');
      return send(405, mime['.txt'], 'Method not allowed.');
    }
    let url;
    let name;
    try {
      url = new URL(request.url, 'http://localhost');
      name = decodeURIComponent(url.pathname.slice(1));
    } catch {
      return send(400, mime['.txt'], 'Invalid URL.');
    }

    try {
      if (assets.includes(name)) {
        return send(200, mime[path.extname(name)], fs.readFileSync(path.join(root, name)));
      }
      const routes = createRoutes(root);
      const route = resolveRoute(routes, name);
      const page = routes.get(route);
      if (!page) return send(404, mime['.txt'], 'Page not found.');
      if (page.target || (route !== name && name && !name.endsWith('/'))) {
        response.writeHead(308, { Location: '/' + encodePathSegments(page.target ?? route) + url.search });
        return response.end();
      }
      return send(200, mime[path.extname(route)] ?? mime['.txt'], page.render());
    } catch (error) {
      console.error(error.message);
      return send(500, mime['.txt'], 'Unable to read the documentation.');
    }
  });
}

function validateLocalLinks(pages) {
  const origin = 'https://xdev-doc.invalid';
  const entities = { '&amp;': '&', '&lt;': '<', '&gt;': '>', '&quot;': '"', '&#39;': "'" };
  const anchors = new Map();
  const links = [];

  for (const [page, html] of pages) {
    if (!page.endsWith('.html')) continue;
    const ids = new Set();
    anchors.set(page, ids);

    for (const [tag] of html.matchAll(/<[a-z][\w:-]*(?=[\s/>])(?:[^"'<>]|"[^"]*"|'[^']*')*>/gi)) {
      for (const [, attribute, value] of tag.matchAll(/\s(id|href|src)="([^"]*)"/g)) {
        const decoded = value.replace(/&(?:amp|lt|gt|quot|#39);/g, entity => entities[entity]);
        if (attribute === 'id') ids.add(decoded);
        else links.push({ page, value: decoded });
      }
    }
  }

  const failures = new Set();
  for (const { page, value } of links) {
    const target = new URL(value, origin + '/' + encodePathSegments(page));
    if (target.origin !== origin) continue;
    const name = decodeURIComponent(target.pathname.slice(1));
    const file = !name || name.endsWith('/') ? name + 'index.html' : name;
    const fragment = decodeURIComponent(target.hash.slice(1));

    if (!pages.has(file) || (fragment && anchors.has(file) && !anchors.get(file).has(fragment))) {
      failures.add(page + ': broken local link ' + value);
    }
  }
  if (failures.size) throw new Error([...failures].join('\n'));
}

function exportSite(directory, root = ROOT) {
  const pages = new Map(Array.from(createRoutes(root), ([name, page]) => [name, page.render()]));
  validateLocalLinks(pages);
  for (const [name, content] of pages) {
    const file = path.join(directory, name);
    fs.mkdirSync(path.dirname(file), { recursive: true });
    fs.writeFileSync(file, content);
  }
  return pages.size;
}

if (require.main === module) {
  try {
    const [option, value, ...rest] = process.argv.slice(2);
    if (option === '--out' && !rest.length) {
      const directory = path.resolve(value ?? path.join(ROOT, '.site'));
      console.log('xDev: ' + exportSite(directory) + ' files in ' + directory);
    } else if (value === undefined) {
      const server = createDocServer();
      server.on('error', error => {
        console.error(error.message);
        process.exitCode = 1;
      });
      server.listen(Number(option ?? process.env.PORT ?? 3000), '127.0.0.1', () => {
        console.log('xDev: http://127.0.0.1:' + server.address().port + '/');
      });
    } else {
      throw new Error('Usage: node assets/build-doc.cjs [port | --out [directory]]');
    }
  } catch (error) {
    console.error(error.message);
    process.exitCode = 1;
  }
}

module.exports = { createDocServer, exportSite };
