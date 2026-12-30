# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8


CRATES="
	aho-corasick@1.1.5
	anstream@1.0.0
	anstyle-parse@1.0.0
	anstyle-query@1.1.5
	anstyle-wincon@3.0.11
	anstyle@1.0.14
	anyhow@1.0.104
	arc-swap@1.9.2
	async-trait@0.1.92
	atomic-waker@1.1.2
	axum-core@0.5.6
	axum@0.8.9
	base64@0.22.1
	base64@0.23.1
	bitflags@2.13.2
	block-buffer@0.10.4
	block-buffer@0.12.1
	bstr@1.13.1
	bumpalo@3.20.3
	bytes@1.12.1
	cc@1.4.7
	cfg-if@1.0.5
	cfg_aliases@0.2.2
	chacha20@0.10.2
	clap@4.6.7
	clap_builder@4.6.7
	clap_derive@4.6.7
	clap_lex@1.1.1
	colorchoice@1.0.5
	const-oid@0.10.2
	core-foundation-sys@0.8.7
	cpufeatures@0.2.17
	cpufeatures@0.3.1
	crossbeam-deque@0.8.8
	crossbeam-epoch@0.9.21
	crossbeam-utils@0.8.23
	crypto-common@0.1.7
	crypto-common@0.2.2
	darling@0.24.1
	darling_core@0.24.1
	darling_macro@0.24.1
	digest@0.10.7
	digest@0.11.3
	dirs-sys@0.4.1
	dirs@5.0.1
	displaydoc@0.2.7
	dyn-clone@1.0.20
	either@1.18.0
	equivalent@1.0.2
	errno@0.3.14
	fallible-iterator@0.3.0
	fallible-streaming-iterator@0.1.9
	fastrand@2.5.0
	file-id@0.2.3
	find-msvc-tools@0.1.13
	foldhash@0.2.0
	form_urlencoded@1.2.3
	futures-channel@0.3.34
	futures-core@0.3.34
	futures-executor@0.3.34
	futures-io@0.3.34
	futures-macro@0.3.34
	futures-sink@0.3.34
	futures-task@0.3.34
	futures-util@0.3.34
	futures@0.3.34
	generic-array@0.14.7
	getrandom@0.2.17
	getrandom@0.4.3
	globset@0.4.20
	hashbrown@0.16.1
	hashbrown@0.17.1
	hashlink@0.12.2
	heck@0.5.0
	hex@0.4.3
	http-body-util@0.1.5
	http-body@1.1.0
	http@1.5.0
	httparse@1.10.1
	httpdate@1.0.3
	hybrid-array@0.4.15
	hyper-rustls@0.27.9
	hyper-util@0.1.20
	hyper@1.11.1
	icu_collections@2.3.0
	icu_locale_core@2.3.0
	icu_normalizer@2.3.0
	icu_normalizer_data@2.3.0
	icu_properties@2.3.0
	icu_properties_data@2.3.0
	icu_provider@2.3.1
	ident_case@1.0.1
	idna@1.1.0
	idna_adapter@1.2.2
	indexmap@2.14.2
	inotify-sys@0.1.8
	inotify@0.11.5
	ipnet@2.12.2
	is_terminal_polyfill@1.70.2
	itoa@1.0.18
	jiff-core@1.0.2
	jiff-static@1.0.3
	jiff-tzdb-platform@1.0.0
	jiff-tzdb@1.0.0
	jiff@1.0.3
	jobserver@0.1.35
	js-sys@0.3.105
	kqueue-sys@1.1.2
	kqueue@1.2.1
	lazy_static@1.5.0
	libc@0.2.189
	libredox@0.1.24
	libsqlite3-sys@0.39.1
	linux-raw-sys@0.12.1
	litemap@0.8.3
	lock_api@0.4.14
	log@0.4.34
	lru-slab@0.1.3
	matchers@0.2.0
	matchit@0.8.4
	memchr@2.8.3
	mime@0.3.17
	mio@1.2.3
	notify-debouncer-full@0.8.0
	notify-types@2.3.1
	notify@9.0.1
	ntapi@0.4.3
	nu-ansi-term@0.50.3
	objc2-core-foundation@0.3.2
	objc2-core-services@0.3.2
	once_cell@1.21.4
	once_cell_polyfill@1.70.2
	option-ext@0.2.0
	parking_lot@0.12.5
	parking_lot_core@0.9.12
	pastey@0.2.3
	percent-encoding@2.3.2
	pin-project-lite@0.2.17
	pkg-config@0.3.34
	portable-atomic-util@0.2.8
	portable-atomic@1.15.0
	potential_utf@0.1.6
	proc-macro2@1.0.107
	quick-xml@0.41.0
	quinn-proto@0.11.18
	quinn-udp@0.5.15
	quinn@0.11.12
	quote@1.0.47
	r-efi@6.0.0
	rand@0.10.2
	rand_core@0.10.1
	rand_pcg@0.10.2
	rayon-core@1.13.0
	rayon@1.12.0
	redox_syscall@0.5.18
	redox_users@0.4.6
	ref-cast-impl@1.0.27
	ref-cast@1.0.27
	regex-automata@0.4.18
	regex-syntax@0.8.11
	regex@1.13.1
	reqwest@0.12.28
	ring@0.17.14
	rsqlite-vfs@0.1.1
	rusqlite@0.41.1
	rustc-hash@2.1.3
	rustix@1.1.5
	rustls-pki-types@1.15.1
	rustls-webpki@0.103.16
	rustls@0.23.46
	rustversion@1.0.23
	ryu@1.0.23
	same-file@1.0.6
	schemars@1.2.2
	schemars_derive@1.2.2
	scopeguard@1.2.0
	semver@1.0.28
	serde@1.0.229
	serde_core@1.0.229
	serde_derive@1.0.229
	serde_derive_internals@0.30.0
	serde_json@1.0.157
	serde_path_to_error@0.1.20
	serde_spanned@0.6.9
	serde_urlencoded@0.7.1
	sha2@0.10.9
	sha2@0.11.1
	sharded-slab@0.1.7
	shlex@2.0.1
	signal-hook-registry@1.4.8
	slab@0.4.12
	smallvec@1.16.1
	socket2@0.6.5
	sqlite-wasm-rs@0.5.5
	sse-stream@0.2.6
	stable_deref_trait@1.2.1
	streaming-iterator@0.1.9
	strsim@0.11.1
	subtle@2.6.1
	syn@2.0.119
	syn@3.0.6
	sync_wrapper@1.0.2
	synstructure@0.14.0
	sysinfo@0.32.1
	tempfile@3.27.0
	thiserror-impl@1.0.69
	thiserror-impl@2.0.20
	thiserror@1.0.69
	thiserror@2.0.20
	thread_local@1.1.10
	tinystr@0.8.4
	tinyvec@1.13.3
	tokio-macros@2.7.2
	tokio-rustls@0.26.5
	tokio-stream@0.1.19
	tokio-util@0.7.19
	tokio@1.54.1
	toml@0.8.23
	toml_datetime@0.6.11
	toml_edit@0.22.27
	toml_write@0.1.2
	tower-http@0.6.11
	tower-layer@0.3.3
	tower-service@0.3.3
	tower@0.5.3
	tracing-attributes@0.1.31
	tracing-core@0.1.36
	tracing-log@0.2.0
	tracing-subscriber@0.3.23
	tracing@0.1.44
	tree-sitter-bsl@0.1.7
	tree-sitter-c-sharp@0.23.5
	tree-sitter-c@0.23.4
	tree-sitter-cpp@0.23.4
	tree-sitter-go@0.23.4
	tree-sitter-html@0.23.2
	tree-sitter-java@0.23.5
	tree-sitter-javascript@0.23.1
	tree-sitter-language@0.1.8
	tree-sitter-php@0.23.11
	tree-sitter-python@0.25.0
	tree-sitter-ruby@0.23.1
	tree-sitter-rust@0.23.3
	tree-sitter-swift@0.7.3
	tree-sitter-typescript@0.23.2
	tree-sitter@0.25.10
	try-lock@0.2.5
	typenum@1.20.1
	unicode-general-category@1.1.0
	unicode-ident@1.0.26
	unicode-normalization@0.1.26
	untrusted@0.9.0
	url@2.5.9
	utf8_iter@1.0.4
	utf8parse@0.2.2
	uuid@1.26.1
	valuable@0.1.1
	vcpkg@0.2.15
	version_check@0.9.5
	walkdir@2.5.0
	want@0.3.1
	wasi@0.11.1+wasi-snapshot-preview1
	wasm-bindgen-futures@0.4.78
	wasm-bindgen-macro-support@0.2.128
	wasm-bindgen-macro@0.2.128
	wasm-bindgen-shared@0.2.128
	wasm-bindgen@0.2.128
	web-sys@0.3.105
	web-time@1.1.0
	webpki-roots@1.0.10
	winapi-i686-pc-windows-gnu@0.4.0
	winapi-util@0.1.11
	winapi-x86_64-pc-windows-gnu@0.4.0
	winapi@0.3.9
	windows-core@0.57.0
	windows-implement@0.57.0
	windows-interface@0.57.0
	windows-link@0.101.0
	windows-link@0.2.1
	windows-result@0.1.2
	windows-sys@0.101.0
	windows-sys@0.48.0
	windows-sys@0.52.0
	windows-sys@0.60.2
	windows-sys@0.61.2
	windows-targets@0.48.5
	windows-targets@0.52.6
	windows-targets@0.53.5
	windows@0.57.0
	windows_aarch64_gnullvm@0.48.5
	windows_aarch64_gnullvm@0.52.6
	windows_aarch64_gnullvm@0.53.1
	windows_aarch64_msvc@0.48.5
	windows_aarch64_msvc@0.52.6
	windows_aarch64_msvc@0.53.1
	windows_i686_gnu@0.48.5
	windows_i686_gnu@0.52.6
	windows_i686_gnu@0.53.1
	windows_i686_gnullvm@0.52.6
	windows_i686_gnullvm@0.53.1
	windows_i686_msvc@0.48.5
	windows_i686_msvc@0.52.6
	windows_i686_msvc@0.53.1
	windows_x86_64_gnu@0.48.5
	windows_x86_64_gnu@0.52.6
	windows_x86_64_gnu@0.53.1
	windows_x86_64_gnullvm@0.48.5
	windows_x86_64_gnullvm@0.52.6
	windows_x86_64_gnullvm@0.53.1
	windows_x86_64_msvc@0.48.5
	windows_x86_64_msvc@0.52.6
	windows_x86_64_msvc@0.53.1
	winnow@0.7.15
	winresource@0.1.31
	writeable@0.6.4
	xxhash-rust@0.8.21
	yoke-derive@0.8.4
	yoke@0.8.3
	zerofrom-derive@0.1.8
	zerofrom@0.1.8
	zeroize@1.9.0
	zerotrie@0.2.5
	zerovec-derive@0.11.6
	zerovec@0.11.8
	zmij@1.0.23
	zstd-safe@8.2.0
	zstd-sys@2.1.2+zstd.1.5.7
	zstd@0.14.3
