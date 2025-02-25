FROM ubuntu:latest
LABEL authors="dan"

RUN apt update && apt upgrade -y
RUN apt install git vim curl
# for VIM YCM Plugin: https://github.com/ycm-core/YouCompleteMe?tab=readme-ov-file#linux-64-bit
RUN apt install build-essential cmake vim-nox python3-dev
RUN apt install mono-complete golang nodejs openjdk-17-jdk openjdk-17-jre npm

RUN git clone https://github.com/gmarik/Vundle.vim.git ~/.vim/bundle/Vundle.vim
COPY ./vimrc ~/.vimrc

RUN python3 ~/.vim/bundle/YouCompleteMe/install.py --all

RUN vim -Es -u ~/.vimrc -i NONE -c "PlugInstall" -c "qa"

WORKDIR /home
VOLUME /home

ENTRYPOINT [ "vim" ]