Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.88552.1797289566850691590
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 15:06:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=DoLbJxs5;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.51, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so1531035e9.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 15:06:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797289565; x=1797894365; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=66bQK9/ygcJJzbcshFEDPlN0D6voC30P5p53WltW4BM=;
        b=DoLbJxs5/qKt+IOO5aANewyeG0a2kNr5h6+D3crmRqtxuRHYmXFXMqfKTTLK+wSmSJ
         YC1N5hLNlpQ33Fu5TeRtGIteW/YPgVC7MtZCp49XyxBwEQ/a8fa1nKrttOLtGtROfa3N
         32+qlaR2NE1mTgnRTbrhS3E2lOym0C2zKj+XA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289565; x=1797894365;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=66bQK9/ygcJJzbcshFEDPlN0D6voC30P5p53WltW4BM=;
        b=l8vjjDKhUfevzuN/OtZ8YIOayoiiYKjMkluv1rqBp2Sh8Lw3Tk9wsQYnnxbrpcuT17
         /g2CSJZP8zZnadL1v4mbakaAuFJ7cgklEVdM9seA752Rf/fUhek/hqEASaaVCnJX4Yoe
         deXCjS/+jxLm2tAdml4P0CBAAK6bO+LxxCmMzEzi4V5SfuKVIXTSZ4fwbct81zrc5gCr
         lsq+bB3lZ7Vt8XXSNgwX6J6K6o0BhbC/ATjMu79u+aXi/Cuil6u1H3SF7P1k1IPmQAWm
         WBm/2anij4txQjrQaEM832w1MQkdL3KdQ1w9HkjC84YBAI7SpL+TKADyN8mtBR/M7BGo
         ni6Q==
X-Gm-Message-State: APuU4Z+BntvdgW4JnRXZmnxX8nNeU+f0PgHXYqXUlJdMd2oszU4bPaUw
	BmVhoZ4UPxq5a9BXwLQFYVcm3AsmVRJcSqSp//6l9uhT3Wdi6cUwre7nWgO+Ra94cejel85ZyGK
	ato4jhvM=
X-Gm-Gg: AZFdTZeGmWqaNrtsF61+LC80okVGbgsclp+jcLt+HATcQqy+Sl9vaS1sPjPy5dQm8o7
	gTKISytnz9+jUb6wGne5XyAtHrPT2uvTOa7ZfJ0P0qhpGuhKjYR44P+P/DBjWaxvMzF039fBi8K
	aNNXZlaAVqV3UHSXnNtMVBZRGHPL65v7oObOTTdI9Rhdrdjy+shGKfP5ILhgF3vciR10A7ER7X2
	pDpYDWswfpIa7qE1jrdYL+GnGbqe6mJkxe4/Bmflq6gJGnkYAelXC90eQx9GSTXUkJOgVJrHN+c
	9irQyLXO7TYro5k0Jn3OLDH5GuoYh0EZsdKbqwB1AHAF2OYuOGJaXsJiu36R7ITaUlppq8Ja27J
	5onRIQXqMjQALHXvBKZlil6YFBs0QuWjm+ZtgjR81V5Hjzgkn/L0M2B4W4xqHDoBFm/5uq9KzLQ
	6Xmc59J8NvKeDlnKz4SmWn3bsLuzDMMY6dFYV7+sW5x/7xlG28yJKs57ollHx6afxx8RjKZ3PFu
	fIzXVyjdOO5jhObpBBEPGAMvRxc5aWfYAs0M5N/VlFlFsBBPbAxevHmcR2p4mUWpagvzerD9F5+
	wByioH8e5MyN3GlrIXDd7R1rl/5pAQCuEkIwE8v9y5cRCSFKo+wYF+OkXw==
X-Received: by 2002:a05:600c:4692:b0:4ba:73f:ef5 with SMTP id 5b1f17b1804b1-4bc368d5174mr151645485e9.34.1797289565290;
        Mon, 14 Dec 2026 15:06:05 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:4c66:753b:a5ff:9b11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e903dea31asm1187277f8f.27.2026.12.14.15.06.02
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:06:04 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 13/21] meta-oe: Use getBool() for GI_DATA_ENABLED and GIDOCGEN_ENABLED
Date: Mon, 14 Dec 2026 23:05:32 +0000
Message-ID: <20261214230540.44986-13-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
References: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 23:06:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134447
Content-Type: text/plain; charset="utf-8"

GI_DATA_ENABLED and GIDOCGEN_ENABLED now hold the booleans True and
False rather than strings. bb.utils.contains() fails on a boolean when
introspection is enabled, and comparing against 'True' is always false.

