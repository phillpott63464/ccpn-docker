# xhost +local:root
xhost +SI:localuser:root


docker compose up --build
#podman compose up --build
#sudo docker compose run --build --rm --service-ports ccpn

