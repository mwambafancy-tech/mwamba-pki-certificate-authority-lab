#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT_DIR"

mkdir -p certs private csr issued

echo "Creating root CA..."
openssl genrsa -out private/root-ca.key 4096
openssl req -x509 -new -nodes \
  -key private/root-ca.key \
  -sha256 -days 3650 \
  -subj "/C=ZM/ST=Lusaka/O=Mwamba Mutale PKI Lab/CN=Mwamba Root CA" \
  -out certs/root-ca.crt

echo "Creating intermediate CA..."
openssl genrsa -out private/intermediate-ca.key 4096
openssl req -new \
  -key private/intermediate-ca.key \
  -subj "/C=ZM/ST=Lusaka/O=Mwamba Mutale PKI Lab/CN=Mwamba Intermediate CA" \
  -out csr/intermediate-ca.csr
openssl x509 -req \
  -in csr/intermediate-ca.csr \
  -CA certs/root-ca.crt \
  -CAkey private/root-ca.key \
  -CAcreateserial \
  -out certs/intermediate-ca.crt \
  -days 1825 -sha256 \
  -extfile <(printf "basicConstraints=CA:TRUE,pathlen:0\nkeyUsage=critical,keyCertSign,cRLSign\nsubjectKeyIdentifier=hash\nauthorityKeyIdentifier=keyid,issuer\n")

echo "Creating server certificate request..."
openssl genrsa -out private/server.key 2048
openssl req -new \
  -key private/server.key \
  -subj "/C=ZM/ST=Lusaka/O=Mwamba Mutale PKI Lab/CN=pki.lab.local" \
  -out csr/server.csr

echo "Signing server certificate..."
openssl x509 -req \
  -in csr/server.csr \
  -CA certs/intermediate-ca.crt \
  -CAkey private/intermediate-ca.key \
  -CAcreateserial \
  -out issued/server.crt \
  -days 825 -sha256 \
  -extfile config/server.ext

cat certs/intermediate-ca.crt certs/root-ca.crt > certs/chain.crt

echo "Verifying certificate chain..."
openssl verify -CAfile certs/chain.crt issued/server.crt

echo "Certificate subject:"
openssl x509 -in issued/server.crt -noout -subject -issuer -dates

echo "Done."
