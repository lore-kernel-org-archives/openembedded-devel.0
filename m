Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13655.1797436636817777395
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 16 Dec 2026 07:57:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=WOtblc9U;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: m.felsch@pengutronix.de)
Received: from dude06.red.stw.pengutronix.de (dude06.red.stw.4.pengutronix.de [10.17.1.27])
	(Authenticated sender: relay-from-dude06.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 51DD8205AB1;
	Wed, 16 Dec 2026 16:57:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797436630;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DyxOZRsm0MuJChNNmaA8v4ol2BkkorGBC0jUG851TcE=;
	b=WOtblc9UZy1m0EI1i9Eu8FkuEjaQCZA6viperEpAXjqf2/A7l3D6sLY7HU6eITPxPFqBm4
	O45yYsy68Hee3brPJ72W0GSB7bhkkE6AiWP/8Ppx3ZkGcUobD2CDsb/CrpAJzXO5ca0B/i
	GeeZ/QZHYLhttGG/4T5BnFSLLTqLdHT4x+P9lqWipaAQZcLF6R6IgzFx+2Whug/faQKT2s
	RGBQ+nhnnpwqB6CtQYeDIs2e4VXYu1UzBtI0k6F/zAr5GvH/PNgCXnnQ+EgxP7W8EAwFtK
	asTbpXRSGeM1frGIkOCfZJmWCt42pflbWwr+P+lMz609WIRFhDolIG2GQLXvAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797436630;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DyxOZRsm0MuJChNNmaA8v4ol2BkkorGBC0jUG851TcE=;
	b=aIS9noSIHEvVvx/WWDGQ3kMStJBJi45qy9ZKSxZ8tDacGrhVUIs2xC0EGCPkNh3vGir1d5
	OywlXRtvKNzmuUeAqRuQZj+TH6rJ+6qCq2LV6DuNZoFowzJ5j7amb0Ozts7IxOHfmLjuEm
	alZDSHX7ooLrTbJ4kvVzVlqD0PiJfcmqqBRu6gaZDkOXmPXu4sXm00EVt2JLCQ2Q0PO6W/
	WTXu0kcfmQP1bpY1hnyw5+tnv/ucFf0AupNqWVl6Ox8KHPXUWeCDVXaAR64d9yfH4YkQuX
	Jc6PvdVNgXJqiAgGLl85b0ADEKilg30CE8WPsFRXs5lFKXuCc2icpKWZxfaqow==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude06.red.stw.pengutronix.de smtp.mailfrom=m.felsch@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797436630; a=rsa-sha256;
	cv=none;
	b=KgACq7eawA5XUlneDJE2gWUNqfpaJlzGM5A8YWhHPRq0RVys4pollLENf2jw5MY/kpn3bp
	c5JQosY90ut0+XShO3B49CE8L95Y5zmJKvehqSdVPa1vZ3QjA7iZaif213OrQ1Ulw/8OEC
	GlQxQNfWU5o5zjZeVJjFmtq39LgIaC97skqZ5lGC1wGydO8ZdFruo0Qv3869csGGhZG7nQ
	BNk0ziWhJ566ykUkzUCW3YdEWyThaQKfa8FVkm73ewFyb+Ptp0Sdcu1stdekOWS9EixT92
	W8NAgmET8EvjIRiY8shG1Cs7lCPJ41fSsbuX3nw1TaGjWHIimybXADG7NJzBiw==
Received: from dude06.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude06.red.stw.pengutronix.de (Postfix) with ESMTP id 270D0644A1E;
	Wed, 16 Dec 2026 16:57:10 +0100 (CET)
From: Marco Felsch <m.felsch@pengutronix.de>
Date: Wed, 16 Dec 2026 16:57:04 +0100
Subject: [PATCH 4/4] rsinit: add support for different build types
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-mfe-rsinit-v1-4-08d9b28d87ae@pengutronix.de>
References: <20261216-mfe-rsinit-v1-0-08d9b28d87ae@pengutronix.de>
In-Reply-To: <20261216-mfe-rsinit-v1-0-08d9b28d87ae@pengutronix.de>
To: khem.raj@oss.qualcomm.com
Cc: openembedded-devel@lists.openembedded.org, yocto@pengutronix.de, 
 Marco Felsch <m.felsch@pengutronix.de>
X-Mailer: b4 0.14.2
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 16 Dec 2026 15:57:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134515

Add different build types to support different rsinit integration
requirements.

1) default

