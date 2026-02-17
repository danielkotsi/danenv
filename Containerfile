FROM fedora:latest

RUN yes | sudo dnf install -y git sqlite docker psql redis wget unzip golang lua nvim tmux

RUN yes | sudo dnf copr enable lihaohong/yazi

RUN yes | sudo dnf install yazi

RUN  npm install -g opencode-ai

WORKDIR /root

ENTRYPOINT $HOME/config/entrypoint.sh

