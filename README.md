# SM Loader

<!-- markdownlint-disable MD033 -->
[![Language](https://img.shields.io/github/languages/top/esaporski/smloader.svg)](https://github.com/esaporski/smloader/search?l=Shell)
[![License](https://img.shields.io/github/license/esaporski/smloader.svg)](https://github.com/esaporski/smloader/blob/master/LICENSE)<br>
![sh](https://img.shields.io/badge/sh-cec7d1.svg?logo=data:image/svg%2bxml;base64,PHN2ZyB2aWV3Qm94PSIwIDAgMjQgMjQiIHZlcnNpb249IjEuMSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIiB4bWxuczp4bGluaz0iaHR0cDovL3d3dy53My5vcmcvMTk5OS94bGluayIgZmlsbD0iIzAwMDAwMCI+PGcgaWQ9IlNWR1JlcG9fYmdDYXJyaWVyIiBzdHJva2Utd2lkdGg9IjAiPjwvZz48ZyBpZD0iU1ZHUmVwb190cmFjZXJDYXJyaWVyIiBzdHJva2UtbGluZWNhcD0icm91bmQiIHN0cm9rZS1saW5lam9pbj0icm91bmQiPjwvZz48ZyBpZD0iU1ZHUmVwb19pY29uQ2FycmllciI+IDx0aXRsZT50ZXJtaW5hbDwvdGl0bGU+IDxkZXNjPkNyZWF0ZWQgd2l0aCBza2V0Y2h0b29sLjwvZGVzYz4gPGcgaWQ9InByb2R1Y3Rpb24iIHN0cm9rZT0ibm9uZSIgc3Ryb2tlLXdpZHRoPSIxIiBmaWxsPSJub25lIiBmaWxsLXJ1bGU9ImV2ZW5vZGQiPiA8ZyBpZD0idGVybWluYWwiIGZpbGw9IiMwMDAwMDAiIGZpbGwtcnVsZT0ibm9uemVybyI+IDxwYXRoIGQ9Ik00LDQgTDIwLDQgQzIxLjEwNDU2OTUsNCAyMiw0Ljg5NTQzMDUgMjIsNiBMMjIsMTggQzIyLDE5LjEwNDU2OTUgMjEuMTA0NTY5NSwyMCAyMCwyMCBMNCwyMCBDMi44OTU0MzA1LDIwIDIsMTkuMTA0NTY5NSAyLDE4IEwyLDYgQzIsNC44OTU0MzA1IDIuODk1NDMwNSw0IDQsNCBaIE00LDYgTDQsMTggTDIwLDE4IEwyMCw2IEw0LDYgWiBNMTIsMTQgTDE4LDE0IEwxOCwxNiBMMTIsMTYgTDEyLDE0IFogTTEwLjk4NTI4MTQsMTEuNTcxMDY3OCBMNy40NDk3NDc0NywxNS4xMDY2MDE3IEw2LjAzNTUzMzkxLDEzLjY5MjM4ODIgTDguMTU2ODU0MjUsMTEuNTcxMDY3OCBMNi4wMzU1MzM5MSw5LjQ0OTc0NzQ3IEw3LjQ0OTc0NzQ3LDguMDM1NTMzOTEgTDEwLjk4NTI4MTQsMTEuNTcxMDY3OCBaIiBpZD0iU2hhcGUiPiA8L3BhdGg+IDwvZz4gPC9nPiA8L2c+PC9zdmc+Cg==)
![bash](https://img.shields.io/badge/bash-cec7d1.svg?logo=gnubash&logoColor=black)
![zsh](https://img.shields.io/badge/zsh-cec7d1.svg?logo=zsh&logoColor=black)

AWS **S**ecrets **M**anager **Loader**: script that load secrets from AWS Secrets Manager as environment variables.

## Requirements

Has only a few requirements:

- `aws-cli`
- `jq`

## Usage

```shell
Usage: smloader.sh -s|--secret-id <string> [-v|--secret-version <string>]
    [-c|--command <string>][-V|--version][-h|--help]

Options:
  -s,     --secret-id SECRET_ID
                              the ARN or name of the secret to retrieve
  -v,     --secret-version SECRET_VERSION
                              the unique identifier of the version of the secret to retrieve [default: AWSCURRENT]
  -c,     --command COMMAND   command to be executed
  -V,     --version           print the script version
  -h,     --help              show this help
```

## Changelog

[CHANGELOG.md](CHANGELOG.md)

## License

[MIT License](https://github.com/esaporski/smloader/blob/master/LICENSE)
