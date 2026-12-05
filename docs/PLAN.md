# Plan

This document holds the plan for blitz, then every decision that shapes it,
then the open questions for Ken. blitz is a small library, so its decisions
stay in this file and are not split into one file each (dbmeta D111).

The table lists every decision with its status. A decision with the status
"Proposed" is not decided. It records what the code does now, and Ken decides
it.

| Decision | Title | Status |
| --- | --- | --- |
| [D1](#d1-blitz-wraps-the-c-interface-of-xoblitz-c-through-cgo-decided) | blitz wraps the C interface of xo/blitz-c through cgo | Decided |
| [D2](#d2-the-archives-are-committed-to-the-repository-decided) | The archives are committed to the repository | Decided |
| [D3](#d3-every-target-is-built-with-cross-under-podman-on-a-linux-host-decided-amended-by-d24) | Every target is built with cross under podman on a Linux host | Decided. Amended by D24 |
| [D4](#d4-blitzgo-names-the-archives-and-the-link-flags-of-each-platform-by-hand-amended-by-d5) | blitz.go names the archives and the link flags of each platform by hand | Amended by D5 |
| [D5](#d5-each-platform-is-its-own-go-module-and-build-blitzsh-generates-its-link-flags-decided-amends-d4) | Each platform is its own Go module, and build-blitz.sh generates its link flags | Decided. Amends D4 |
| [D6](#d6-an-archive-over-100-mib-is-split-into-archives-that-link-as-a-group-decided) | An archive over 100 MiB is split into archives that link as a group | Decided |
| [D7](#d7-an-archive-uses-the-release-profile-and-loses-its-debug-information-but-not-its-symbols-decided-amended-by-d29) | An archive uses the release profile, and loses its debug information but not its symbols | Decided. Amended by D29 |
| [D8](#d8-the-windows-archive-is-built-for-x86_64-pc-windows-gnu-decided) | The Windows archive is built for x86_64-pc-windows-gnu | Decided |
| [D9](#d9-the-windows-archive-keeps-its-symbols-external-decided) | The Windows archive keeps its symbols external | Decided |
| [D10](#d10-versiontxt-names-the-blitz-c-revision-and-all-six-targets-are-rebuilt-in-one-commit-decided) | version.txt names the blitz-c revision, and all six targets are rebuilt in one commit | Decided |
| [D11](#d11-the-directory-names-under-libblitz-are-module-paths-and-do-not-change-decided) | The directory names under libblitz are module paths and do not change | Decided |
| [D12](#d12-every-exported-operation-is-safe-for-concurrent-use-decided) | Every exported operation is safe for concurrent use | Decided |
| [D13](#d13-the-tests-run-with-the-race-detector-and-a-render-under-2048-bytes-fails-decided) | The tests run with the race detector, and a render under 2048 bytes fails | Decided |
| [D14](#d14-a-test-that-uses-the-network-runs-only-with-the-network-flag-decided) | A test that uses the network runs only with the network flag | Decided |
| [D15](#d15-the-markdown-stylesheet-has-its-own-method-and-is-not-a-field-of-options-decided) | The markdown stylesheet has its own method and is not a field of Options | Decided |
| [D16](#d16-the-print-media-type-changes-only-the-styles-and-a-pdf-holds-the-render-as-an-image-decided) | The print media type changes only the styles, and a PDF holds the render as an image | Decided |
| [D17](#d17-the-module-requires-go-127-decided) | The module requires Go 1.27 | Decided |
| [D18](#d18-a-release-tags-the-platform-modules-first-and-the-root-requires-them-by-hand-decided) | A release tags the platform modules first, and the root requires them by hand | Decided |
| [D19](#d19-ci-does-not-run-gofmt-proposed) | CI does not run gofmt | Proposed |
| [D20](#d20-ci-links-four-of-the-six-targets-proposed) | CI links four of the six targets | Proposed |
| [D21](#d21-the-agent-skills-are-committed-under-agents-and-claude-amended-by-d22) | The agent skills are committed under .agents and .claude | Amended by D22 |
| [D22](#d22-blitz-is-set-up-for-coding-agents-as-every-xo-repository-is-decided-amends-d21) | blitz is set up for coding agents as every xo repository is | Decided. Amends D21 |
| [D23](#d23-blitz-ships-the-same-ten-targets-as-resvg-and-magic-decided) | blitz ships the same ten targets as resvg and magic | Decided |
| [D24](#d24-windows-arm64-and-freebsd-amd64-are-built-with-cargo-zigbuild-decided-amends-d3) | windows-arm64 and freebsd-amd64 are built with cargo zigbuild | Decided. Amends D3 |
| [D25](#d25-the-musl-and-freebsd-archives-load-fontconfig-with-dlopen-proposed) | The musl and FreeBSD archives load fontconfig with dlopen | Proposed |
| [D26](#d26-blitz-c-pins-blitz-e72650a-and-the-archives-are-rebuilt-from-it-decided) | blitz-c pins blitz e72650a, and the archives are rebuilt from it | Decided |
| [D27](#d27-blitz-c-pins-blitz-f8723f4-and-the-archives-are-rebuilt-from-it-decided) | blitz-c pins blitz f8723f4, and the archives are rebuilt from it | Decided |
| [D28](#d28-blitz-c-pins-blitz-fe33b77-and-the-archives-are-rebuilt-from-it-decided) | blitz-c pins blitz fe33b77, and the archives are rebuilt from it | Decided |
| [D29](#d29-the-archives-hold-no-llvm-bitcode-and-a-test-says-so-decided-amends-d7) | The archives hold no LLVM bitcode, and a test says so | Decided. Amends D7 |
| [D30](#d30-blitz-c-pins-blitz-c27b4ca-and-the-archives-are-rebuilt-from-it-decided) | blitz-c pins blitz c27b4ca, and the archives are rebuilt from it | Decided |
| [D31](#d31-blitz-c-builds-against-a-vello-development-branch-and-holds-reqwest-at-0131-decided-amended-by-d35) | blitz-c builds against a vello development branch, and holds reqwest at 0.13.1 | Decided. Amended by D35 |
| [D32](#d32-the-markdown-output-works-around-two-blitz-defects-decided) | The markdown output works around two Blitz defects | Decided |
| [D33](#d33-a-render-over-the-pixel-limits-is-a-clear-error-decided) | A render over the pixel limits is a clear error | Decided |
| [D34](#d34-a-markdown-render-takes-a-highlighter-hook-and-blitz-depends-on-no-highlighter-decided) | A markdown render takes a Highlighter hook, and blitz depends on no highlighter | Decided |
| [D35](#d35-blitz-c-pins-blitz-56fe76f-and-the-archives-are-rebuilt-from-it-decided-amends-d31) | blitz-c pins blitz 56fe76f, and the archives are rebuilt from it | Decided. Amends D31 |

## Purpose

blitz lets a Go program render HTML, markdown and web pages to images without
a browser, a window or a GPU. It also turns a render into a PDF file. It wraps
[xo/blitz-c](https://github.com/xo/blitz-c), a C interface to the Blitz
renderer from Dioxus Labs. A consumer runs `go get github.com/xo/blitz` and
needs no other step, because the static archives are in the repository.

## Current state

This section describes the repository on 2026-12-06, after the work of D35.

The root module is at v0.5.1. It requires ten platform modules at v0.1.9. Those
archives came from blitz-c `f0a364b`, which pins dioxuslabs/blitz `56fe76f` (D35).
`version.txt` records the blitz-c revision. The macOS archives hold no LLVM
bitcode, so they link with Go 1.27.4 (D29). The markdown output works around two
renderer defects (D32), a render over the pixel limits is an error that names the
limit (D33), and a markdown render takes a hook for highlighting code (D34).

The package has these parts:

- `blitz.go` holds `New`, `Context` and its render methods, `Options`,
  `DefaultOptions`, `MarkdownToHTML`, `Version` and `DefaultMarkdownStylesheet`.
- `pdf.go` holds `EncodePDF` and `WritePDF`, which write a PDF without a
  dependency.
- `highlight.go` holds the `Highlighter` hook and `RenderMarkdownHighlighted`. It
  is pure Go.
- `cmd/blitz-render` is an example command that renders one file or URL.
- `_example/highlight` is a program that fills the hook with transit. It is a
  module of its own.
- `build-blitz.sh` builds the archives and generates the Go files of each
  platform module.

The ten targets are linux-amd64, linux-arm64, linux-armv7, macos-amd64,
macos-arm64, windows-amd64, linux-amd64-musl, linux-arm64-musl, windows-arm64
and freebsd-amd64 (D23). CI links and tests four of them (D20).

The repository has no open issue, no pull request and no TODO comment.
`docs/BACKLOG.md` holds the work that is known and not done.

## Direction

No direction is recorded beyond the backlog. The README names two fixes that
it expects: build the Linux archives in an older base image, and ship a DLL on
Windows. Neither is decided. Both are in [BACKLOG.md](BACKLOG.md) and in the
open questions below.

## Decisions

Each decision gives what was decided, where the history shows it, and the
reason. The reason comes from a commit message, a code comment or a README. If
none of these gives a reason, the decision says "Reason not recorded".

D23 to D26 were written on 2026-10-14, D27 on 2026-10-22, D28 on 2026-10-28
D29 to D34 on 2026-11-12 and D35 on 2026-12-06, from the work that they describe.

D1 to D21 were written on 2026-09-27 from the history, from `af2dcb8`
(2026-09-11) to `8a5767d` (2026-09-26). Ken made every commit in that range. A
decision is "Decided" when a commit of his made the choice on purpose. A
decision is "Proposed" when the history shows the result but not whether he
chose it.

A decision is never edited to change its conclusion. A later decision that
changes it says "Amends D4" in its heading, and the earlier one says "Amended
by D5" in its own. A bare number such as D3 means a decision in this file. A
decision of another repository names that repository, such as dbmeta D110.

### D1. blitz wraps the C interface of xo/blitz-c through cgo. Decided.

Since `af2dcb8`, the package calls the C functions that `libblitz/blitz.h`
declares. The header is a copy of the one in blitz-c. The package does not
bind the Rust code directly, and it has no API of its own beyond what the C
interface gives.

### D2. The archives are committed to the repository. Decided.

A consumer of `go get` receives what is in the repository and runs no build
step. If the archives are not committed, cgo has nothing to link. The
alternatives fail: the module proxy does not resolve Git LFS pointers, `go
build` cannot download a release asset, and a consumer does not run `go
generate`. `libblitz/README.md` gives the full reason. `.gitattributes` marks
each archive `binary -diff -merge`, so that git never converts, diffs or merges
one.

### D3. Every target is built with cross under podman on a Linux host. Decided. Amended by D24.

`build-blitz.sh` builds every target with
[cross](https://github.com/cross-rs/cross), and there is no native build path.
One toolchain for every target means that an archive cannot differ by the
machine that built it. macOS and Windows cannot build the archives, which is a
second reason to commit them (D2). The Apple targets use cross-toolchain images
that each developer builds locally, because the Apple SDK is not
redistributable. `Cross.toml` installs the target libraries that each build
needs.

### D4. blitz.go names the archives and the link flags of each platform by hand. Amended by D5.

From `af2dcb8` to `ab91e63`, `blitz.go` held one `#cgo LDFLAGS` line per
platform. It named the archive pieces and the system libraries of each target.
When those lines and the archives disagreed, `build-blitz.sh` only warned.

### D5. Each platform is its own Go module, and build-blitz.sh generates its link flags. Decided. Amends D4.

`ab91e63` moved each target into a module of its own, such as
`github.com/xo/blitz/libblitz/linux-amd64`. The root imports it from a
build-tagged `link_GOOS_GOARCH.go`.

The six targets come to about 648 MiB. The go command refuses a module whose
zip or extracted content is over 500 MiB, so one module cannot hold them. With
one module per target, a build downloads only its own target, about 33 MiB.
A directory that holds a `go.mod` is left out of the zip of its parent, so the
root module stays at about 0.3 MiB.

`build-blitz.sh` now writes `lib.go`, `doc.go` and `go.mod` of each module and
the root `link_*.go`. The link flags come from the `SYSTEM_LIBS` table and from
the number of pieces, so there is one source and nothing to keep in step.
`make check-generated` fails in CI when a generated file is stale.

### D6. An archive over 100 MiB is split into archives that link as a group. Decided.

GitHub refuses a file over 100 MiB, and the linux-amd64 and linux-arm64
archives are larger. A consumer cannot run a step that joins the chunks of one
file. So `build-blitz.sh` splits the archive into `libblitz0.a`,
`libblitz1.a` and so on. Each piece holds a subset of the object files. The
pieces refer to each other, so GNU ld links them inside `--start-group` and
`--end-group`. Apple ld64 needs no group. The split uses `llvm-ar`, which
writes a symbol table for ELF, Mach-O and COFF alike.

### D7. An archive uses the release profile, and loses its debug information but not its symbols. Decided. Amended by D29.

`build-blitz.sh` removes the LLVM bitcode and the debug information from each
archive with `llvm-objcopy --strip-debug`. That saves about 13% on linux-amd64.
It never removes symbols, so it never uses `--strip-unneeded`. The blitz-c
`production` profile is not used. It sets `lto = true`, which makes the archive
larger, 195.7 MiB against 129.9 MiB. `libblitz/README.md` holds the
measurement.

### D8. The Windows archive is built for x86_64-pc-windows-gnu. Decided.

cgo on Windows links with mingw gcc, and an archive from the MSVC target does
not combine with it cleanly. The gnu target also names its output
`libblitz.a`, so `-lblitz` is the same flag on every platform.

### D9. The Windows archive keeps its symbols external. Decided.

A binary that links blitz and a second Rust static library on Windows can get
duplicate symbols from the two copies of the Rust standard library. The
consumer adds `-Wl,--allow-multiple-definition` to its own flags. The README
explains why that is safe.

Hiding the symbols in the archive was tried and measured, and every variant
failed. `rust_eh_personality` is defined in one object and used by 552 others,
so no symbol can be hidden at the level of the archive, and mingw cannot do the
partial link that fixes it. "Windows: linking a second Rust static library"
in the README holds the full record. A DLL removes the problem, and it is in
the backlog.

### D10. version.txt names the blitz-c revision, and all six targets are rebuilt in one commit. Decided.

`version.txt` is the only record of what the archives were built from, so it
changes in the same commit as the archives. Each archive is tens of megabytes
and git keeps every version. A partial update adds to the size of the
repository and does not give a usable release. The README and
`libblitz/README.md` both state the rule, and `6888437` followed it.

### D11. The directory names under libblitz are module paths and do not change. Decided.

The names use the form `linux-amd64` and not the Go form `linux_amd64`. They
are the keys of the `TARGETS` table in `build-blitz.sh` and the module paths
that a consumer resolves. A rename breaks every consumer that resolved the old
path, so the names stay.

### D12. Every exported operation is safe for concurrent use. Decided.

The library reports an error through a slot that belongs to one OS thread. The
Go scheduler can move a goroutine to another thread between the call and the
read of the error. So every entry point holds `runtime.LockOSThread` across
both. `Close` takes the write lock of a `sync.RWMutex` and each render takes
the read lock, so `Close` waits for a render to finish before it frees the
context. `TestConcurrentErrorsAreNotCrossed` and `TestCloseDuringRender` hold
the two rules.

Concurrent renders wait in turn, because the library renders one at a time.
Stylo keeps its style state for the whole process. A caller that needs
parallel renders runs more than one process.

### D13. The tests run with the race detector, and a render under 2048 bytes fails. Decided.

CI runs `go test -race`, and `make test` does too. Most of the concurrency
tests prove nothing without the race detector. A render with no fonts is a
valid PNG that is almost empty, and the library reports success. So
`checkPNG` fails on a PNG under 2048 bytes, and CI fails on a render of the
example command under the same size.

### D14. A test that uses the network runs only with the network flag. Decided.

The tests are hermetic unless `go test` gets `-network`. The README gives the
reason: a test that fails on a train is a test that people learn to ignore. The
CI job that renders google.com has `continue-on-error`, because the site can
limit requests from a data center.

### D15. The markdown stylesheet has its own method and is not a field of Options. Decided.

A markdown render has three states: the built-in stylesheet, no stylesheet,
and a stylesheet of the caller. `RenderMarkdown` uses the built-in one.
`RenderMarkdownStyled` uses the one it gets, and an empty string gives no
stylesheet. A string field in `Options` cannot tell "not set" from "empty",
which is why the stylesheet is a method. `DefaultMarkdownStylesheet` returns
the built-in one, so that a caller can extend it.

### D16. The print media type changes only the styles, and a PDF holds the render as an image. Decided.

`ae77651` added `MediaType` and `pdf.go`. Blitz has no fragmentation, so
`@page` and `page-break-*` have no effect and a render is one continuous image.
`EncodePDF` embeds that image as a compressed RGB stream, which keeps the
package free of a dependency. With `Paginate`, it cuts the image into pages by
arithmetic, and a cut can go through a line of text.

### D17. The module requires Go 1.27. Decided.

The root `go.mod` has said `go 1.27` since `af2dcb8`. Code and tests can use
the standard library of Go 1.27, such as `slices.Sorted` and `maps.Keys`. The
platform modules say `go 1.21`, because they hold no Go code beyond a `#cgo`
line. The CI workflow installs Go 1.22, and the backlog holds that mismatch.

### D18. A release tags the platform modules first, and the root requires them by hand. Decided.

The `require` block of the root `go.mod` must name platform versions that
exist. So a release tags each platform module, such as
`libblitz/linux-amd64/v0.1.2`, pushes the tags, updates the `require` block,
and then tags the root. `libblitz/README.md` gives the steps.

The `replace` block points at the working tree, so the build here works before
the tags exist. It has no effect on a consumer. It also means that CI cannot
find a stale version in the `require` block. That cost a release: v0.3.0 shipped against the
v0.1.0 archives, and `8a5767d` fixed it in v0.3.1.

### D19. CI does not run gofmt. Proposed.

The first workflow had a gofmt step, and `4a51621` removed it four minutes
after `d1169d5` fixed other CI faults. Reason not recorded. The CI matrix has
a Windows runner, and a checkout with CRLF line endings makes gofmt report
every file. That is a guess and the history does not confirm it. `make lint`
still runs `gofmt -l -d .`. D22 adds `* text=auto eol=lf`, so a checkout now
gets LF endings on every runner. Ken decides whether CI runs gofmt again.

### D20. CI links four of the six targets. Proposed.

The CI matrix links and tests linux-amd64, linux-arm64, macos-arm64 and
windows-amd64. It has not linked linux-armv7 or macos-amd64 since `d1169d5`.
That commit removed the job that built the Linux targets with cross and the
step that checked the architecture of each archive. The comment that replaced
them says that the test matrix settles whether the archives link, which holds
for four targets only. The message of the commit, "Fix ci/cd issues", does not
say whether the smaller coverage was chosen. Ken decides.

### D21. The agent skills are committed under .agents and .claude. Amended by D22.

`ba03e43` added the `simple-english` and `go-pedantry` skills, with
`skills-lock.json`. The files were in `.agents/skills`, and each
`.claude/skills/<name>` was a symbolic link to them. A Windows checkout writes
a symbolic link as a small text file, and Claude Code then loads no skill and
reports nothing.

### D22. blitz is set up for coding agents as every xo repository is. Decided. Amends D21.

Ken decided on 2026-09-27 that every repository in the xo namespace is set up
for coding agents the same way (dbmeta D110). blitz is a small library, so its
decisions stay in this file (dbmeta D111). This change did the following:

- Each skill is an ordinary folder in `.agents/skills` and in `.claude/skills`,
  installed with `--copy`. `TestSkillsAreCopies` fails on a symbolic link, on a
  missing copy, on two copies that differ, and on a skill folder that
  `skills-lock.json` does not name.
- `AGENTS.md` holds the rules for a coding agent and opens with the three
  standing rules. `CLAUDE.md` holds one line, `@AGENTS.md`, and
  `TestClaudeImportsAgents` checks it.
- The root holds four documents: `README.md`, `AGENTS.md`, `CLAUDE.md` and
  `CONTRIBUTING.md`. Every other document goes in `docs/`, and
  `TestTheRootHoldsFourDocuments` checks it.
- This file holds the plan, the decisions and the open questions.
  `docs/BACKLOG.md` holds the work that is known and not done.
- `TestTheDecisionIndexIsComplete` checks that each decision has a row in the
  table at the top, with the same title and status.
  `TestAnAmendmentPointsBothWays` checks that an amendment is named from both
  sides. `TestEveryDecisionReferenceExists` checks that a bare number names a
  decision in this file.
- `.gitignore` ignores `.claude/settings.local.json`, which holds the Claude
  Code permissions of one person. `.gitattributes` holds
  `* text=auto eol=lf`.

### D23. blitz ships the same ten targets as resvg and magic. Decided.

On 2026-10-14 Ken listed the targets to support: darwin_amd64, darwin_arm64,
freebsd_amd64, linux_amd64, linux_amd64_musl, linux_arm, linux_arm64,
linux_arm64_musl, windows_amd64 and windows_arm64. He asked that blitz match
resvg, and the magic and resvg sessions confirmed the same list for their own
repositories. blitz shipped six of them (D5). Four are new: `linux-amd64-musl`,
`linux-arm64-musl`, `windows-arm64` and `freebsd-amd64`.

The directory names keep the form of D11, which is `linux-amd64` and not
`linux_amd64`, and `macos-` and not `darwin_`. Go cannot select on the C
library, so the two musl targets use the `musl` build tag. The glibc link files
of linux/amd64 and linux/arm64 got `!musl`. This is the same choice that resvg
made.

The rule of D10 now covers ten targets: rebuild all of them in one commit, with
`version.txt`. `windows-arm64` is 134 MiB after slimming, which is over the
limit of GitHub, so it is split in two (D6). Its archive holds 53 names of
import stubs that repeat, about 2,400 members, and the splitter used to refuse
an archive like that. It now extracts each repeated member by its position, with
the `N` modifier of `llvm-ar`, and makes sure that no member is lost.

### D24. windows-arm64 and freebsd-amd64 are built with cargo zigbuild. Decided. Amends D3.

D3 said that every target goes through cross. That cannot hold for two targets.
cross has no image for any Windows ARM target, and the glibc in its FreeBSD
image is too old to run the build scripts of the `libc` crate. On 2026-10-14
Ken said to do what resvg does, and resvg builds both with `cargo zigbuild`
(resvg D16). So `build-blitz.sh` builds `windows-arm64` and `freebsd-amd64` with
`cargo zigbuild`, and `zig` is the C compiler and the linker. The `ZIGBUILD`
table in the script names them. The other eight targets still use cross.

`windows-arm64` is built for `aarch64-pc-windows-gnullvm`, because the `msvc`
target needs Visual Studio. This extends D8, which chose `-gnu` for amd64 for
the same reason. `freebsd-amd64` is built for `x86_64-unknown-freebsd`.

Both archives link into a Go test binary with `zig cc`. Nobody has run either
one, because no Windows ARM or FreeBSD machine was available, and this work
starts no virtual machine. The script stops and names a missing Rust target,
and it never runs `rustup target add` for you, because that is a download.

### D25. The musl and FreeBSD archives load fontconfig with dlopen. Proposed.

The build script of `yeslogic-fontconfig-sys` runs `pkg-config` for fontconfig,
and the target needs the development files. A musl image has no fontconfig for
its target, and a Linux host has none for FreeBSD. All three builds failed on
this. blitz-c now has an opt-in feature, `fontconfig-dlopen`, which turns on
the feature of the same name in `fontique`. `build-blitz.sh` builds the musl
targets and `freebsd-amd64` with it (`FONTCONFIG_DLOPEN`), and their link flags
name no `-lfontconfig`. The `RUST_FONTCONFIG_DLOPEN` variable alone does not
work. It skips `pkg-config`, and `fontique` still looks for symbols that only
the feature provides.

The cost is that a program that links fully statically cannot call `dlopen`, so
it finds no fonts and renders blank text with no error. A static musl test
binary showed this on 2026-10-14: the two tests that depend on text height
failed and the other tests passed. The same tests passed on Alpine 3.20
with a dynamic link, on amd64 and on arm64 under qemu.

The history does not show that Ken chose this, so it is Proposed. The other way
is to build fontconfig and FreeType from source for each target and link them
into the archive, which is more work and was not tried.

### D26. blitz-c pins blitz e72650a, and the archives are rebuilt from it. Decided.

On 2026-10-14 Ken asked to update to the latest blitz. xo/blitz-c had no new
commit, so the update is a new pin of the renderer. The pin moves from
dioxuslabs/blitz `7100a3b` to `e72650a`, which is 137 commits, including Stylo
0.22, AnyRender 0.14 and a new Taffy. The AnyRender pin moves from `562c03e` to
`870407d`. `scripts/update-pins.sh` in blitz-c failed at first, and it needed
`anyrender` 0.14.0 and `anyrender_vello_cpu` 0.18.0 in the manifest. blitz-c
then built on the host with no change to its source.

All ten archives are rebuilt from that pin. The change is commit `3376847` in
xo/blitz-c, and `version.txt` records it. The same commit adds the
`fontconfig-dlopen` feature of D25.

### D27. blitz-c pins blitz f8723f4, and the archives are rebuilt from it. Decided.

On 2026-10-22 Ken asked again to update to the latest blitz and to publish a
release. The pin moves from dioxuslabs/blitz `e72650a` to `f8723f4`, which is 22
commits. The AnyRender pin moves from `870407d` to `ee6109c`, and Taffy moves
with them. blitz-c builds with no change to its source, and `make check-tls`
still finds no OpenSSL. The change is commit `7c94e55` in xo/blitz-c.

All ten archives are rebuilt in one commit (D10). The tests pass under `-race`
on linux-amd64, and both musl archives pass on Alpine 3.20, on amd64 and on
arm64 under qemu. `windows-arm64` and `freebsd-amd64` still link and nobody has
run them. The platform modules are v0.1.4 and the root is v0.4.1, because a
rebuild with no new platform is a patch release, as in v0.1.1 and v0.1.2.

### D28. blitz-c pins blitz fe33b77, and the archives are rebuilt from it. Decided.

On 2026-10-28 Ken asked again to update to the latest blitz and libblitz. The
pin moves from dioxuslabs/blitz `f8723f4` to `fe33b77`, which is 26 commits.
The AnyRender pin moves from `ee6109c` to `267783d`. blitz-c builds with no
change to its source, and `make check-tls` still finds no OpenSSL. The change is
commit `d818ea4` in xo/blitz-c.

All ten archives are rebuilt in one commit (D10), by the same steps as D27. The
tests pass under `-race` on linux-amd64, and both musl archives pass on Alpine
3.20, on amd64 and on arm64 under qemu. `windows-arm64` and `freebsd-amd64` link
and nobody has run them. The linux-armv7 archive is 98.17 MiB, which is 1.83 MiB
under the file limit of GitHub. The platform modules are v0.1.5 and the root is
v0.4.2, a patch release, as in D27.

### D29. The archives hold no LLVM bitcode, and a test says so. Decided. Amends D7.

On 2026-11-12 the iv session reported that Go 1.27.4 refuses to link the macOS
archives of libblitz v0.1.5. Go 1.27.4 added a check in `cmd/go`. For every
archive that a `#cgo LDFLAGS` line names, it reads each member, and it refuses a
Mach-O segment called `__LLVM` or `__GNU_LTO` and any section in one. For ELF
and COFF it refuses `.llvmbc`, `.llvmcmd`, `.llvm.lto*` and `.gnu.lto_*`. No
setting turns it off. The error says "disallowed LTO section". Go 1.27.3 did not
read the members, and neither did the Go that built the earlier releases here,
so nothing in this repository saw it. The Linux and musl archives were fine.
Ken said that iv's issues need fixing.

D7 removed `.llvmbc` and `.llvmcmd` and so removed the ELF and COFF bitcode. It
did not remove the Mach-O names, `__LLVM,__bitcode` and `__LLVM,__cmdline`, so
`macos-amd64` held 254 members with bitcode and `macos-arm64` held 246. There
was a second fault that nobody reported. `llvm-objcopy` refuses a whole archive
when one member is a kind of object that it cannot read, and `windows-arm64` is
such an archive ("unsupported object file format"). The script handled only a
different message, so it did nothing and printed "slimmed" anyway. `windows-arm64`
v0.1.5 also held 254 members with `.llvmbc`.

The fix has three parts. `slim_archive` removes the two Mach-O sections too. When
`llvm-objcopy` refuses an archive, `slim_archive_by_member` extracts the members,
slims each object on its own, and puts them back, with the same extraction that
the splitter uses (`extract_members`). And `TestArchivesHaveNoLTOSections` reads
every member of every committed archive with the standard library and repeats
the check of Go 1.27.4, so a Go that is older still finds the fault. The macOS
archives are 9 MiB smaller, and `windows-arm64` is 10 MiB smaller.

The fix was checked with a real Go 1.27.4 toolchain, which Ken allowed to be
downloaded. A `go build` for darwin/arm64 of the published v0.4.2 fails with
"disallowed LTO section __LLVM,__bitcode", as iv reported. The same build of the
rebuilt archives passes, and so does a build for each of the ten targets.

### D30. blitz-c pins blitz c27b4ca, and the archives are rebuilt from it. Decided.

On 2026-11-12 Ken asked to update to the latest upstream blitz. The pin moves
from dioxuslabs/blitz `fe33b77` to `c27b4ca`, which is 100 commits. blitz-c
built on the host after the changes of D31. The tests pass under `-race` on
linux-amd64, and both musl archives pass on Alpine 3.20, on amd64 and on arm64
under qemu. `windows-arm64` and `freebsd-amd64` link, and nobody has run them.
The archives are rebuilt in one commit (D10). The platform modules are v0.1.6
and the root is v0.4.3, because D29 fixes a fault in v0.1.5.

### D31. blitz-c builds against a vello development branch, and holds reqwest at 0.13.1. Decided. Amended by D35.

The update of D30 did not build with the usual steps, and three things changed
in blitz-c. On 2026-11-12 Ken was asked whether these three are acceptable or
whether an earlier blitz should be pinned, and he said yes.

1. **AnyRender.** Upstream blitz declares `anyrender` as a git dependency on the
   `main` branch, and it was a crates.io dependency before. blitz-c now declares
   the same git source. A different source puts two copies of the crate in the
   graph, and `PaintScene` stops matching. Cargo does not allow a patch that
   points at the same git source, so the commit `3e7fc16` is pinned in
   `Cargo.lock`, not in `Cargo.toml`. It is the one in the lock file of blitz
   `c27b4ca`. `scripts/update-pins.sh` in blitz-c does not know about this
   layout yet.
2. **vello.** Upstream patches `glifo`, `vello_common`, `vello_cpu` and
   `vello_gpu` to the branch `devin/glifo-0.4.0-embolden-2049` of
   DioxusLabs/vello. blitz-c patches the same four crates to the commit
   `be500db` of that branch, the one in the lock file of blitz. The archives
   therefore carry code from a development branch, until glifo 0.4.0 is
   released.
3. **reqwest.** The lock file of blitz has reqwest 0.13.5, which has no
   `webpki-roots` feature. blitz-c uses that feature for a bundled root store,
   so that TLS works in a container with no CA certificates. blitz-c stays at
   0.13.1, where the feature exists. The platform store of 0.13.5 would change
   that behaviour.

The way to avoid all three is to wait for a blitz that does not need them. The
way to reduce them is to pin an earlier blitz commit.

### D32. The markdown output works around two Blitz defects. Decided.

On 2026-11-12 the iv session reported two defects that exist in v0.4.2 and v0.4.3.
Both are in the Blitz renderer, and the generated HTML is correct. Ken asked for
the fix to be released and tagged.

An ordered list marker has no space after it, so "1." touches the text. CSS cannot
restore the space: `li::marker` content is ignored, and `list-style-position:
inside` adds the space but moves the whole layout. Padding on the item works, and
it leaves the marker where it is. The built-in stylesheet of blitz-c has the rule
`ol > li { padding-left: 0.4em }`. It does not reach a stylesheet that the caller
supplies, and it puts the text of an ordered list about 0.4em to the right of the
text of a bulleted list.

A tab in preformatted text draws the missing-glyph box. No CSS setting helps:
`tab-size`, `white-space: pre-wrap` and three monospace fonts all drew the box,
and four spaces drew correctly. `to_html_document` in blitz-c now replaces each
tab inside a `<pre>` block with the spaces that reach the next tab stop, with a
tab stop of 8, which is the CSS default. This applies to every stylesheet and to
the HTML that `MarkdownToHTML` returns. Tabs outside `<pre>` collapse to a space
and are left alone. Raw HTML that a caller gives to `RenderHTML` is not changed.

blitz-c has unit tests for both (commit `11a084f`). `TestRenderedTabEqualsEightSpaces`
compares the pixels of a tab and of 8 spaces. `TestOrderedListMarkerHasAGap`
measures the gap in a render. It was checked against the old behaviour: with the
rule removed the gap is 3 pixels, and the test wants 8.

These are workarounds. The proper fix is in Blitz, and nobody has filed either
issue yet. The backlog holds the drafts.

### D33. A render over the pixel limits is a clear error. Decided.

On 2026-11-12 the iv session reported that a render taller than 65535 pixel rows
failed with "renderer produced 96000 bytes, expected 629241600 (code -6)". The
README of usql is 36257 CSS pixels tall, and at a scale of 2 that is 72514 pixels.
The numbers in the report were exactly the height modulo 65536.

The CPU renderer takes its width and height as `u16`. `anyrender_vello_cpu` builds
its context with `height as u16`, which is a truncating cast with no check. So the
limit is the CPU renderer's and not a GPU texture limit. blitz-c noticed the short
buffer after the render and reported the size mismatch, and nothing in the message
named the cause.

The limit is lower than 65535, and it differs for each direction. iv found that a
height of 65533 or 65534 panics ("called `Option::unwrap()` on a `None` value", in
vello_common) and that 65532 renders. That fits vello rounding the height up to
whole tiles of 4 rows, so that 65533 rounds to 65536. I measured the width the same
way: 65408 columns render and 65409 do not, which fits a round up to a multiple of
128. The tile sizes are a reading of the results and not of the vello source, and
the two limits are the measured edges. A first version of the check used 65535 for
both, and it was corrected before any release, because a height from 65533 to 65535
would have passed the check and then panicked.

Ken chose two things: a clear error before the render, and the limits in the
documents. blitz-c now checks the size and fails with `BLITZ_ERR_INVALID_ARG`
(`CodeInvalidArg` in Go). The message names the size that was asked for in pixels,
in CSS pixels and the scale, the limit of that direction, and what to lower. The
width, and the height when it does not follow the content, are checked when the
options are read, before a page is fetched. A height that follows the content is
checked after layout, before the render. Each limit is inclusive. The check, its
unit tests for the last size that renders and the first that does not, and a note in
`blitz.h` are blitz-c commits `48ecd6f` and `e60aa39`. The Go documents of `Options`,
`Width`, `Height`, `Scale` and `MaxHeight`, and the README, state the limits. Two Go
tests hold them: `TestRenderOverThePixelLimitIsAClearError` and
`TestRenderAtThePixelLimitWorks`.

Ken decided that the library does not need to render everything. Two other ways
were not taken. blitz-c does not clamp the height and return a short image, because
a caller would then get a cut page with no word of it. It does not render in strips
and join them either. That would draw any height, but the memory is large: a 2400
by 72512 image is about 700 MB. A caller that needs a very long document can lower
the scale or render it in parts.

### D34. A markdown render takes a Highlighter hook, and blitz depends on no highlighter. Decided.

On 2026-11-12 Ken asked whether markdown rendering has a hook for a syntax
highlighter, so that a block that opens with ```go is colored. It had none. The
markdown conversion already writes a fenced block as `<pre><code
class="language-go">`, with the code HTML-escaped and its tabs written as spaces
(D32), so a highlighter can work between `MarkdownToHTML` and `RenderHTML`. Ken
said to use the sister project transit and not chroma, and then to add the hook.

blitz gets a type and three functions, all pure Go, in `highlight.go`.
`Highlighter` is `func(lang, code string) (html string, ok bool)`: it gets the
language and the plain text of one block and returns the HTML for the inside of
`<code>`, or false to leave the block plain. `HighlightCodeBlocks` rewrites the
blocks of a converted document, so a caller with a stylesheet of its own can use
it with `MarkdownToHTML` and `RenderHTML`. `RenderMarkdownHighlighted` and
`RenderMarkdownHighlightedPNG` do the conversion with the built-in stylesheet, and
render. A nil `Highlighter` gives the same image as `RenderMarkdown`.

A callback keeps the rule that the root module depends on the standard library and
its own platform modules. A field of func type on `Options` was not used, because
it would make `Options` impossible to compare with `==`, which is a break for a
caller that does.

The sample program `_example/highlight` fills the hook with transit. It parses a
block with the grammar of its language, runs the highlight query of the grammar,
and colors each capture with a style of `github.com/xo/transit/styles`, as
`_example/highlight` of transit does for usql. It is a module of its own, so
transit is not a requirement of blitz. It knows Go, Python, JSON and Bash. Its
`go.mod` has a `replace` of blitz to the working tree, for development.

The styles `github` and `github-dark` of transit match the syntax colors of GitHub
in Primer for keywords, strings, constants and function names. The comment grey is
an older value, and `github-dark` adds bold and italic that GitHub does not use.
This was checked against the tokens in primer/primitives.

Tests hold the hook. `TestHighlightCodeBlocks` checks what the callback gets and
what stays unchanged. `TestRenderMarkdownHighlighted` checks that a render has the
color, with the same size, and that a nil `Highlighter` is `RenderMarkdown`. The
example has a test of its own.

### D35. blitz-c pins blitz 56fe76f, and the archives are rebuilt from it. Decided. Amends D31.

On 2026-12-06 Ken asked to update to the latest versions. The pin of
dioxuslabs/blitz moves from `c27b4ca` to `56fe76f`, which is 145 commits, and the
transit modules of the example move from v0.7.8 to v0.8.1.

blitz now uses released crates: `anyrender` 0.15, `anyrender_vello_cpu` 0.19,
`glifo` 0.5, `vello_cpu` 0.4 and `parley` 0.14, all from crates.io. D31 had two
workarounds for the time before that: AnyRender as a git dependency on the `main`
branch, and four vello crates patched to a development branch. Both are gone.
blitz-c has `anyrender = "0.15.0"` and `anyrender_vello_cpu = "0.19.0"` again, and
it has no `[patch]` entry that is in use. The third part of D31 stays: blitz-c holds
reqwest at 0.13.1, because 0.13.5, which is in the lock file of blitz, has no
`webpki-roots` feature. The optional `fontique` of the `fontconfig-dlopen` feature
moved to 0.14, and the feature builds.

One line of blitz-c changed. `PaintScene::fill` of AnyRender 0.15 takes a sixth
argument, `AntiAliasing`, and blitz-c passes `Enabled`, which is the default and
what the call did before. The tests, clippy, the formatting and `make check-tls`
of blitz-c pass, and there is one copy of rustls and no OpenSSL.

The `linux-armv7` archive went over the file limit of GitHub, as the backlog
expected, and is now two pieces. Its `lib.go` links them as a group. `windows-amd64`
grew from 85 to 92 MiB, which is under the limit. The `windows` crate is no longer
used, so `-lwindows.0.53.0` is gone from the list that rustc prints for Windows.

All ten archives are rebuilt in one commit (D10). The tests pass under `-race` on
linux-amd64, and both musl archives pass on Alpine 3.20, on amd64 and on arm64
under qemu. Every target builds with a real Go 1.27.4. The pieces of the armv7
archive link together with zig, and only the 28 symbols of fontconfig and FreeType
stay undefined, which a device supplies. `windows-arm64`, `windows-amd64` and
`freebsd-amd64` link, and nobody has run the zig-built ones. The example passes its
test against transit v0.8.1. Its `go.mod` now also replaces the ten platform modules
with the directories under `libblitz`, as the root does (D18), because it builds
against the working tree and the root requires v0.1.9 before those tags exist. The platform modules are v0.1.9 and the root is v0.5.1,
because no API changes. The blitz-c change is commit `f0a364b`, and `version.txt`
records it.

## Open questions for Ken

1. Does CI run gofmt again? D19 records why it does not run now, and the
   reason is not recorded.
2. Does CI link the targets that it does not link now? D20 records that it
   stopped in `d1169d5`. Six of the ten targets have no CI job: linux-armv7,
   macos-amd64, and the four from D23. The linux-armv7 archive is 98.1 MiB, so
   the next update of blitz-c will probably split it, and no CI job links the
   pieces. A musl job needs an Alpine container. A windows-arm64 job can use the
   `windows-11-arm` runner. FreeBSD needs a virtual machine, which this work did
   not start.
3. Is glibc 2.38 the floor for Linux, or do the Linux archives move to an older
   base image? The README says that the floor is almost certainly not
   intended.
4. Does Windows move from the static archive to a DLL? A DLL removes the
   duplicate symbols of D9 and is smaller. The cost is a `blitz.dll` beside
   each binary.
5. Does blitz get a `.golangci.yml`? The repository has none, and CI runs only
   `go vet`.
6. Which Go does CI install? The workflow names 1.22 and `go.mod` names 1.27
   (D17).
7. Is dlopen for fontconfig right for the musl and FreeBSD archives? D25 is
   Proposed. It works on Alpine. FreeBSD is untested.
8. Do `linux_riscv64`, `linux_ppc64le` and `linux_s390x` come? The magic and
    resvg sessions report that nobody decided them. They also report a decision
    against netbsd, solaris, 32-bit x86, android, ios and wasm.
9. May I file the two issues on DioxusLabs/blitz? The backlog holds the
   reproductions. Filing is public, so I have not done it.

