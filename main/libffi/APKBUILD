# Maintainer: Natanael Copa <ncopa@alpinelinux.org>
pkgname=libffi
pkgver=3.8.3
pkgrel=0
pkgdesc="portable, high level programming interface to various calling conventions."
url="https://sourceware.org/libffi/"
arch="all"
license="MIT"
depends_dev="linux-headers"
makedepends_build="texinfo"
checkdepends="dejagnu"
subpackages="$pkgname-dbg $pkgname-dev $pkgname-doc"
source="https://github.com/libffi/libffi/releases/download/v$pkgver/libffi-$pkgver.tar.gz
	fix-tests-fortify.patch
	test-cls-struct-overaligned.patch
	"

build() {
	./configure \
		--build=$CBUILD \
		--host=$CHOST \
		--prefix=/usr \
		--enable-pax_emutramp \
		--enable-portable-binary \
		--disable-exec-static-tramp
	make
}

check() {
	make check
}

package() {
	make DESTDIR="$pkgdir" install
}

sha512sums="
893b89cb647e2b7384fd75261513124b594637e7c9e228e9797cb9dda70f35516b8797e7240ab4d4c27c9dc64243b76bcf2287f34174572a8a9d738f1f4f0cc4  libffi-3.8.3.tar.gz
8575b74cca8838a36e7a286d478de5d6c7887fde7a8aacc284ee2754e953122e4558bec1c0c833a448220d1dd1977ebc5991a1c289bbe221197b3f713a05bd2f  fix-tests-fortify.patch
5813df66ee7b4f0e0b265821f41cd2fd8b3661054fd93214fc675b46518880cb541046cf0db55714b647b5a3fe534289f0f81be7ee9b5365c0396a4d58146684  test-cls-struct-overaligned.patch
"
