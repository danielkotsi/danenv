FROM fedora:latest

RUN yes | sudo dnf install -y git sqlite golang lua nvim tmux

RUN yes | sudo dnf copr enable lihaohong/yazi

RUN yes | sudo dnf install yazi

WORKDIR /root

ENTRYPOINT $HOME/config/entrypoint.sh

