#!/bin/bash
set -e

# Reuse the network if it already exists.
if ! sudo docker network inspect exp6net >/dev/null 2>&1; then
    sudo docker network create --driver bridge --subnet 10.66.6.0/24 exp6net
fi

# Create containers on the custom bridge.
sudo docker run -d --name exp6-a --network exp6net --network-alias a alpine:3.20 sleep 86400
sudo docker run -d --name exp6-b --network exp6net --network-alias b alpine:3.20 sleep 86400

# Create a container on the default bridge.
sudo docker run -d --name exp6-c --network bridge alpine:3.20 sleep 86400

# Start the web server with port publishing.
sudo docker run -d --name web --network exp6net -p 127.0.0.1:8080:80 nginx:1.27-alpine

# Display containers and network information.
sudo docker ps
sudo docker network inspect exp6net
