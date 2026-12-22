# Changelog

## [1.16.7](https://github.com/willzhu16/platform/compare/v1.16.6...v1.16.7) (2026-12-22)


### Bug Fixes

* **templates:** pin Actions by full version and move to fast-check 5 ([#146](https://github.com/willzhu16/platform/issues/146)) ([f984433](https://github.com/willzhu16/platform/commit/f9844339fec3d7c1eace417605b7cb2c6f406630))

## [1.16.6](https://github.com/willzhu16/platform/compare/v1.16.5...v1.16.6) (2026-12-11)


### Bug Fixes

* **templates:** override minimatch to 11.0.10 for an advisory ([#140](https://github.com/willzhu16/platform/issues/140)) ([a9ee65c](https://github.com/willzhu16/platform/commit/a9ee65ca9dfd3206c6b96ab02cb2b676b4d6217e))

## [1.16.5](https://github.com/willzhu16/platform/compare/v1.16.4...v1.16.5) (2026-12-02)


### Bug Fixes

* **templates:** let a conflicted template sync open its PR ([#135](https://github.com/willzhu16/platform/issues/135)) ([5e7de66](https://github.com/willzhu16/platform/commit/5e7de6677903e0d15457332cd931348556b08aa5))
* **templates:** override ws to 8.23.1 for GHSA-37g9-w4hg-h9qr ([#136](https://github.com/willzhu16/platform/issues/136)) ([b8b56be](https://github.com/willzhu16/platform/commit/b8b56bed020388894a1da0f543c9f531fd13dd43))

## [1.16.4](https://github.com/willzhu16/platform/compare/v1.16.3...v1.16.4) (2026-12-01)


### Bug Fixes

* **templates:** update dependency @cloudflare/workers-types to v5 ([#131](https://github.com/willzhu16/platform/issues/131)) ([7354604](https://github.com/willzhu16/platform/commit/73546049af4fde40fa5fa692913f3f30a1a80a7b))
* **templates:** update dependency pnpm to v12 ([#133](https://github.com/willzhu16/platform/issues/133)) ([60d44cd](https://github.com/willzhu16/platform/commit/60d44cdecb557a8739b13da3336714b3bd07a660))
* **templates:** update template non-major dependencies ([#130](https://github.com/willzhu16/platform/issues/130)) ([f56cce6](https://github.com/willzhu16/platform/commit/f56cce6fa4f32e20f6d0f1d64325cc9c40a6ee27))
* **templates:** update vitest monorepo to v5 ([#134](https://github.com/willzhu16/platform/issues/134)) ([a1603b8](https://github.com/willzhu16/platform/commit/a1603b85969a523308f0024bb9104d91752433aa))

## [1.16.3](https://github.com/willzhu16/platform/compare/v1.16.2...v1.16.3) (2026-11-30)


### Bug Fixes

* **templates:** let the template sync pass the moving v1 tag ([#128](https://github.com/willzhu16/platform/issues/128)) ([5a40df1](https://github.com/willzhu16/platform/commit/5a40df1e511170a7ddaff3b4ea88a3d90d3641ab))

## [1.16.2](https://github.com/willzhu16/platform/compare/v1.16.1...v1.16.2) (2026-11-30)


### Bug Fixes

* **templates:** start release.yml only by dispatch ([#120](https://github.com/willzhu16/platform/issues/120)) ([e926809](https://github.com/willzhu16/platform/commit/e9268097e38f84e71326218f7417987624a5fb35))

## [1.16.1](https://github.com/willzhu16/platform/compare/v1.16.0...v1.16.1) (2026-11-06)


### Bug Fixes

* **templates:** move the worker template to Sentry 11 ([#118](https://github.com/willzhu16/platform/issues/118)) ([a977700](https://github.com/willzhu16/platform/commit/a977700789a69527c973cde86cecedd90dcb7c70))

## [1.16.0](https://github.com/willzhu16/platform/compare/v1.15.2...v1.16.0) (2026-11-06)


### Features

* **ci:** move every workflow to Node 26 ([#116](https://github.com/willzhu16/platform/issues/116)) ([8165b42](https://github.com/willzhu16/platform/commit/8165b42ebcf391ec0efd40d260695e27aca4facd))

## [1.15.2](https://github.com/willzhu16/platform/compare/v1.15.1...v1.15.2) (2026-11-01)


### Bug Fixes

* **templates:** grant the acceptance gate the reads it needs ([#106](https://github.com/willzhu16/platform/issues/106)) ([51000c7](https://github.com/willzhu16/platform/commit/51000c764441415050a746a085015c66153a064b))
* **templates:** override minimatch so new projects pass osv ([#104](https://github.com/willzhu16/platform/issues/104)) ([bfa74dd](https://github.com/willzhu16/platform/commit/bfa74ddd184e4a062fd66931480c89ed8ea988bd))

## [1.15.1](https://github.com/willzhu16/platform/compare/v1.15.0...v1.15.1) (2026-10-31)


### Bug Fixes

* **release:** wait a day for the canary; new projects follow v1 ([#102](https://github.com/willzhu16/platform/issues/102)) ([52791e7](https://github.com/willzhu16/platform/commit/52791e7aa7ca9dcdcc3b270fddf7e379ea5faaf7))
* **templates:** pass deploy token by name, bump Stryker ([#101](https://github.com/willzhu16/platform/issues/101)) ([8bb92ee](https://github.com/willzhu16/platform/commit/8bb92eef5d915f3bae0c5db5eeeb11d339864148))

## [1.15.0](https://github.com/willzhu16/platform/compare/v1.14.1...v1.15.0) (2026-10-29)


### Features

* **release:** move v1 only after canary-worker has run the release ([#99](https://github.com/willzhu16/platform/issues/99)) ([6401b94](https://github.com/willzhu16/platform/commit/6401b945c2f54d00c9d562496915f782a4fd5331))
* **templates:** sync template files into existing repos weekly ([#98](https://github.com/willzhu16/platform/issues/98)) ([d422bd5](https://github.com/willzhu16/platform/commit/d422bd5531546311951e1d0dab0848121e858310))

## [1.14.1](https://github.com/willzhu16/platform/compare/v1.14.0...v1.14.1) (2026-10-29)


### Bug Fixes

* **security:** run semgrep on Python 3.13 again ([#95](https://github.com/willzhu16/platform/issues/95)) ([ad42740](https://github.com/willzhu16/platform/commit/ad42740e98e43aa60a066ee4c9044eefa5e0061b))

## [1.14.0](https://github.com/willzhu16/platform/compare/v1.13.1...v1.14.0) (2026-10-28)


### Features

* **security:** fail osv when packages go unscanned ([#92](https://github.com/willzhu16/platform/issues/92)) ([7124cd3](https://github.com/willzhu16/platform/commit/7124cd3ae2d72f29e32835218d90636c16b0343c))


### Bug Fixes

* **templates:** hold pytest below 9.2 in py-tool for mutmut ([#93](https://github.com/willzhu16/platform/issues/93)) ([39708e6](https://github.com/willzhu16/platform/commit/39708e60d8c7ee0e7c85e4ee95bb710f4842aaec))

## [1.13.1](https://github.com/willzhu16/platform/compare/v1.13.0...v1.13.1) (2026-10-27)


### Bug Fixes

* **scripts:** stop an early grep exit failing a pipefail check ([#88](https://github.com/willzhu16/platform/issues/88)) ([8b67889](https://github.com/willzhu16/platform/commit/8b67889773add3773265ac266071f4408835acce))
* **templates:** keep Biome 2.6 off YAML and Markdown ([#86](https://github.com/willzhu16/platform/issues/86)) ([7181225](https://github.com/willzhu16/platform/commit/71812250635b73f390f3b60c13a51b0a4c9caa35))

## [1.13.0](https://github.com/willzhu16/platform/compare/v1.12.0...v1.13.0) (2026-10-19)


### Features

* **fleet:** report repos that never opted into the harness ([#56](https://github.com/willzhu16/platform/issues/56)) ([8763622](https://github.com/willzhu16/platform/commit/87636222e3aa78db8f1ffab330a34e0c8386eadd))
* **security:** add Workers and Python semgrep rules with fixtures ([#59](https://github.com/willzhu16/platform/issues/59)) ([c3404ed](https://github.com/willzhu16/platform/commit/c3404edeca5d260168ae5a4d635da13365a65dbc))
* **security:** fail any file under secrets/ that is not encrypted ([#57](https://github.com/willzhu16/platform/issues/57)) ([334853b](https://github.com/willzhu16/platform/commit/334853b97822c9593811a2a873c8e9b037138a63))


### Bug Fixes

* **biome:** point $schema at the installed package, not a pinned URL ([#61](https://github.com/willzhu16/platform/issues/61)) ([7f8600b](https://github.com/willzhu16/platform/commit/7f8600b8da8edd661c950bc105934323bda0600c))
* **fleet:** stop the weekly audit reporting half the fleet ([#67](https://github.com/willzhu16/platform/issues/67)) ([c808d50](https://github.com/willzhu16/platform/commit/c808d508a384e99ae31c9136495f21d244cdce03))

## [1.12.0](https://github.com/willzhu16/platform/compare/v1.11.0...v1.12.0) (2026-09-23)


### Features

* **security:** add a sandbox profile that is checked, not just written ([#54](https://github.com/willzhu16/platform/issues/54)) ([b2b7830](https://github.com/willzhu16/platform/commit/b2b78308a8b59fa80d6bb249450d75a6f7338fb7))

## [1.11.0](https://github.com/willzhu16/platform/compare/v1.10.0...v1.11.0) (2026-09-21)


### Features

* **templates:** filter debug logs at runtime instead of promising it ([#51](https://github.com/willzhu16/platform/issues/51)) ([9bd6bab](https://github.com/willzhu16/platform/commit/9bd6babedaff1aad6183be8ffb6c5775677e93f3))

## [1.10.0](https://github.com/willzhu16/platform/compare/v1.9.0...v1.10.0) (2026-09-19)


### Features

* **handbook:** make the session log countable, and check it ([#49](https://github.com/willzhu16/platform/issues/49)) ([d8dac28](https://github.com/willzhu16/platform/commit/d8dac28e262803ed429776ec05034e1b4b13b100))
* **templates:** enforce the Python conventions ruff can check ([#48](https://github.com/willzhu16/platform/issues/48)) ([c394ddf](https://github.com/willzhu16/platform/commit/c394ddfd725324e9d4eb39d638993d32d5a0673a))
* **templates:** make Workers runtime rules a lint error ([#47](https://github.com/willzhu16/platform/issues/47)) ([e3e87a6](https://github.com/willzhu16/platform/commit/e3e87a64517e563285f5381c2bc16958844d7e3e))

## [1.9.0](https://github.com/willzhu16/platform/compare/v1.8.2...v1.9.0) (2026-09-16)


### Features

* **acceptance:** run the criteria gate on Python repos too ([#45](https://github.com/willzhu16/platform/issues/45)) ([436c528](https://github.com/willzhu16/platform/commit/436c5286dcfc8b8d85665fc9259de471f333dffa))

## [1.8.2](https://github.com/willzhu16/platform/compare/v1.8.1...v1.8.2) (2026-09-14)


### Bug Fixes

* **scripts:** prevent unsafe partial adoption writes ([#42](https://github.com/willzhu16/platform/issues/42)) ([dc70165](https://github.com/willzhu16/platform/commit/dc70165c04bb3bf950a33953fddc415e81b142dd))

## [1.8.1](https://github.com/willzhu16/platform/compare/v1.8.0...v1.8.1) (2026-09-12)


### Bug Fixes

* **security:** harden workflows and patch test dependencies ([#38](https://github.com/willzhu16/platform/issues/38)) ([af9e8d3](https://github.com/willzhu16/platform/commit/af9e8d3bd11d2349b7861afb1e5d83253881206a))

## [1.8.0](https://github.com/willzhu16/platform/compare/v1.7.1...v1.8.0) (2026-09-11)


### Features

* let bot PRs run their own checks via an optional AUTOMATION_TOKEN ([#36](https://github.com/willzhu16/platform/issues/36)) ([0677d7a](https://github.com/willzhu16/platform/commit/0677d7a092ab372715c0f6532fd36a4fba472408))

## [1.7.1](https://github.com/willzhu16/platform/compare/v1.7.0...v1.7.1) (2026-09-11)


### Bug Fixes

* **scripts:** pin a concrete template ref so copier update works ([d612f0f](https://github.com/willzhu16/platform/commit/d612f0f825c9864a77b40a5e44e3d82e7af72b39))
* **scripts:** pin a concrete template ref so copier update works ([b21397e](https://github.com/willzhu16/platform/commit/b21397e8f078832aaaf4d324065672c4f795fe09))

## [1.7.0](https://github.com/willzhu16/platform/compare/v1.6.0...v1.7.0) (2026-09-11)


### Features

* **athena-check:** add an advisory instruction-drift check on PRs ([a38829f](https://github.com/willzhu16/platform/commit/a38829ff776272800dddbb76714b5629b6fcac39))
* **backups:** add nightly D1 backup with service-enforced retention ([abcf89a](https://github.com/willzhu16/platform/commit/abcf89a9ae33cd7e3386d36f59a5600cb2c8fc62))
* **backups:** add nightly D1 backup with service-enforced retention ([6839925](https://github.com/willzhu16/platform/commit/6839925199b1c7e8014fd6852cb775dea3ae6a5c))
* enforce coverage, smoke-check deploys, and add an agent entry point ([c85d4e7](https://github.com/willzhu16/platform/commit/c85d4e7ef889304cef09cfe96f9501a761c87558))
* **release:** smoke-check the deployed version before going green ([7e74915](https://github.com/willzhu16/platform/commit/7e74915f580f7835327aecaa8806fe962885a620))
* **templates:** enforce a coverage floor in both templates ([81a20ac](https://github.com/willzhu16/platform/commit/81a20aca01f61db29e5de3e7b84f31941fedf4a3))
* **templates:** ratchet the coverage floor to the measured numbers ([0a9a0b8](https://github.com/willzhu16/platform/commit/0a9a0b880315406aba76bc071f86e6f5a87d6b73))


### Bug Fixes

* **security:** stop flagging literal shell=True commands ([bc70b92](https://github.com/willzhu16/platform/commit/bc70b92bc2ff1d30e9f66e7d8228ce55ec7d52b7))
* **security:** stop flagging literal shell=True commands ([ef170be](https://github.com/willzhu16/platform/commit/ef170befe3aceeac855422af88fdd6d9aed6aae9))

## [1.6.0](https://github.com/willzhu16/platform/compare/v1.5.1...v1.6.0) (2026-08-18)


### Features

* **observability:** wire Sentry error tracking into cf-worker-app ([1718740](https://github.com/willzhu16/platform/commit/1718740176b2075dccdfa8a1c79ddb87d4b915d7))
* **observability:** wire Sentry error tracking into cf-worker-app (spec 08) ([995c656](https://github.com/willzhu16/platform/commit/995c656575a2a0634c151fea39cb925b32ec6e87))

## [1.5.1](https://github.com/willzhu16/platform/compare/v1.5.0...v1.5.1) (2026-08-17)


### Bug Fixes

* **ci:** declare permissions on the athena-sync workflow ([e2a2f1e](https://github.com/willzhu16/platform/commit/e2a2f1e6538b00a8f3a22e8a5135a3ad14d143f9))
* **preview:** serialize preview deploys per PR ([2489a27](https://github.com/willzhu16/platform/commit/2489a2714eb22bf209a8ee7e4644f7b0ccb07acf))
* **scripts:** emit copier answers through jq ([aed8b66](https://github.com/willzhu16/platform/commit/aed8b66c962e25e9dbb761b525186faf68fb5063))
* **scripts:** stop new-project.ps1 shell-expanding forwarded args ([d952d9e](https://github.com/willzhu16/platform/commit/d952d9e49bc398018f9041ddf12e6d457d97eabb))
* **scripts:** stop the self-check table aborting under set -e ([f6d5929](https://github.com/willzhu16/platform/commit/f6d59290d468489b9a433640f5b2e5b243e8602e))
* **security:** catch node:-prefixed child_process imports ([7ee5853](https://github.com/willzhu16/platform/commit/7ee585352ad4cda77e767351cbfdf3a137b4a0ed))
* tooling bugs from the 2026-07-15 review, with regression tests ([4cb899e](https://github.com/willzhu16/platform/commit/4cb899e7f42af6a0bee5552f9b5e0d8a4f42901f))

## [1.5.0](https://github.com/willzhu16/platform/compare/v1.4.0...v1.5.0) (2026-07-12)


### Features

* **observability:** add health dashboard, alerts, project guide (spec 08) ([bf1018d](https://github.com/willzhu16/platform/commit/bf1018dfe282d0dd62511753d7af510efa6782bd))
* **security:** add perimeter hardening scaffolding (spec 12) ([16a53bb](https://github.com/willzhu16/platform/commit/16a53bba720a52143587832224d37530ef3c1776))

## [1.4.0](https://github.com/willzhu16/platform/compare/v1.3.0...v1.4.0) (2026-07-12)


### Features

* **ci:** shellcheck the bootstrap scripts in selftest ([61e8e27](https://github.com/willzhu16/platform/commit/61e8e27b2a3946ceabbd03f16dc645b6bc077744))


### Bug Fixes

* **scripts:** close the bootstrap gaps found by the canary drill ([42682e7](https://github.com/willzhu16/platform/commit/42682e7a6c0da7dc170e8425632db3a6e833952c))
* **scripts:** close the bootstrap gaps found by the canary drill ([37e02d4](https://github.com/willzhu16/platform/commit/37e02d432e6da7662ab571f13e02eea60bcb8f91))

## [1.3.0](https://github.com/willzhu16/platform/compare/v1.2.0...v1.3.0) (2026-07-11)


### Features

* add the athena-sync reusable workflow (spec 04 §3) ([737e9a8](https://github.com/willzhu16/platform/commit/737e9a80e3c5695cae162beb0f8814da4f5b1f75))
* athena-sync workflow and template-render selftest ([724c08b](https://github.com/willzhu16/platform/commit/724c08bf485bb09cebe242353f00abab272bbd16))
* **ci:** render both templates in selftest and run their gates ([deb49cc](https://github.com/willzhu16/platform/commit/deb49cc94bd07403cf759fd690b49ef4aaf001e2))

## [1.2.0](https://github.com/willzhu16/platform/compare/v1.1.0...v1.2.0) (2026-07-11)


### Features

* add spec 01 CI reusable workflows ([8efaacc](https://github.com/willzhu16/platform/commit/8efaacca907bda04a475858c8edbd6e5e3c9fa5f))
* add spec 02 security pipeline ([9f77a8e](https://github.com/willzhu16/platform/commit/9f77a8e4d8c34f3a6a32e7859a013abb09902e99))
* add spec 03 templates + bootstrap ([704a9dd](https://github.com/willzhu16/platform/commit/704a9dd46e729a380455020dc8b542c973e37a97))
* add spec 05 handbook seeds ([b5f5fb6](https://github.com/willzhu16/platform/commit/b5f5fb6d6a875b8960157fcda6d986f497919e30))
* add spec 07 release and preview reusable workflows ([955de22](https://github.com/willzhu16/platform/commit/955de22db4ef9260b30fcb010b8e070e0607c295))
* add spec 07 release and preview reusable workflows ([8db96ba](https://github.com/willzhu16/platform/commit/8db96bae4ba8d0a8789761945ae7c7961edd0c08))
* add specs 03+05 and the 2026-07-09 fix pass ([4503b88](https://github.com/willzhu16/platform/commit/4503b8811209af3d9c342daea1365e791762e3ad))
* **ci:** lint every workflow with actionlint in selftest ([d39369c](https://github.com/willzhu16/platform/commit/d39369c2ea6a33342ce2a46d6b404889d5c5c4d0))
* land spec 07 release flow and fix v1 tag automation ([ba04e12](https://github.com/willzhu16/platform/commit/ba04e1274e2160766e98a25eb993ab0e28ddd09c))


### Bug Fixes

* **cadence:** sync issue checklists with handbook wording ([4a19b1c](https://github.com/willzhu16/platform/commit/4a19b1c7661dd6c73deb951d88d8dd8c0b97ae5f))
* **ci:** move actionlint suppression into its config file ([7d7dcb2](https://github.com/willzhu16/platform/commit/7d7dcb2ddf6967c2d1feeefc0e3bea47db557d41))
* **ci:** point setup-node cache at lockfile paths, not a directory ([fb18e97](https://github.com/willzhu16/platform/commit/fb18e9710f5bdb8b64596dac058ddefec47f4621))
* **ci:** resolve pnpm version from the working directory's package.json ([fc56d78](https://github.com/willzhu16/platform/commit/fc56d78a497857949bb9273f2dfc00066b597897))
* **release:** dispatch the v1 tag mover explicitly ([ff5dcc7](https://github.com/willzhu16/platform/commit/ff5dcc7e322dfe5b7a25bf620cd695ca60867268))
* **release:** harden tag handling in the reusable release flow ([ac78a41](https://github.com/willzhu16/platform/commit/ac78a418c042e5d6d931903c752d84105a8d87cf))
* **release:** keep plain vX.Y.Z tags via include-component-in-tag false ([6b6c423](https://github.com/willzhu16/platform/commit/6b6c4235a3d3ef21d9326402faa0e628cfbe8af9))
* **scripts:** harden new-project.sh and pin sops download URL ([1ca7865](https://github.com/willzhu16/platform/commit/1ca7865242cb1f6f4cd0a89ee86d2f6f7a42173d))
* **security:** fetch onboarding gitleaks config from platform ([eeff0f1](https://github.com/willzhu16/platform/commit/eeff0f1b0cd6b8043c660eaabbebb11c57e08bea))
* **security:** resolve platform ref from workflow_ref ([a16daf8](https://github.com/willzhu16/platform/commit/a16daf8c43d0062db4f282b01ad286d1c4da5483))
* **security:** resolve platform ref via job.workflow_* context ([f09b1a5](https://github.com/willzhu16/platform/commit/f09b1a561d4bda9479fe9fcbd82a39f04231e653))
* **templates:** drop empty wrangler env blocks ([2cf0905](https://github.com/willzhu16/platform/commit/2cf0905d482090ea8a8a2da5e38c32e8ea0769b4))
* **templates:** fail closed on siteverify outage and fix py-tool stack ([f45f003](https://github.com/willzhu16/platform/commit/f45f0037c4d901ce90e360b3cf4ed42ed561a197))
* **templates:** gate cron question and cancel superseded runs ([75a0add](https://github.com/willzhu16/platform/commit/75a0adda3745b1e9fc3146d5730bc8a5d3dc897e))
* **templates:** hand release tags over to release.yml explicitly ([4fbbd5b](https://github.com/willzhu16/platform/commit/4fbbd5b9858a80cfd08cc5062426f5ea68b02071))
* **templates:** log schema keys win over caller fields ([dfbf03f](https://github.com/willzhu16/platform/commit/dfbf03f4cdd41269a57b798e2d551e0f6881481c))
* **templates:** skip draft previews and cancel superseded runs ([01d3132](https://github.com/willzhu16/platform/commit/01d31325d3223147df6b4a65f9f4f26197ddb693))

## [1.1.0](https://github.com/willzhu16/platform/compare/platform-v1.0.0...platform-v1.1.0) (2026-07-06)


### Features

* add spec 01 CI reusable workflows ([8efaacc](https://github.com/willzhu16/platform/commit/8efaacca907bda04a475858c8edbd6e5e3c9fa5f))
* add spec 02 security pipeline ([9f77a8e](https://github.com/willzhu16/platform/commit/9f77a8e4d8c34f3a6a32e7859a013abb09902e99))
