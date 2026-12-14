Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.88548.1797289564488322909
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 15:06:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=XbJC74FJ;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.46, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so1072835e9.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 15:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797289563; x=1797894363; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vk25dx2wcbCaBiX1J7BJuU7Fg4ympK39wKvu3FUXemg=;
        b=XbJC74FJ2DbLkSV++XUH80J/pHj+/TkTAySvwPoeFRUDD2ORlSUa5yESukAbzVkwH8
         JTZA4AyCm3j1GkZ4GxOfaD6pi35l29pfrg+abxIR9qUsRkDj4RYDG7s+A3DI4RMCgjUj
         dUbESOfWjOKRYxGTFbUkX1ghPWTZioWeHxGCs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289563; x=1797894363;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vk25dx2wcbCaBiX1J7BJuU7Fg4ympK39wKvu3FUXemg=;
        b=IV1qFigH31A0us4xZs6mdfvi6LxGNS+DZOxb3rZC6WzXM8jLbbl8HzGn5sE3kFNNqI
         nmsBbRd/9IMKZsOk/NP1UqEB7feW0+uAh1QjwyR0u4553+LgV5Zhd1Gn5UaREiZLjsxn
         EhJz084tkNrS0EQMEZu9ycXzK1KmTurvjGnXVknwhbbwM0GQV8cm3aV37+TRmlEGlkyh
         5ggps1zcAsi0aeQH/NzL64BEHo9b8BxmBPaByOEtxTs8tyHzIWIA3yKecq0rFQZ8Cupm
         pynmfh0sSdM8L2iCX602Zd3sUe0u5yueUbjByUzeFU2l6KxL7LOGcQqopcOfaeU4839o
         Jumg==
X-Gm-Message-State: APuU4Z/K0LCoZu06c+6UoMqXsa9e4hfbb6fmZ/yCK68OMpMy1yaZMdJ+
	6WfxfTpR6zN78HwZ2NkEQcIWfqxkhGEYMFNV3j/8CzUhe+JzQbi2YdtrhmeKtkPqF/1WBgMiNlx
	kdOk9VNM=
X-Gm-Gg: AZFdTZcawQzkwC2+AZQZE4WnRe3EPNDwbwzVHQZfUAPgo4xW/J3GsXLSoQhd5Z8fVgz
	hd+hynv8CNiPbEvNW6CoL44ub3WwDO7bfK0+g6e3QYhcT25XYvBD2zc6Z0vSwcYjxS0Xy7kmlTy
	2kJI3Ts2nhx2Le6qQuFJ1n0SbXdkP4mH40fFSJKHcZPEW2VYqZfz5QdnbXUVdu6mIxh2xG2GPRq
	P1wB2NwW5+rB5uxZKnipq3stBBy3zJ4/SiEp3zEWCGdfRitNRlSEY7FacBqp6xP483LrnYRH6b+
	qrvEtTZoyxQGADJTl3zF5WoeXVnEXbRE6tfGpDyV/3RBrr/2c/UgrxpkNEg2RkN58Dpm2Pid0B8
	cq5cuN0C3OsCUAIVD/ab8DPMYrjiZsRaVSDOspS4cxs6x8Lf6OKSL9Cxv6WHjTsBoOhhiI7xuFm
	Pg0nGta3rvYSdzKh9RAVvTw3uf0JsTDlYAw8Kbn5UOkJXcdED1hN3U6BfBcw2waANDYZjbmkgT0
	M5gpO5MiWZUb4SwsZkgmSlXecuT0Zk0E7lguszlJSDmacj6QhwZlwBQmlKkmyLNIv5JL7bXjLwC
	w9X3FC+AF9uf8SYtYF8irXz48ieHnc3gU4KKdrHnqQaxvZb/G6a2KvL2CQ==
X-Received: by 2002:a05:600c:3b93:b0:4bc:39e5:cdd1 with SMTP id 5b1f17b1804b1-4bd8c2d978dmr2574695e9.5.1797289562809;
        Mon, 14 Dec 2026 15:06:02 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:4c66:753b:a5ff:9b11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e903dea31asm1187277f8f.27.2026.12.14.15.06.01
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:06:02 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 12/21] meta-oe: Use booleans for task and variable flags
Date: Mon, 14 Dec 2026 23:05:31 +0000
Message-ID: <20261214230540.44986-12-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
References: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 23:06:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134446
Content-Type: text/plain; charset="utf-8"

