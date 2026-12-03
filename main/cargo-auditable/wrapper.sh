#!/bin/sh
#
# This wrapper script is for when you cannot use an alias,
# for example with py3-setuptools-rust or maturin
#
# Usage: CARGO=/usr/libexec/cargo-auditable/cargo

/usr/bin/cargo auditable "$@"
