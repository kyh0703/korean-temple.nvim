module.exports = {
  plain: {
    color: "#c4b79c",
    backgroundColor: "#052c21",
  },
  styles: [
    {
      types: ["comment", "prolog", "doctype", "cdata"],
      style: { color: "#7e958c", fontStyle: "italic" },
    },
    {
      types: ["string", "char", "attr-value", "url", "inserted"],
      style: { color: "#91b334" },
    },
    {
      types: ["regex", "entity"],
      style: { color: "#e38b3e" },
    },
    {
      types: ["number", "constant", "symbol"],
      style: { color: "#e38b3e" },
    },
    {
      types: ["boolean"],
      style: { color: "#9d8fe3" },
    },
    {
      types: ["keyword", "atrule", "important", "rule"],
      style: { color: "#d97356" },
    },
    {
      types: ["operator", "punctuation"],
      style: { color: "#a59a7f" },
    },
    {
      types: ["function", "function-variable"],
      style: { color: "#5ba9e0" },
    },
    {
      types: ["class-name", "maybe-class-name", "builtin", "namespace"],
      style: { color: "#d4a628" },
    },
    {
      types: ["property", "property-access"],
      style: { color: "#34b9a7" },
    },
    {
      types: ["variable", "parameter"],
      style: { color: "#c4b79c" },
    },
    {
      types: ["tag", "selector", "deleted"],
      style: { color: "#d97356" },
    },
    {
      types: ["attr-name"],
      style: { color: "#d4a628" },
    },
    {
      types: ["decorator", "annotation", "macro"],
      style: { color: "#db78a1" },
    },
    {
      types: ["bold"],
      style: { fontWeight: "bold" },
    },
    {
      types: ["italic"],
      style: { fontStyle: "italic" },
    },
  ],
};
