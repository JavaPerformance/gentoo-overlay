# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Markdown → PowerPoint, OpenDocument Impress, PDF, Word, and LibreOffice Writer (prebuilt binary)"
HOMEPAGE="https://github.com/JavaPerformance/md2any"

MY_PN="${PN/-bin/}"
MY_P="${MY_PN}-v${PV}"

SRC_URI="
	amd64? ( https://github.com/JavaPerformance/${MY_PN}/releases/download/v${PV}/${MY_P}-x86_64-unknown-linux-gnu.tar.gz )
	arm64? ( https://github.com/JavaPerformance/${MY_PN}/releases/download/v${PV}/${MY_P}-aarch64-unknown-linux-gnu.tar.gz )
"
S="${WORKDIR}"

LICENSE="|| ( Apache-2.0 MIT )"
# Bundled font program (embedded in the binary)
LICENSE+=" BitstreamVera"
# Crate dependencies the upstream binary statically links
LICENSE+=" Apache-2.0 BSD-2 BSD CDLA-Permissive-2.0 ISC MIT MPL-2.0 Unicode-3.0 ZLIB"

SLOT="0"
KEYWORDS="-* ~amd64 ~arm64"

# The release binary already bundles DejaVu Sans + DejaVu Sans Mono for PDF
# output and statically links openssl + zlib + everything else. No runtime
# dependencies beyond a working libc.
RDEPEND=""

# Prebuilt binary — no toolchain needed at install time.
BDEPEND=""

# Quality-assurance overrides — we're shipping a stripped release binary
# from upstream, not building from source.
QA_PREBUILT="usr/bin/${MY_PN}"
QA_FLAGS_IGNORED="usr/bin/${MY_PN}"

src_install() {
	# The upstream release tarballs unpack into a per-arch subdirectory
	# (e.g. md2any-v0.2.0-x86_64-unknown-linux-gnu/). Locate the binary
	# inside whichever subdir is present instead of hard-coding the suffix.
	local bin
	bin=$(find "${WORKDIR}" -maxdepth 3 -type f -name "${MY_PN}" -executable | head -n1)
	[[ -n ${bin} ]] || die "${MY_PN} binary not found in unpacked tarball"
	dobin "${bin}"
}

pkg_postinst() {
	elog ""
	elog "md2any is a single self-contained binary. Try:"
	elog ""
	elog "  ${MY_PN} --help"
	elog "  ${MY_PN} doctor             # probe optional diagram tools + fonts"
	elog "  ${MY_PN} --help-pdf         # generate the embedded user manual as PDF"
	elog ""
	elog "Diagram fences (\`\`\`dot, \`\`\`mermaid, \`\`\`plantuml) shell out to"
	elog "the corresponding CLI if it's on PATH:"
	elog "  emerge media-gfx/graphviz   # for \`\`\`dot fences"
	elog "  emerge dev-util/plantuml    # for \`\`\`plantuml fences"
	elog ""
}
