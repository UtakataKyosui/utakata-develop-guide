import { defineConfig } from "blume";
import { z } from "zod";

// Open Knowledge Format (OKF) v0.3 の frontmatter を Blume の検証に通すための宣言。
// `type` / `title` / `description` は Blume の組み込みキーをそのまま使う。
const timestamp = z.union([z.string(), z.date()]);
const event = z.looseObject({ by: z.string(), at: timestamp });
const listOf = <T extends z.ZodType>(item: T) => z.union([z.array(item), item]);

const okfFrontmatter = {
  okf_version: z.string().optional(),
  license: z.string().optional(),
  resource: z.string().optional(),
  tags: listOf(z.string()).optional(),
  sources: listOf(
    z.looseObject({
      resource: z.string(),
      id: z.string().optional(),
      title: z.string().optional(),
    }),
  ).optional(),
  generated: z.looseObject({ by: z.string(), at: timestamp.optional() }).optional(),
  verified: listOf(event).optional(),
  status: z.string().optional(),
  superseded_by: z.string().optional(),
  stale_after: timestamp.optional(),
};

export default defineConfig({
  title: "Utakata Develop Guide",
  description: "AI Agent と人が同じ環境で開発・検証するための、目的別の環境構築ガイドと技術の実例。",
  logo: { image: "/favicon.svg", text: "Utakata Develop Guide" },
  theme: {
    accent: "blue",
    mode: "system",
  },
  // The canonical origin must match the Worker URL; override for a custom domain.
  deployment: {
    site: process.env.SITE_URL ?? "https://utakata-develop-guide.utakata.workers.dev",
  },
  seo: {
    og: {
      enabled: true,
      logo: "/favicon.svg",
      palette: {
        background: "#08243A",
        foreground: "#E9FAFF",
        accent: "#77DBF3",
        muted: "#ADC9DA",
        border: "#28546E",
      },
    },
  },
  navigation: {
    sidebar: { display: "group" },
    tabs: [
      { label: "Docs", path: "/", href: "/catalog" },
      { label: "Changelog", path: "/changelog" },
    ],
  },
  content: {
    root: "guide",
  },
  agents: {
    contentSignals: { search: false, aiInput: false, aiTrain: false },
  },
  frontmatter: {
    extend: okfFrontmatter,
  },
});
