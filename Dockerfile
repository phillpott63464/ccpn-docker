FROM ubuntu:20.04

ENV DEBIAN_FRONTEND=noninteractive

WORKDIR /opt/ccpn

# Install dependencies (the first layer of hell)
RUN apt-get update && apt-get install -y \
    unzip \ 
    curl \
    && rm -rf /var/lib/apt/lists/*

# Grab binary
RUN curl -L -o ccpn.zip https://ccpn.le.ac.uk/download/ccpnmr/ccpnmr3.2.2/release3.2.2Ubuntu22.04-Academic.zip \
    && unzip ccpn.zip \
    && rm ccpn.zip

# Install dependencies (the first layer of hell)
RUN apt-get update && apt-get install -y \
    wget \
    gtk2.0 \
    libglib2.0-0 \
    libpango1.0-0 \
    libcairo2 \
    libatk1.0-0 \
    libgdk-pixbuf2.0-0 \
    libsm6 \
    libice6 \
    libxi6 \
    libfontconfig1 \
    libfreetype6 \
    libxext6 \
    libx11-6 \
    libglu1-mesa \
    libglu1-mesa-dev \
    guile-2.2 \
    bash \
    libxmu6 \
    libssl1.1\
    mesa-utils \
    && rm -rf /var/lib/apt/lists/*

# Disable GPU rendering
ENV LIBGL_ALWAYS_SOFTWARE=1

CMD ["/opt/ccpn/ccpnmr/bin/analysisassign"]

