import { defineConfig } from "blume";

export default defineConfig({
  title: "Utakata-Develop-Guide",
  description: "Documentation powered by Blume.",
  navigation: {
    tabs: [
      { label: "Docs", path: "/" },
      { label: "Changelog", path: "/changelog" },
    ],
  },
  content: {
    root: "guide",
  },
});