BitBake now reads the noexec, nostamp, network, fakeroot, export and
unexport flags with getBoolFlag() and fails to parse when they hold
anything other than True or False, so "1" is now an error:

  BoolValueError: Variable do_configure[noexec] should hold a boolean
  value and must be set to True or False, it is set to '1'

Set them to True instead.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta-oe/classes/fitimage.bbclass                       |  6 +++---
 meta-oe/classes/panel-mipi-dbi.bbclass                 |  2 +-
 meta-oe/classes/scancode.bbclass                       |  2 +-
 meta-oe/classes/signing.bbclass                        |  2 +-
 .../recipes-benchmark/coremark-pro/coremark-pro_git.bb |  2 +-
 meta-oe/recipes-benchmark/coremark/coremark_git.bb     |  2 +-
 meta-oe/recipes-benchmark/unixbench/unixbench_6.0.1.bb |  2 +-
 meta-oe/recipes-core/images/meta-oe-image-ptest-all.bb |  2 +-
 meta-oe/recipes-core/toybox/toybox-inittab_0.8.2.bb    |  4 ++--
 meta-oe/recipes-devtools/cloc/cloc_2.12.bb             |  4 ++--
 .../lua-std-normalize/lua-std-normalize_5.1.bb         |  4 ++--
 meta-oe/recipes-devtools/makeself/makeself_2.7.1.bb    |  4 ++--
 .../nlohmann-fifo/nlohmann-fifo_git.bb                 |  2 +-
 .../tree-sitter/tree-sitter-grammar.inc                |  2 +-
 meta-oe/recipes-extended/etcd/etcd_3.5.7.bb            |  2 +-
 .../inputattach-config/inputattach-config.bb           |  4 ++--
 meta-oe/recipes-extended/wipe/wipe_0.24.bb             |  2 +-
 meta-oe/recipes-gnome/gnome-themes/adw-gtk3_6.5.bb     |  4 ++--
 meta-oe/recipes-graphics/lvgl/lv-conf.inc              |  2 +-
 .../panel-mipi-dbi/panel-mipi-dbi-native_git.bb        |  4 ++--
 .../recipes-graphics/ttf-fonts/ttf-noto-emoji_2.057.bb |  2 +-
 meta-oe/recipes-graphics/vk-gl-cts/khronos-cts.inc     |  4 ++--
 meta-oe/recipes-kernel/blktests/blktests.bb            |  2 +-
 .../whisper-cpp/whisper-models_20241029.bb             |  4 ++--
 .../spectre-meltdown-checker_26.36.0913490.bb          |  2 +-
 meta-oe/recipes-support/gnulib/gnulib_202607.bb        | 10 +++++-----
 .../recipes-support/libosinfo/osinfo-db_20260812.bb    |  2 +-
 meta-oe/recipes-support/libusbgx/libusbgx-config.bb    |  4 ++--
 .../memory-control-config/memory-control-config_1.0.bb |  4 ++--
 meta-oe/recipes-support/minini/minini_1.5.bb           |  2 +-
 meta-oe/recipes-support/pidgin/pidgin_2.14.14.bb       |  2 +-
 meta-oe/recipes-support/smarty/smarty_5.9.1.bb         |  4 ++--
 meta-oe/recipes-support/tree/tree_2.3.2.bb             |  2 +-
 .../recipes-support/unicode-ucd/unicode-ucd_18.0.0.bb  |  2 +-
 meta-oe/recipes-support/uthash/uthash_2.4.0.bb         |  2 +-
 35 files changed, 53 insertions(+), 53 deletions(-)

diff --git a/meta-oe/classes/fitimage.bbclass b/meta-oe/classes/fitimage.bbclass
index 703ae4d6d5..2cdc930ee6 100644
--- a/meta-oe/classes/fitimage.bbclass
+++ b/meta-oe/classes/fitimage.bbclass
@@ -76,9 +76,9 @@ LICENSE ?= "MIT"
 
 inherit deploy kernel-artifact-names image-artifact-names kernel-arch nopackages
 
