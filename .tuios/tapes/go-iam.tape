# The go-iam-dev session: two workspaces, Alt+1..2.
#
#   1 orchestrate  Hermes plans and delegates   hermes │ claude, brief   master left
#   2 code         you edit and commit          nvim │ lazygit, shell    master right
#
# Start it with `.tuios/mode up`, or cd into the repo inside tuios and trust .tuios.tape.
# Into a session you already have attached:
#   tuios tape exec -s go-iam-dev .tuios/tapes/go-iam.tape
EnableTiling
Notify "go-iam-dev: building orchestrate · code" info

Source "orchestrate.tape"
Source "code.tape"

SwitchWorkspace 1
FocusWindow "orch-hermes"
Expect workspace 1
Notify "go-iam-dev is up · Alt+1..2 orchestrate · code" success