"
declare -A GIT_CRATES=(
        [rmcp-macros]='https://github.com/modelcontextprotocol/rust-sdk;9043cdfa8694d83bf506c2f3eb0313ec173edd7e;rust-sdk-%commit%/crates/rmcp-macros'
        [rmcp]='https://github.com/modelcontextprotocol/rust-sdk;9043cdfa8694d83bf506c2f3eb0313ec173edd7e;rust-sdk-%commit%/crates/rmcp'
)
inherit cargo

DESCRIPTION="Code index MCP server for AI agents, with SQLite index and tree-sitter AST"
HOMEPAGE="https://github.com/Regsorm/code-index-mcp"
SRC_URI="
	https://github.com/Regsorm/code-index-mcp/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	${CARGO_CRATE_URIS}
"

LICENSE="MIT"
# Note: The LICENSE for a Rust project usually needs to include the licenses
# of all dependency crates.
# Please replace this LICENSE line with the one generated by pycargoebuild:
# LICENSE+=" Apache-2.0 BSD MIT ..."

SLOT="0"
KEYWORDS="~amd64 ~arm64"

IUSE="bsl"

# Dependencies: Rust toolchain, and possibly system libraries
BDEPEND="
	>=dev-lang/rust-1.91
	>=virtual/rust-1.91
"
# Per the project description "one binary, no dependencies", runtime dependencies
# may be minimal.
# However, Rust programs usually need glibc or musl, handled by cargo.eclass
RDEPEND=""

# Declare git dependencies (if any)
# Needs to be filled in based on git dependencies in Cargo.lock or Cargo.toml

src_unpack() {
	cargo_src_unpack
}

src_compile() {
	# Select the package to build based on the USE flag
	if use bsl; then
		cargo build --release -p bsl-indexer --features enrichment
	else
		cargo build --release -p code-index
	fi
}

src_install() {
	# Install the corresponding binary
	if use bsl; then
		cargo_src_install --path crates/bsl-indexer
	else
		cargo_src_install --path crates/code-index
	fi

	# Install documentation (optional)
	dodoc README.md CHANGELOG.md
}
