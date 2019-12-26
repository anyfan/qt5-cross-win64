FROM dockcross/windows-shared-x64-posix:latest

WORKDIR /usr/src/mxe

RUN make update \
    make qt5-base qt5-declarative \
    make yaml-cpp grantlee \
    make clean-junk

WORKDIR /work

CMD ["/bin/bash"]
