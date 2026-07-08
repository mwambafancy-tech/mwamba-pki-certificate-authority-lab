# Testing Summary

Testing performed by **Mwamba Mutale**.

## Checks Completed

- Root CA generation passed.
- Intermediate CA generation passed.
- Server CSR generation passed.
- Server certificate signing passed.
- Certificate chain verification passed.
- OpenSSL displayed certificate subject, issuer, and validity dates successfully.

## Command Used

```bash
./scripts/run_lab.sh
```

## Note

Generated certificates and private keys are ignored by Git so secrets are not uploaded.
