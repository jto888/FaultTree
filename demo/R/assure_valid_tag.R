# Internal helper for FaultTree, FaultTree.SCRAM, and Rscram
assure_valid_tag <- function(tag, existing_tags, prefix = "E_", id = NULL) {
  if (!is.character(tag) || length(tag) != 1L || is.na(tag)) {
    stop("Tag must be a string of at least one character.", call. = FALSE)
  }

  # Return auto-generated tag if left empty
  if (tag == "") {
    return(paste0(prefix, id))
  }

  # Enforce reserved auto-ID prefixes
  if (grepl("^[EGH]_", tag)) {
    stop(
      sprintf(
        "Invalid tag %s: prefixes 'E_', 'G_', and 'H_' are reserved for auto-generated tags.",
        shQuote(tag)
      ),
      call. = FALSE
    )
  }

  # Enforce C++ identifier syntax & avoid C++ reserved patterns/keywords
  cpp_keywords <- c(
    "alignas", "alignof", "and", "and_eq", "asm", "auto", "bitand", "bitor",
    "bool", "break", "case", "catch", "char", "char8_t", "char16_t", "char32_t",
    "class", "compl", "concept", "const", "consteval", "constexpr", "constinit",
    "const_cast", "continue", "co_await", "co_return", "co_yield", "decltype",
    "default", "delete", "do", "double", "dynamic_cast", "else", "enum",
    "explicit", "export", "extern", "false", "float", "for", "friend", "goto",
    "if", "inline", "int", "long", "mutable", "namespace", "new", "noexcept",
    "not", "not_eq", "nullptr", "operator", "or", "or_eq", "private",
    "protected", "public", "register", "reinterpret_cast", "requires", "return",
    "short", "signed", "sizeof", "static", "static_assert", "static_cast",
    "struct", "switch", "template", "this", "thread_local", "throw", "true",
    "try", "typedef", "typeid", "typename", "union", "unsigned", "using",
    "virtual", "void", "volatile", "wchar_t", "while", "xor", "xor_eq"
  )

  if (!grepl("^[a-zA-Z_][a-zA-Z0-9_]*$", tag) ||
      grepl("^__|^_[A-Z]", tag) ||
      tag %in% cpp_keywords) {
    stop(
      sprintf(
        "Invalid tag %s: must be a valid C++ identifier (start with a letter, use only letters, digits, or underscores, and avoid C++ keywords).",
        shQuote(tag)
      ),
      call. = FALSE
    )
  }

  # Enforce uniqueness across existing nodes
  if (tag %in% existing_tags) {
    stop(
      sprintf(
        "Tag %s is not unique. Use addDuplicate() to repeat an existing event or branch.",
        shQuote(tag)
      ),
      call. = FALSE
    )
  }

  tag
}
