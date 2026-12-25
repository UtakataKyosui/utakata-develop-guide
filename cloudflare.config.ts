import { defineConfig } from "cf/config";

export default defineConfig({
  worker: {
    name: "utakata-develop-guide",
    compatibilityDate: "2026-12-01",
    workersDev: true,
    assets: {
      // Blume generates links without trailing slashes.
      htmlHandling: "drop-trailing-slash",
      notFoundHandling: "404-page",
    },
  },
});
