# Mwamba PKI Certificate Authority Lab

Original PKI/X.509 project by **Mwamba Mutale**.

This lab builds a small local certificate authority using OpenSSL. It creates a root CA, an intermediate CA, a server CSR, a signed server certificate, and verification output.

## What It Demonstrates

- Root CA creation
- Intermediate CA creation
- X.509 certificate signing
- CSR generation
- Certificate chain verification
- SAN extension configuration
- Basic CA folder structure

## Run

```bash
./scripts/run_lab.sh
```

Generated files are written to:

- `private/`
- `certs/`
- `csr/`
- `issued/`

## Author

Mwamba Mutale
