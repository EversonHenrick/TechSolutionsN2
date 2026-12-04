#!/bin/bash

set -e

echo "Iniciando rollback da HML para versão 1.0.0"

docker compose -p techsolutions-hml \
  -f compose.hml.yaml \
  pull

docker compose -p techsolutions-hml \
  -f compose.hml.yaml \
  up -d

echo "Rollback da HML concluído."
