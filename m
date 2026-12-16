Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13652.1797436636699826638
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 16 Dec 2026 07:57:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=abtlNiOC;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: m.felsch@pengutronix.de)
Received: from dude06.red.stw.pengutronix.de (dude06.red.stw.4.pengutronix.de [10.17.1.27])
	(Authenticated sender: relay-from-dude06.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 4C1B7205A62;
	Wed, 16 Dec 2026 16:57:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797436630;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rAMGAl4Rv6LtsSogs+cSXB+MOx4XiuHZDsFqCBOOe/4=;
	b=abtlNiOCm38hZY310Yc57eyFa6uKveWtKX4+q/o6Hjat/IPW/1qltP6exj7PmDXifWH8te
	sVvjh9fOR5HqXALJiMe9l/+oQilg/7qb9ggvr+hl1bc1Z3hCSeMVTnC7CmQbMiqU/+XyQJ
	ZOpxdT3yT+2jFDDNtGlCWabxxpgHkxFneCVkQFniKplCfuzwFx5Ipp4P3v6F7ZOFFhLNeK
	vp1YgiO6h59VwRnvn2HVasPZ0og8hoE2PPqpJx4+Ws/LU62wKmXFofXYhSZISBrWxtgVpu
	qJ4f6vLz9BWdHUHUGDxjWmLMe+RqvpKsLRxWXP6wIGXnG3QizvVkkjoCoKt4fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797436630;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rAMGAl4Rv6LtsSogs+cSXB+MOx4XiuHZDsFqCBOOe/4=;
	b=bsYD+dX8u/BdxQ0Y6nTm8Ou4JwKMxJ4S6IqceY6LibA0klI+ach01/wVERZe64NePu90I5
	RROYA0qQk8CtNmX6pJvUCs5caw7mLtAc4AAL4/r7NxehOhsctUk/MXRJbkmcpCOMqhDs5k
	tfozB6kofv9LHRoIox9aF3QJ9hoRsExYKKm/ZPpMHe9GRAJHji+L3L2QusD3o2Ujc8/tQj
	QFAwDNERvlATIxRR2D9Xpl5OkX8jDW6moBhcrH8t+hAn248rI1K7gQjaT7yN6OKaEI8i2E
	17ze6Qg0zmQel47AZ1H6mLBG4GumFJdoNPdt8iD0lgBUn2GlIi5OqmIx5ubXqA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude06.red.stw.pengutronix.de smtp.mailfrom=m.felsch@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797436630; a=rsa-sha256;
	cv=none;
	b=AZdGS9oUf3GlXM37ifGaB2qxVwSf977//GoVYuXsxZkMeoK455UOBYJCJYZpMfmpRrzwTZ
	cNXzJ2cknFRZeRqk7A5nym/035e1+sgQveeFqHOynGBugnwPkB3nPALLAqZOkXNz+M1ifD
	1+uAPowLKBOumxMwnowoU1O7FtA0fq341gpL64/FPs6h+cZtqc4uxHJF4/RXPw1QTJwnYQ
	E7vpDJShinVI53DuSz9s9yqBQuk8PzMcI8FP9l2uUiv/dNmuVYRteenfnshAtXhbtP7HMg
	Dyqt4EhvQi36+d0bDOpBsyOVHbJqVnmaYtgjZ5BW+7OxAWBa/g7U3b+0eJedVg==
Received: from dude06.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude06.red.stw.pengutronix.de (Postfix) with ESMTP id 26CBD64498D;
	Wed, 16 Dec 2026 16:57:10 +0100 (CET)
From: Marco Felsch <m.felsch@pengutronix.de>
Date: Wed, 16 Dec 2026 16:57:03 +0100
Subject: [PATCH 3/4] cargo-build-std: add dedicate class to support Cargo
 -Z build-std builds
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-mfe-rsinit-v1-3-08d9b28d87ae@pengutronix.de>
References: <20261216-mfe-rsinit-v1-0-08d9b28d87ae@pengutronix.de>
In-Reply-To: <20261216-mfe-rsinit-v1-0-08d9b28d87ae@pengutronix.de>
To: khem.raj@oss.qualcomm.com
Cc: openembedded-devel@lists.openembedded.org, yocto@pengutronix.de, 
 Marco Felsch <m.felsch@pengutronix.de>
X-Mailer: b4 0.14.2
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 16 Dec 2026 15:57:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134518

Add a dedicated class to allow rust application to use the 'Cargo -Z
build-std' feature. This features allows applications to rebuild the std
crate with size optimized options e.g. dropping the unwind support. This
can become necessary in size constraint environments or if the boot time
should be reduced.

Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
---
 meta-initramfs/classes/cargo-build-std.bbclass | 55 ++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)