* Standard build process: no optimizations, dyn. linked binary, no
  multiconfig required.

2) minimal

* Apply size optimized build configurations. This makes use of nightly
  features. The nightly feature is set locally, so the global
  RUST_CHANNEL can be kept stable.

* This build option would produces static linked binaries in case the
  project uses musl as standard toolchain. In case of glibc the binary
  is still dynamic linked due to missing toolchain support.

3) tiny

* Same as minimal but it pulls in a musl multiconfig to ensure static
  linking while the standard libc is glibc. This option requires a musl
  multiconfig.

Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
---
 meta-initramfs/recipes-core/rsinit/rsinit_0.1.0.bb | 118 +++++++++++++++++++++
 1 file changed, 118 insertions(+)

diff --git a/meta-initramfs/recipes-core/rsinit/rsinit_0.1.0.bb b/meta-initramfs/recipes-core/rsinit/rsinit_0.1.0.bb
index 5c25d4477b1e2215621fa22210b32cada56ee2f1..fd9c5353f1ed0ff532c54015507f888cc1d9f468 100644
--- a/meta-initramfs/recipes-core/rsinit/rsinit_0.1.0.bb
+++ b/meta-initramfs/recipes-core/rsinit/rsinit_0.1.0.bb
@@ -32,3 +32,121 @@ PACKAGECONFIG[usb9pfs] = "--features usb9pfs"
 # cargo installs everything into ${bindir}, which is normally /usr/bin.
 # Not the best choice for the init system, which should reside under /init
 bindir = ""
