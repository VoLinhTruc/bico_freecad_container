FROM ghcr.io/volinhtruc/bico_ubuntu:22.04_0.0.0

USER root

RUN apt-get update && apt install -y freecad

USER $USERNAME

# Copy and set up entrypoint script (relative to .devcontainer/)
COPY .devcontainer/entrypoint.sh /entrypoint.sh
RUN sudo chmod +x /entrypoint.sh

CMD ["/entrypoint.sh", "bash"]