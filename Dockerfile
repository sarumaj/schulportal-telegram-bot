FROM python:3.15-slim AS base

FROM base AS builder
# apt without a terminal: no debconf front end to try first (a build argument, not in the image).
ARG DEBIAN_FRONTEND=noninteractive

# Needed to compile pycairo (and other native deps)
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    pkg-config \
    libcairo2-dev \
    && rm -rf /var/lib/apt/lists/*

RUN python -m pip install --no-cache-dir -U pip wheel

COPY ./requirements.txt /tmp/

# requirements.txt lists every package with its hashes (pip-compile, README.md): exactly those
# files, nothing else.
RUN python -OO -m pip wheel --no-cache-dir --require-hashes --no-deps --wheel-dir=/tmp/wheels \
    -r /tmp/requirements.txt

FROM base

COPY --from=builder /tmp/wheels /tmp/wheels

ADD ./src /app/src
ADD ./config.env /app/config.env

WORKDIR /app/src

RUN python -m pip install --no-cache --no-index --no-deps /tmp/wheels/* && \
    rm -rf /tmp/wheels

ENV APP_RUN_MODE=PROD
ENTRYPOINT [ "python" ]
CMD [ "-OO", "-B" ,"main.py" ]
