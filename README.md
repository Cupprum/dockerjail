# Docker jail

Execute `./docker.sh build` and `./docker.sh run <path>`

to spawn:
- a [fedora](https://hub.docker.com/_/fedora) docker container,
- which has [opencode](https://opencode.ai/) preinstalled.
- and [claude-code](https://claude.com/product/claude-code) preinstalled with mounted config [docker-volume](https://docs.docker.com/engine/storage/volumes/).
- and stores bash history in `docker volume`

Don't forget to set `DEEPSEEK_API_KEY`
