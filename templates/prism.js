module.exports = {
  plain: {
    color: "${fg}",
    backgroundColor: "${bg}",
  },
  styles: [
    {
      types: ["comment", "prolog", "doctype", "cdata"],
      style: { color: "${comment}", fontStyle: "italic" },
    },
    {
      types: ["string", "char", "attr-value", "url", "inserted"],
      style: { color: "${green}" },
    },
    {
      types: ["regex", "entity"],
      style: { color: "${orange}" },
    },
    {
      types: ["number", "constant", "symbol"],
      style: { color: "${orange}" },
    },
    {
      types: ["boolean"],
      style: { color: "${violet}" },
    },
    {
      types: ["keyword", "atrule", "important", "rule"],
      style: { color: "${red}" },
    },
    {
      types: ["operator", "punctuation"],
      style: { color: "${fg_dim}" },
    },
    {
      types: ["function", "function-variable"],
      style: { color: "${blue}" },
    },
    {
      types: ["class-name", "maybe-class-name", "builtin", "namespace"],
      style: { color: "${yellow}" },
    },
    {
      types: ["property", "property-access"],
      style: { color: "${cyan}" },
    },
    {
      types: ["variable", "parameter"],
      style: { color: "${fg}" },
    },
    {
      types: ["tag", "selector", "deleted"],
      style: { color: "${red}" },
    },
    {
      types: ["attr-name"],
      style: { color: "${yellow}" },
    },
    {
      types: ["decorator", "annotation", "macro"],
      style: { color: "${magenta}" },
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
