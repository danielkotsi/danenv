#!/bin/bash

echo hello

docker build -f ./Containerfile -t daniel .

docker run -it \
	--network=host \
	--security-opt label=disable \
       	--volume=$HOME/danenv/config:/root/config:rw \
       	--volume=$HOME/danenv/config/nvim:/root/.config/nvim:rw \
       	--volume=$HOME/danenv/config/yazi:/root/.config/yazi:rw \
       	--volume=$HOME/danenv/config/tmux:/root/.tmux:rw \
       	--volume=/var/run/docker.sock:/var/run/docker.sock:rw \
       	--volume=$HOME/danenv/config/opencode.json:/root/.config/opencode/opencode.json:rw \
       	--volume=$HOME/danenv/config/AGENTS.md:/root/.config/opencode/AGENTS.md:rw \
       	--volume=$HOME/danenv/pdf:/root/Projects/pdf:rw \
       	daniel 
