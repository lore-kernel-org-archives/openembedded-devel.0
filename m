Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7991.1797589682696978056
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 02:28:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=XbnEQjy8;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: m.felsch@pengutronix.de)
Received: from dude06.red.stw.pengutronix.de (dude06.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::5c])
	(Authenticated sender: relay-from-dude06.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 5A121205BD1;
	Fri, 18 Dec 2026 11:27:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589678;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gXpiOPx47Zl72F1IX4uqwM/z1ogrg7Vwx/7wWmUpzf0=;
	b=XbnEQjy8dEF8CcoMNbA/+k9n9MQKwH2ik5+MMIKCftgYP/8cz3kmJkiXM3pICYbW6UKaJL
	6xeKQTM37pdSmt7JYjbCu42vwPW5u3C9YORH7wJHzvTFaFvVzsfrCTysxdzRWo5wE2wLJu
	zQf1VKsQMoNzxTnFdNJGsJDi5oflALXS6bcCL+3DOx7VXY3JCpgmSXWY1/C+ZB0M1Ifqbf
	9JZ/WMTh4W/M9ZwIM5x1JasmYFA7aEucUSwdceJiSFw1dZjhqY4GJKh36e4ksjInaKs17N
	LJclad99SXai+fwZ0iT12ok6ShkGOabeijZr0pTjQO8KLJemSGcU8pHnVmjTsw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797589678; a=rsa-sha256;
	cv=none;
	b=D7EbUbC/BRZUtUv8Lsh3lxCqjU0fH/VUjUObdfvmr5sK1BT9gMIHK+9RlcwKp/Ww4MHF7k
	60ycvEQCbgGlpG8XGZUdiwoj0wOEj2kYbk5ue+2hq+rldeRROWUfOgAUEKva0zEThlq1bm
	UllQDb586MSNg4uP46zVArK01q1U3e2f0pQWGzq5aUjNCVgYYCLbOttgcSuhXuFhbicQz8
	FNuMbe6NbRa18+SCYlOgi7GYlsmyQl4YYRz3MsTiZQ+msVjQvoX3sEVO+8d2bjV0MELor0
	XP8TNOnJ6dTZIzjBv5tiF+bLlJIGFEL7r9+joBQBBc1TjdoFMSGEMDvT23yNVg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude06.red.stw.pengutronix.de smtp.mailfrom=m.felsch@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589678;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gXpiOPx47Zl72F1IX4uqwM/z1ogrg7Vwx/7wWmUpzf0=;
	b=T7GbP4TB5rwDasrsLbXt1X1OIvD2APRJWjeOeOL/5FqCY0/xbZo3KURUeKO7Bhapdj3nPS
	BKbtIUMijcyGVpyZJCA/EbF43K3KiruE80PHQoI0Myjg+9t/IYvcT+/k+i88o+pultts5z
	kak7xInIp919CTVYGWa5Ih+Dqa7Ez97thFgC9/kQ+Cd7Z55KxkbK1A8pZdZ5ww1qF8taZr
	UGVgptNjbCwb2lJ0WWd0ccdU3g0FE+NRXkInsBDUSms9RHv/itPY4EBUwFaaml/vqQdsBy
	lRXCzPYIx8hQVh4sY1f2UPGLahTPor0brzvX7w/77mYQZZdPJ9NO/MkV+h39qQ==
Received: from dude06.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude06.red.stw.pengutronix.de (Postfix) with ESMTP id 1B2736443C3;
	Fri, 18 Dec 2026 11:27:58 +0100 (CET)
From: Marco Felsch <m.felsch@pengutronix.de>
Date: Fri, 18 Dec 2026 11:27:59 +0100
Subject: [PATCH v2 5/5] rsinit: rsinit-tiny: add a tiny build configuration
 of rsinit
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-mfe-rsinit-v2-5-0df6905e8b95@pengutronix.de>
References: <20261218-mfe-rsinit-v2-0-0df6905e8b95@pengutronix.de>
In-Reply-To: <20261218-mfe-rsinit-v2-0-0df6905e8b95@pengutronix.de>
To: khem.raj@oss.qualcomm.com
Cc: openembedded-devel@lists.openembedded.org, yocto@pengutronix.de, 
 Marco Felsch <m.felsch@pengutronix.de>
X-Mailer: b4 0.14.2
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 10:28:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134637

The rsinit-tiny package shares the build configuration with
rsinit-small. The only difference is, that rsinit-tiny allows to build
and link the final binary statically with musl even if the standard
TCLIBC is set to glibc. This is achieved by making use of the Yocto
multiconfig (mc) support.

Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
---
 .../recipes-core/rsinit/rsinit-sizeopt.inc         |   2 +-
 meta-initramfs/recipes-core/rsinit/rsinit-small.bb |   6 +-
 meta-initramfs/recipes-core/rsinit/rsinit-tiny.bb  | 101 +++++++++++++++++++++
 meta-initramfs/recipes-core/rsinit/rsinit.bb       |   2 +-
 meta-initramfs/recipes-core/rsinit/rsinit.inc      |   2 +-
 5 files changed, 108 insertions(+), 5 deletions(-)

diff --git a/meta-initramfs/recipes-core/rsinit/rsinit-sizeopt.inc b/meta-initramfs/recipes-core/rsinit/rsinit-sizeopt.inc
index 5a85d4226c4b41f64f0440b2e8beb1f4da2fe59c..1eed2741b9bcbe2d37491dc955e8e594916d04ac 100644
--- a/meta-initramfs/recipes-core/rsinit/rsinit-sizeopt.inc
+++ b/meta-initramfs/recipes-core/rsinit/rsinit-sizeopt.inc
@@ -1,4 +1,4 @@
-# Size optimized build configuration, used by rsinit-small.
+# Size optimized build configuration, shared by rsinit-small and rsinit-tiny.
 # Uses nightly features via RUSTC_BOOTSTRAP and the [minimal] profile of
 # Cargo.toml.
 
diff --git a/meta-initramfs/recipes-core/rsinit/rsinit-small.bb b/meta-initramfs/recipes-core/rsinit/rsinit-small.bb
index d1b438cefa42f72bb2f2356d1cadb2e08d1884b7..ca9ad06cb376a63e41de5286c9e1f71dab7a1dcd 100644
--- a/meta-initramfs/recipes-core/rsinit/rsinit-small.bb
+++ b/meta-initramfs/recipes-core/rsinit/rsinit-small.bb
@@ -1,7 +1,9 @@
 # Size optimized build against the active TCLIBC. Linked statically if TCLIBC
-# is musl, else dynamically due to missing toolchain support.
+# is musl, else dynamically due to missing toolchain support. See rsinit-tiny
+# for a static build with glibc as TCLIBC.
 #
-# The ptests are built with the size optimized settings as well.
+# The ptests are built with the size optimized settings as well, so they also
+# cover rsinit-tiny if TCLIBC is musl.
 
 require rsinit.inc
 require rsinit-sizeopt.inc
diff --git a/meta-initramfs/recipes-core/rsinit/rsinit-tiny.bb b/meta-initramfs/recipes-core/rsinit/rsinit-tiny.bb
new file mode 100644
index 0000000000000000000000000000000000000000..7c50cbb082391f1a84045aeadeb1d423fe0214a9
--- /dev/null
+++ b/meta-initramfs/recipes-core/rsinit/rsinit-tiny.bb
@@ -0,0 +1,101 @@
+# Same as rsinit-small, but always linked statically against musl. If the
+# active TCLIBC is musl it is built in place; otherwise the build is delegated
+# to the musl multiconfig named in RSINIT_MUSL_MC.
+#
+# RSINIT_MUSL_MC  Name of the musl multiconfig to delegate to if the active
+#                 TCLIBC is not musl. Must appear in BBMULTICONFIG and its
+#                 conf/multiconfig/<MC>.conf must set TCLIBC = "musl". The
+#                 recipe is skipped if unset. Default "".
+#
+# RSINIT_MUSL_MC_DEPLOY_DIR  DEPLOY_DIR of the musl multiconfig, from which
+#                 the delegated build picks up the result. Default matches
+#                 TMPDIR = "${TOPDIR}/tmp-${RSINIT_MUSL_MC}". If the musl
+#                 multiconfig deploys elsewhere, rsinit-tiny is skipped there
+#                 and any build that needs it fails with the value to set.
+#
+# No ptests are provided, use rsinit-small with TCLIBC = "musl" instead.
+
+require rsinit.inc
+require rsinit-sizeopt.inc
+
+RSINIT_MUSL_MC ??= ""
+RSINIT_MUSL_MC_DEPLOY_DIR ??= "${TOPDIR}/tmp-${RSINIT_MUSL_MC}/deploy"
+
+RSINIT_MUSL_MC_DEPLOY_DIR_IMAGE = "${RSINIT_MUSL_MC_DEPLOY_DIR}/images/${MACHINE}/${BPN}"
+
+# "1" in the musl multiconfig, which hands the result off via do_deploy.
+RSINIT_HANDOFF = "${@'1' if d.getVar('RSINIT_MUSL_MC') and d.getVar('BB_CURRENT_MC') == d.getVar('RSINIT_MUSL_MC') else ''}"
+
+# Always a static musl binary, also if packaged by a non-musl multiconfig.
+INSANE_SKIP:${PN} += "ldflags textrel"
+
+inherit ${@'deploy' if d.getVar('RSINIT_HANDOFF') else ''}
+
+do_deploy () {
+    install -d ${DEPLOYDIR}/${BPN}
+    install -m 0755 ${D}/init ${DEPLOYDIR}/${BPN}/init
+}
+
+rsinit_install_from_mc () {
+    if [ ! -f ${RSINIT_MUSL_MC_DEPLOY_DIR_IMAGE}/init ]; then
+        bbfatal "${RSINIT_MUSL_MC_DEPLOY_DIR_IMAGE}/init not found. Make sure the musl multiconfig '${RSINIT_MUSL_MC}' uses the same MACHINE."
+    fi
+    install -d ${D}
+    install -m 0755 ${RSINIT_MUSL_MC_DEPLOY_DIR_IMAGE}/init ${D}/init
+}
+
+python () {
+    musl_mc = d.getVar('RSINIT_MUSL_MC')
+    pn = d.getVar('PN')
+
+    # Configuration errors skip the recipe instead of failing the parse, so
+    # they only fail builds that actually need rsinit-tiny.
+    if d.getVar('RSINIT_HANDOFF'):
+        if d.getVar('TCLIBC') != 'musl':
+            raise bb.parse.SkipRecipe("RSINIT_MUSL_MC is '%s', but TCLIBC of "
+                                      "that multiconfig is '%s'. Set TCLIBC "
+                                      "= \"musl\" in conf/multiconfig/%s.conf."
+                                      % (musl_mc, d.getVar('TCLIBC'), musl_mc))
+
+        # The other multiconfig can't know where this one deploys to and
+        # reads from RSINIT_MUSL_MC_DEPLOY_DIR instead, so make sure both
+        # agree. Otherwise it would fail or pick up a stale init.
+        mc_deploy_dir = os.path.normpath(d.getVar('RSINIT_MUSL_MC_DEPLOY_DIR'))
+        deploy_dir = os.path.normpath(d.getVar('DEPLOY_DIR'))
+        if mc_deploy_dir != deploy_dir:
+            raise bb.parse.SkipRecipe("multiconfig '%s' deploys to '%s', but "
+                                      "RSINIT_MUSL_MC_DEPLOY_DIR is '%s'. Set "
+                                      "RSINIT_MUSL_MC_DEPLOY_DIR = \"%s\" in "
+                                      "local.conf."
+                                      % (musl_mc, deploy_dir, mc_deploy_dir,
+                                         deploy_dir))
+
+        bb.build.addtask('do_deploy', '', 'do_install', d)
+        return
+
+    # Built in place.
+    if d.getVar('TCLIBC') == 'musl':
+        return
+
+    # TCLIBC is not musl: delegate to RSINIT_MUSL_MC.
+    if not musl_mc:
+        raise bb.parse.SkipRecipe("TCLIBC is not musl and RSINIT_MUSL_MC is "
+                                  "not set. Point RSINIT_MUSL_MC at a musl "
+                                  "multiconfig or use rsinit-small.")
+
+    # Build in the musl multiconfig and pull its deploy output in. The
+    # default multiconfig is named '' ('default' with older bitbake).
+    cur_mc = d.getVar('BB_CURRENT_MC') or ''
+    if cur_mc == 'default':
+        cur_mc = ''
+    d.setVarFlag('do_install', 'mcdepends',
+                 'mc:%s:%s:%s:do_deploy' % (cur_mc, musl_mc, pn))
+
+    # Nothing is compiled here: drop the toolchain dep and the build tasks.
+    d.setVar('DEPENDS', '')
+    bb.build.deltask('do_configure', d)
+    bb.build.deltask('do_compile', d)
+
+    # Repack the prebuilt musl artifact instead of running cargo's do_install.
+    d.setVar('do_install', 'rsinit_install_from_mc\n')
+}
diff --git a/meta-initramfs/recipes-core/rsinit/rsinit.bb b/meta-initramfs/recipes-core/rsinit/rsinit.bb
index 8f7b2ce389780c9f6210884123b604fb1ba8e524..d749fdca063926e6da2fc54eb356a040f0b7810d 100644
--- a/meta-initramfs/recipes-core/rsinit/rsinit.bb
+++ b/meta-initramfs/recipes-core/rsinit/rsinit.bb
@@ -1,5 +1,5 @@
 # Default build: no size optimizations, linked dynamically against the active
-# TCLIBC. See rsinit-small for size optimized variant.
+# TCLIBC. See rsinit-small and rsinit-tiny for size optimized variants.
 
 require rsinit.inc
 
diff --git a/meta-initramfs/recipes-core/rsinit/rsinit.inc b/meta-initramfs/recipes-core/rsinit/rsinit.inc
index dc290954e1b3ec566ce4272f92c8bd3a939204e1..1592f741bb7dcd911ecb042831e44032dd600656 100644
--- a/meta-initramfs/recipes-core/rsinit/rsinit.inc
+++ b/meta-initramfs/recipes-core/rsinit/rsinit.inc
@@ -37,4 +37,4 @@ PACKAGECONFIG[usb9pfs] = "--features usb9pfs"
 bindir = ""
 
 # All variants install /init
-RCONFLICTS:${PN} = "${@' '.join(p for p in ['rsinit', 'rsinit-small'] if p != d.getVar('PN'))}"
+RCONFLICTS:${PN} = "${@' '.join(p for p in ['rsinit', 'rsinit-small', 'rsinit-tiny'] if p != d.getVar('PN'))}"

-- 
2.47.3