Use d.getBool() for these checks and set the variables with
unquoted booleans.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 .../stressapptest/stressapptest_1.0.11.bb                 | 4 ++--
 .../telepathy/telepathy-glib_0.24.2.bb                    | 2 +-
 meta-oe/recipes-gnome/gcr/gcr3_3.41.2.bb                  | 2 +-
 meta-oe/recipes-support/colord/colord.bb                  | 2 +-
 meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb        | 2 +-
 meta-oe/recipes-support/libgusb/libgusb_0.4.9.bb          | 2 +-
 meta-oe/recipes-support/poppler/poppler_26.12.0.bb        | 2 +-
 meta-oe/recipes-support/webkitgtk/webkitgtk3_2.54.4.bb    | 8 ++++----
 8 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/meta-oe/recipes-benchmark/stressapptest/stressapptest_1.0.11.bb b/meta-oe/recipes-benchmark/stressapptest/stressapptest_1.0.11.bb
index 2d450094b7..854a6f5937 100644
--- a/meta-oe/recipes-benchmark/stressapptest/stressapptest_1.0.11.bb
+++ b/meta-oe/recipes-benchmark/stressapptest/stressapptest_1.0.11.bb
@@ -14,8 +14,8 @@ SRCREV = "25e31a2c1fcc66f3a43e91998f0819b016322a70"
 EXTRA_AUTOCONF:append:armv7a = " --with-cpu=armv7a"
 EXTRA_AUTOCONF:append:armv7ve = " --with-cpu=armv7a"
 
-GI_DATA_ENABLED:libc-musl:armv7a = "False"
-GI_DATA_ENABLED:libc-musl:armv7ve = "False"
+GI_DATA_ENABLED:libc-musl:armv7a = False
+GI_DATA_ENABLED:libc-musl:armv7ve = False
 SRC_URI = "git://github.com/stressapptest/stressapptest;branch=master;protocol=https"
 
 
diff --git a/meta-oe/recipes-connectivity/telepathy/telepathy-glib_0.24.2.bb b/meta-oe/recipes-connectivity/telepathy/telepathy-glib_0.24.2.bb
index 442c93c9b0..0dc3e188d6 100644
--- a/meta-oe/recipes-connectivity/telepathy/telepathy-glib_0.24.2.bb
+++ b/meta-oe/recipes-connectivity/telepathy/telepathy-glib_0.24.2.bb
@@ -18,7 +18,7 @@ CFLAGS += "-Wno-error=incompatible-pointer-types"
 
 # Respect GI_DATA_ENABLED value when enabling vala-bindings:
 # configure: error: GObject-Introspection must be enabled for Vala bindings
-EXTRA_OECONF = "${@bb.utils.contains('GI_DATA_ENABLED', 'True', '--enable-vala-bindings', '--disable-vala-bindings', d)}"
+EXTRA_OECONF = "${@'--enable-vala-bindings' if d.getBool('GI_DATA_ENABLED') else '--disable-vala-bindings'}"
 
 FILES:${PN} += "${datadir}/telepathy \
                 ${datadir}/dbus-1"
diff --git a/meta-oe/recipes-gnome/gcr/gcr3_3.41.2.bb b/meta-oe/recipes-gnome/gcr/gcr3_3.41.2.bb
index d9832b02de..36dfd58b90 100644
--- a/meta-oe/recipes-gnome/gcr/gcr3_3.41.2.bb
+++ b/meta-oe/recipes-gnome/gcr/gcr3_3.41.2.bb
@@ -9,7 +9,7 @@ LICENSE = "LGPL-2.0-or-later AND LGPL-2.1-or-later AND GPL-2.0-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=55ca817ccb7d5b5b66355690e9abc605"
 
 DEPENDS = "p11-kit glib-2.0 libgcrypt gnupg-native \
-           ${@bb.utils.contains('GI_DATA_ENABLED', 'True', 'libxslt-native', '', d)}"
+           ${@'libxslt-native' if d.getBool('GI_DATA_ENABLED') else ''}"
 
 CACHED_CONFIGUREVARS += "ac_cv_path_GPG='gpg2'"
 
diff --git a/meta-oe/recipes-support/colord/colord.bb b/meta-oe/recipes-support/colord/colord.bb
index 0652a48846..e0f4c44695 100644
--- a/meta-oe/recipes-support/colord/colord.bb
+++ b/meta-oe/recipes-support/colord/colord.bb
@@ -31,7 +31,7 @@ EXTRA_OEMESON += " \
 
 PACKAGECONFIG ??= " \
     ${@bb.utils.filter('DISTRO_FEATURES', 'systemd', d)} \
-    ${@bb.utils.contains('GI_DATA_ENABLED', 'True', 'vapi', '', d)} \
+    ${@'vapi' if d.getBool('GI_DATA_ENABLED') else ''} \
 "
 PACKAGECONFIG[systemd] = "-Dsystemd=true, -Dsystemd=false, systemd"
 PACKAGECONFIG[vapi] = "-Dvapi=true,-Dvapi=false"
diff --git a/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb b/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb
index f21635f4d6..a5b3709bd5 100644
--- a/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb
+++ b/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb
@@ -103,7 +103,7 @@ python __anonymous() {
 
     # Disable gobject introspection set by the bbclass if we don't want it.
     if not any(cfg in ["glib", "dbus", "ptest"] for cfg in packageconfig):
-        d.setVar("GI_DATA_ENABLED", "False")
+        d.setVar("GI_DATA_ENABLED", False)
 }
 
 UPDATERCPN = "${PN}-manager"
