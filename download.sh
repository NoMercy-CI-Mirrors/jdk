#!/usr/bin/env bash
# Downloads the JDK for one runner platform and refuses a file with another checksum.
set -euo pipefail

platform=$1
folder=$2
build=21.0.13.1.2
mirror=https://github.com/NoMercy-CI-Mirrors/jdk/releases/download

case $platform in
  Linux-X64)
    name=linux-x64.tar.gz
    checksum=2aaa2a9a43143b20ff0b28c8d0da27407b97dc40b160d9a2f60a26965815e948
    ;;
  Linux-ARM64)
    name=linux-aarch64.tar.gz
    checksum=55751c47c7e3be3b33af43ccdcf3a6f4814d308390b7400477594d421bd16a53
    ;;
  macOS-ARM64)
    name=macosx-aarch64.tar.gz
    checksum=3e566c5b2760dc4f2199ac68b09a1b7c5381f228a336f3514a1aad4c113d474a
    ;;
  Windows-X64)
    name=windows-x64-jdk.zip
    checksum=e91d8d38fe7af1e13ddde5c65d6c0cdd62d68fe091e9003464f5b45c422fb683
    ;;
  *)
    echo "::error::This mirror has no JDK for $platform"
    exit 1
    ;;
esac

file=$folder/amazon-corretto-$build-$name
curl --fail --silent --show-error --location --retry 3 --output "$file" \
  "$mirror/corretto-$build/amazon-corretto-$build-$name"

if command -v sha256sum > /dev/null; then
  actual=$(sha256sum < "$file")
else
  actual=$(shasum -a 256 < "$file")
fi
if [ "${actual%% *}" != "$checksum" ]; then
  echo "::error::$file has checksum ${actual%% *}, expected $checksum"
  exit 1
fi

{
  echo "file=$file"
  echo "version=21.0.13"
} >> "$GITHUB_OUTPUT"
