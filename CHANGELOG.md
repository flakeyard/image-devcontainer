# Changelog

## [0.3.1](https://github.com/flakeyard/image-devcontainer/compare/v0.3.0...v0.3.1) (2026-12-03)


### Bug Fixes

* **deps:** update flake input git-hooks to 26f3f17 ([#196](https://github.com/flakeyard/image-devcontainer/issues/196)) ([e27931d](https://github.com/flakeyard/image-devcontainer/commit/e27931dde5cedbbe352f92edb4b32e30cbafc2df))
* **deps:** update flake input nixpkgs to 9aa1957 ([#197](https://github.com/flakeyard/image-devcontainer/issues/197)) ([91dc8d0](https://github.com/flakeyard/image-devcontainer/commit/91dc8d06282b1254f6b01bed653444a2e55b5a07))
* **deps:** update flake input treefmt-nix to 36bb248 ([#198](https://github.com/flakeyard/image-devcontainer/issues/198)) ([1921db9](https://github.com/flakeyard/image-devcontainer/commit/1921db9f4776d9076680bf2d0e7ceaa69573c0de))
* switch nixpkgs to nixos-26.11 and adapt check-licenses for sbomnix 1.10 ([#201](https://github.com/flakeyard/image-devcontainer/issues/201)) ([f3ac11a](https://github.com/flakeyard/image-devcontainer/commit/f3ac11aa071842b944235c754cb32982955682bf))

## [0.3.0](https://github.com/flakeyard/image-devcontainer/compare/v0.2.2...v0.3.0) (2026-11-23)


### Features

* add devcontainer-setup, the setup command of the workspace ([#189](https://github.com/flakeyard/image-devcontainer/issues/189)) ([fd01dca](https://github.com/flakeyard/image-devcontainer/commit/fd01dcadcc7234c197b3131a215067dfed7cdaef))


### Bug Fixes

* **deps:** update flake input nixpkgs to 0dc498b ([#186](https://github.com/flakeyard/image-devcontainer/issues/186)) ([bfad774](https://github.com/flakeyard/image-devcontainer/commit/bfad7740983a27a61e0ae94676b91594b0391814))
* **deps:** update flake input treefmt-nix to a0a97e3 ([#187](https://github.com/flakeyard/image-devcontainer/issues/187)) ([7452a53](https://github.com/flakeyard/image-devcontainer/commit/7452a53efd903fc554126a4b35fde9a4c0c91ffc))

## [0.2.2](https://github.com/flakeyard/image-devcontainer/compare/v0.2.1...v0.2.2) (2026-11-17)


### Bug Fixes

* **deps:** update flake input nixpkgs to f1e5c35 ([#152](https://github.com/flakeyard/image-devcontainer/issues/152)) ([ea6ab60](https://github.com/flakeyard/image-devcontainer/commit/ea6ab60a0784a78d7550e95de4b850f89f755b3a))

## [0.2.1](https://github.com/flakeyard/image-devcontainer/compare/v0.2.0...v0.2.1) (2026-11-15)


### Bug Fixes

* keep the exit codes of command substitutions and of functions under set -e ([#144](https://github.com/flakeyard/image-devcontainer/issues/144)) ([979d69a](https://github.com/flakeyard/image-devcontainer/commit/979d69a34593b8256cf51e6ea630d31faad50c22))

## [0.2.0](https://github.com/flakeyard/image-devcontainer/compare/v0.1.10...v0.2.0) (2026-11-13)


### Features

* provide bash at /usr/bin/bash, as GitHub-hosted runners do ([#129](https://github.com/flakeyard/image-devcontainer/issues/129)) ([f5d1a27](https://github.com/flakeyard/image-devcontainer/commit/f5d1a270be1b169da6e3cec9769f714c3e83f36f))

## [0.1.10](https://github.com/flakeyard/image-devcontainer/compare/v0.1.9...v0.1.10) (2026-11-12)


### Bug Fixes

* pass the environment above the standard streams ([#121](https://github.com/flakeyard/image-devcontainer/issues/121)) ([24a7424](https://github.com/flakeyard/image-devcontainer/commit/24a7424ad7918deddb2ff369512946b7a1a57419))

## [0.1.9](https://github.com/flakeyard/image-devcontainer/compare/v0.1.8...v0.1.9) (2026-11-12)


### Bug Fixes

* keep the variables of the container from the programs of root ([#113](https://github.com/flakeyard/image-devcontainer/issues/113)) ([f68120b](https://github.com/flakeyard/image-devcontainer/commit/f68120b98beaf08644de557cfdc05b6674fc5a40))
* start tini first so that no SIGTERM is lost at start-up ([#112](https://github.com/flakeyard/image-devcontainer/issues/112)) ([a87411f](https://github.com/flakeyard/image-devcontainer/commit/a87411fd1186141ab2c5345726aceaff00c0f703))

## [0.1.8](https://github.com/flakeyard/image-devcontainer/compare/v0.1.7...v0.1.8) (2026-11-11)


### Bug Fixes

* **deps:** update flakeyard/action-shell-lib action to v0.1.4 ([#99](https://github.com/flakeyard/image-devcontainer/issues/99)) ([a3fb570](https://github.com/flakeyard/image-devcontainer/commit/a3fb57087d3b68b62fc9c1eb5ec20285babc5b12))
* give dev the targets of named volumes under its home ([#101](https://github.com/flakeyard/image-devcontainer/issues/101)) ([ad3e58f](https://github.com/flakeyard/image-devcontainer/commit/ad3e58f8911d354b94f963319fe55ee2ab820913))
* rebuild what cache.nixos.org lacks, not what the local store lacks ([#102](https://github.com/flakeyard/image-devcontainer/issues/102)) ([b04eee3](https://github.com/flakeyard/image-devcontainer/commit/b04eee3859130c18f840efdc2cefa6fc5b133e72))

## [0.1.7](https://github.com/flakeyard/image-devcontainer/compare/v0.1.6...v0.1.7) (2026-11-11)


### Bug Fixes

* run the entrypoint in bash's privileged mode ([#97](https://github.com/flakeyard/image-devcontainer/issues/97)) ([762c34e](https://github.com/flakeyard/image-devcontainer/commit/762c34e6dde0a84a7ade06f2103801331f2f9692))

## [0.1.6](https://github.com/flakeyard/image-devcontainer/compare/v0.1.5...v0.1.6) (2026-11-11)


### Bug Fixes

* generate the SBOM from the store path, not the flake ([#95](https://github.com/flakeyard/image-devcontainer/issues/95)) ([c672e10](https://github.com/flakeyard/image-devcontainer/commit/c672e10b66007659e85788487867fa3c9f17289b))

## [0.1.5](https://github.com/flakeyard/image-devcontainer/compare/v0.1.4...v0.1.5) (2026-11-11)


### Bug Fixes

* **deps:** update flakeyard/action-shell-lib action to v0.1.3 ([#83](https://github.com/flakeyard/image-devcontainer/issues/83)) ([9ae8c0f](https://github.com/flakeyard/image-devcontainer/commit/9ae8c0f92918b33d51c4c397cbfc17229552f3c0))

## [0.1.4](https://github.com/flakeyard/image-devcontainer/compare/v0.1.3...v0.1.4) (2026-11-10)


### Bug Fixes

* list attestations and read the git tag through the shell library ([#81](https://github.com/flakeyard/image-devcontainer/issues/81)) ([2cf75de](https://github.com/flakeyard/image-devcontainer/commit/2cf75deea88bb050a1bd8a67a503918cb6cede0c))

## [0.1.3](https://github.com/flakeyard/image-devcontainer/compare/v0.1.2...v0.1.3) (2026-11-10)


### Bug Fixes

* **deps:** update flake input nixpkgs to c56a87d ([#66](https://github.com/flakeyard/image-devcontainer/issues/66)) ([21d1de1](https://github.com/flakeyard/image-devcontainer/commit/21d1de1cd34b691e1bf19ac9cd9f22fa9026ac46))

## [0.1.2](https://github.com/flakeyard/image-devcontainer/compare/v0.1.1...v0.1.2) (2026-11-10)


### Bug Fixes

* **deps:** update flake input flake-parts to ea2630b ([#65](https://github.com/flakeyard/image-devcontainer/issues/65)) ([f40a162](https://github.com/flakeyard/image-devcontainer/commit/f40a1621bd19109da5b3851c783c1bd231f7d389))

## [0.1.1](https://github.com/flakeyard/image-devcontainer/compare/v0.1.0...v0.1.1) (2026-11-05)


### Bug Fixes

* entrypoint mount detection and a bounded daemon log ([#44](https://github.com/flakeyard/image-devcontainer/issues/44)) ([81fa352](https://github.com/flakeyard/image-devcontainer/commit/81fa352d614a5e95ecffb5acf0d095e45372cd29))
* idempotent release notes and a clean rebuild check ([#43](https://github.com/flakeyard/image-devcontainer/issues/43)) ([8d7f0fe](https://github.com/flakeyard/image-devcontainer/commit/8d7f0fe4e1e60168742e6b8f6e751576195a376b))
* tag the manifest list only after its attestation ([#41](https://github.com/flakeyard/image-devcontainer/issues/41)) ([2a31537](https://github.com/flakeyard/image-devcontainer/commit/2a315374654554dddb9c4bc89b96c99f1924452b))
* the image root and the OpenSSH client without stray entries ([#42](https://github.com/flakeyard/image-devcontainer/issues/42)) ([473fd89](https://github.com/flakeyard/image-devcontainer/commit/473fd89b4529ee93831dacd5d932e4872fc1bfa0))
* verify the manifest list against the commit of its git tag ([#47](https://github.com/flakeyard/image-devcontainer/issues/47)) ([33eed76](https://github.com/flakeyard/image-devcontainer/commit/33eed764e95df3bfdf3ba694011497fb3a295fa1))

## 0.1.0 (2026-10-31)


### Features

* assemble the image with nix-ld, GC roots and labels ([#4](https://github.com/flakeyard/image-devcontainer/issues/4)) ([16f74f3](https://github.com/flakeyard/image-devcontainer/commit/16f74f35aaf6e8d5e1fc49694c53da59accc1a8b))
* check reproducibility and size of the image ([#5](https://github.com/flakeyard/image-devcontainer/issues/5)) ([2d36dc2](https://github.com/flakeyard/image-devcontainer/commit/2d36dc2c2d22b0cc457db92ec9de3893857d10ab))
* entrypoint that adapts dev, runs the Nix daemon and drops to dev ([#2](https://github.com/flakeyard/image-devcontainer/issues/2)) ([119291a](https://github.com/flakeyard/image-devcontainer/commit/119291ae475a59688904b3913468b59c6e0b4e7d))
* flake with the tools, users and Nix settings of the image ([#1](https://github.com/flakeyard/image-devcontainer/issues/1)) ([71c9580](https://github.com/flakeyard/image-devcontainer/commit/71c958060cb4f35ab487592709b92ab6b1f9087d))
* publication scripts with registry stubs ([#10](https://github.com/flakeyard/image-devcontainer/issues/10)) ([4f3f16a](https://github.com/flakeyard/image-devcontainer/commit/4f3f16a1a4be06c1c637d67138f1634a7c76da59))
* release and publish the image ([#11](https://github.com/flakeyard/image-devcontainer/issues/11)) ([d63742b](https://github.com/flakeyard/image-devcontainer/commit/d63742b6e6af139cc1348b31518a8197035d9f37))
* SBOM and license checks of the image ([#9](https://github.com/flakeyard/image-devcontainer/issues/9)) ([7a526e8](https://github.com/flakeyard/image-devcontainer/commit/7a526e85db247aa2d02f887c83c16ca12cb212c5))
* weekly checks of the nixpkgs end of life and of release rebuilds ([#12](https://github.com/flakeyard/image-devcontainer/issues/12)) ([be8b775](https://github.com/flakeyard/image-devcontainer/commit/be8b7753496bd2ac0fb64459dfbaf405b747e5a2))


### Bug Fixes

* a failing command fails its smoke test, not the whole suite ([#26](https://github.com/flakeyard/image-devcontainer/issues/26)) ([640d12e](https://github.com/flakeyard/image-devcontainer/commit/640d12ef48ca7332e67b2e3a2db9cf1ff3619137))
* attestations are not bound to the release commit ([#18](https://github.com/flakeyard/image-devcontainer/issues/18)) ([6e5f3b8](https://github.com/flakeyard/image-devcontainer/commit/6e5f3b8b5fd7bf096e6a71afefbd2975e29786ff))
* close the paths from dev to root found by the audit ([#14](https://github.com/flakeyard/image-devcontainer/issues/14)) ([9fa7296](https://github.com/flakeyard/image-devcontainer/commit/9fa7296ce6ec77168a5c701ac0c7cbafe55bf9f2))
* entrypoint leaves a mounted home alone and isolates root's Nix ([#20](https://github.com/flakeyard/image-devcontainer/issues/20)) ([73a4455](https://github.com/flakeyard/image-devcontainer/commit/73a4455ced9bd1fc7cdffa1ccfd2a0e400df20bc))
* gates fail closed ([#22](https://github.com/flakeyard/image-devcontainer/issues/22)) ([e0dc9c5](https://github.com/flakeyard/image-devcontainer/commit/e0dc9c58a07737fa141fa6192ea5eec078f2dca0))
* stricter and idempotent publication ([#16](https://github.com/flakeyard/image-devcontainer/issues/16)) ([42f4a66](https://github.com/flakeyard/image-devcontainer/commit/42f4a66cd5f108c0fc83737029428113e0cff332))
* the license check cannot be passed by an incomplete SBOM ([#15](https://github.com/flakeyard/image-devcontainer/issues/15)) ([645eaba](https://github.com/flakeyard/image-devcontainer/commit/645eaba5cd0621be6b4be30e6e465cbb6983f292))
