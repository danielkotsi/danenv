FROM fedora:latest

RUN yes | sudo dnf install -y git sqlite docker nodejs npm psql redis wget unzip golang lua tmux
RUN yes | sudo dnf remove neovim

RUN wget https://github.com/neovim/neovim/releases/download/v0.11.4/nvim-linux-x86_64.tar.gz \
    && tar xzf nvim-linux-x86_64.tar.gz \
    && mv nvim-linux-x86_64 /opt/nvim-0.11.4 \
    && ln -sf /opt/nvim-0.11.4/bin/nvim /usr/local/bin/nvim \
    && rm nvim-linux-x86_64.tar.gz

RUN yes | sudo dnf copr enable lihaohong/yazi

RUN yes | sudo dnf install yazi

RUN  npm install -g opencode-ai

WORKDIR /root

ENTRYPOINT $HOME/config/entrypoint.sh

