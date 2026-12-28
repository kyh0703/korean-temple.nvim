module.exports = {
  plain: {
    color: "#394152",
    backgroundColor: "#e4ecf8",
  },
  styles: [
    {
      types: ["comment", "prolog", "doctype", "cdata"],
      style: { color: "#67696f", fontStyle: "italic" },
    },
    {
      types: ["string", "char", "attr-value", "url", "inserted"],
      style: { color: "#376e20" },
    },
    {
      types: ["regex", "entity"],
      style: { color: "#955205" },
    },
    {
      types: ["number", "constant", "symbol"],
      style: { color: "#955205" },
    },
    {
      types: ["boolean"],
      style: { color: "#6b4cad" },
    },
    {
      types: ["keyword", "atrule", "important", "rule"],
      style: { color: "#ac382a" },
    },
    {
      types: ["operator", "punctuation"],
      style: { color: "#535660" },
    },
    {
      types: ["function", "function-variable"],
      style: { color: "#2559b0" },
    },
    {
      types: ["class-name", "maybe-class-name", "builtin", "namespace"],
      style: { color: "#706306" },
    },
    {
      types: ["property", "property-access"],
      style: { color: "#096d6a" },
    },
    {
      types: ["variable", "parameter"],
      style: { color: "#394152" },
    },
    {
      types: ["tag", "selector", "deleted"],
      style: { color: "#ac382a" },
    },
    {
      types: ["attr-name"],
      style: { color: "#706306" },
    },
    {
      types: ["decorator", "annotation", "macro"],
      style: { color: "#a3386a" },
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
