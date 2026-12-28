# custom/extend: engine notes

All engines run all queries. One rewrite:

- `e4.sql` (duckpgq): the variable-length `REPLY_OF*1..4` is unrolled into the four
  fixed-length patterns joined with UNION ALL. DuckPGQ's `-{1,4}` crashes on an edge table
  whose endpoints are different vertex tables (`Comment_REPLY_OF_Message`: "Attempted to
  access index ... within vector of size ...", which also invalidates the connection), and on
  the homogeneous `Message_REPLY_OF_Message` it did not finish within 2 minutes. REPLY_OF is a
  tree, so the result is identical.