-do_patch[noexec] = "1"
-do_compile[noexec] = "1"
-do_install[noexec] = "1"
+do_patch[noexec] = True
+do_compile[noexec] = True
+do_install[noexec] = True
 deltask do_populate_sysroot
 
 INHIBIT_DEFAULT_DEPS = "1"
diff --git a/meta-oe/classes/panel-mipi-dbi.bbclass b/meta-oe/classes/panel-mipi-dbi.bbclass
index 7ceebc72e0..126c4706e7 100644
--- a/meta-oe/classes/panel-mipi-dbi.bbclass
+++ b/meta-oe/classes/panel-mipi-dbi.bbclass
@@ -31,7 +31,7 @@ DEPENDS = "panel-mipi-dbi-native"
 
 PANEL_FIRMWARE_BIN ?= "${@d.getVar('PANEL_FIRMWARE').removesuffix('.txt')}.bin"
 
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
 do_compile () {
     mipi-dbi-cmd \
diff --git a/meta-oe/classes/scancode.bbclass b/meta-oe/classes/scancode.bbclass
index e0f0dbca40..fb33fcdb38 100644
--- a/meta-oe/classes/scancode.bbclass
+++ b/meta-oe/classes/scancode.bbclass
@@ -31,5 +31,5 @@ do_scancode_oss() {
 }
 
 do_scancode_oss[recrdeptask] = "do_scancode_oss do_scancode"
-do_scancode_oss[nostamp] = "1"
+do_scancode_oss[nostamp] = True
 addtask do_scancode_oss after do_scancode
diff --git a/meta-oe/classes/signing.bbclass b/meta-oe/classes/signing.bbclass
index 431ceab8e3..e8effcd5c7 100644
--- a/meta-oe/classes/signing.bbclass
+++ b/meta-oe/classes/signing.bbclass
@@ -62,7 +62,7 @@ def signing_class_prepare(d):
     def export(role, k, v):
         k = k % (role, )
         d.setVar(k, v)
-        d.setVarFlag(k, "export", "1")
+        d.setVarFlag(k, "export", True)
 
     roles = set()
     roles |= (d.getVarFlags("SIGNING_PKCS11_URI") or {}).keys()
diff --git a/meta-oe/recipes-benchmark/coremark-pro/coremark-pro_git.bb b/meta-oe/recipes-benchmark/coremark-pro/coremark-pro_git.bb
index fde4303201..545cc45e09 100644
--- a/meta-oe/recipes-benchmark/coremark-pro/coremark-pro_git.bb
+++ b/meta-oe/recipes-benchmark/coremark-pro/coremark-pro_git.bb
@@ -20,7 +20,7 @@ inherit pkgconfig
 INSANE_SKIP:${PN} += "buildpaths"
 INSANE_SKIP:${PN}-dbg += "buildpaths"
 
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
 TARGET_CC_ARCH += "${LDFLAGS}"
 
diff --git a/meta-oe/recipes-benchmark/coremark/coremark_git.bb b/meta-oe/recipes-benchmark/coremark/coremark_git.bb
index ff16b0421f..39beebe468 100644
--- a/meta-oe/recipes-benchmark/coremark/coremark_git.bb
+++ b/meta-oe/recipes-benchmark/coremark/coremark_git.bb
@@ -13,7 +13,7 @@ UPSTREAM_CHECK_COMMITS = "1"
 
 inherit pkgconfig
 
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
 TARGET_CC_ARCH += "${LDFLAGS}"
 
diff --git a/meta-oe/recipes-benchmark/unixbench/unixbench_6.0.1.bb b/meta-oe/recipes-benchmark/unixbench/unixbench_6.0.1.bb
index 47b7eb5e80..26a3674313 100644
--- a/meta-oe/recipes-benchmark/unixbench/unixbench_6.0.1.bb
+++ b/meta-oe/recipes-benchmark/unixbench/unixbench_6.0.1.bb
@@ -12,7 +12,7 @@ SRCREV = "e949d4402f76b4bc9b7b114418faace882f0ef12"
 
 UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
 
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
 RDEPENDS:${PN} += " \
     perl \
diff --git a/meta-oe/recipes-core/images/meta-oe-image-ptest-all.bb b/meta-oe/recipes-core/images/meta-oe-image-ptest-all.bb
index e8e1750b0e..c29ea3c2e3 100644
--- a/meta-oe/recipes-core/images/meta-oe-image-ptest-all.bb
+++ b/meta-oe/recipes-core/images/meta-oe-image-ptest-all.bb
@@ -11,7 +11,7 @@ require conf/include/ptest-packagelists-meta-oe.inc
 # Include the full set of ptests
 PTESTS_META_OE = "${PTESTS_FAST_META_OE} ${PTESTS_SLOW_META_OE}"
 
-do_testimage[noexec] = "1"
+do_testimage[noexec] = True
 do_testimage[depends] = "${@' '.join(['meta-oe-image-ptest-'+x+':do_testimage' for x in d.getVar('PTESTS_META_OE').split()])}"
 
 do_build[depends] = "${@' '.join(['meta-oe-image-ptest-'+x+':do_build' for x in d.getVar('PTESTS_META_OE').split()])}"
diff --git a/meta-oe/recipes-core/toybox/toybox-inittab_0.8.2.bb b/meta-oe/recipes-core/toybox/toybox-inittab_0.8.2.bb
index 4cad7dce11..cca3444ad4 100644
--- a/meta-oe/recipes-core/toybox/toybox-inittab_0.8.2.bb
+++ b/meta-oe/recipes-core/toybox/toybox-inittab_0.8.2.bb
@@ -27,7 +27,7 @@ PACKAGECONFIG[getty] = "\
     enable_getty \
 "
 
-do_patch[noexec] = "1"
+do_patch[noexec] = True
 
 do_configure() {
 	# copy over files now to have a fresh start on each config
@@ -45,7 +45,7 @@ do_configure() {
 	done
 }
 
-do_compile[noexec] = "1"
+do_compile[noexec] = True
 
 do_install() {
 	install -d ${D}${sysconfdir}
diff --git a/meta-oe/recipes-devtools/cloc/cloc_2.12.bb b/meta-oe/recipes-devtools/cloc/cloc_2.12.bb
index 3717857a9f..55162d3f29 100644
--- a/meta-oe/recipes-devtools/cloc/cloc_2.12.bb
+++ b/meta-oe/recipes-devtools/cloc/cloc_2.12.bb
@@ -10,8 +10,8 @@ SRCREV = "59b2a2725fcd39c18e5680df419e862e7c699967"
 UPSTREAM_CHECK_URI = "https://github.com/AlDanial/${BPN}/releases"
 UPSTREAM_CHECK_REGEX = "(?P<pver>\d+(\.\d+)+)"
 
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True
 
 do_install() {
     install -D -m 0755 ${S}/cloc ${D}${bindir}/cloc
diff --git a/meta-oe/recipes-devtools/lua-std-normalize/lua-std-normalize_5.1.bb b/meta-oe/recipes-devtools/lua-std-normalize/lua-std-normalize_5.1.bb
index b764685f3b..8049de6604 100644
--- a/meta-oe/recipes-devtools/lua-std-normalize/lua-std-normalize_5.1.bb
+++ b/meta-oe/recipes-devtools/lua-std-normalize/lua-std-normalize_5.1.bb
@@ -15,8 +15,8 @@ LUA_VERSION = "5.5"
 
 inherit allarch
 
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True
 
 do_install() {
     install -d ${D}${datadir}/lua/${LUA_VERSION}/std/normalize
diff --git a/meta-oe/recipes-devtools/makeself/makeself_2.7.1.bb b/meta-oe/recipes-devtools/makeself/makeself_2.7.1.bb
index 1deb59587e..9e79cb850f 100644
--- a/meta-oe/recipes-devtools/makeself/makeself_2.7.1.bb
+++ b/meta-oe/recipes-devtools/makeself/makeself_2.7.1.bb
@@ -15,8 +15,8 @@ SRC_URI = "\
 SRCREV = "3815292f7359a4ccab8e27bdbe8a844947c51e4c"
 
 
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True
 
 do_install() {
     install -d ${D}${bindir}
diff --git a/meta-oe/recipes-devtools/nlohmann-fifo/nlohmann-fifo_git.bb b/meta-oe/recipes-devtools/nlohmann-fifo/nlohmann-fifo_git.bb
index db01593a1d..1823db2ea1 100644
--- a/meta-oe/recipes-devtools/nlohmann-fifo/nlohmann-fifo_git.bb
+++ b/meta-oe/recipes-devtools/nlohmann-fifo/nlohmann-fifo_git.bb
@@ -18,7 +18,7 @@ UPSTREAM_CHECK_COMMITS = "1"
 RDEPENDS:${PN}-dev = ""
 
 # The upstream Makefile only builds the unit test, against the removed Catch
-do_compile[noexec] = "1"
+do_compile[noexec] = True
 
 BBCLASSEXTEND = "native nativesdk"
 
diff --git a/meta-oe/recipes-devtools/tree-sitter/tree-sitter-grammar.inc b/meta-oe/recipes-devtools/tree-sitter/tree-sitter-grammar.inc
index bed10934f4..c56f510297 100644
--- a/meta-oe/recipes-devtools/tree-sitter/tree-sitter-grammar.inc
+++ b/meta-oe/recipes-devtools/tree-sitter/tree-sitter-grammar.inc
@@ -7,7 +7,7 @@ TS_PARSERS ?= "${TS_LANG}:."
 
 DEPENDS = "libtreesitter"
 
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
 do_compile() {
     for entry in ${TS_PARSERS}; do
diff --git a/meta-oe/recipes-extended/etcd/etcd_3.5.7.bb b/meta-oe/recipes-extended/etcd/etcd_3.5.7.bb
index dd30543a41..f0f5985f81 100644
--- a/meta-oe/recipes-extended/etcd/etcd_3.5.7.bb
+++ b/meta-oe/recipes-extended/etcd/etcd_3.5.7.bb
@@ -32,7 +32,7 @@ INHIBIT_PACKAGE_STRIP = "1"
 INHIBIT_SYSROOT_STRIP = "1"
 
 # network is required by go to get dependent packages
-do_compile[network] = "1"
+do_compile[network] = True
 
 # Need to build etcd out of where it is extracted to
 # Need to directly call build script vs. "make build"
diff --git a/meta-oe/recipes-extended/inputattach-config/inputattach-config.bb b/meta-oe/recipes-extended/inputattach-config/inputattach-config.bb
index af9fbda9b8..dfa8f3741c 100644
--- a/meta-oe/recipes-extended/inputattach-config/inputattach-config.bb
+++ b/meta-oe/recipes-extended/inputattach-config/inputattach-config.bb
@@ -6,8 +6,8 @@ SRC_URI = "file://inputattach.conf"
 
 S = "${UNPACKDIR}"
 
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True
 
 do_install() {
     install -Dm 0644 ${UNPACKDIR}/inputattach.conf ${D}${sysconfdir}/inputattach.conf
diff --git a/meta-oe/recipes-extended/wipe/wipe_0.24.bb b/meta-oe/recipes-extended/wipe/wipe_0.24.bb
index ba3ed29d59..329ef4face 100644
--- a/meta-oe/recipes-extended/wipe/wipe_0.24.bb
+++ b/meta-oe/recipes-extended/wipe/wipe_0.24.bb
@@ -22,4 +22,4 @@ do_install() {
     make install DESTDIR=${D}
 }
 
-do_configure[noexec] = "1"
+do_configure[noexec] = True
diff --git a/meta-oe/recipes-gnome/gnome-themes/adw-gtk3_6.5.bb b/meta-oe/recipes-gnome/gnome-themes/adw-gtk3_6.5.bb
index 1bbdd1abf9..a5dd7e2d28 100644
--- a/meta-oe/recipes-gnome/gnome-themes/adw-gtk3_6.5.bb
+++ b/meta-oe/recipes-gnome/gnome-themes/adw-gtk3_6.5.bb
@@ -13,8 +13,8 @@ UPSTREAM_CHECK_REGEX = "releases/tag/v(?P<pver>\d+(\.\d+)+)"
 
 inherit allarch
 
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True
 
 do_install() {
     install -d ${D}${datadir}/themes
diff --git a/meta-oe/recipes-graphics/lvgl/lv-conf.inc b/meta-oe/recipes-graphics/lvgl/lv-conf.inc
index 073da087b4..e75f837f9e 100644
--- a/meta-oe/recipes-graphics/lvgl/lv-conf.inc
+++ b/meta-oe/recipes-graphics/lvgl/lv-conf.inc
@@ -68,7 +68,7 @@ python do_menuconfig() {
     d.setVar("PKG_CONFIG_DIR", "${STAGING_DIR_NATIVE}${libdir_native}/pkgconfig")
     d.setVar("PKG_CONFIG_PATH", "${PKG_CONFIG_DIR}:${STAGING_DATADIR_NATIVE}/pkgconfig")
     d.setVar("PKG_CONFIG_LIBDIR", "${PKG_CONFIG_DIR}")
-    d.setVarFlag("PKG_CONFIG_SYSROOT_DIR", "unexport", "1")
+    d.setVarFlag("PKG_CONFIG_SYSROOT_DIR", "unexport", True)
     # ensure that environment variables are overwritten with this tasks 'd' values
     d.appendVar("OE_TERMINAL_EXPORTS", " PKG_CONFIG_DIR PKG_CONFIG_PATH PKG_CONFIG_LIBDIR PKG_CONFIG_SYSROOT_DIR")
 
diff --git a/meta-oe/recipes-graphics/panel-mipi-dbi/panel-mipi-dbi-native_git.bb b/meta-oe/recipes-graphics/panel-mipi-dbi/panel-mipi-dbi-native_git.bb
index 210d9f846f..81e8f9686e 100644
--- a/meta-oe/recipes-graphics/panel-mipi-dbi/panel-mipi-dbi-native_git.bb
+++ b/meta-oe/recipes-graphics/panel-mipi-dbi/panel-mipi-dbi-native_git.bb
@@ -19,8 +19,8 @@ UPSTREAM_CHECK_COMMITS = "1"
 
 inherit native
 
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True
 do_install () {
     install -D -p -m 0755 ${S}/mipi-dbi-cmd ${D}${bindir}/mipi-dbi-cmd
 }
diff --git a/meta-oe/recipes-graphics/ttf-fonts/ttf-noto-emoji_2.057.bb b/meta-oe/recipes-graphics/ttf-fonts/ttf-noto-emoji_2.057.bb
index a22f2e4882..dd8eefe851 100644
--- a/meta-oe/recipes-graphics/ttf-fonts/ttf-noto-emoji_2.057.bb
+++ b/meta-oe/recipes-graphics/ttf-fonts/ttf-noto-emoji_2.057.bb
@@ -24,7 +24,7 @@ FILES:${PN}-color-noflags = "${datadir}/fonts/truetype/NotoColorEmoji-noflags.tt
 FILES:${PN}-colrv1 = "${datadir}/fonts/truetype/Noto-COLRv1.ttf"
 FILES:${PN}-colrv1-noflags = "${datadir}/fonts/truetype/Noto-COLRv1-noflags.ttf"
 
-do_compile[noexec] = "1"
+do_compile[noexec] = True
 
 # Only the 2D fonts; 3D/fonts holds Git LFS pointers
 do_install() {
diff --git a/meta-oe/recipes-graphics/vk-gl-cts/khronos-cts.inc b/meta-oe/recipes-graphics/vk-gl-cts/khronos-cts.inc
index bfaaf294bc..330890cdf3 100644
--- a/meta-oe/recipes-graphics/vk-gl-cts/khronos-cts.inc
+++ b/meta-oe/recipes-graphics/vk-gl-cts/khronos-cts.inc
@@ -69,5 +69,5 @@ do_refresh_srcuri() {
 }
 
 addtask refresh_srcuri after do_patch
-do_refresh_srcuri[network] = "1"
-do_refresh_srcuri[nostamp] = "1"
+do_refresh_srcuri[network] = True
+do_refresh_srcuri[nostamp] = True
diff --git a/meta-oe/recipes-kernel/blktests/blktests.bb b/meta-oe/recipes-kernel/blktests/blktests.bb
index dae30e1c36..235ca2c38b 100644
--- a/meta-oe/recipes-kernel/blktests/blktests.bb
+++ b/meta-oe/recipes-kernel/blktests/blktests.bb
@@ -16,6 +16,6 @@ UPSTREAM_CHECK_COMMITS = "1"
 
 inherit autotools-brokensep
 
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
 FILES:${PN} = "/usr/blktests/*"
diff --git a/meta-oe/recipes-multimedia/whisper-cpp/whisper-models_20241029.bb b/meta-oe/recipes-multimedia/whisper-cpp/whisper-models_20241029.bb
index a4e15bc1a9..b336360559 100644
--- a/meta-oe/recipes-multimedia/whisper-cpp/whisper-models_20241029.bb
+++ b/meta-oe/recipes-multimedia/whisper-cpp/whisper-models_20241029.bb
@@ -69,8 +69,8 @@ python () {
     d.setVar('RDEPENDS:' + pn, ' '.join(pkgs))
 }
 
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True
 
 do_install() {
     for m in ${WHISPER_MODELS}; do
diff --git a/meta-oe/recipes-security/spectre-meltdown-checker/spectre-meltdown-checker_26.36.0913490.bb b/meta-oe/recipes-security/spectre-meltdown-checker/spectre-meltdown-checker_26.36.0913490.bb
index 2db62cce20..a8492d974d 100644
--- a/meta-oe/recipes-security/spectre-meltdown-checker/spectre-meltdown-checker_26.36.0913490.bb
+++ b/meta-oe/recipes-security/spectre-meltdown-checker/spectre-meltdown-checker_26.36.0913490.bb
@@ -26,7 +26,7 @@ INHIBIT_DEFAULT_DEPS = "1"
 
 PACKAGE_ARCH = "${MACHINE_ARCH}"
 
-do_compile[noexec] = "1"
+do_compile[noexec] = True
 
 do_install() {
     install -m 755 -D ${S}/${BPN}.sh ${D}${bindir}/${BPN}
diff --git a/meta-oe/recipes-support/gnulib/gnulib_202607.bb b/meta-oe/recipes-support/gnulib/gnulib_202607.bb
index 0e517ac82d..6a6335fbd1 100644
--- a/meta-oe/recipes-support/gnulib/gnulib_202607.bb
+++ b/meta-oe/recipes-support/gnulib/gnulib_202607.bb
@@ -25,11 +25,11 @@ do_install () {
     cp --no-preserve=ownership --recursive ${S}/.git ${D}/${datadir}/gnulib/
 }
 
-do_patch[noexec] = "1"
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
-do_package[noexec] = "1"
-do_packagedata[noexec] = "1"
+do_patch[noexec] = True
+do_configure[noexec] = True
+do_compile[noexec] = True
+do_package[noexec] = True
+do_packagedata[noexec] = True
 deltask package_write_ipk
 deltask package_write_deb
 deltask package_write_rpm
diff --git a/meta-oe/recipes-support/libosinfo/osinfo-db_20260812.bb b/meta-oe/recipes-support/libosinfo/osinfo-db_20260812.bb
index fff5cc4e10..2b7a8cc404 100644
--- a/meta-oe/recipes-support/libosinfo/osinfo-db_20260812.bb
+++ b/meta-oe/recipes-support/libosinfo/osinfo-db_20260812.bb
@@ -15,6 +15,6 @@ inherit allarch autotools-brokensep
 
 EXTRA_OEMAKE = "OSINFO_DB_TARGET='--dir ${datadir}/osinfo'"
 
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
 FILES:${PN} = "${datadir}/osinfo"
diff --git a/meta-oe/recipes-support/libusbgx/libusbgx-config.bb b/meta-oe/recipes-support/libusbgx/libusbgx-config.bb
index f3870203ad..1e4c1e0723 100644
--- a/meta-oe/recipes-support/libusbgx/libusbgx-config.bb
+++ b/meta-oe/recipes-support/libusbgx/libusbgx-config.bb
@@ -6,8 +6,8 @@ SRC_URI = "file://usbgx.default"
 
 S = "${UNPACKDIR}"
 
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True
 
 do_install() {
     install -Dm 0644 ${UNPACKDIR}/usbgx.default ${D}${sysconfdir}/default/usbgx
diff --git a/meta-oe/recipes-support/memory-control-config/memory-control-config_1.0.bb b/meta-oe/recipes-support/memory-control-config/memory-control-config_1.0.bb
index adce8f1328..7856a25c9b 100644
--- a/meta-oe/recipes-support/memory-control-config/memory-control-config_1.0.bb
+++ b/meta-oe/recipes-support/memory-control-config/memory-control-config_1.0.bb
@@ -26,8 +26,8 @@ ALLOW_EMPTY:${PN} = "1"
 
 # Nothing is fetched, unpacked, configured or compiled: every file is generated
 # in do_install from MEMORY_CONTROL_SERVICES.
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True
 do_install[dirs] = "${D}"
 do_install[vardeps] += "MEMORY_CONTROL_SERVICES"
 
diff --git a/meta-oe/recipes-support/minini/minini_1.5.bb b/meta-oe/recipes-support/minini/minini_1.5.bb
index e447f60498..6270993b04 100644
--- a/meta-oe/recipes-support/minini/minini_1.5.bb
+++ b/meta-oe/recipes-support/minini/minini_1.5.bb
@@ -24,7 +24,7 @@ UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 # The sources use CRLF line endings; convert them so patches stay plain
 inherit dos2unix
 
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
 do_compile() {
     cd ${S}/dev
diff --git a/meta-oe/recipes-support/pidgin/pidgin_2.14.14.bb b/meta-oe/recipes-support/pidgin/pidgin_2.14.14.bb
index 7ed75c7ed3..702638ec58 100644
--- a/meta-oe/recipes-support/pidgin/pidgin_2.14.14.bb
+++ b/meta-oe/recipes-support/pidgin/pidgin_2.14.14.bb
@@ -64,7 +64,7 @@ do_configure:append() {
 }
 
 OE_LT_RPATH_ALLOW = ":${libdir}/purple-2:"
-OE_LT_RPATH_ALLOW[export] = "1"
+OE_LT_RPATH_ALLOW[export] = True
 
 PACKAGES =+ "libpurple-dev libpurple finch finch-dev ${PN}-data"
 
diff --git a/meta-oe/recipes-support/smarty/smarty_5.9.1.bb b/meta-oe/recipes-support/smarty/smarty_5.9.1.bb
index c502408696..91341a1649 100644
--- a/meta-oe/recipes-support/smarty/smarty_5.9.1.bb
+++ b/meta-oe/recipes-support/smarty/smarty_5.9.1.bb
@@ -20,8 +20,8 @@ INHIBIT_DEFAULT_DEPS = "1"
 # `make clean` removes files, they can't be rebuild with `make all`
 CLEANBROKEN = "1"
 
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True
 
 do_install() {
         install -d ${D}${datadir}/php/smarty3/libs/
diff --git a/meta-oe/recipes-support/tree/tree_2.3.2.bb b/meta-oe/recipes-support/tree/tree_2.3.2.bb
index 6e0d9f943f..4240571fa0 100644
--- a/meta-oe/recipes-support/tree/tree_2.3.2.bb
+++ b/meta-oe/recipes-support/tree/tree_2.3.2.bb
@@ -12,7 +12,7 @@ CFLAGS += "-Wall -DLINUX -D_LARGEFILE64_SOURCE -D_FILE_OFFSET_BITS=64"
 
 EXTRA_OEMAKE = "CC='${CC}' CFLAGS='${CFLAGS}' LDFLAGS='${LDFLAGS}'"
 
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
 do_install() {
     install -d ${D}${bindir}
diff --git a/meta-oe/recipes-support/unicode-ucd/unicode-ucd_18.0.0.bb b/meta-oe/recipes-support/unicode-ucd/unicode-ucd_18.0.0.bb
index 81123978fc..2ce5ca8c7c 100644
--- a/meta-oe/recipes-support/unicode-ucd/unicode-ucd_18.0.0.bb
+++ b/meta-oe/recipes-support/unicode-ucd/unicode-ucd_18.0.0.bb
@@ -17,7 +17,7 @@ UPSTREAM_CHECK_REGEX = "(?P<pver>\d+(\.\d+)+)/"
 
 inherit allarch
 
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
 do_install() {
     install -d ${D}${datadir}/unicode
diff --git a/meta-oe/recipes-support/uthash/uthash_2.4.0.bb b/meta-oe/recipes-support/uthash/uthash_2.4.0.bb
index 99955047e2..21950dd3fb 100644
--- a/meta-oe/recipes-support/uthash/uthash_2.4.0.bb
+++ b/meta-oe/recipes-support/uthash/uthash_2.4.0.bb
@@ -19,7 +19,7 @@ SRC_URI = "\
 
 inherit ptest
 
-do_compile[noexec] = "1"
+do_compile[noexec] = True
 
 do_compile_ptest() {
     oe_runmake -C tests tests_only TEST_TARGET=
