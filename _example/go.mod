module github.com/xo/blitz/_example

go 1.27.1

require (
	github.com/xo/blitz v0.5.0
	github.com/xo/transit v0.8.1
	github.com/xo/transit/grammars/bash v0.8.1
	github.com/xo/transit/grammars/go v0.8.1
	github.com/xo/transit/grammars/json v0.8.1
	github.com/xo/transit/grammars/python v0.8.1
	github.com/xo/transit/styles v0.8.1
)

require (
	github.com/xo/blitz/libblitz/freebsd-amd64 v0.1.9 // indirect
	github.com/xo/blitz/libblitz/linux-amd64 v0.1.9 // indirect
	github.com/xo/blitz/libblitz/linux-amd64-musl v0.1.9 // indirect
	github.com/xo/blitz/libblitz/linux-arm64 v0.1.9 // indirect
	github.com/xo/blitz/libblitz/linux-arm64-musl v0.1.9 // indirect
	github.com/xo/blitz/libblitz/linux-armv7 v0.1.9 // indirect
	github.com/xo/blitz/libblitz/macos-amd64 v0.1.9 // indirect
	github.com/xo/blitz/libblitz/macos-arm64 v0.1.9 // indirect
	github.com/xo/blitz/libblitz/windows-amd64 v0.1.9 // indirect
	github.com/xo/blitz/libblitz/windows-arm64 v0.1.9 // indirect
)

// The program builds against this working tree: blitz, and the platform modules
// that it requires, which are in ../libblitz. Remove all of the replaces, and run
// `go mod tidy`, to build it against the release of blitz that go.mod names.
replace (
	github.com/xo/blitz => ../
	github.com/xo/blitz/libblitz/freebsd-amd64 => ../libblitz/freebsd-amd64
	github.com/xo/blitz/libblitz/linux-amd64 => ../libblitz/linux-amd64
	github.com/xo/blitz/libblitz/linux-amd64-musl => ../libblitz/linux-amd64-musl
	github.com/xo/blitz/libblitz/linux-arm64 => ../libblitz/linux-arm64
	github.com/xo/blitz/libblitz/linux-arm64-musl => ../libblitz/linux-arm64-musl
	github.com/xo/blitz/libblitz/linux-armv7 => ../libblitz/linux-armv7
	github.com/xo/blitz/libblitz/macos-amd64 => ../libblitz/macos-amd64
	github.com/xo/blitz/libblitz/macos-arm64 => ../libblitz/macos-arm64
	github.com/xo/blitz/libblitz/windows-amd64 => ../libblitz/windows-amd64
	github.com/xo/blitz/libblitz/windows-arm64 => ../libblitz/windows-arm64
)
