# Source for the static demo/projections.png. Regenerate with:
#   vhs demo/projections.tape
#   ffmpeg -y -sseof -1 -i /tmp/projections.gif -update 1 -frames:v 1 demo/projections.png
Output /tmp/projections.gif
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

# Walk to public -> customer_dimension, expanding top-down.
Down 3
Sleep 400ms
Enter
Sleep 800ms
Down 2
Sleep 400ms
Enter
Sleep 1s
Down 1
Sleep 400ms
Enter
Sleep 1s
# Down past List / Columns / Primary Keys to the "Indexes" helper and run it:
# Vertica has no indexes, so it surfaces v_catalog.projections.
Down 4
Sleep 600ms
Enter
Sleep 4s
