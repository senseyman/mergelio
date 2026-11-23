#!/usr/bin/env bash
# Removes the Inno Setup installers (*-windows-*-setup.exe) from every GitHub
# release, so the only Windows download left anywhere is the MSI.
#
#   prune-windows-setup-exe.sh            # list what would go, delete nothing
#   prune-windows-setup-exe.sh --apply    # delete it
#
# Needs an authenticated gh with write access to the repository.
#
# Run it only once a release that carries the MSI is the latest one. Until
# then the latest release still serves Inno Setup builds their update through
# the bare windows-<arch> key in appcast.json, and deleting the setup.exe it
# points at turns that update into a failed download.
#
# The SHA256SUMS.txt in each release keeps listing the removed files. Its GPG
# signature stays valid; checking the remaining downloads against it needs
# `sha256sum -c --ignore-missing`.
set -euo pipefail

REPO=${GITHUB_REPOSITORY:-senseyman/mergelio}

apply=0
case ${1:-} in
  --apply) apply=1 ;;
  '') ;;
  *) echo "usage: $0 [--apply]" >&2; exit 2 ;;
esac

command -v gh >/dev/null || { echo "gh not found" >&2; exit 1; }

assets_of() {
  gh release view "$1" --repo "$REPO" --json assets --jq '.assets[].name'
}

latest=$(gh release view --repo "$REPO" --json tagName --jq '.tagName')
latest_assets=$(assets_of "$latest")
for arch in x64 arm64; do
  if ! grep -Eq -- "-windows-$arch\.msi\$" <<<"$latest_assets"; then
    echo "The latest release, $latest, has no windows-$arch MSI." >&2
    echo "Publish an MSI release first; until then Inno Setup builds still update from setup.exe." >&2
    exit 1
  fi
done
echo "Latest release $latest carries the MSI for x64 and arm64."

found=0
while read -r tag; do
  [[ -n $tag ]] || continue
  while read -r asset; do
    [[ -n $asset ]] || continue
    found=$((found + 1))
    if ((apply)); then
      gh release delete-asset "$tag" "$asset" --repo "$REPO" --yes
      echo "deleted  $tag  $asset"
    else
      echo "would delete  $tag  $asset"
    fi
  done < <(assets_of "$tag" | grep -E -- '-windows-[a-z0-9]+-setup\.exe$' || true)
done < <(gh release list --repo "$REPO" --limit 1000 --json tagName --jq '.[].tagName')

if ((found == 0)); then
  echo "No setup.exe left in any release."
elif ((apply)); then
  echo "Deleted $found setup.exe file(s)."
else
  echo "$found setup.exe file(s) would be deleted. Run again with --apply to delete them."
fi
