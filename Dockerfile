FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

# 1. Cài đặt curl và các thư viện đồ họa/hệ thống cơ bản cho FreeCAD
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    libgl1 \
    libegl1 \
    libxkbcommon-x11-0 \
    libfontconfig1 \
    libxrender1 \
    libxi6 \
    libxtst6 \
    && rm -rf /var/lib/apt/lists/*

# 2. Tải, giải nén AppImage vào /opt và dọn dẹp file cài đặt để giảm dung lượng image
RUN HOST="https://github.com" && \
    REPO="FreeCAD/FreeCAD/releases/download" && \
    TAG="26.3" && \
    FILE="FreeCAD_26.3-Linux-x86_64.AppImage" && \
    curl -fL "${HOST}/${REPO}/${TAG}/${FILE}" -o /tmp/FreeCAD.AppImage && \
    chmod +x /tmp/FreeCAD.AppImage && \
    cd /tmp && ./FreeCAD.AppImage --appimage-extract && \
    mv /tmp/squashfs-root /opt/freecad && \
    rm -rf /tmp/FreeCAD.AppImage && \
    ln -s /opt/freecad/usr/bin/freecad /usr/local/bin/freecad && \
    ln -s /opt/freecad/usr/bin/freecadcmd /usr/local/bin/freecadcmd

CMD ["freecadcmd", "--version"]
