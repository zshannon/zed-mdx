; Markdown headings - use @keyword for headings to get color
(atx_heading
  (atx_h1_marker) @keyword
  (markdown_inline) @keyword)
(atx_heading
  (atx_h2_marker) @keyword  
  (markdown_inline) @keyword)
(atx_heading
  (atx_h3_marker) @keyword
  (markdown_inline) @keyword)
(atx_heading
  (atx_h4_marker) @keyword
  (markdown_inline) @keyword)
(atx_heading
  (atx_h5_marker) @keyword
  (markdown_inline) @keyword)
(atx_heading
  (atx_h6_marker) @keyword
  (markdown_inline) @keyword)

(setext_heading
  (paragraph) @keyword
  [(setext_h1_underline) (setext_h2_underline)] @keyword)

; Code blocks
(fenced_code_block) @code
(fenced_code_block_delimiter) @punctuation.delimiter
(code_fence_content) @none

; Links
(link_destination) @link.url
(link_label) @link
(link_title) @string

; Don't highlight regular paragraph text - let it use default color
; (paragraph) and (markdown_inline) should not be captured

; Lists
(list_item
  [(list_marker_plus) (list_marker_minus) (list_marker_star) (list_marker_dot) (list_marker_parenthesis)] @punctuation.list_marker)

(thematic_break) @punctuation.special

; Blockquotes
[
  (block_continuation)
  (block_quote_marker)
] @punctuation.special

; Escape sequences
(backslash_escape) @string.escape

; HTML entities
(html_character_reference) @constant.character.escape

; Comments
(comment) @comment

; String literals (before JSX to avoid conflicts)
(string) @string
(template_string) @string
(template_substitution
  "${" @punctuation.special
  "}" @punctuation.special)

; HTML elements (lowercase like div, span, etc) - use @type for different color
(jsx_opening_element 
  name: (identifier) @type
  (#match? @type "^[a-z]"))
(jsx_closing_element 
  name: (identifier) @type
  (#match? @type "^[a-z]"))
(jsx_self_closing_element 
  name: (identifier) @type
  (#match? @type "^[a-z]"))

; React components (uppercase) - use @constructor for different color
(jsx_opening_element 
  name: (identifier) @constructor
  (#match? @constructor "^[A-Z]"))
(jsx_closing_element 
  name: (identifier) @constructor
  (#match? @constructor "^[A-Z]"))
(jsx_self_closing_element 
  name: (identifier) @constructor
  (#match? @constructor "^[A-Z]"))

; Component names with dot notation (Component.Item)
(jsx_opening_element
  name: (member_expression) @constructor)
(jsx_closing_element
  name: (member_expression) @constructor)
(jsx_self_closing_element
  name: (member_expression) @constructor)

; JSX attributes
(jsx_attribute
  (property_identifier) @attribute)

; JSX expressions
(jsx_expression
  "{" @punctuation.bracket
  "}" @punctuation.bracket)

; JSX text content
(jsx_text) @text

; Import/Export statements
["import" "from" "export" "default" "as"] @keyword
(import_statement
  source: (string) @string)

; Property identifiers only (removed general identifier rule to fix JSX)
(property_identifier) @property

; Functions
(function_declaration
  name: (identifier) @function)
(arrow_function) @function
(call_expression
  function: (identifier) @function.call)

; Keywords
["const" "let" "var" "function" "return" "if" "else" "for" "while" "do" "switch" "case" "break" "continue" "throw" "try" "catch" "finally" "typeof" "instanceof" "new" "delete" "void" "yield" "async" "await" "class" "extends" "static"] @keyword

; Special keywords
(this) @variable.builtin
(super) @variable.builtin

; Operators
["=" "+=" "-=" "*=" "/=" "%=" "<<=" ">>=" ">>>=" "|=" "^=" "&=" "||=" "&&=" "??=" "==" "!=" "===" "!==" "<" "<=" ">" ">=" "+" "-" "*" "/" "%" "**" "++" "--" "<<" ">>" ">>>" "&" "|" "^" "~" "!" "&&" "||" "??" "?" ":" "."] @operator

; Numbers
(number) @number

; Booleans and constants
(true) @constant.builtin
(false) @constant.builtin
(null) @constant.builtin
(undefined) @constant.builtin

; Punctuation
["(" ")" "[" "]" "{" "}"] @punctuation.bracket
["," ";" ":"] @punctuation.delimiter

; Object properties
(pair
  key: (property_identifier) @property)
(pair
  key: (string) @string)

