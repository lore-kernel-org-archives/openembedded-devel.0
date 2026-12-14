Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.88523.1797289568014336576
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 15:06:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=gCdnSFze;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.51, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-492690dd5daso83762f8f.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 15:06:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797289566; x=1797894366; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2TIDz2CRs5VmgMsWLx50D+VitmAklsxjZg1uwWR6kXI=;
        b=gCdnSFzenLIoeWeJqaxPOswCruaZEig/N3KbTlj/dEN2qR6PaIn78uObUIYqndBAJd
         6h6YnuwxUrar9V0HtP5YayN+x9Np4MFQskhJ1mO6HKsqcpD5QSHnFk0yAlR6LiMiCBcq
         L68pg8UcXGN4KNA50KvygTuEFjwQZFSxX3Gxs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289566; x=1797894366;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=2TIDz2CRs5VmgMsWLx50D+VitmAklsxjZg1uwWR6kXI=;
        b=s+WidGtTZlPF3Po5ihWZ+UR4lZzJsefzv0zpHH7YIm7jXDvJlAny5GaN/IU6FLyOC0
         kvNAax5iAiaAPcKBerz7E6sF9GxpWM3Ywm3k6k5C3aGXH58JlBR96x5i7euVqsVX4LNP
         SeDHSqArkDQkhVuOEY2gvgvDrWoOw3D6GQqxtOrABAQedNpDqxmnUojMNUGdGO8Bzpqu
         9y/YiqbeFPkKidHu8JNTUtIUCfm7bDjthY2S0e5l8cCnFbQRwex5/3oIv1x6S9QgkvwM
         U+wZWg0ugrMYJFcu9dsbsGGZCKYA0lJJw1vK9Ijrk55eAy4z8BcxAK0pvYAHndq1NCn3
         pidQ==
X-Gm-Message-State: AB4q+uGanVROiuLAoMjddTeXEcfUOFhPcRW5R4E+a9xN21/w9neKvNrP
	vMu3BmvXBWkRVjNnXqrwQlB67D8nVJW4h44/sWwJEunqVfKJTdgOqms2r7qWVzskVlNij8ZKN6N
	QTBwWmzM=
X-Gm-Gg: AZFdTZe0htXdiTI7sckYAHs7G8DgxkvDVSfJDTXXhX+X4iQE3vCb/6+f+m1ieyAyN1O
	kNQEDx/GZCCaV+Tczz1Fl6RSVi0D4fYCf1mAL33evnffSgyFVN1dV+loKIORq05wFflvgsYM+BJ
	B1JwIhCnPT3e+xohc2P7x3EIcLZGiLxq0EBMvABqlniNHBxQg3/9SC8tRHHezn7LBaDIEMdw3cz
	oT8QFYhV6hTgLfQ5m8gYt/jeh1NeuT2IWYMK+ewMSHYwkmxeX2lJA5ftBUDSUBht2JM88NS46wO
	asojEmFcwFc2Tz6m+JmTPuyVexjtq6HAHenRy9QFB2m/wQJgm9yDT6vfZX4QzDvGxsw4mhnkU2T
	APHjS5cEnbc++9dFdK50O40rcyN/QFXW8T3ncheMr6U3hJV+ax9FT/v1mr6QRvVkbQZih3vrvdr
	Ire78KQJlbiibJjcOC5LXQrvauY6eEECcmP1Raw+yNuomG1beI7SC/YlOwAoQ0oVxSiX+AWlbTF
	DZoeTFNZUMmhhZKe+lcmSL54c++ufI2x7C3DLpmLPsQilofvrhyDNlQfNQyXbdIp6+rWg1zXPZr
	Vcn0waumtHXIfx1CLmxA2DYNv4zySfCxcNDPvo9c9Vp61E9qE8aZyN1KfpwLKApaSK5HZfRNRzq
	wUjI=