+
+FILES:${PN} += "/init"
+
+# ---------------------------------------------------------------------------
+# Build variants
+# ---------------------------------------------------------------------------
+# RSINIT_BUILD selects how rsinit is built:
+#
+#   default  No size optimizations.
+#            Build against the active TCLIBC, no size tuning, dynamically
+#            linked.
+#
+#   small    Size optimised build configurations.
+#            Uses nightly features via RUSTC_BOOTSTRAP="1".
+#            Uses [minimal] profile Cargo.toml.
+#            Statically linked if standard TCLIBC == musl else dynamic linked
+#            due to missing toolchain support.
+#
+#   tiny     Same as small, but enforces musl.
+#            If the active TCLIBC == musl it is built in place; otherwise the
+#            build is delegated to the musl multiconfig named in
+#            RSINIT_MUSL_MC.
+#
+# RSINIT_MUSL_MC  Name of the musl multiconfig to delegate to, used by "tiny"
+#                 when the active TCLIBC is not musl. Must appear in
+#                 BBMULTICONFIG. Default "".
+#
+#                 Specified conf/multiconfig/<MC>.conf must set TCLIBC="musl"
+#                 and pin TMPDIR; RSINIT_MC_DEPLOY_DIR is derived from that
+#                 TMPDIR, so keep them in sync.
+# ---------------------------------------------------------------------------
+RSINIT_BUILD ??= "default"
+RSINIT_MUSL_MC ??= ""
+RSINIT_MUSL_MC_DEPLOY_DIR ??= "${TOPDIR}/tmp-${RSINIT_MUSL_MC}/deploy"
+
+RSINIT_MC_DEPLOY_DIR = "${RSINIT_MUSL_MC_DEPLOY_DIR}/images/${MACHINE}/rsinit"
+
+SIZEOPTBUILD = "${@'1' if (d.getVar('RSINIT_BUILD') == 'small' or (d.getVar('RSINIT_BUILD') == 'tiny' and d.getVar('TCLIBC') == 'musl')) else '0'}"
+OVERRIDES .= "${@':sizeopt' if d.getVar('SIZEOPTBUILD') == '1' else ''}"
+
+# NOTE:
+# Fully static linked build requires musl as of now because
+# crt-static-respected is not set for glibc. The fully static link option was
+# added to OE-core by commit: 75409c60e9e6 ("rust: enable fully static linking
+# with TCLIBC=musl").
+RUSTFLAGS:append:sizeopt = " \
+    -C target-feature=+crt-static \
+    -Z location-detail=none \
+    -Z unstable-options \
+    -C panic=immediate-abort \
+    -Z panic_abort_tests \
+    -Z fmt-debug=none \
+"
+
+inherit_defer ${@bb.utils.contains('SIZEOPTBUILD', '1', 'cargo-build-std', '', d)}
+
+CARGO_BUILD_STD:append:sizeopt = " panic_abort"
+CARGO_BUILD_STD_FEATURES:sizeopt = "optimize_for_size"
+RUST_PANIC_STRATEGY:sizeopt = "abort"
+
+CARGO_PROFILE:sizeopt = "minimal"
+
+# A fully static binary has no dynamic section, so the usual link QA does not
+# apply. The libc-musl override can be removed once glibc supports fully static
+# linking as well.
+INSANE_SKIP:${PN}:append:sizeopt:libc-musl = " ldflags textrel"
+
+# deploy is purely the cross-multiconfig hand-off.
+inherit ${@'deploy' if (d.getVar('RSINIT_BUILD') == 'tiny' and d.getVar('RSINIT_MUSL_MC')) else ''}
+
+do_deploy () {
+    install -d ${DEPLOYDIR}/rsinit
+    install -m 0755 ${D}/init ${DEPLOYDIR}/rsinit/init
+}
+
+python () {
+    build = d.getVar('RSINIT_BUILD') or 'default'
+
+    if build not in ('default', 'small', 'tiny'):
+        bb.fatal("rsinit: RSINIT_BUILD is '%s', expected 'default', 'small' or "
+                 "'tiny'." % build)
+
+    if build == 'default':
+        return
+
+    if build == 'small' or d.getVar('TCLIBC') == 'musl':
+        # Compiled right here. do_deploy is only required when another
+        # multiconfig picks the result up, i.e. on the musl side of a
+        # delegated "tiny" build.
+        if build == 'tiny' and d.getVar('RSINIT_MUSL_MC'):
+            bb.build.addtask('do_deploy', '', 'do_install', d)
+        return
+
+    # build == 'tiny' and TCLIBC is not musl: delegate to RSINIT_MUSL_MC.
+    musl_mc = d.getVar('RSINIT_MUSL_MC')
+    if not musl_mc:
+        bb.fatal("rsinit: RSINIT_BUILD is 'tiny' but TCLIBC is not 'musl' and "
+                 "RSINIT_MUSL_MC is empty. Either build against musl directly, "
+                 "point RSINIT_MUSL_MC at a musl multiconfig, or use "
+                 "RSINIT_BUILD = 'small' to link statically against the "
+                 "current TCLIBC.")
+
+    # Build in the musl multiconfig and pull its deploy output in on demand.
+    cur_mc  = d.getVar('BB_CURRENT_MC') or 'default'
+    from_mc = '' if cur_mc == 'default' else cur_mc
+    d.setVarFlag('do_install', 'mcdepends',
+                 'mc:%s:%s:%s:do_deploy' % (from_mc, musl_mc, d.getVar('BPN')))
+
+    # Nothing is compiled here: drop the toolchain dep and the build tasks.
+    d.setVar('DEPENDS', '')
+    bb.build.deltask('do_configure', d)
+    bb.build.deltask('do_compile', d)
+
+    # Repack the prebuilt musl artifact instead of running cargo's do_install.
+    d.setVar('do_install',
+             'install -d ${D}\n'
+             'install -m 0755 ${RSINIT_MC_DEPLOY_DIR}/init ${D}/init\n')
+}

-- 
2.47.3

