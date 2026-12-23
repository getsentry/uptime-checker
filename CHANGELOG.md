## 26.12.2

- No documented changes.

## 26.12.1

- No documented changes.

## 26.12.0

### New Features ✨

- (gocd) Deploy through Argo CD with ARGOCD_ONLY by @tnt-sentry with @sentry-junior in [#560](https://github.com/getsentry/uptime-checker/pull/560)

### Bug Fixes 🐛

- (checker) Block additional reserved IP ranges by @oioki with @claude in [#558](https://github.com/getsentry/uptime-checker/pull/558)

### Internal Changes 🔧

- (dev) Replace pre-commit with prek by @joshuarli in [#556](https://github.com/getsentry/uptime-checker/pull/556)

## 26.11.0

### Bug Fixes 🐛

- (app) Shut down gracefully on SIGTERM by @oioki and @claude with @getsantry in [#546](https://github.com/getsentry/uptime-checker/pull/546)
- (uptime) Add boolean comparisons to asserts. by @klochek in [#555](https://github.com/getsentry/uptime-checker/pull/555)

### Internal Changes 🔧

#### Docker

- Add distroless image variant by @oioki and @claude in [#547](https://github.com/getsentry/uptime-checker/pull/547)
- Commit the SSL.com intermediate instead of downloading it by @oioki and @claude in [#548](https://github.com/getsentry/uptime-checker/pull/548)

#### Other

- (devservices) Use the distroless uptime-checker image by @oioki and @claude in [#550](https://github.com/getsentry/uptime-checker/pull/550)
- (image) Push the distroless image to GAR by @oioki and @claude in [#549](https://github.com/getsentry/uptime-checker/pull/549)
- (uptime) Log tick_scheduled at debug by @wedamija with @getsantry in [#545](https://github.com/getsentry/uptime-checker/pull/545)
- Bump uv to 0.13.7 by @oioki in [#553](https://github.com/getsentry/uptime-checker/pull/553)
- Bump Python to 3.13.18 by @oioki in [#551](https://github.com/getsentry/uptime-checker/pull/551)

## 26.10.1

### Bug Fixes 🐛

- (gocd) Use checkruns2 for GitHub App credentials by @joshuarli with @sentry-junior in [#544](https://github.com/getsentry/uptime-checker/pull/544)

### Internal Changes 🔧

#### Deps

- Bump supervisor from 4.2.5 to 4.3.0 by @elramen in [#542](https://github.com/getsentry/uptime-checker/pull/542)
- Bump virtualenv from 21.14.9 to 21.14.13 by @dependabot in [#540](https://github.com/getsentry/uptime-checker/pull/540)
- Bump uv to 0.13.5 by @sentry-junior in [#539](https://github.com/getsentry/uptime-checker/pull/539)
- Bump uv to 0.13.4 by @geoffg-sentry and @tobias-wilfert with @sentry-junior in [#532](https://github.com/getsentry/uptime-checker/pull/532)
- Bump virtualenv from 21.7.12 to 21.14.9 by @dependabot in [#537](https://github.com/getsentry/uptime-checker/pull/537)
- Bump certifi from 2025.7.14 to 2026.10.19 by @dependabot in [#531](https://github.com/getsentry/uptime-checker/pull/531)
- Bump rdkafka to 0.38.0 by @geoffg-sentry with @sentry-junior in [#535](https://github.com/getsentry/uptime-checker/pull/535)
- Bump rustls to 0.23.46 for rustls-webpki 0.103.16 by @geoffg-sentry with @sentry-junior in [#533](https://github.com/getsentry/uptime-checker/pull/533)
- Switch PyPI index to Socket Firewall by @oioki and @claude in [#525](https://github.com/getsentry/uptime-checker/pull/525)
- Bump webpki-roots from 1.0.7 to 1.0.10 by @geoffg-sentry with @sentry-junior in [#530](https://github.com/getsentry/uptime-checker/pull/530)
- Bump sentry_arroyo to 2.47.0 by @untitaker with @sentry-junior in [#529](https://github.com/getsentry/uptime-checker/pull/529)
- Bump rand from 0.8.5 to 0.8.8 by @dependabot in [#523](https://github.com/getsentry/uptime-checker/pull/523)

#### Other

- (docker) Bump runtime base to alpine 3.22.7 mirror by @geoffg-sentry with @sentry-junior in [#543](https://github.com/getsentry/uptime-checker/pull/543)
- Pin ubuntu runners by @tobias-wilfert in [#536](https://github.com/getsentry/uptime-checker/pull/536)

## 26.10.0

### Internal Changes 🔧

#### Deps

- Bump serde_with from 3.9.0 to 3.21.0 by @dependabot in [#519](https://github.com/getsentry/uptime-checker/pull/519)
- Bump virtualenv from 20.29.3 to 21.7.12 by @dependabot in [#522](https://github.com/getsentry/uptime-checker/pull/522)
- Bump openssl from 0.10.72 to 0.10.80 by @dependabot in [#518](https://github.com/getsentry/uptime-checker/pull/518)
- Bump urllib3 from 2.5.0 to 2.8.0 by @dependabot in [#521](https://github.com/getsentry/uptime-checker/pull/521)
- Bump tracing-subscriber from 0.3.18 to 0.3.20 by @dependabot in [#460](https://github.com/getsentry/uptime-checker/pull/460)

#### Gocd

- Make App credentials available to image deploy jobs by @joshuarli in [#526](https://github.com/getsentry/uptime-checker/pull/526)
- Bump gocd-jsonnet to v3.0.10, dropping the us2 pipeline by @chazdnato in [#524](https://github.com/getsentry/uptime-checker/pull/524)

#### Other

- (image) Reuse the warm builder for debug symbols by @sentry-junior in [#528](https://github.com/getsentry/uptime-checker/pull/528)
- Pull alpine runtime image from getsentry/image-mirror by @sentry-junior in [#527](https://github.com/getsentry/uptime-checker/pull/527)
- Migrate to actions/create-github-app-token by @joshuarli in [#517](https://github.com/getsentry/uptime-checker/pull/517)

## 26.9.0

### New Features ✨

- (redis) Expire the scheduler watermark after a day by @ldelvoye in [#511](https://github.com/getsentry/uptime-checker/pull/511)

### Documentation 📚

- (redis) Correct the update key's structure and commands by @ldelvoye in [#512](https://github.com/getsentry/uptime-checker/pull/512)

### Internal Changes 🔧

- (ci) Use scoped image-push service account by @oioki in [#516](https://github.com/getsentry/uptime-checker/pull/516)
- (gocd) Use GitHub App credentials by @joshuarli in [#510](https://github.com/getsentry/uptime-checker/pull/510)
- Migrate fast revert to GitHub app token action by @joshuarli in [#513](https://github.com/getsentry/uptime-checker/pull/513)

## 26.8.0

### New Features ✨

- TLS capability for Redis by @aldy505 in [#506](https://github.com/getsentry/uptime-checker/pull/506)

### Internal Changes 🔧

- Replace curl-pipe-bash with action-setup-cli for Sentry CLI setup by @oioki in [#508](https://github.com/getsentry/uptime-checker/pull/508)

## 26.7.2

### Internal Changes 🔧

- Bump gocd-jsonnet to v3.0.7 by @dmajere in [#507](https://github.com/getsentry/uptime-checker/pull/507)

## 26.7.1

- No documented changes.

## 26.7.0

### New Features ✨

- (deps) Missing sasl and ssl features for rdkafka crate by @aldy505 in [#504](https://github.com/getsentry/uptime-checker/pull/504)
- Add ssl feature on arroyo by @aldy505 in [#505](https://github.com/getsentry/uptime-checker/pull/505)

### Bug Fixes 🐛

#### Gocd

- Re-enable us2 uptime-checker deploys by @mchen-sentry in [#503](https://github.com/getsentry/uptime-checker/pull/503)
- Exclude s4s2 from uptime-checker pipedream by @mchen-sentry in [#498](https://github.com/getsentry/uptime-checker/pull/498)

#### Uptime

- Handle redis broken pipes better by @klochek in [#499](https://github.com/getsentry/uptime-checker/pull/499)
- Clean up some recv() usage and vec allocs by @klochek in [#411](https://github.com/getsentry/uptime-checker/pull/411)

#### Other

- Use correct uptime clusters for US2 by @BojanOro in [#501](https://github.com/getsentry/uptime-checker/pull/501)

### Internal Changes 🔧

- (codeowners) Add ingest to list of code-owners by @Dav1dde in [#500](https://github.com/getsentry/uptime-checker/pull/500)
- (gocd) Bump gocd-jsonnet to v3.0.6 by @mchen-sentry in [#502](https://github.com/getsentry/uptime-checker/pull/502)

## 26.6.0

### New Features ✨

- Kafka extended configuration for SASL auth & TLS by @aldy505 in [#355](https://github.com/getsentry/uptime-checker/pull/355)

## 26.5.2

### Internal Changes 🔧

#### Gocd

- Fix region map by @dmajere in [#497](https://github.com/getsentry/uptime-checker/pull/497)
- Gocd-jsonnet 3.0.4 by @dmajere in [#496](https://github.com/getsentry/uptime-checker/pull/496)

## 26.5.1

- No documented changes.

## 26.5.0

- No documented changes.

## 26.4.2

- No documented changes.

## 26.4.1

- No documented changes.

## 26.4.0

### Bug Fixes 🐛

- (linting) Changelog pre-commit fix by @hubertdeng123 in [#494](https://github.com/getsentry/uptime-checker/pull/494)

### Internal Changes 🔧

- Pin GitHub Actions to full-length commit SHAs by @joshuarli in [#493](https://github.com/getsentry/uptime-checker/pull/493)

## 26.3.1

- No documented changes.

## 26.3.0

### New Features ✨

- (uptime) Attach stacktraces for sentry errors by @klochek in [#491](https://github.com/getsentry/uptime-checker/pull/491)

### Bug Fixes 🐛

#### Uptime

- Don't report monitor_task_ended as an error by @klochek in [#492](https://github.com/getsentry/uptime-checker/pull/492)
- Rust 1.94 breaks bad borrowing behavior; update deps to fix by @klochek in [#490](https://github.com/getsentry/uptime-checker/pull/490)
- In ci, generate and upload debug symbols to sentry, per project/org by @klochek in [#488](https://github.com/getsentry/uptime-checker/pull/488)
- Only download body if necessary by @klochek in [#487](https://github.com/getsentry/uptime-checker/pull/487)
- Better vector error messages by @klochek in [#486](https://github.com/getsentry/uptime-checker/pull/486)
- Add better logging for check config failures by @klochek in [#485](https://github.com/getsentry/uptime-checker/pull/485)
- Remove and prevent unwrap/panic by @klochek in [#462](https://github.com/getsentry/uptime-checker/pull/462)

## 26.2.1

- No documented changes.

## 26.2.0

### New Features ✨

#### Uptime

- Provide detail and paths for comp/runtime assertion errors by @klochek in [#482](https://github.com/getsentry/uptime-checker/pull/482)
- Allow preview checks to capture response body bytes by @klochek in [#472](https://github.com/getsentry/uptime-checker/pull/472)
- Metrics for asserts by @klochek in [#477](https://github.com/getsentry/uptime-checker/pull/477)
- Set assertion limits using config/env vars by @klochek in [#476](https://github.com/getsentry/uptime-checker/pull/476)
- Add response capture support for failure debugging by @wedamija in [#464](https://github.com/getsentry/uptime-checker/pull/464)

### Bug Fixes 🐛

#### Uptime

- Only download body bytes if the assertion needs them by @klochek in [#483](https://github.com/getsentry/uptime-checker/pull/483)
- Devservices fixes (port, repo) by @klochek in [#479](https://github.com/getsentry/uptime-checker/pull/479)
- Add bounds to number of operations allowed in an assertion by @klochek in [#474](https://github.com/getsentry/uptime-checker/pull/474)
- Have jsonpath asserts compare against values by @klochek in [#471](https://github.com/getsentry/uptime-checker/pull/471)
- For asserts, wrap json objects in arrays by @klochek in [#470](https://github.com/getsentry/uptime-checker/pull/470)
- Open the endpoint on the adapter, not localhost by @klochek in [#466](https://github.com/getsentry/uptime-checker/pull/466)

### Internal Changes 🔧

- (uptime) Add comparison tests for uptime asserts by @klochek in [#473](https://github.com/getsentry/uptime-checker/pull/473)

## 26.1.0

### New Features ✨

#### Uptime

- Assertion failure data now contains the assertion by @klochek in [#459](https://github.com/getsentry/uptime-checker/pull/459)
- Add a config to disable assert evaluation by @klochek in [#457](https://github.com/getsentry/uptime-checker/pull/457)

## 25.12.1

### New Features ✨

#### Uptime

- feat(uptime): Add a validate_check endpoint. by @klochek in [#455](https://github.com/getsentry/uptime-checker/pull/455)
- feat(uptime): expose assertion failure details on CheckResult by @klochek in [#440](https://github.com/getsentry/uptime-checker/pull/440)
- feat(uptime): Add miss_produced and miss_backfill status reason types by @evanpurkhiser in [#454](https://github.com/getsentry/uptime-checker/pull/454)

### Bug Fixes 🐛

- fix(uptime): rework assertion comparison a bit, for consistency by @klochek in [#456](https://github.com/getsentry/uptime-checker/pull/456)

## 25.12.0

### New Features ✨

#### Uptime

- feat(uptime): use hashmap-based stats by @klochek in [#449](https://github.com/getsentry/uptime-checker/pull/449)
- feat(uptime): enable checks execution from the endpoint by @klochek in [#439](https://github.com/getsentry/uptime-checker/pull/439)

### Bug Fixes 🐛

#### Uptime

- fix(uptime): Fix bug where we deploy to canary again during the primary deploy by @wedamija in [#451](https://github.com/getsentry/uptime-checker/pull/451)
- fix(uptime): add some logging to diagnose a connection-related error by @klochek in [#436](https://github.com/getsentry/uptime-checker/pull/436)

### Build / dependencies / internal 🔧

#### Uptime

- chore(uptime): Clean up deploy code to remove old paths by @wedamija in [#453](https://github.com/getsentry/uptime-checker/pull/453)
- chore(uptime): Run jsonnet formatting command by @wedamija in [#452](https://github.com/getsentry/uptime-checker/pull/452)
- chore(uptime): Enable `us-east-va` and disable `us-east-pop-va` by @wedamija in [#450](https://github.com/getsentry/uptime-checker/pull/450)
- chore(uptime): Fix `us-east-sc` name so that canary works with it. by @wedamija in [#448](https://github.com/getsentry/uptime-checker/pull/448)
- chore(uptime): Disable `us-east-pop-sc` and enable `us-east-sc` by @wedamija in [#447](https://github.com/getsentry/uptime-checker/pull/447)
- chore(uptime): Add temporary `cleanup_decommissioned_stage` step to deploy by @wedamija in [#445](https://github.com/getsentry/uptime-checker/pull/445)
- chore(uptime): Make sure canaries are properly scaled down when using old deploy path by @wedamija in [#444](https://github.com/getsentry/uptime-checker/pull/444)
- chore(uptime): Disable canaries on old regions by @wedamija in [#443](https://github.com/getsentry/uptime-checker/pull/443)
- chore(uptime): Enable uptime-de and uptime-or regions by @wedamija in [#442](https://github.com/getsentry/uptime-checker/pull/442)
- chore(uptime): Make sure we're deploying to new regions by @wedamija in [#441](https://github.com/getsentry/uptime-checker/pull/441)

## 25.11.1

### New Features ✨

- feat(uptime): add assertion checks to check_executor by @klochek in [#437](https://github.com/getsentry/uptime-checker/pull/437)
- feat(uptime): basic http endpoint by @klochek in [#435](https://github.com/getsentry/uptime-checker/pull/435)
- feat(uptime): add jsonpath to assertion; add "gas" concept to assertion by @klochek in [#434](https://github.com/getsentry/uptime-checker/pull/434)

## 25.11.0

### Various fixes & improvements

- fix(release): Add name to assemble step (#433) by @hubertdeng123
- fix(self-hosted): Release Fix (#432) by @hubertdeng123
- feat(uptime): add uptime assertions data model + basic compiler (#416) by @klochek
- Revert "chore(uptime): Add in better logging around vector (#431)" (77a626b3)
- chore(uptime): Add in better logging around vector (#431) by @wedamija
- chore(uptime): Enable canary for all us uptime_regions (#430) by @wedamija
- chore(uptime): Enable canary for all DE regions, and test in one US region (#429) by @wedamija
- chore(uptime): Remove canary pre-cleanup step (#428) by @wedamija
- feat: devservices (#415) by @joshuarli
- fix(uptime): Properly wait for all canary pods to deploy (#427) by @wedamija
- chore(uptime): Try canary deploy in one DE pop (#426) by @wedamija
- feat(uptime): add config and read-only mode for redis client (#413) by @klochek
- chore(uptime): Consolidate the canary cleanup and deploy stages (#424) by @wedamija
- chore(uptime): Properly enable all s4s uptime-regions to use the new canary deploy system (#423) by @wedamija
- feat(uptime): Remove duplicate wait stage (#422) by @wedamija
- chore(uptime): Tidy up deploy stages. Make sure we deploy to both s4s regions (#421) by @wedamija
- chore(uptime): Consolidate the deploy/scale canary steps (#420) by @wedamija
- fix(uptime): Add kubectl authentication to canary stages (#419) by @wedamija
- fix(uptime): Fix the canary deploy (#418) by @wedamija
- chore(uptime): Try new deploy pipeline in s4s (#417) by @wedamija
- feat(uptime): Implement new uptime-checker deploy pipeline (#414) by @wedamija
- fix(uptime): add better connection-related error stats (#412) by @klochek
- fix(uptime): disable connection pools to vector (#410) by @klochek
- feat(uptime): add connection-related vector stats (#409) by @klochek

_Plus 6 more_

## 25.10.0

### Various fixes & improvements

- fix(uptime) linter fixes (#399) by @klochek
- Revert "feat(uptime): check robots.txt once per day, per subscription (#395)" (c10af1b5)
- feat(uptime): check robots.txt once per day, per subscription (#395) by @klochek
- feat(vector): implement spooling logic (#229) by @JoshFerge

## 25.9.0

### Various fixes & improvements

- feat: devenv + uv + pre-commit (#394) by @joshuarli

## 25.8.0

### Various fixes & improvements

- fix(uptime): use the new req and resp timings for better stats (#393) by @klochek
- feat(uptime): add us timings to CheckResult fields (#392) by @klochek
- feat(uptime): add CertificateInfo to CheckResult (#391) by @klochek
- fix(ssl): Install missing intermediary cert (#390) by @evanpurkhiser
- Optimize ca-certificates layer for better updates (#389) by @gaprl
- fix(docker): Add ca-certificates to production image (#388) by @gaprl
- feat(uptime): add durations to request info object (#387) by @klochek
- Reapply "chore(uptime): Add .envrc (#364)" (#369) (#386) by @evanpurkhiser
- Bump alpine on Dockerfile.localdev (#385) by @evanpurkhiser
- Reapply "feat(uptime): add redirect uris and connection start timestamps to stats (#376)" (#381) by @evanpurkhiser
- Bump to latest alpine + rust 1.88 (#383) by @evanpurkhiser
- Bump to alpine 3.21.4 (#380) by @evanpurkhiser
- feat: Make sure 3.20.7 actually breaks things (#379) by @evanpurkhiser
- Add RUST_BACKTRACE to hopefully get a crash trace (#378) by @evanpurkhiser
- fix: Pin alpine to 3.20.6 (#377) by @evanpurkhiser
- Revert "feat(uptime): add redirect uris and connection start timestamps to stats (#376)" (cee0663b)
- feat(uptime): add redirect uris and connection start timestamps to stats (#376) by @klochek
- ci: Fix revert bot name (#375) by @evanpurkhiser
- Revert "Testing reverts (#374)" (36fee1cc) by @MineCraftSpy
- ci: run self-hosted e2e test (second attempt) (#373) by @aldy505
- Testing reverts (#374) by @evanpurkhiser
- ci: Add fast-revert (#370) by @evanpurkhiser
- Revert "ci: run self-hosted e2e test (#362)" (#372) by @evanpurkhiser
- Reapply "chore: bump Rust toolchain version to 1.85 (#325)" (#367) (#368) by @evanpurkhiser

_Plus 8 more_

## 25.7.0

### Various fixes & improvements

- gha: scope docker cache to platform (#359) by @mdtro
- fix: remediate dockerfile syntax warning (#358) by @mdtro
- ci: use gha for cache (#356) by @mdtro
- ci: craft should wait for "Create multi-platform manifest" job to finish (#354) by @aldy505
- ci: include image annotations (#353) by @mdtro
- ci: Fix `latest` tag (#352) by @evanpurkhiser

## 25.6.1

### Various fixes & improvements

- ci: use buildx imagetools for manifest (#351) by @mdtro
- ci: ammend manifest to combine multi-platform image (#350) by @mdtro
- ci: Run CI in release branches (#349) by @evanpurkhiser
- ci: Make build cache per-platform (#348) by @evanpurkhiser
- ci: Fix build caching for image workflow (#346) by @evanpurkhiser
- ci: Remove `name` in workflow (#343) by @evanpurkhiser
- ci: Correct github variables (#342) by @evanpurkhiser
- ci: Fix cache-from config (#340) by @evanpurkhiser
- ci: Bring back docker hub push (#339) by @evanpurkhiser
- ci: Remove release-ghcr-version-tag (#338) by @evanpurkhiser
- ci: Cleanup image builder (#337) by @evanpurkhiser
- ci: Bring the release target back for images (#336) by @evanpurkhiser
- ci: Fix bump-version script (#335) by @evanpurkhiser
- craft: Add changelog (#334) by @evanpurkhiser
