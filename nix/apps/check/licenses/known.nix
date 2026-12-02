# Licenses of image components that sbomnix cannot match with nixpkgs by
# name, taken from the metadata of the packages they come from. The SBOM is
# completed with them; check-licenses fails on any other component without a
# license, so a new one is added here on purpose.
{ pkgs, parts }:
let
  inherit (pkgs) lib;
  licenseIds =
    license:
    if builtins.isList license then
      lib.concatMap licenseIds license
    else if (license.licenseType or null) == "compound" then
      lib.concatMap licenseIds license.licenses
    else if (license.licenseType or null) == "exception" then
      licenseIds license.license
    else
      [ (license.spdxId or license.shortName) ];
  ids = package: licenseIds (package.meta.license or (throw "${package.name} has no meta.license"));
  # The Nix package and its libraries, built separately under nixVersions.
  nixLibrary = parts.nix.passthru.libs.nix-util;
  nixComponents = [
    "nix"
    "nix-cmd"
    "nix-expr"
    "nix-fetchers"
    "nix-flake"
    "nix-main"
    "nix-nswrapper"
    "nix-store"
    "nix-util"
  ];
in
lib.genAttrs nixComponents (_: ids nixLibrary)
// {
  # Our own derivations: the entrypoint, devcontainer-setup and the links
  # that keep paths alive.
  entrypoint = [ lib.licenses.mit.spdxId ];
  devcontainer-setup = [ lib.licenses.mit.spdxId ];
  # Built with musl, and named after its platform.
  ${parts.environ.name} = [ lib.licenses.mit.spdxId ];
  image-roots = [ lib.licenses.mit.spdxId ];
  # Links to the client of OpenSSH.
  openssh-client = ids pkgs.openssh;
  # Links to bash and env made by dockerTools, and the link /usr/bin/bash.
  bin-sh = ids pkgs.bashInteractive;
  usr-bin-env = ids pkgs.coreutils;
  usr-bin-bash = ids pkgs.bashInteractive;
  # tini built with musl, whose metadata sbomnix does not match.
  ${parts.tini.pname} = ids parts.tini;
  # Outputs of glibc and gcc under other names.
  getent-glibc = ids pkgs.glibc;
  xgcc = ids pkgs.stdenv.cc.cc;
  # Packages whose nixpkgs attribute name, version or compound/exception
  # meta.license format sbomnix 1.10 does not match automatically.
  boehm-gc = ids pkgs.boehmgc;
  boost = ids pkgs.boost189;
  busybox = ids pkgs.busybox-sandbox-shell;
  gmp-with-cxx = ids pkgs.gmpxx;
  libgit2 = ids pkgs.libgit2;
  systemd-minimal-libs = ids pkgs.systemdMinimal;
  util-linux-minimal = ids pkgs.util-linuxMinimal;
  # icu has no meta.license in nixpkgs; ICU 74 and later use the Unicode
  # License v3 (its LICENSE file).
  icu4c = [ lib.licenses.unicode-30.spdxId ];
}
