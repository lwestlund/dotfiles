; extends

; query!/query_scalar!: the SQL string is the first macro argument.
((macro_invocation
   macro: [
     (scoped_identifier
       path: (identifier) @_path (#eq? @_path "sqlx")
       name: (identifier) @_name (#any-of? @_name "query" "query_scalar"))
     (identifier) @_name (#any-of? @_name "query" "query_scalar") ; For when you have imported the macro.
   ]
   (token_tree
     .
     "("
     .
     [
      (raw_string_literal (string_content) @injection.content)
      (string_literal (string_content) @injection.content)
     ]))
 (#set! injection.language "sql"))

; query_as!: takes (Type, "SQL", ...binds) with the SQL string being the second
; macro argument, right after the result type. Anchored so a later string
; bind parameter isn't mistaken for the SQL string.
((macro_invocation
   macro: [
     (scoped_identifier
       path: (identifier) @_path (#eq? @_path "sqlx")
       name: (identifier) @_name (#eq? @_name "query_as"))
     (identifier) @_name (#eq? @_name "query_as") ; For when you have imported the macro.
   ]
   (token_tree
     .
     "("
     .
     (_) @_type
     .
     ","
     .
     [
      (raw_string_literal (string_content) @injection.content)
      (string_literal (string_content) @injection.content)
     ]))
 (#set! injection.language "sql"))
