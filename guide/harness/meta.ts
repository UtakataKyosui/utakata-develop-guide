import { defineMeta } from "blume";

export default defineMeta({
  title: "ハーネスの構成",
  order: 1,
  pages: [
    "index",
    "repository-harness-layout",
    "mod-collection-layout",
    "share-agent-instructions-across-tools",
    "devcontainer-agent-sandbox",
    "block-edits-until-request-is-confirmed",
    "taint-session-after-external-content",
    "block-gh-pr-create-until-body-is-complete",
    "one-agent-per-goal",
    "llm-suggests-rules-decide-routing",
    "single-token-logprobs-as-local-classifier",
    "agent-sdk-on-actions-with-role-permissions",
    "requirements-with-openspec-and-ael",
    "ael-contracts-in-three-gates",
    "review-test-plan-before-implementation",
    "tie-test-results-to-worktree-fingerprint",
    "validate-llm-review-before-posting",
    "test-cli-for-agent-friendliness-in-ci",
    "turn-agent-failures-into-deduplicated-issues",
    "record-knowledge-with-dedicated-subagent",
  ],
});
