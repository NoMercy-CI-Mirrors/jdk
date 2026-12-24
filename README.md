# jdk

Unmodified [Amazon Corretto 21](https://github.com/corretto/corretto-21) archives as release assets, so NoMercy CI does not depend on a JDK vendor's download service being up.

```yaml
- uses: NoMercy-CI-Mirrors/jdk@v21
```

The action supports Linux x64, Linux arm64, macOS arm64 and Windows x64. It checks the SHA-256 before it installs.

## New version

1. Download the archives and their `.sig` files from Amazon, and check the signatures.
2. Add them to a new release named `corretto-<version>`.
3. Set the version and the checksums in `download.sh`, then move the `v21` tag.

## License

Corretto is OpenJDK, under GPL-2.0 with the Classpath Exception. The source is at [corretto/corretto-21](https://github.com/corretto/corretto-21/tree/21.0.13.1.2). Each archive holds its own license files.
