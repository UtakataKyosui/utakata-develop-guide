import { defineMeta } from "blume";

export default defineMeta({
  title: "操作への介入",
  display: "group",
  pages: [
    "block-edits-until-request-is-confirmed",
    "taint-session-after-external-content",
    "block-gh-pr-create-until-body-is-complete",
  ],
});
