# shellcheck shell=bash
# Tests of scripts/check/licenses.sh with stubs of nix and sbomnix.
# shellcheck disable=SC2154 # work comes from setup

a=/nix/store/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa-curl-8.0
b=/nix/store/bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb-nix-cmd-2.35.3
c=/nix/store/cccccccccccccccccccccccccccccccc-zlib-1.3
closure_root=/nix/store/rrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrr-image-closure-root
nixpkgs=/nix/store/nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn-source

# licenses_setup: the closure $a and $b, licenses that forbid redistribution
# and a known license of nix-cmd.
licenses_setup() {
  stubbed_setup
  apply SYSTEM=x86_64-linux SBOM="${work}/sbom.json" SBOM_FLAKE="${work}/flake.nix" CLOSURE="${work}/closure" CLOSURE_ROOT="${closure_root}"
  apply NIXPKGS="${nixpkgs}"
  apply NON_REDISTRIBUTABLE="${work}/deny" KNOWN_LICENSES="${work}/known.json"
  apply LICENSES_JQ="${code_root}/scripts/check/licenses" IMAGE_LIB="${code_root}/scripts/lib/image.sh"
  printf '%s\n%s\n' "${a}" "${b}" >"${work}/closure"
  printf 'BUSL-1.1\nunfree\n' >"${work}/deny"
  echo '{"nix-cmd": ["LGPL-2.1-or-later"]}' >"${work}/known.json"
  : >"${work}/components"
}

# add_component JSON: adds the component JSON to the SBOM of the test.
add_component() { printf '%s\n' "$1" >>"${work}/components"; }

# component NAME PATH LICENSES_JSON: adds a component with one output path.
component() {
  jq -cn --arg n "$1" --arg p "$2" --argjson l "$3" \
    '{name: $n, properties: [{name: "nix:output_path", value: $p}]} + (if $l == null then {} else {licenses: $l} end)' \
    >>"${work}/components"
}

# sbom: writes the SBOM of the components added since the setup.
sbom() { jq -cs '{components: .}' "${work}/components" >"${work}/sbom.json"; }

# check_licenses NAME EXPECTED: test NAME runs the check, with the completed
# SBOM in $work/out.json; EXPECTED is ok or fail.
check_licenses() {
  local name=$1 expected=$2
  run "licenses: ${name}" "${expected}" scripts/check/licenses.sh -- "${work}/out.json"
}

curl='[{"license":{"id":"curl"}}]'

licenses_setup
component curl "${a}" "${curl}"
component nix-cmd "${b}" null
sbom
check_licenses "complete and licensed, with a known license" ok
if [[ -n ${current} ]] && ! jq -e '.components[1].licenses[0].license.id == "LGPL-2.1-or-later"' "${work}/out.json" >/dev/null; then
  report "nix-cmd was not completed: $(<"${work}/out.json")"
fi
expect message "2 components for 2 store paths"
# The path-locked wrapper flake, not the repo flake: sbomnix 1.10 skips
# metadata for a store path and clones all of nixpkgs for a git-locked flake.
expect_calls "--impure path:WORK/flake#packages.x86_64-linux.default --cdx sbom.cdx.json"
if [[ -n ${current} ]] && ! grep -Fq "inputs.nixpkgs.url = \"path:${nixpkgs}\";" "${work}/flake.nix"; then
  report "wrapper flake did not pin nixpkgs by path: $(<"${work}/flake.nix")"
fi
if [[ -n ${current} ]] && ! grep -Fq "builtins.storePath \"${closure_root}\"" "${work}/flake.nix"; then
  report "wrapper flake did not reference closure_root: $(<"${work}/flake.nix")"
fi
finish

licenses_setup
component curl "${a}" "${curl}"
sbom
check_licenses "a store path without a component" fail
expect message "missing ${b}"
finish

licenses_setup
echo '{"components": []}' >"${work}/sbom.json"
check_licenses "an empty SBOM" fail
expect message "missing ${a}"
finish

licenses_setup
component curl "${a}" '[{"expression":"BUSL-1.1"}]'
component nix-cmd "${b}" null
sbom
check_licenses "a license expression" fail
expect message "malformed"
finish

licenses_setup
component curl "${a}" '[{"license":{"url":"u"}}]'
component nix-cmd "${b}" null
sbom
check_licenses "a license without id or name" fail
expect message "malformed"
finish

licenses_setup
component curl "${a}" '[{"license":{"id":"MIT"}},{"license":{"id":"BUSL-1.1"}}]'
component nix-cmd "${b}" null
sbom
check_licenses "one forbidden license among others" fail
expect message "forbidden BUSL-1.1 curl"
finish

licenses_setup
component curl "${a}" '[{"license":{"name":"unfree"}}]'
component nix-cmd "${b}" null
sbom
check_licenses "a forbidden license by name" fail
expect message "forbidden unfree curl"
finish

licenses_setup
component curl "${a}" null
component nix-cmd "${b}" null
sbom
check_licenses "a component without a license" fail
expect message "unlicensed curl"
finish

# Licenses that are not an object with a string id or name.
for license in '"MIT"' 1 '["MIT"]' '{"id":1}' '{"id":""}' '{"name":["MIT"]}'; do
  licenses_setup
  component curl "${a}" "[{\"license\":${license}}]"
  component nix-cmd "${b}" null
  sbom
  check_licenses "a malformed license ${license}" fail
  expect message "malformed"
  finish
done

for licenses in '"MIT"' '["MIT"]' '{"license":{"id":"MIT"}}'; do
  licenses_setup
  component curl "${a}" "${licenses}"
  component nix-cmd "${b}" null
  sbom
  check_licenses "malformed licenses ${licenses}" fail
  expect message "malformed"
  finish
done

licenses_setup
component curl "${a}" "${curl}"
component nix-cmd "${b}" null
component zlib "${c}" '[{"license":{"id":"Zlib"}}]'
sbom
check_licenses "a component output outside the image" fail
expect message "extra ${c}"
finish

licenses_setup
dev=/nix/store/dddddddddddddddddddddddddddddddd-curl-8.0-dev
component curl "${a} ${dev}" "${curl}"
component nix-cmd "${b}" null
sbom
check_licenses "outputs of an image component that the image does not contain" ok
finish

licenses_setup
jq -cn --arg a "${a}" --arg dev "${dev}" --argjson l "${curl}" \
  '{name: "curl", licenses: $l, properties: [{name: "nix:output_path", value: $dev}, {name: "nix:output_path", value: $a}]}' \
  >>"${work}/components"
component nix-cmd "${b}" null
sbom
check_licenses "one output path property per output" ok
finish

licenses_setup
component curl "${a}" "${curl}"
component nix-cmd "${b}" null
component image-closure-root "${closure_root}" "${curl}"
sbom
check_licenses "the closure root is not extra" ok
finish

licenses_setup
component curl "${a}" "${curl}"
component nix-cmd "${b}" null
add_component '{"name":"source","licenses":[{"license":{"id":"MIT"}}]}'
sbom
check_licenses "a component without an output path" ok
finish
