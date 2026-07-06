Output demo/demo.gif
Require nvim

Set Shell zsh
Set FontSize 16
Set Width 1280
Set Height 800
Set Theme "Catppuccin Mocha"

# Boot nvim + open the dadbod-ui drawer off-camera.
Hide
Type "nvim -u demo/init.lua"
Enter
Sleep 2s
Type ":DBUIToggle"
Enter
Sleep 1s
Enter
Sleep 800ms
Show

# Money shot: walk the schema tree with j/<CR>, expanding top-down.
# Down to "Schemas (3)" and expand it.
Down 3
Sleep 500ms
Enter
Sleep 1s
# Down to "public (8)" and expand it.
Down 2
Sleep 500ms
Enter
Sleep 1200ms
# Down to the first table, "customer_dimension", and expand its helpers.
Down 1
Sleep 500ms
Enter
Sleep 1s
# Down to the "List" helper and run it: the query goes through the adapter
# and the result opens in the right split — browsing plus a real query result.
Down 1
Sleep 500ms
Enter
Sleep 4s