X-Received: by 2002:a05:6000:430c:b0:492:ac00:b3b7 with SMTP id ffacd0b85a97d-4e5587fe309mr13768132f8f.27.1797289566414;
        Mon, 14 Dec 2026 15:06:06 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:4c66:753b:a5ff:9b11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e903dea31asm1187277f8f.27.2026.12.14.15.06.05
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:06:05 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 14/21] meta-oe: Use booleans for boolean variables
Date: Mon, 14 Dec 2026 23:05:33 +0000
Message-ID: <20261214230540.44986-14-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
References: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 23:06:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134448
Content-Type: text/plain; charset="utf-8"

OE-Core now reads CCACHE_DISABLE and INHIBIT_SYSROOT_STRIP with
d.getBool(), which fails for "1", so set them to True.

Also read DEBUG_BUILD and KCONFIG_CONFIG_ENABLE_MENUCONFIG with
d.getBool() and set PTEST_EXPECT_FAILURE with an unquoted boolean to
match how OE-Core now handles them. The old forms still work.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta-oe/recipes-core/images/meta-oe-image-ptest.bb     | 2 +-
 meta-oe/recipes-core/sdbus-c++/sdbus-c++_2.4.0.bb      | 2 +-
 meta-oe/recipes-devtools/jemalloc/jemalloc_5.4.0.bb    | 2 +-
 meta-oe/recipes-devtools/openocd/openocd_git.bb        | 2 +-
 meta-oe/recipes-devtools/perfetto/perfetto.bb          | 2 +-
 meta-oe/recipes-devtools/php/php_8.6.0.bb              | 2 +-
 meta-oe/recipes-extended/etcd/etcd_3.5.7.bb            | 2 +-
 meta-oe/recipes-graphics/lvgl/lv-conf.inc              | 4 ++--
 meta-oe/recipes-support/webkitgtk/webkitgtk3_2.54.4.bb | 4 ++--
 9 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/meta-oe/recipes-core/images/meta-oe-image-ptest.bb b/meta-oe/recipes-core/images/meta-oe-image-ptest.bb
index 0ca99566ca..34d4d11f31 100644
--- a/meta-oe/recipes-core/images/meta-oe-image-ptest.bb
+++ b/meta-oe/recipes-core/images/meta-oe-image-ptest.bb
@@ -41,7 +41,7 @@ PTEST_RUNNER_TIMEOUT:virtclass-mcextend-kernel-selftest = "2400"
 TEST_SUITES = "ping ssh parselogs ptest"
 
 # Sadly at the moment the full set of ptests is not robust enough and sporadically fails in random places
