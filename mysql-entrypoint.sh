#!/bin/bash
set -e

# Script de inicialização customizado para o MySQL
exec docker-entrypoint.sh mysqld
