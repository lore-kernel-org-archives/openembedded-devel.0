Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7853.1797589680221676759
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 02:28:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=OJh5A4Mf;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: m.felsch@pengutronix.de)
Received: from dude06.red.stw.pengutronix.de (dude06.red.stw.4.pengutronix.de [10.17.1.27])
	(Authenticated sender: relay-from-dude06.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 421FB205BCF;
	Fri, 18 Dec 2026 11:27:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589678;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9Kc2Ya8BM36pdRL+y4Bpo0Iwp/YF538H4hTZM6KmI3s=;
	b=OJh5A4MfNnWxyz4VEtEAP0C/6CkkK9WtSY90fHy9k27S0/LE/6euMRIIb15FIvobybQoEB
	Lf/KfGxaMyaGCkj5QSSWyWc6n0wbWp3sFCyDq7MYO0I55nSdjle0xRzzJoHwtk7c9VyO1n
	mRlZikMg1TQKYf2XgC7SJyYB7ivVHaYZnVybh+PbXNSPwn6yKzBclxL7vzcUf5ArKXhSEc
	QyzKlzNa5BffXMwjARfBWhdwkI6+lYjkZHSVPRorL6a0xcBZU/ZYxpUG9KmhoVU9AexeIX
	EPsfjNXQ76QamY7LNX4TZDzq2dOiH6IgPEcWc0mmFaK3qA6lByWd9TInAviLng==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797589678; a=rsa-sha256;
	cv=none;
	b=Y+QmfPxZgocUB52kiapXzFmS1mODszDmX4iFTpDd9DT8AsefXVEeqGRgOK1yb1ypLXriXb
	0ShCc3y6wz51Gzdb3ouVpKsxLUROOId3Fun52pT4goNk7t7Cs8MNPEUoAnurSjZpSRG5Yq
	Twn+/SEK9AqW/FAI0GkQlHXl7pB+poi5yM+NJbg95jKBGghq0I31+qKfoMjUZI9ap8WSfE
	XZqYS4gsZIniSplY0J4FkePEYb02TKlM3nwgttP8upr7jYSVyOgXxtYYICJkfIbQLZz9lz
	gbLEjO4hxQCqD2tMM2SCoPw3CIuMx/NmAw7AUy7xDqg/fPksKr+1AZhYB1/AkA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude06.red.stw.pengutronix.de smtp.mailfrom=m.felsch@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589678;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9Kc2Ya8BM36pdRL+y4Bpo0Iwp/YF538H4hTZM6KmI3s=;
	b=Zm30VYluQyICa5KUngIu2vu52V7Gqe6xI82gKYIeM4x3rrpJwaQ66lns95ZmWgdSNXcCk6
	DwjPFJdPMuMQRWx6PHqwlT3fipoma4AHK6KAgpAnrmaX83wvBMDLESrjEqvxIr+UdgiSlH
	07b9Na/0KNfbLgVXbipvykPkh6Xowxj9PRpEKLdxosdRsGcrd0rl9zgczzJr6C9/dbT8iz
	KKfUBNoCQ+NlEnv+is618Aexk7zQwqw3OhUbG3IY0edLXAykAu94Kb4kBN/JbJZcX6mYLJ
	Da0y2n9HSar+riVwTR93l3LtZ8xluyLh2E0uZZiTXghMciVO4f2mPQFSW/MGwg==
Received: from dude06.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude06.red.stw.pengutronix.de (Postfix) with ESMTP id 1AE44643DAB;
	Fri, 18 Dec 2026 11:27:58 +0100 (CET)
From: Marco Felsch <m.felsch@pengutronix.de>
Date: Fri, 18 Dec 2026 11:27:58 +0100
Subject: [PATCH v2 4/5] rsinit: add rsinit-small size optimized build
 version of rsinit
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-mfe-rsinit-v2-4-0df6905e8b95@pengutronix.de>
References: <20261218-mfe-rsinit-v2-0-0df6905e8b95@pengutronix.de>
In-Reply-To: <20261218-mfe-rsinit-v2-0-0df6905e8b95@pengutronix.de>
To: khem.raj@oss.qualcomm.com
Cc: openembedded-devel@lists.openembedded.org, yocto@pengutronix.de, 
 Marco Felsch <m.felsch@pengutronix.de>
X-Mailer: b4 0.14.2
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 10:28:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134635

This is the first of two size optimized build versions. It uses the
current selected TCLIBC and applies build options to reduce the final
binary size.

The build options require the Rust nightly channel which is enabled
locally via RUSTC_BOOTSTRAP = "1".

The build options are bundled in rsinit-sizeopt.inc to be shareable with
a 3rd build option.

Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
---
 .../recipes-core/rsinit/rsinit-sizeopt.inc         | 60 ++++++++++++++++++++++
 meta-initramfs/recipes-core/rsinit/rsinit-small.bb |  9 ++++
 meta-initramfs/recipes-core/rsinit/rsinit.bb       |  2 +-
 meta-initramfs/recipes-core/rsinit/rsinit.inc      |  3 ++
 4 files changed, 73 insertions(+), 1 deletion(-)

diff --git a/meta-initramfs/recipes-core/rsinit/rsinit-sizeopt.inc b/meta-initramfs/recipes-core/rsinit/rsinit-sizeopt.inc
new file mode 100644
index 0000000000000000000000000000000000000000..5a85d4226c4b41f64f0440b2e8beb1f4da2fe59c
--- /dev/null
+++ b/meta-initramfs/recipes-core/rsinit/rsinit-sizeopt.inc
@@ -0,0 +1,60 @@
+# Size optimized build configuration, used by rsinit-small.
+# Uses nightly features via RUSTC_BOOTSTRAP and the [minimal] profile of
+# Cargo.toml.
+
+# NOTE:
+# Fully static linked build requires musl as of now because
+# crt-static-respected is not set for glibc. The fully static link option was
+# added to OE-core by commit: 75409c60e9e6 ("rust: enable fully static linking
+# with TCLIBC=musl").
+RUSTFLAGS:append = " \
+    -C target-feature=+crt-static \
+    -Z location-detail=none \
+    -Z unstable-options \
+    -C panic=immediate-abort \
+    -Z panic_abort_tests \
+    -Z fmt-debug=none \
+"
+
+# Rebuild the Rust standard library with the size optimized profile and std
+# features using cargo's unstable -Z build-std. The std sources are taken from
+# the rust-src copy staged by rust-native, the crates.io dependencies of std
+# from its vendor directory.
+CARGO_BUILD_FLAGS:append = " \
+    -Z build-std=std,panic_abort \
+    -Z build-std-features=optimize_for_size \
+"
+RUST_PANIC_STRATEGY = "abort"
+
+# Allow -Z options with the stable toolchain. Exported instead of being set in
+# do_compile as other tasks (e.g. do_compile_ptest_cargo) run cargo with
+# CARGO_BUILD_FLAGS as well.
+export RUSTC_BOOTSTRAP = "1"
+
+RSINIT_STD_VENDOR_DIR = "${STAGING_LIBDIR_NATIVE}/rustlib/src/rust/library/vendor"
+
+# cargo resolves the crates.io dependencies of std through the same source
+# replacement as those of the recipe, so add them to the vendoring directory.
+# Crates already provided by SRC_URI are kept. Links from a previous run are
+# removed first, as the vendored crates change with the toolchain.
+rsinit_link_std_vendor() {
+    if [ ! -d "${RSINIT_STD_VENDOR_DIR}" ]; then
+        bbfatal "${RSINIT_STD_VENDOR_DIR} not found"
+    fi
+
+    find "${CARGO_VENDORING_DIRECTORY}" -maxdepth 1 -lname "${RSINIT_STD_VENDOR_DIR}/*" -delete
+    for c in "${RSINIT_STD_VENDOR_DIR}"/*; do
+        dst="${CARGO_VENDORING_DIRECTORY}/$(basename "$c")"
+        [ -e "$dst" ] || ln -s "$c" "$dst"
+    done
+}
+
+do_configure[postfuncs] += "rsinit_link_std_vendor"
+
+CARGO_PROFILE = "minimal"
+
+# A fully static binary has no dynamic section, so the usual link QA does not
+# apply. The libc-musl override can be removed once glibc supports fully static
+# linking as well.
+INSANE_SKIP:${PN}:append:libc-musl = " ldflags textrel"
+INSANE_SKIP:${PN}-ptest:append:libc-musl = " ldflags textrel"
diff --git a/meta-initramfs/recipes-core/rsinit/rsinit-small.bb b/meta-initramfs/recipes-core/rsinit/rsinit-small.bb
new file mode 100644
index 0000000000000000000000000000000000000000..d1b438cefa42f72bb2f2356d1cadb2e08d1884b7
--- /dev/null
+++ b/meta-initramfs/recipes-core/rsinit/rsinit-small.bb
@@ -0,0 +1,9 @@
+# Size optimized build against the active TCLIBC. Linked statically if TCLIBC
+# is musl, else dynamically due to missing toolchain support.
+#
+# The ptests are built with the size optimized settings as well.
+
+require rsinit.inc
+require rsinit-sizeopt.inc
+
+inherit ptest-cargo
diff --git a/meta-initramfs/recipes-core/rsinit/rsinit.bb b/meta-initramfs/recipes-core/rsinit/rsinit.bb
index c6350546b099af50a40e3ae0fa0e40d8d60c9f19..8f7b2ce389780c9f6210884123b604fb1ba8e524 100644
--- a/meta-initramfs/recipes-core/rsinit/rsinit.bb
+++ b/meta-initramfs/recipes-core/rsinit/rsinit.bb
@@ -1,5 +1,5 @@
 # Default build: no size optimizations, linked dynamically against the active
-# TCLIBC.
+# TCLIBC. See rsinit-small for size optimized variant.
 
 require rsinit.inc
 
diff --git a/meta-initramfs/recipes-core/rsinit/rsinit.inc b/meta-initramfs/recipes-core/rsinit/rsinit.inc
index 23b103493ad0736c4d1e3484c1f59fc5f6e8082a..dc290954e1b3ec566ce4272f92c8bd3a939204e1 100644
--- a/meta-initramfs/recipes-core/rsinit/rsinit.inc
+++ b/meta-initramfs/recipes-core/rsinit/rsinit.inc
@@ -35,3 +35,6 @@ PACKAGECONFIG[usb9pfs] = "--features usb9pfs"
 # cargo installs everything into ${bindir}, which is normally /usr/bin.
 # Not the best choice for the init system, which should reside under /init
 bindir = ""
+
+# All variants install /init
+RCONFLICTS:${PN} = "${@' '.join(p for p in ['rsinit', 'rsinit-small'] if p != d.getVar('PN'))}"

-- 
2.47.3

