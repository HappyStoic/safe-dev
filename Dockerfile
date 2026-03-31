FROM debian:trixie

ARG NODE_VERSION=24.14.1
ARG GO_VERSION=1.26.1
ARG GO_SHA256=031f088e5d955bab8657ede27ad4e3bc5b7c1ba281f05f245bcc304f327c987a

ENV DEBIAN_FRONTEND=noninteractive
ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8
ENV PATH=/usr/local/go/bin:${PATH}

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

RUN apt-get update && apt-get install -y --no-install-recommends \
    bash \
    bash-completion \
    build-essential \
    ca-certificates \
    curl \
    fd-find \
    git \
    gnupg \
    htop \
    jq \
    less \
    make \
    pkg-config \
    procps \
    psmisc \
    python3 \
    python3-pip \
    python3-venv \
    rsync \
    sudo \
    tini \
    unzip \
    vim \
    wget \
    xz-utils \
    zip \
 && rm -rf /var/lib/apt/lists/*

RUN curl -fsSLO "https://nodejs.org/dist/v${NODE_VERSION}/node-v${NODE_VERSION}-linux-x64.tar.xz" \
 && curl -fsSLO "https://nodejs.org/dist/v${NODE_VERSION}/SHASUMS256.txt" \
 && grep " node-v${NODE_VERSION}-linux-x64.tar.xz\$" SHASUMS256.txt | sha256sum -c - \
 && tar -xJf "node-v${NODE_VERSION}-linux-x64.tar.xz" -C /usr/local --strip-components=1 \
 && rm -f "node-v${NODE_VERSION}-linux-x64.tar.xz" SHASUMS256.txt \
 && node --version \
 && npm --version \
 && npm install -g npm@latest pnpm@latest

RUN curl -fsSLO "https://dl.google.com/go/go${GO_VERSION}.linux-amd64.tar.gz" \
 && printf '%s  %s\n' "${GO_SHA256}" "go${GO_VERSION}.linux-amd64.tar.gz" | sha256sum -c - \
 && rm -rf /usr/local/go \
 && tar -C /usr/local -xzf "go${GO_VERSION}.linux-amd64.tar.gz" \
 && rm -f "go${GO_VERSION}.linux-amd64.tar.gz" \
 && go version

RUN python3 --version \
 && pip3 --version \
 && pnpm --version

# RUN useradd --create-home --shell /bin/bash dev

WORKDIR /work
# USER dev

ENTRYPOINT ["/usr/bin/tini", "--"]
CMD ["/bin/bash"]
