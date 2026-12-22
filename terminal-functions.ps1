$script:ComposeService = "web"

function php {
  docker compose exec $script:ComposeService php @args
}

function composer {
  docker compose exec $script:ComposeService composer @args
}

function npm{
  docker compose exec $script:ComposeService npm @args
}