-PTEST_EXPECT_FAILURE = "1"
+PTEST_EXPECT_FAILURE = True
 
 python () {
     if not d.getVar("MCNAME"):
diff --git a/meta-oe/recipes-core/sdbus-c++/sdbus-c++_2.4.0.bb b/meta-oe/recipes-core/sdbus-c++/sdbus-c++_2.4.0.bb
index 5d99353a64..647a08f830 100644
--- a/meta-oe/recipes-core/sdbus-c++/sdbus-c++_2.4.0.bb
+++ b/meta-oe/recipes-core/sdbus-c++/sdbus-c++_2.4.0.bb
@@ -50,4 +50,4 @@ FILES:${PN}-dev += "${bindir}/sdbus-c++-xml2cpp"
 
 RDEPENDS:${PN}-ptest += "${VIRTUAL-RUNTIME_dbus}"
 # It adds -isystem which is spurious, no idea where it gets it from
-CCACHE_DISABLE = "1"
+CCACHE_DISABLE = True
diff --git a/meta-oe/recipes-devtools/jemalloc/jemalloc_5.4.0.bb b/meta-oe/recipes-devtools/jemalloc/jemalloc_5.4.0.bb
index 772cb3ff84..0e4e1d10d5 100644
--- a/meta-oe/recipes-devtools/jemalloc/jemalloc_5.4.0.bb
+++ b/meta-oe/recipes-devtools/jemalloc/jemalloc_5.4.0.bb
@@ -28,7 +28,7 @@ EXTRA_OECONF:append:libc-musl = " --with-jemalloc-prefix=je_"
 # Adding jemalloc version since this recipe is using source code from git tag
 EXTRA_OECONF:append = " --with-version=${PV_LONG} --enable-xmalloc"
 # Enable jemalloc debug build flag if DEBUG_BUILD is enabled
-EXTRA_OECONF:append = " ${@oe.utils.vartrue('DEBUG_BUILD', '--enable-debug=yes', '', d)}"
+EXTRA_OECONF:append = " ${@'--enable-debug=yes' if d.getBool('DEBUG_BUILD') else ''}"
 
 do_install:append() {
 	sed -i -e 's@${STAGING_DIR_HOST}@@g' \
diff --git a/meta-oe/recipes-devtools/openocd/openocd_git.bb b/meta-oe/recipes-devtools/openocd/openocd_git.bb
index 59fe4465c9..13fa570926 100644
--- a/meta-oe/recipes-devtools/openocd/openocd_git.bb
+++ b/meta-oe/recipes-devtools/openocd/openocd_git.bb
@@ -65,4 +65,4 @@ PACKAGECONFIG[remote-bitbang] = "--enable-remote-bitbang,--disable-remote-bitban
 PACKAGECONFIG ??= "sysfsgpio remote-bitbang"
 
 # Can't be built with ccache
-CCACHE_DISABLE = "1"
+CCACHE_DISABLE = True
diff --git a/meta-oe/recipes-devtools/perfetto/perfetto.bb b/meta-oe/recipes-devtools/perfetto/perfetto.bb
index 0f1d1c3d47..ac4833aaca 100644
--- a/meta-oe/recipes-devtools/perfetto/perfetto.bb
+++ b/meta-oe/recipes-devtools/perfetto/perfetto.bb
@@ -58,7 +58,7 @@ DEPENDS += " ninja-native gn-native"
 TOOLCHAIN = "clang"
 COMPATIBLE_HOST = "(i.86|x86_64|aarch64|arm).*-linux*"
 
-CCACHE_DISABLE = "1"
+CCACHE_DISABLE = True
 
 # Some musl hacks gets through compiling it for musl
 # Nullifying -DTEMP_FAILURE_RETRY might be grossest of them
diff --git a/meta-oe/recipes-devtools/php/php_8.6.0.bb b/meta-oe/recipes-devtools/php/php_8.6.0.bb
index 1fa897270e..4c0cc80706 100644
--- a/meta-oe/recipes-devtools/php/php_8.6.0.bb
+++ b/meta-oe/recipes-devtools/php/php_8.6.0.bb
@@ -128,7 +128,7 @@ CFLAGS += " -D_GNU_SOURCE -D_LARGEFILE64_SOURCE -g -DPTYS_ARE_GETPT -DPTYS_ARE_S
 # See https://bugs.php.net/bug.php?id=60109
 CFLAGS += " -DHAVE_LIBDL "
 
-CFLAGS += "${@oe.utils.vartrue('DEBUG_BUILD', '-DXXH_NO_INLINE_HINTS=1', '', d)}"
+CFLAGS += "${@'-DXXH_NO_INLINE_HINTS=1' if d.getBool('DEBUG_BUILD') else ''}"
 
 LDFLAGS += " -ldl "
 LDFLAGS:append:libc-musl = " -lucontext "
diff --git a/meta-oe/recipes-extended/etcd/etcd_3.5.7.bb b/meta-oe/recipes-extended/etcd/etcd_3.5.7.bb
index f0f5985f81..effee3a9bb 100644
--- a/meta-oe/recipes-extended/etcd/etcd_3.5.7.bb
+++ b/meta-oe/recipes-extended/etcd/etcd_3.5.7.bb
@@ -29,7 +29,7 @@ inherit go systemd pkgconfig features_check
 
 # Go based binaries do not handle being stripped
 INHIBIT_PACKAGE_STRIP = "1"
-INHIBIT_SYSROOT_STRIP = "1"
+INHIBIT_SYSROOT_STRIP = True
 
 # network is required by go to get dependent packages
 do_compile[network] = True
diff --git a/meta-oe/recipes-graphics/lvgl/lv-conf.inc b/meta-oe/recipes-graphics/lvgl/lv-conf.inc
index e75f837f9e..995d8c3c9c 100644
--- a/meta-oe/recipes-graphics/lvgl/lv-conf.inc
+++ b/meta-oe/recipes-graphics/lvgl/lv-conf.inc
@@ -5,7 +5,7 @@ DEPENDS += "python3-kconfiglib-native python3-pcpp-native"
 
 SRC_URI += " \
     file://defconfig \
-    ${@oe.utils.vartrue('DEBUG_BUILD', 'file://debug.cfg', '', d)} \
+    ${@'file://debug.cfg' if d.getBool('DEBUG_BUILD') else ''} \
     ${@bb.utils.contains('PACKAGECONFIG', 'drm', 'file://drm.cfg', '', d)} \
     ${@bb.utils.contains('PACKAGECONFIG', 'fbdev', 'file://fbdev.cfg', '', d)} \
     ${@bb.utils.contains('PACKAGECONFIG', 'freetype', 'file://freetype.cfg', '', d)} \
@@ -51,7 +51,7 @@ do_configure() {
 python do_menuconfig() {
     import shutil
 
-    if not bb.utils.to_boolean(d.getVar("KCONFIG_CONFIG_ENABLE_MENUCONFIG")):
+    if not d.getBool("KCONFIG_CONFIG_ENABLE_MENUCONFIG"):
         bb.fatal("do_menuconfig is disabled, please check KCONFIG_CONFIG_ENABLE_MENUCONFIG variable.")
         return
 
diff --git a/meta-oe/recipes-support/webkitgtk/webkitgtk3_2.54.4.bb b/meta-oe/recipes-support/webkitgtk/webkitgtk3_2.54.4.bb
index 370ad613dc..73ae32f70c 100644
--- a/meta-oe/recipes-support/webkitgtk/webkitgtk3_2.54.4.bb
+++ b/meta-oe/recipes-support/webkitgtk/webkitgtk3_2.54.4.bb
@@ -95,7 +95,7 @@ EXTRA_OECMAKE = " \
                  -DPORT=GTK \
                  ${@'-DENABLE_INTROSPECTION=ON' if d.getBool('GI_DATA_ENABLED') else '-DENABLE_INTROSPECTION=OFF'} \
                  ${@'-DENABLE_DOCUMENTATION=ON' if d.getBool('GIDOCGEN_ENABLED') else '-DENABLE_DOCUMENTATION=OFF'} \
-                 ${@oe.utils.vartrue('DEBUG_BUILD', '-DWEBKIT_NO_INLINE_HINTS=ON', '-DWEBKIT_NO_INLINE_HINTS=OFF', d)} \
+                 ${@'-DWEBKIT_NO_INLINE_HINTS=ON' if d.getBool('DEBUG_BUILD') else '-DWEBKIT_NO_INLINE_HINTS=OFF'} \
                  -DENABLE_MINIBROWSER=ON \
                  -DUSE_GTK4=OFF \
                  -DCMAKE_EXPORT_COMPILE_COMMANDS=OFF \
@@ -169,7 +169,7 @@ GI_DATA_ENABLED:libc-musl:armv7a = False
 GI_DATA_ENABLED:libc-musl:armv7ve = False
 
 # Can't be built with ccache
-CCACHE_DISABLE = "1"
+CCACHE_DISABLE = True
 
 do_install:append() {
 	mv ${D}${bindir}/WebKitWebDriver ${D}${bindir}/WebKitWebDriver3
