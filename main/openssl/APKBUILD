# Contributor: Ariadne Conill <ariadne@dereferenced.org>
# Contributor: Timo Teras <timo.teras@iki.fi>
# Maintainer: Natanael Copa <ncopa@alpinelinux.org>
pkgname=openssl
pkgver=3.5.10
_abiver=${pkgver%.*.*}
pkgrel=0
pkgdesc="Toolkit for Transport Layer Security (TLS)"
url="https://www.openssl.org/"
arch="all"
license="Apache-2.0"
provider_priority=100  # highest
makedepends_build="perl"
makedepends_host="linux-headers"
makedepends="$makedepends_host $makedepends_build"
subpackages="
	$pkgname-dbg
	$pkgname-libs-static
	$pkgname-dev
	$pkgname-doc
	$pkgname-misc::noarch
	libcrypto$_abiver:_libcrypto
	libssl$_abiver:_libssl
	"
source="https://github.com/openssl/openssl/releases/download/openssl-$pkgver/openssl-$pkgver.tar.gz
	auxv.patch
	"
builddir="$srcdir/openssl-$pkgver"

# secfixes:
#   3.5.10-r0:
#     - CVE-2026-84785
#     - CVE-2026-84786
#     - CVE-2026-107494
#     - CVE-2026-120666
#     - CVE-2026-121482
#   3.5.9-r2:
#     - CVE-2026-107493
#     - CVE-2026-124709
#   3.5.9-r1:
#     - CVE-2026-88822
#     - CVE-2026-88823
#     - CVE-2026-95691
#     - CVE-2026-95692
#     - CVE-2026-107496
#   3.5.8-r0:
#     - CVE-2026-14456
#     - CVE-2026-14457
#     - CVE-2026-18798
#     - CVE-2026-54874
#     - CVE-2026-63072
#     - CVE-2026-63073
#     - CVE-2026-63074
#     - CVE-2026-63075
#     - CVE-2026-63076
#     - CVE-2026-75803
#   3.5.7-r0:
#     - CVE-2026-34180
#     - CVE-2026-34181
#     - CVE-2026-34182
#     - CVE-2026-34183
#     - CVE-2026-42764
#     - CVE-2026-42766
#     - CVE-2026-42767
#     - CVE-2026-42768
#     - CVE-2026-42769
#     - CVE-2026-42770
#     - CVE-2026-45445
#     - CVE-2026-45446
#     - CVE-2026-45447
#     - CVE-2026-7383
#     - CVE-2026-9076
#   3.5.6-r0:
#     - CVE-2026-2673
#     - CVE-2026-28387
#     - CVE-2026-28388
#     - CVE-2026-28389
#     - CVE-2026-28390
#     - CVE-2026-31789
#     - CVE-2026-31790
#   3.5.5-r0:
#     - CVE-2025-11187
#     - CVE-2025-15467
#     - CVE-2025-15468
#     - CVE-2025-15469
#     - CVE-2025-66199
#     - CVE-2025-68160
#     - CVE-2025-69418
#     - CVE-2025-69419
#     - CVE-2025-69420
#     - CVE-2025-69421
#     - CVE-2026-22795
#     - CVE-2026-22796
#   3.5.4-r0:
#     - CVE-2025-9230
#     - CVE-2025-9231
#     - CVE-2025-9232
#   3.5.1-r0:
#     - CVE-2025-4575
#   3.3.3-r0:
#     - CVE-2024-12797
#   3.3.2-r5:
#     - CVE-2024-13176
#   3.3.2-r3:
#     - CVE-2024-9143
#   3.3.2-r0:
#     - CVE-2024-6119
#   3.3.1-r1:
#     - CVE-2024-5535
#   3.3.0-r3:
#     - CVE-2024-4741
#   3.3.0-r2:
#     - CVE-2024-4603
#   3.2.1-r2:
#     - CVE-2024-2511
#   3.1.4-r5:
#     - CVE-2024-0727
#   3.1.4-r4:
#     - CVE-2023-6237
#   3.1.4-r3:
#     - CVE-2023-6129
#   3.1.4-r1:
#     - CVE-2023-5678
#   3.1.4-r0:
#     - CVE-2023-5363
#   3.1.2-r0:
#     - CVE-2023-3817
#   3.1.1-r3:
#     - CVE-2023-3446
#   3.1.1-r2:
#     - CVE-2023-2975
#   3.1.1-r0:
#     - CVE-2023-2650
#   3.1.0-r4:
#     - CVE-2023-1255
#   3.1.0-r2:
#     - CVE-2023-0465
#   3.1.0-r1:
#     - CVE-2023-0464
#   3.0.8-r0:
#     - CVE-2022-4203
#     - CVE-2022-4304
#     - CVE-2022-4450
#     - CVE-2023-0215
#     - CVE-2023-0216
#     - CVE-2023-0217
#     - CVE-2023-0286
#     - CVE-2023-0401
#   3.0.7-r2:
#     - CVE-2022-3996
#   3.0.7-r0:
#     - CVE-2022-3786
#     - CVE-2022-3602
#   3.0.6-r0:
#     - CVE-2022-3358
#   3.0.5-r0:
#     - CVE-2022-2097
#   3.0.3-r0:
#     - CVE-2022-1343
#     - CVE-2022-1434
#     - CVE-2022-1473
#   3.0.2-r0:
#     - CVE-2022-0778
#   3.0.1-r0:
#     - CVE-2021-4044
#   1.1.1l-r0:
#     - CVE-2021-3711
#     - CVE-2021-3712
#   1.1.1k-r0:
#     - CVE-2021-3449
#     - CVE-2021-3450
#   1.1.1j-r0:
#     - CVE-2021-23841
#     - CVE-2021-23840
#     - CVE-2021-23839
#   1.1.1i-r0:
#     - CVE-2020-1971
#   1.1.1g-r0:
#     - CVE-2020-1967
#   1.1.1d-r3:
#     - CVE-2019-1551
#   1.1.1d-r1:
#     - CVE-2019-1547
#     - CVE-2019-1549
#     - CVE-2019-1563
#   1.1.1b-r1:
#     - CVE-2019-1543
#   1.1.1a-r0:
#     - CVE-2018-0734
#     - CVE-2018-0735
#   0:
#     - CVE-2022-1292
#     - CVE-2022-2068
#     - CVE-2022-2274
#     - CVE-2023-0466
#     - CVE-2023-4807

