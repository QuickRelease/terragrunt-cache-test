# Terragrunt Provider Cache Server Test

Minimal example demonstrating the Provider Cache Server
does not avoid duplicating the provider binaries for each Terragrunt unit.

## Usage

### Without Provider Cache

```shell
TG_DOWNLOAD_DIR=.cache terragrunt run --all init
```

This should result in two copies of the provider,
one each for `foo` and `bar` inside the `.cache` directory.

### With Provider Cache

```shell
TG_DOWNLOAD_DIR=.cache terragrunt run --all init --provider-cache --provider-cache-dir .cache/providers
```

This should result in one copy of the provider at `.cache/providers`,
and two further directories for each of `foo` and `bar`
that do _not_ contain a copy of the provider.

In fact, the result is that we have three copies of the provider,
one in `.cache/providers` as expected,
but also each of the `foo` and `bar` cache directories
also contain a copy of the provider.

### Clean the Cache

```shell
rm -r .cache
```
