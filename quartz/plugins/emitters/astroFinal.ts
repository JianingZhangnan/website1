import fs from "node:fs/promises"
import { createHash } from "node:crypto"
import { QuartzEmitterPlugin } from "../types"
import { FullSlug, QUARTZ, joinSegments } from "../../util/path"
import { BuildCtx } from "../../util/ctx"
import { write } from "./helpers"
import { renderExamBody } from "./astroFinalText"

export const AstroFinal: QuartzEmitterPlugin = () => ({
  name: "AstroFinal",
  async *emit({ argv }) {
    const directory = joinSegments(QUARTZ, "static", "astro-final")
    const raw = await fs.readFile(joinSegments(directory, "final-data.json"), "utf8")
    const data = JSON.parse(raw)
    const ids = new Set<string>()
    for (const q of data.questions) {
      if (ids.has(q.id) || !q.bodyTex || !q.pages.length || !q.topics.length) {
        throw new Error(`Invalid astronomy exam question: ${q.id}`)
      }
      ids.add(q.id)
      for (const match of q.bodyTex.matchAll(/\\examfig\{([\w-]+)\}/g)) {
        await fs.access(joinSegments(directory, "figures", match[1] + ".webp"))
      }
    }
    for (const topic of Object.values(data.topics) as { sources: { asset: string }[] }[]) {
      for (const source of topic.sources) await fs.access(joinSegments(directory, source.asset))
    }
    const [html, app, css, renderer] = await Promise.all(
      ["index.html", "app.js", "styles.css", "../../plugins/emitters/astroFinalText.ts"].map(
        (file) => fs.readFile(joinSegments(directory, file), "utf8"),
      ),
    )
    const version = createHash("sha256")
      .update(raw + html + app + css + renderer)
      .digest("hex")
      .slice(0, 12)
    if (ids.size !== 561 || data.papers.length !== 15) throw new Error("Incomplete exam bank")
    for (const paper of data.papers) {
      const bodies: Record<string, string> = {}
      for (const q of data.questions.filter((q: { paper: string }) => q.paper === paper.id)) {
        try {
          bodies[q.id] = await renderExamBody(q.bodyTex)
        } catch (error) {
          throw new Error("Exam body " + q.id, { cause: error })
        }
      }
      yield write({
        ctx: { argv } as BuildCtx,
        slug: ("astro-final/papers/" + paper.id) as FullSlug,
        ext: ".json",
        content: JSON.stringify(bodies),
      })
    }
    const clientData = {
      ...data,
      version,
      questions: data.questions.map(({ bodyTex: _bodyTex, ...q }: { bodyTex: string }) => q),
    }
    yield write({
      ctx: { argv } as BuildCtx,
      slug: "astro-final/final-data" as FullSlug,
      ext: ".js",
      content: `window.__ASTRO_FINAL__=${JSON.stringify(clientData).replace(/</g, "\\u003c")};`,
    })
    yield write({
      ctx: { argv } as BuildCtx,
      slug: "astro-final/index" as FullSlug,
      ext: ".html",
      content: html.replaceAll("__VERSION__", version),
    })
  },
  async *partialEmit() {},
})
