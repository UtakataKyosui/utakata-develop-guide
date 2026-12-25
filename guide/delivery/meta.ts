import { defineMeta } from "blume";

export default defineMeta({
  title: "CI・配備・運用の構成",
  order: 6,
  pages: [
    "index",
    "pipeline-layout",
    "fail-closed-change-detection",
    "aggregate-required-check",
    "reuse-successful-checks",
    "layered-rust-quality",
    "deploy-verified-commit",
    "verify-packed-artifact",
    "container-dependency-layer",
    "actions-lockfile",
    "nix-flake-pinned-tools",
    "sync-project-without-checking-out-pr",
    "self-hosted-apps-on-one-postgres",
  ],
});