build() {
	local target optflags

	# openssl will prepend crosscompile always core CC et al
	CC=${CC#"$CROSS_COMPILE"}
	CXX=${CXX#"$CROSS_COMPILE"}
	CPP=${CPP#"$CROSS_COMPILE"}

	# determine target OS for openssl
	case "$CARCH" in
		aarch64*)	target="linux-aarch64" ;;
		arm*)		target="linux-armv4" ;;
		mips64*)	target="linux64-mips64" ;;
		# explicit optflags is needed to prevent automatic -mips3 addition
		mips*)		target="linux-mips32"; optflags="-mips32" ;;
		ppc)		target="linux-ppc" ;;
		ppc64)		target="linux-ppc64" ;;
		ppc64le)	target="linux-ppc64le" ;;
		x86)		target="linux-elf" ;;
		x86_64)		target="linux-x86_64"; optflags="enable-ec_nistp_64_gcc_128" ;;
		s390x)		target="linux64-s390x";;
		riscv64)	target="linux64-riscv64";;
		loongarch64)	target="linux64-loongarch64";;
		*)		msg "Unable to determine architecture from (CARCH=$CARCH)" ; return 1 ;;
	esac

	# Configure assumes --options are for it, so can't use
	# gcc's --sysroot fake this by overriding CC
	[ -n "$CBUILDROOT" ] && CC="$CC --sysroot=$CBUILDROOT"

	# when cross building do not enable threads as libatomic is not avaiable
	if [ "$CBUILD" != "$CHOST" ]; then
		optflags="$optflags no-threads"
	fi

	perl ./Configure \
		$target \
		--prefix=/usr \
		--libdir=lib \
		--openssldir=/etc/ssl \
		enable-ktls \
		shared \
		no-zlib \
		no-async \
		no-comp \
		no-idea \
		no-mdc2 \
		no-rc5 \
		no-ec2m \
		no-ssl3 \
		no-seed \
		no-weak-ssl-ciphers \
		$optflags \
		$CPPFLAGS \
		$CFLAGS \
		$LDFLAGS -Wa,--noexecstack

	# dump configuration into logs
	perl configdata.pm --dump

	make
}

check() {
	# AFALG tests have a sporadic test failure, just delete the broken
	# test for now.
	rm -f test/recipes/30-test_afalg.t

	make test
}

package() {
	depends="libssl$_abiver=$pkgver-r$pkgrel libcrypto$_abiver=$pkgver-r$pkgrel"
	provides="openssl3=$pkgver-r$pkgrel"
	replaces="openssl3"

	make DESTDIR="$pkgdir" install
	# remove the script c_rehash
	rm "$pkgdir"/usr/bin/c_rehash
}

dev() {
	provides="openssl3-dev=$pkgver-r$pkgrel"
	replaces="openssl3-dev"

	default_dev
}

misc() {
	depends="$pkgname=$pkgver-r$pkgrel perl"
	pkgdesc="Various perl scripts from $pkgname"

	amove etc/ssl/misc
}

_libcrypto() {
	pkgdesc="Crypto library from openssl"
	replaces="libcrypto1.1"

	amove etc
	amove usr/lib/libcrypto*
	amove usr/lib/engines-$_abiver
	amove usr/lib/ossl-modules
}

_libssl() {
	pkgdesc="SSL shared libraries"
	depends="libcrypto$_abiver=$pkgver-r$pkgrel"

	amove usr/lib/libssl*
}

sha512sums="
49493c3a39e46275140dba404d6f0130a5c9a55523284ac2982954fb4797eeb04ae5bccd01efc86f97444cff2416b3a1f684a664be8d7ca098455d9a741987dd  openssl-3.5.10.tar.gz
b2541075148fd5af4552d34158deb1a325f5adced90626dc03fd126f47323cde949b15b2657523c34b26530b322312a43bd42ada7295b4f2dd1d3b5d11892c62  auxv.patch
"
