# Day 4 Reflection – Command Line & File Navigation

## Test Result
- Ran `sandbox_file_ops.ps1` inside an isolated temporary directory (`$env:TEMP\ey_dsci_week1_sandbox`).
- Verified directory creation (`logs`, `archive`), file creation, copying, SHA-256 hash comparison (`Get-FileHash`), and cleanup.
- **Outcome:** `Integrity Match : True`.

## Reflection
- Practised core PowerShell cmdlets (`New-Item`, `Set-Content`, `Copy-Item`, `Get-FileHash`, `Remove-Item`) without modifying workspace or system directories.
- Learned how cryptographic hashing confirms file integrity after copy/transfer operations.
