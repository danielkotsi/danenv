#!/bin/bash

echo hello

podman build -f ./Containerfile -t daniel

podman run -it \
	--security-opt label=disable \
       	--volume=$HOME/danenv/config:/root/config:rw \
       	--volume=$HOME/danenv/config/nvim:/root/.config/nvim:rw \
       	daniel
