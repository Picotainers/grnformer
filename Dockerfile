# syntax=docker/dockerfile:1

FROM python:3.11-slim-bookworm AS builder

ARG GRNFORMER_REPO=https://github.com/BioinfoMachineLearning/GRNformer.git
ARG GRNFORMER_REF=v1.0.2-manuscript-archive

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        git \
    && rm -rf /var/lib/apt/lists/*

RUN python -m venv /opt/venv
ENV PATH="/opt/venv/bin:${PATH}"

WORKDIR /opt/grnformer

RUN git clone --depth 1 --branch "${GRNFORMER_REF}" "${GRNFORMER_REPO}" . \
    && rm -rf .git

RUN pip install --no-cache-dir --upgrade pip setuptools wheel \
    && pip install --no-cache-dir --index-url https://download.pytorch.org/whl/cpu torch==2.5.1 \
    && pip install --no-cache-dir \
        pyg_lib \
        torch_scatter \
        torch_sparse \
        torch_cluster \
        torch_spline_conv \
        -f https://data.pyg.org/whl/torch-2.5.1+cpu.html \
    && pip install --no-cache-dir \
        torch-geometric==2.6.1 \
        lightning==2.5.0 \
        pytorch-lightning==2.5.0.post0 \
        torchmetrics==1.6.1 \
        matplotlib \
        networkx \
        numpy \
        pandas \
        psutil \
        python-dotenv \
        pyyaml \
        requests \
        scikit-learn \
        scipy \
        seaborn \
        tqdm \
        wandb \
        wget \
    && python infer_grn.py --help > /tmp/grnformer-help.txt

FROM python:3.11-slim-bookworm

ENV PATH="/opt/venv/bin:${PATH}"

COPY --from=builder /opt/venv /opt/venv
COPY --from=builder /opt/grnformer /opt/grnformer

RUN printf '#!/usr/bin/env sh\nexec python /opt/grnformer/infer_grn.py "$@"\n' > /usr/local/bin/grnformer \
    && chmod +x /usr/local/bin/grnformer

WORKDIR /data
ENTRYPOINT ["grnformer"]
CMD ["--help"]
