#!/usr/bin/env bash
# checked-upload.sh — загрузка с проверкой контрольной суммы на приёме
# ВПИШИТЕ пароль и сумму из вывода: shasum -a 256 myapp-1.0.1.tar.gz
source ../.env

PASSWORD="____"
SUM=0000
# SUM=9d91d45e5de837a9f1a74361ebb841f47513dc1e9927d5873a8403d036eb5a5f

curl -u admin:$ARTIFATCORY_PASSWORD \
  -H "X-Checksum-Sha256:$SUM" \
  -T myapp-1.0.1.tar.gz \
  -w "\nHTTP-код: %{http_code}\n" \
  http://localhost:8081/artifactory/myapp-local/myapp/1.0.1-checked/myapp-1.0.1.tar.gz
