---
description: Import one Infomaniak, Exoscale, spusu, Anthropic, OpenAI, or Suisse IT PDF invoice into the nearest expense register.
argument-hint: <invoice.pdf> [--dry-run]
status: draft  # human flips to `stable` when satisfied
owner: bob  # Bob maintains; Bob and Warren may run it
---

# /ai-import-bill

Rename one supported PDF invoice and add its minimal accounting row to the
nearest ancestor `expenses_register.csv`.

## Arguments

- Required: one local `.pdf` path.
- Optional: `--dry-run` validates and prints the planned result without writes.

Reject missing files, extra paths, and unsupported options.

## Execute

Run:

```bash
python3 ~/.claude/commands/ai-import-bill/import_bill.py <invoice.pdf> [--dry-run]
```

The script owns extraction, validation, renaming, duplicate detection, register
updates, rollback, and final verification. Print its output verbatim.

## Contract

The nearest ancestor register must have exactly:

```csv
date,vendor,bill_number,category,amount_chf
```

Supported vendors: Infomaniak, Exoscale, spusu, Anthropic, OpenAI, and Suisse IT. Zero-amount invoices import; negative ones (credit notes) block.
with `pdftotext`; do not invoke `/ai-file2md` or infer missing invoice values.

Register dates use ISO `YYYY-MM-DD`; file names use a two-digit year:

```text
vendor_bill-number_YY-MM-DD.pdf
```

## Completion

Success requires the canonical PDF to exist and exactly one matching register
row after the write. Treat `Already imported` as success.

Stop without changes when the script reports `Blocked:`. Never repair the CSV,
overwrite a destination, or add support for a changed invoice layout during an
import run.

## Output

Return only the script output. Do not restate invoice details or produce a
Markdown copy.