diff --git a/meta-initramfs/classes/cargo-build-std.bbclass b/meta-initramfs/classes/cargo-build-std.bbclass
new file mode 100644
index 0000000000000000000000000000000000000000..6399301ccea0db95c8f8c7627cd5533ab6b1c162
--- /dev/null
+++ b/meta-initramfs/classes/cargo-build-std.bbclass
@@ -0,0 +1,55 @@
+# SPDX-License-Identifier: MIT
+#
+# Copyright (C) 2026 Marco Felsch <yocto@pengutronix.de>
+#
+
+##
+## Purpose:
+## Rebuild the Rust standard library as part of the recipe using cargo's
+## unstable -Z build-std, e.g. to apply the recipe's profile settings or
+## std features to it.
+##
+## The std sources are taken from the rust-src copy staged by rust-native,
+## the crates.io dependencies of std from its vendor directory.
+##
+## To build with the abort panic strategy, add panic_abort to CARGO_BUILD_STD
+## and set RUST_PANIC_STRATEGY = "abort".
+##
+
+inherit cargo_common
+
+# Standard library crates to build (-Z build-std), space separated
+CARGO_BUILD_STD ??= "std"
+
+# Features of the standard library to enable (-Z build-std-features), space
+# separated. These replace cargo's defaults; if empty, the option is omitted
+# and cargo's defaults are used.
+CARGO_BUILD_STD_FEATURES ??= "panic-unwind backtrace"
+
+CARGO_BUILD_FLAGS += "-Z build-std=${@','.join(d.getVar('CARGO_BUILD_STD').split())}"
+CARGO_BUILD_FLAGS += "${@'-Z build-std-features=' + ','.join(d.getVar('CARGO_BUILD_STD_FEATURES').split()) if d.getVar('CARGO_BUILD_STD_FEATURES').split() else ''}"
+
+# Allow -Z options with the stable toolchain. Exported instead of being set in
+# do_compile as other tasks (e.g. cargo_c's do_install) run cargo with
+# CARGO_BUILD_FLAGS as well.
+export RUSTC_BOOTSTRAP = "1"
+
+CARGO_BUILD_STD_VENDOR_DIR = "${STAGING_LIBDIR_NATIVE}/rustlib/src/rust/library/vendor"
+
+# cargo resolves the crates.io dependencies of std through the same source
+# replacement as those of the recipe, so add them to the vendoring directory.
+# Crates already provided by SRC_URI are kept. Links from a previous run are
+# removed first, as the vendored crates change with the toolchain.
+cargo_build_std_link_vendor() {
+	if [ ! -d "${CARGO_BUILD_STD_VENDOR_DIR}" ]; then
+		bbfatal "${CARGO_BUILD_STD_VENDOR_DIR} not found"
+	fi
+
+	find "${CARGO_VENDORING_DIRECTORY}" -maxdepth 1 -lname "${CARGO_BUILD_STD_VENDOR_DIR}/*" -delete
+	for c in "${CARGO_BUILD_STD_VENDOR_DIR}"/*; do
+		dst="${CARGO_VENDORING_DIRECTORY}/$(basename "$c")"
+		[ -e "$dst" ] || ln -s "$c" "$dst"
+	done
+}
+
+do_configure[postfuncs] += "cargo_build_std_link_vendor"

-- 
2.47.3