diff --git a/meta-oe/recipes-support/libgusb/libgusb_0.4.9.bb b/meta-oe/recipes-support/libgusb/libgusb_0.4.9.bb
index 25750247f8..8e5fccb296 100644
--- a/meta-oe/recipes-support/libgusb/libgusb_0.4.9.bb
+++ b/meta-oe/recipes-support/libgusb/libgusb_0.4.9.bb
@@ -7,7 +7,7 @@ RDEPENDS:${PN} = "hwdata"
 
 inherit meson gobject-introspection gi-docgen gettext vala pkgconfig
 
-PACKAGECONFIG:class-target ??= "${@bb.utils.contains('GI_DATA_ENABLED', 'True', 'vapi', '', d)}"
+PACKAGECONFIG:class-target ??= "${@'vapi' if d.getBool('GI_DATA_ENABLED') else ''}"
 PACKAGECONFIG[vapi] = "-Dvapi=true,-Dvapi=false"
 
 EXTRA_OEMESON:class-native = "-Dtests=false  -Dintrospection=false"
diff --git a/meta-oe/recipes-support/poppler/poppler_26.12.0.bb b/meta-oe/recipes-support/poppler/poppler_26.12.0.bb
index cc221d4beb..f605f8866d 100644
--- a/meta-oe/recipes-support/poppler/poppler_26.12.0.bb
+++ b/meta-oe/recipes-support/poppler/poppler_26.12.0.bb
@@ -41,7 +41,7 @@ EXTRA_OECMAKE += " \
     -DBUILD_GTK_TESTS=OFF \
     -DRUN_GPERF_IF_PRESENT=OFF \
     -DCMAKE_CXX_IMPLICIT_INCLUDE_DIRECTORIES:PATH='${STAGING_INCDIR}' \
-    ${@bb.utils.contains('GI_DATA_ENABLED', 'True', '-DENABLE_GOBJECT_INTROSPECTION=ON', '-DENABLE_GOBJECT_INTROSPECTION=OFF', d)} \
+    ${@'-DENABLE_GOBJECT_INTROSPECTION=ON' if d.getBool('GI_DATA_ENABLED') else '-DENABLE_GOBJECT_INTROSPECTION=OFF'} \
 "
 EXTRA_OECMAKE:append:class-native = " -DENABLE_CPP=OFF"
 
diff --git a/meta-oe/recipes-support/webkitgtk/webkitgtk3_2.54.4.bb b/meta-oe/recipes-support/webkitgtk/webkitgtk3_2.54.4.bb
index e5cb96bbac..370ad613dc 100644
--- a/meta-oe/recipes-support/webkitgtk/webkitgtk3_2.54.4.bb
+++ b/meta-oe/recipes-support/webkitgtk/webkitgtk3_2.54.4.bb
@@ -93,8 +93,8 @@ PACKAGECONFIG[bubblewrap] = "-DENABLE_BUBBLEWRAP_SANDBOX=ON -DBWRAP_EXECUTABLE=$
 
 EXTRA_OECMAKE = " \
                  -DPORT=GTK \
-                 ${@oe.utils.vartrue('GI_DATA_ENABLED', '-DENABLE_INTROSPECTION=ON', '-DENABLE_INTROSPECTION=OFF', d)} \
-                 ${@oe.utils.vartrue('GIDOCGEN_ENABLED', '-DENABLE_DOCUMENTATION=ON', '-DENABLE_DOCUMENTATION=OFF', d)} \
+                 ${@'-DENABLE_INTROSPECTION=ON' if d.getBool('GI_DATA_ENABLED') else '-DENABLE_INTROSPECTION=OFF'} \
+                 ${@'-DENABLE_DOCUMENTATION=ON' if d.getBool('GIDOCGEN_ENABLED') else '-DENABLE_DOCUMENTATION=OFF'} \
                  ${@oe.utils.vartrue('DEBUG_BUILD', '-DWEBKIT_NO_INLINE_HINTS=ON', '-DWEBKIT_NO_INLINE_HINTS=OFF', d)} \
                  -DENABLE_MINIBROWSER=ON \
                  -DUSE_GTK4=OFF \
@@ -165,8 +165,8 @@ COMPATIBLE_HOST:x86 = "null"
 
 # introspection inside qemu-arm hangs forever on musl/arm builds
 # therefore disable GI_DATA
-GI_DATA_ENABLED:libc-musl:armv7a = "False"
-GI_DATA_ENABLED:libc-musl:armv7ve = "False"
+GI_DATA_ENABLED:libc-musl:armv7a = False
+GI_DATA_ENABLED:libc-musl:armv7ve = False
 
 # Can't be built with ccache
 CCACHE_DISABLE = "1"
