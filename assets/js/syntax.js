'use strict';

(() => {
  const cControl = new Set('break case continue default do else for goto if return switch while'.split(' '));
  const cKeywords = new Set([
    'auto bool char const double enum extern float inline int long register restrict short signed',
    'sizeof static struct typedef union unsigned void volatile',
    '_Alignas _Alignof _Atomic _Bool _Complex _Generic _Noreturn _Static_assert _Thread_local',
  ].join(' ').split(' '));
  const cLiterals = new Set(['NULL', 'true', 'false']);

  const prgControl = new Set([
    'IF ELSEIF ELSE ENDIF END DO WHILE ENDDO FOR EACH IN TO STEP NEXT EXIT LOOP RETURN',
    'SWITCH CASE OTHERWISE ENDCASE ENDSWITCH BEGIN SEQUENCE BREAK RECOVER USING WITH',
    'ENDSEQUENCE',
  ].join(' ').split(' '));
  const prgKeywords = new Set([
    'FUNCTION PROCEDURE LOCAL STATIC INIT FIELD REQUEST ANNOUNCE AS CAST DLL CALLBACK PASCAL LIB FROM',
    'ENUM ENDENUM STRUCT ENDSTRUCT CREATE CLASS ENDCLASS DATA CLASSDATA METHOD CLASSMETHOD ACCESS ASSIGN',
    'VIRTUAL DELEGATE DESTRUCTOR ON ERROR OPERATOR EXPORTED PROTECTED HIDDEN READONLY SHARED',
  ].join(' ').split(' '));
  const prgTypes = new Set([
    'INT INT8 INT16 INT32 INT64 UINT8 UINT16 UINT32 UINT64 FLOAT FLOAT32 FLOAT64',
    'STRING LOGIC DATE ARRAY HASH CODEBLOCK OBJECT ANY PTR PSZ STRUCT CHAR',
  ].join(' ').split(' '));

  const comment = /(?<comment>\/\*[\s\S]*?(?:\*\/|$)|\/\/[^\n]*)/;
  const word = /(?<word>\b[a-zA-Z_]\w*\b)/;
  const cTokens = [
    comment,
    /(?<directive>^[\t ]*#[\t ]*[a-z_]+\b)/,
    /(?<string>(?:u8|[LuU])?"(?:\\[\s\S]|[^"\\\n])*"|[LuU]?'(?:\\[\s\S]|[^'\\\n])*'|(?<=#[\t ]*include[\t ]*)<[^>\n]+>)/,
    /(?<number>\b0[xX][\da-fA-F]+[uUlL]*\b|(?:\b\d+(?:\.\d*)?|(?<![\w.])\.\d+)(?:[eE][+-]?\d+)?[fFuUlL]*)/,
    word,
    /(?<operator>->|<<|>>|&&|\|\||==|!=|<=|>=|\+\+|--|[+\-*/%&|^~=<>!?:;,.(){}\[\]])/,
  ];
  const prgTokens = [
    comment,
    /(?<directive>^[\t ]*#[\t ]*(?:define|undef|include|if|ifdef|ifndef|elif|else|endif|error|stdout)\b)/,
    /(?<string>\be"(?:\\.|[^"\\\n])*"|\be'(?:\\.|[^'\\\n])*'|"[^"\n]*"|'[^'\n]*')/,
    /(?<literal>\.[TF]\.)/,
    /(?<number>\b0x[\da-f]+\b|(?:\b\d+(?:\.\d+)?|\.\d+)(?:e[+-]?\d+)?)/,
    word,
    /(?<control>\.(?:AND|OR|NOT)\.)/,
    /(?<operator>:=|\+=|-=|\*=|\/=|%=|\^=|==|!=|<>|<=|>=|\+\+|--|\*\*|->|=>|::|[+\-*/%^=<>$!@?:;,.(){}|\[\]])/,
  ];

  function pattern(tokens, flags) {
    return new RegExp(tokens.map(token => token.source).join('|'), flags);
  }

  const cPattern = pattern(cTokens, 'gm');
  const prgPattern = pattern(prgTokens, 'gim');

  function cWord(word, followedByCall) {
    if (cControl.has(word)) return 'control';
    if (cKeywords.has(word)) return 'keyword';
    if (cLiterals.has(word)) return 'literal';
    if (/^[A-Z][A-Z0-9_]+$/.test(word)) return 'constant';
    return followedByCall ? 'function' : 'variable';
  }

  function prgConstants(source) {
    const macros = new Set(Array.from(source.matchAll(/^[\t ]*#[\t ]*define[\t ]+([a-z_]\w*)/gim), match => match[1]));
    const enums = new Set();
    for (const [, body] of source.matchAll(/^[\t ]*ENUM\b[^\n]*\n([\s\S]*?)^[\t ]*END(?:ENUM)?\b/gim)) {
      for (const [, name] of body.matchAll(/^[\t ]*([a-z_]\w*)/gim)) enums.add(name.toUpperCase());
    }
    return { macros, enums };
  }

  function prgWord(word, previous, followedByCall, constants) {
    const upper = word.toUpperCase();
    if (constants.macros.has(word) || constants.enums.has(upper)) return 'constant';
    if (/^(?:NIL|SELF|SUPER)$/.test(upper)) return 'literal';
    if (followedByCall && /^(?:IF|BREAK)$/.test(upper)) return 'function';
    if (!/:\s*$/.test(previous)) {
      if (prgControl.has(upper)) return 'control';
      if (prgKeywords.has(upper) || (prgTypes.has(upper) && /\bAS\s+$/i.test(previous))) return 'keyword';
    }
    if (/^(?:[A-Z][A-Z0-9]*(?:_[A-Z0-9]+)+|_[A-Za-z]\w*)$/.test(word)) return 'constant';
    if (followedByCall || /\b(?:FUNCTION|PROCEDURE|METHOD|CLASSMETHOD|ACCESS|ASSIGN|DESTRUCTOR|ONERROR)\s+$/i.test(previous)) {
      return 'function';
    }
    return 'variable';
  }

  function highlight(code) {
    const source = code.textContent;
    const isPrg = code.classList.contains('language-prg');
    const constants = isPrg ? prgConstants(source) : null;
    const fragment = document.createDocumentFragment();
    let offset = 0;

    for (const match of source.matchAll(isPrg ? prgPattern : cPattern)) {
      const [token] = match;
      const { word } = match.groups;
      let kind;
      if (word) {
        const followedByCall = /^\s*\(/.test(source.slice(match.index + token.length));
        kind = isPrg ? prgWord(word, source.slice(0, match.index), followedByCall, constants) : cWord(word, followedByCall);
      } else {
        kind = Object.keys(match.groups).find(name => match.groups[name] !== undefined);
        if (isPrg && token === '!') kind = 'control';
      }

      const span = document.createElement('span');
      span.className = 'token-' + kind;
      span.textContent = token;
      fragment.append(source.slice(offset, match.index), span);
      offset = match.index + token.length;
    }

    fragment.append(source.slice(offset));
    code.replaceChildren(fragment);
  }

  for (const code of document.querySelectorAll('code.language-prg, code.language-c')) highlight(code);
})();
