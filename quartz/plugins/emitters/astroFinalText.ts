import { renderMath } from "../transformers/fpksMath/engine"

const escapeHtml = (text: string) =>
  text.replace(
    /[&<>"']/g,
    (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[c]!,
  )

// Only the closed set of text macros used in the verified transcription is accepted.
// Prose is escaped; formulas use the site's build-time MathJax engine.
export async function renderExamText(source: string): Promise<string> {
  const tokens =
    /(\$[^$]+\$|\\\[[\s\S]*?\\\]|\\examfig\{([\w-]+)\}\{[\d.]+\}|\\editorial\{([^{}]*)\}|\\b\b|\\par\b)/g
  const parts: string[] = []
  let end = 0
  for (const match of source.matchAll(tokens)) {
    parts.push(prose(source.slice(end, match.index)))
    const token = match[0]
    if (token.startsWith("$") || token.startsWith("\\[")) {
      const display = token.startsWith("\\[")
      const tex = (display ? token.slice(2, -2) : token.slice(1, -1)).replace(
        /\\b\b/g,
        "\\rule[-.2em]{2.8em}{.04em}",
      )
      const html = await renderMath(tex, display)
      if (html.includes("data-mjx-error") || html.includes("<mjx-merror")) {
        throw new Error("Invalid exam formula: " + tex)
      }
      const tag = display ? "div" : "span"
      parts.push(
        "<" +
          tag +
          ' class="math' +
          (display ? " math-block" : "") +
          '" role="math" aria-label="' +
          escapeHtml(tex) +
          '">' +
          html +
          "</" +
          tag +
          ">",
      )
    } else if (match[2]) {
      parts.push(
        '<figure class="exam-diagram"><img src="/static/astro-final/figures/' +
          match[2] +
          '.webp" alt="原题配图" loading="lazy"><figcaption>原题配图</figcaption></figure>',
      )
    } else if (match[3]) {
      parts.push('<span class="editorial">〔' + escapeHtml(match[3]) + "〕</span>")
    } else if (token === "\\b") {
      parts.push('<span class="blank" aria-label="填空">　　</span>')
    } else {
      parts.push("<br>")
    }
    end = match.index! + token.length
  }
  parts.push(prose(source.slice(end)))
  return parts.join("")
}

function prose(text: string) {
  const normalized = text.replace(/\\,/g, "\u2009").replace(/\\%/g, "%")
  if (/\\[a-zA-Z]|\$|\\[\[\]]/.test(normalized)) {
    throw new Error("Unprocessed exam transcription: " + text)
  }
  return escapeHtml(normalized).replace(/\n/g, " ")
}

export async function renderExamBody(source: string) {
  const [stem, ...choices] = source.split(/\n\| ?/)
  const body = await renderExamText(stem)
  if (!choices.length) return body
  if (choices.length < 4 || choices.length > 5)
    throw new Error("Expected four or five exam choices")
  return (
    body +
    '<ol class="choices" type="A">' +
    (
      await Promise.all(
        choices.map(async (choice) => "<li>" + (await renderExamText(choice)) + "</li>"),
      )
    ).join("") +
    "</ol>"
  )
}
