# Contributor: Carlo Landmeter <clandmeter@alpinelinux.org>
# Contributor: Łukasz Jendrysik <scadu@yandex.com>
# Maintainer: Celeste <cielesti@protonmail.com>
maintainer="Celeste <cielesti@protonmail.com>"
pkgname=sqlite
# NOTE: pkgver needs to correspond with sqlite-tools
pkgver=3.49.2
pkgrel=2
pkgdesc="C library that implements an SQL database engine"
url="https://www.sqlite.org/"
arch="all"
license="blessing"
depends_dev="$pkgname=$pkgver-r$pkgrel"
makedepends_host="readline-dev"
subpackages="$pkgname-static $pkgname-doc $pkgname-dev $pkgname-libs"

# compute _ver
_a=${pkgver%%.*}
_b=${pkgver#"$_a".}
_b=${_b%%.*}
_c=${pkgver#"$_a"."$_b".}
_c=${_c%%.*}
case $pkgver in
	*.*.*.*)_d=${pkgver##*.};;
	*.*.*)	_d=0;;
esac
[ $_b -lt 10 ] && _b=0$_b
[ $_c -lt 10 ] && _c=0$_c
[ $_d -lt 10 ] && _d=0$_d
_ver=${_a}${_b}${_c}$_d

# these variables depend on _ver being set
builddir="$srcdir/$pkgname-autoconf-$_ver"
source="https://www.sqlite.org/2025/sqlite-autoconf-$_ver.tar.gz
	$pkgname-$_ver-LICENSE.md::https://www.sqlite.org/src/raw?name=LICENSE.md&ci=version-$pkgver
	CVE-2025-6965.patch
	wal-reset-race.patch
	CVE-2026-145576.patch
	CVE-2026-145577.patch
	CVE-2026-119373.patch
	CVE-2026-119375.patch
	CVE-2026-119372.patch
	CVE-2026-119379.patch
	CVE-2026-119378.patch
	CVE-2026-119376.patch
	CVE-2026-119591.patch
	CVE-2025-7709.patch
	CVE-2026-11822.patch
	CVE-2026-119374.patch
	CVE-2026-119377.patch
	CVE-2026-119371.patch
	"
options="!check" # no tests included

# secfixes:
#   3.49.2-r2:
#     - CVE-2025-7709
#     - CVE-2026-11822
#     - CVE-2026-11824
#     - CVE-2026-119371
#     - CVE-2026-119372
#     - CVE-2026-119373
#     - CVE-2026-119374
#     - CVE-2026-119375
#     - CVE-2026-119376
#     - CVE-2026-119377
#     - CVE-2026-119378
#     - CVE-2026-119379
#     - CVE-2026-119591
#     - CVE-2026-145576
#     - CVE-2026-145577
#   3.49.2-r1:
#     - CVE-2025-6965
#   3.34.1-r0:
#     - CVE-2021-20227
#   3.32.1-r0:
#     - CVE-2020-13434
#     - CVE-2020-13435
#   3.30.1-r3:
#     - CVE-2020-11655
#   3.30.1-r1:
#     - CVE-2019-19242
#     - CVE-2019-19244
#   3.28.0-r0:
#     - CVE-2019-5018
#     - CVE-2019-8457
#   0:
#     - CVE-2022-35737
#     - CVE-2026-119586

# additional CFLAGS to set
_amalgamation="-DSQLITE_ENABLE_FTS3_PARENTHESIS \
	-DSQLITE_ENABLE_COLUMN_METADATA \
	-DSQLITE_SECURE_DELETE \
	-DSQLITE_ENABLE_UNLOCK_NOTIFY \
	-DSQLITE_ENABLE_RTREE \
	-DSQLITE_ENABLE_GEOPOLY \
	-DSQLITE_USE_URI \
	-DSQLITE_ENABLE_DBSTAT_VTAB \
	-DSQLITE_SOUNDEX \
	-DSQLITE_MAX_VARIABLE_NUMBER=250000"

prepare() {
	if [ -f "$startdir"/../sqlite-tools/APKBUILD ]; then
		(
		_sqlitever=$pkgver
		# shellcheck disable=SC1093
		. "$startdir"/../sqlite-tools/APKBUILD
		if [ "$_sqlitever" != "$pkgver" ]; then
			warning "sqlite-tools version mismatch ($_sqlitever != $pkgver)"
		fi
		)
	fi

	default_prepare
}

build() {
	export CFLAGS="${CFLAGS//-Os/-O2} $_amalgamation"

	./configure \
		--build="$CBUILD" \
		--host="$CHOST" \
		--prefix=/usr \
		--enable-threadsafe \
		--enable-readline \
		--with-readline-header="$CBUILDROOT"/usr/include/readline/readline.h \
		--enable-session \
		--enable-static \
		--enable-fts3 \
		--enable-fts4 \
		--enable-fts5 \
		--soname=legacy
	make
}

check() {
	make check
}

package() {
	make DESTDIR="$pkgdir" install

	install -Dvm644 "$srcdir"/$pkgname-$_ver-LICENSE.md \
		"$pkgdir"/usr/share/licenses/$pkgname/LICENSE.md
}

sha512sums="
59bbed0f49bcc17abcc3ba180858c7a7128038e43fd0b24a786505f0223340f85eb956e64a2b66e245d0b8d0769daa5e4688ae4686c64fc8ff91c546acce0070  sqlite-autoconf-3490200.tar.gz
38844727b09d11ded660c069d19a5289100405b0b243e75338060d237e3190fd99f0270611d214862beeb54a67993c2a337f917fdc452084f812d1371ce9869b  sqlite-3490200-LICENSE.md
f576fb56cae0376efbf9e86fdd1869ae3a4f4320ca2f1d51a9ba45d64c0a5c0dd93b26fd6589ede172051f39d021e59a0c9aed26d8c002bded590817a56b4d90  CVE-2025-6965.patch
422e59884f6700a9fbcf84cca7dc083130662fe00cdf55eaf7c937633f89c441026cc55e8cbaa0a69a0bffcbded2b986547061f446d068eee1cb4919372e8e8b  wal-reset-race.patch
c9290ccc3e5ffc08b34e4cad4e9ec3cd3da50f53a1ecaf991d98566ba9aebf5ceb5edeff1fcbcb4a8045cc61b806b13911b6c1d3c102d8122394e00e3eb282d6  CVE-2026-145576.patch
19b4c72428425f9fb9b1184258361d96a31e84a9efb7385378c1eed6587765ee612c6eab6e690c709a24077609c2dae7fe4856a2896ecfb0444117bbbd495661  CVE-2026-145577.patch
80ee7a1209a00764add4bb9e736a7d12c0c8229909538498307d4d9d70613219f159d50fcd2fbb95816d5ee5d85ae345e1373382f879c1fc4e5b72a52004cda6  CVE-2026-119373.patch
2f41f27f1b879242b08ad6ae19d437b21ceacadff5cb233aff275695e176c7b3d89ff4e3f1fc6d12077657bcc1465205ec062ffbc81c54fe6c8565761234e5ca  CVE-2026-119375.patch
6d2768f04b373c3180c0c0ec799acf7f71389b90d89b82f73a4e0dff25d274a1ca8131904beb966d202e8198231522e9b14fe936d4a63d6670b33aff8f366900  CVE-2026-119372.patch
6ce348fd88757bfeea70e4bad984776887f6ff403763d0a1c71b1c33308889ff8bc1edb0b0ad991442be013488c87b85223e542153d87aec4f7c267ac05ba7b4  CVE-2026-119379.patch
649cdba5ddb092ab902166ee2016c9fbab970887672fc74e32527e0e988a373b739bd91531fef6e83c279b677459bf371ddbbd83c6fa4e5cc7db049492e7172f  CVE-2026-119378.patch
2afb7b8c095ed39611400806da49f5b3ed7e7c2c6b1cf678ee3bcec4b9a7d5f98634513593de9477c1eb8a613ab44e921d45c3698eb09eeeac25c00793138b45  CVE-2026-119376.patch
7f517ec9ef8207b4d54382e1fb659e4f1fa5f05922b3200eb1b2be23146dcbbb6aa00a28ab0fe64d7343bfa201f376e7ea46372108a57f5407c61ba2849f3fbb  CVE-2026-119591.patch
e14f5f52dcfc4395de03301727a23eb8137627fdab06cc0fe4a0a7187ec0f3775950defb505f5bb74670da0c68d7742092fc157185dd7995bd9fb2a8fa5c2d20  CVE-2025-7709.patch
225c5985e47b2c4cfcf051569c7547a914fcb10ec4f8a37929821f7063459b3d3506d3161d531f7887493c2a8cf31e0e11ba86e01604837fe1f04e2d1a8fbe37  CVE-2026-11822.patch
bbddfb4d43f8715e24fdb07008522c608332d1b3cdf8492d99e79553c27353f102dc9c0a8487fe5c15c16c1544cb8c6279b14969c55a8043ec9355003ac2ea22  CVE-2026-119374.patch
9f2a519f100fc2fa0d9bb1a6b6f9b15554c10baf586e0fcbee60abc876b18af72786a188519c37215d4e934b43b1b9dd4f3c9ba28189d744b2179ae8a360e94f  CVE-2026-119377.patch
e44d17c60352214f62eabfd8a970d1180f8d6b3b3c4dd4bf8a7ebb2875191ffef0ff17a3fc7842da99528facbc05025420746b10ff03e27a2e849abf2f24586b  CVE-2026-119371.patch
"
