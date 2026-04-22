# GRNFormer

Container image for [GRNFormer](https://github.com/BioinfoMachineLearning/GRNformer), a graph-transformer-based workflow for gene regulatory network inference from single-cell RNA-seq data.

## Citation

If you use GRNFormer in your research, cite the original paper:

> Hegde A. and Cheng J. GRNFormer: accurate gene regulatory network inference using graph transformer. Bioinformatics (2025). https://doi.org/10.1093/bioinformatics/btag144

## Pull the image

```bash
docker pull docker.io/picotainers/grnformer:latest
```

## Basic usage

Show the CLI help:

```bash
docker run --rm docker.io/picotainers/grnformer:latest --help
```

Run inference with mounted input files:

```bash
docker run --rm -v "$(pwd):/data" docker.io/picotainers/grnformer:latest \
  --exp_file /data/expression.csv \
  --tf_file /data/tfs.csv \
  --output_file /data/predicted-edges.csv
```

## Notes

- The image uses CPU-compatible PyTorch and PyG wheels.
- The upstream checkpoint and sample data are bundled under `/opt/grnformer`.
