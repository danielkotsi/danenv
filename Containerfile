FROM fedora:latest

RUN sudo dnf install -y git golang lua nvim tmux

RUN yes | sudo dnf copr enable lihaohong/yazi

RUN yes | sudo dnf install yazi

WORKDIR /root

ENTRYPOINT $HOME/config/entrypoint.sh

