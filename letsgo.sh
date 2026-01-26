#!/bin/bash

echo hello

podman build -f ./Containerfile -t daniel

podman run -it \
	--network=host \
	--security-opt label=disable \
       	--volume=$HOME/danenv/config:/root/config:rw \
       	--volume=$HOME/danenv/config/nvim:/root/.config/nvim:rw \
       	--volume=$HOME/danenv/config/yazi:/root/.config/yazi:rw \
       	--volume=$HOME/danenv/config/tmux:/root/.tmux:rw \
       	--volume=$HOME/danenv/pdf:/root/Projects/pdf:rw \
       	daniel
