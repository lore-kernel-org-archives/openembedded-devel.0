Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.88507.1797289547971443030
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 15:05:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=WIdPk75i;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.43, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a42b34e930so85823f8f.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 15:05:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797289546; x=1797894346; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3+MN/xG2+2w+bx4iSq9s5fPePxUwIPDKDz76b6AtchU=;
        b=WIdPk75i4CO7zF6An6BG2eBgvltIpFLW3BoYwZr4jm8zcDSTOpuX0qP0xjA9re6EHO
         rdNZJH4JB4NGZySgWdYZ3AFzfYTmJQP5o5JbZGJxdZk3qrkoeu95wnKd+AfF/+3SZ9qN
         ICNGwz5logbItz5zRB5Tu0ua8eBA58zE/PdEg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289546; x=1797894346;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3+MN/xG2+2w+bx4iSq9s5fPePxUwIPDKDz76b6AtchU=;
        b=DtpX4osi28IekAgzj+pPcI4TptBzt5T9O6o+0xVB8foEo5yYeokAeXaADkyZhIQGEQ
         tHjKHgIrJkRcpWZVjvrxkhKz6Ub6g5DFUuwYRFUgJsSSxMF3bcqRJcGBO3cZRRV9Sxqa
         Ultsv44MErZzcs8qhnFjZivbxkF/Fx+cwkZkI2ZjKPUKZYBdOJ4vXh7ZyQN1UIuofFuf
         oLwp8cY9SCRJGm51bU4DInjU25RRF87hDDZOtk72vfzBMcRFQlYZqBtftZ8p3wmmBWby
         VqDuAXSOpFQFarRE+SZNQXkj9hveTK3s8EDSIOHMwjX8hvmYxlAoOE37iLvf/ySV/PXA
         d40A==
X-Gm-Message-State: AB4q+uGUJjcCcUvwy9D5oBa/QKksUFsh9f2pjX9mKAeN4eBj8bobNgj2
	PvoVmtcZK/MX1+496yX9VG7vUyp/UNlLYaWZeqhm/QFABMJrFxo7AJ8DlX+maZkRdBAfudTqpVD
	llFp1z64=
X-Gm-Gg: AZFdTZfUilvEyTFbWqMFVg4/jrXm6H/1o3JrLGEwZVbv6M9RWbKm1HBZlVZvZOSnOw7
	RsPp6XBknoEj/CTUcNPkPDl5T0HdDLIqqzKsI6MoUY1UPF6pshY2V02epr1ItcueFYNgnElknCM
	KQfIFOAe6m/l4GfFvQmiU0Spwt8cQXHBPCJ9DHeqLZVGKpqxN7rzr8PswNpQ5mJYsjGZfCmqeOz
	kcK68/F4Dep4HX7StJUKwmLDIOcaOl6yeWgYo2vd5qiYzhaDHGJbx9m9iO2UVuBRfRwvOQfI+8m
	nstAKXApU3DJXkWYzm+DrWj61BguNqj/hriSShZ0C0wVFpEyzRI2ggcc7NSR+wTPPx+MRSPnDYP
	sNw+3FT0o4Ib+9Mt7sLe6sFutcNboMR2IDaM3ukYqByKkYK29Ol4+F3x6otaz49g4r4S5AoubiQ
	UEzSd1xh9hfeCiaTVz5ybCbwzu1nqE/Wi6HVqSINNTjvAbOhGTYOqM8zw+tK1Bfbss1SVsNkMZM
	3VnJVh/L995a+mHbkzxU4U69JLJZV7JrslzpQTtUKkdv9DTkOBF2F3TG9MVXuLv8V2zOu8SgRYz
	tfR3jiOQ3SRb/KZB413ulFDzeUaLeZiKSxMCHv1AwqQ1+qgVARug+mohSPDs65HojZeYfpAmt62
	Jxss=
X-Received: by 2002:a5d:5947:0:b0:493:28c4:331e with SMTP id ffacd0b85a97d-4e924596169mr171326f8f.28.1797289546476;
        Mon, 14 Dec 2026 15:05:46 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:4c66:753b:a5ff:9b11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e903dea31asm1187277f8f.27.2026.12.14.15.05.45
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:05:45 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 04/21] meta-gnome: Use getBool() for GI_DATA_ENABLED and GIDOCGEN_ENABLED
Date: Mon, 14 Dec 2026 23:05:23 +0000
Message-ID: <20261214230540.44986-4-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
References: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 23:05:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134438
Content-Type: text/plain; charset="utf-8"

GI_DATA_ENABLED and GIDOCGEN_ENABLED now hold the booleans True and
False rather than strings. bb.utils.contains() fails on a boolean when
introspection is enabled, and comparing against 'True' is always false.
The latter silently skipped gweather-locations and libgweather4 and
dropped the documentation dependencies from gnome-control-center.

Use d.getBool() for these checks and set the variables with
unquoted booleans.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 .../evolution-data-server/evolution-data-server.bb            | 4 ++--
 meta-gnome/recipes-gnome/gexiv2/gexiv2-0.14_0.14.7.bb         | 2 +-
 meta-gnome/recipes-gnome/gexiv2/gexiv2_0.16.2.bb              | 2 +-
 .../gnome-control-center/gnome-control-center_51.2.1.bb       | 2 +-
 .../recipes-gnome/libgweather/gweather-locations_2026.2.bb    | 2 +-
 meta-gnome/recipes-gnome/libgweather/libgweather4_4.6.0.bb    | 2 +-
 meta-gnome/recipes-gnome/libpeas/libpeas_2.2.1.bb             | 2 +-
 meta-gnome/recipes-gnome/tracker/tinysparql_3.12.0.bb         | 2 +-
 8 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/meta-gnome/recipes-gnome/evolution-data-server/evolution-data-server.bb b/meta-gnome/recipes-gnome/evolution-data-server/evolution-data-server.bb
index d1108b6b93..90342e63bc 100644
--- a/meta-gnome/recipes-gnome/evolution-data-server/evolution-data-server.bb
+++ b/meta-gnome/recipes-gnome/evolution-data-server/evolution-data-server.bb
@@ -27,7 +27,7 @@ LKSTRFTIME:libc-musl = "HAVE_LKSTRFTIME=OFF"
 EXTRA_OECMAKE = " \
     -DSYSCONF_INSTALL_DIR=${sysconfdir} \
     -DVAPIGEN=${STAGING_BINDIR_NATIVE}/vapigen \
-    ${@bb.utils.contains('GI_DATA_ENABLED', 'True', '-DENABLE_INTROSPECTION=ON -DENABLE_VALA_BINDINGS=ON', '-DENABLE_INTROSPECTION=OFF', d)} \
+    ${@'-DENABLE_INTROSPECTION=ON -DENABLE_VALA_BINDINGS=ON' if d.getBool('GI_DATA_ENABLED') else '-DENABLE_INTROSPECTION=OFF'} \
     -D${LKSTRFTIME} \
     -DLIB_SUFFIX=${@d.getVar('baselib').replace('lib', '')} \
     -DENABLE_GTK=OFF \
@@ -56,7 +56,7 @@ PACKAGECONFIG[weather] = "-DENABLE_WEATHER=ON,-DENABLE_WEATHER=OFF,libgweather4"
 LDFLAGS += "-lpthread -lgmodule-2.0 -lgthread-2.0"
 
 # invokes libraries from build host
-GI_DATA_ENABLED:libc-musl = "False"
+GI_DATA_ENABLED:libc-musl = False
 
 do_configure:append () {
     cp ${UNPACKDIR}/iconv-detect.h ${S}/src
diff --git a/meta-gnome/recipes-gnome/gexiv2/gexiv2-0.14_0.14.7.bb b/meta-gnome/recipes-gnome/gexiv2/gexiv2-0.14_0.14.7.bb
index b9192d7076..6cf5ccefbf 100644
--- a/meta-gnome/recipes-gnome/gexiv2/gexiv2-0.14_0.14.7.bb
+++ b/meta-gnome/recipes-gnome/gexiv2/gexiv2-0.14_0.14.7.bb
@@ -27,7 +27,7 @@ UPSTREAM_CHECK_REGEX = "gexiv2-(?P<pver>0\.14(\.\d+)+)\.tar"
 EXTRA_OEMESON = " \
     -Dpython3=false \
     -Dtools=false \
-    ${@bb.utils.contains('GI_DATA_ENABLED', 'True', '-Dvapi=true', '-Dvapi=false', d)} \
+    ${@'-Dvapi=true' if d.getBool('GI_DATA_ENABLED') else '-Dvapi=false'} \
 "
 
 PACKAGE_PREPROCESS_FUNCS += "src_package_preprocess"
diff --git a/meta-gnome/recipes-gnome/gexiv2/gexiv2_0.16.2.bb b/meta-gnome/recipes-gnome/gexiv2/gexiv2_0.16.2.bb
index d9d2260488..73c7c00f9b 100644
--- a/meta-gnome/recipes-gnome/gexiv2/gexiv2_0.16.2.bb
+++ b/meta-gnome/recipes-gnome/gexiv2/gexiv2_0.16.2.bb
@@ -11,7 +11,7 @@ inherit gnomebase gobject-introspection gtk-doc python3native vala
 SRC_URI[archive.sha256sum] = "aad9e240fdffbe85e390f46ee0a567e251baea5c29c3d8690260388683dc8d0a"
 
 EXTRA_OEMESON = " \
-    ${@bb.utils.contains('GI_DATA_ENABLED', 'True', '-Dvapi=true', '-Dvapi=false', d)} \
+    ${@'-Dvapi=true' if d.getBool('GI_DATA_ENABLED') else '-Dvapi=false'} \
 "
 
 PACKAGES =+ "${PN}-python3"
diff --git a/meta-gnome/recipes-gnome/gnome-control-center/gnome-control-center_51.2.1.bb b/meta-gnome/recipes-gnome/gnome-control-center/gnome-control-center_51.2.1.bb
index 7e6e8a4b5c..0aaf7fa435 100644
--- a/meta-gnome/recipes-gnome/gnome-control-center/gnome-control-center_51.2.1.bb
+++ b/meta-gnome/recipes-gnome/gnome-control-center/gnome-control-center_51.2.1.bb
@@ -31,7 +31,7 @@ DEPENDS = " \
     tecla \
     udisks2 \
     upower \
-    ${@' libxslt-native docbook-xsl-stylesheets-native' if d.getVar('GIDOCGEN_ENABLED') == 'True' else ''} \
+    ${@' libxslt-native docbook-xsl-stylesheets-native' if d.getBool('GIDOCGEN_ENABLED') else ''} \
     blueprint-compiler-native \
 "
 
diff --git a/meta-gnome/recipes-gnome/libgweather/gweather-locations_2026.2.bb b/meta-gnome/recipes-gnome/libgweather/gweather-locations_2026.2.bb
index ec878e9a2c..43beee17a0 100644
--- a/meta-gnome/recipes-gnome/libgweather/gweather-locations_2026.2.bb
+++ b/meta-gnome/recipes-gnome/libgweather/gweather-locations_2026.2.bb
@@ -19,7 +19,7 @@ DEPENDS = "glib-2.0 python3-pygobject-native"
 export GI_TYPELIB_PATH = "${STAGING_LIBDIR}/girepository-1.0"
 
 python __anonymous() {
-    if d.getVar('GI_DATA_ENABLED') != 'True':
+    if not d.getBool('GI_DATA_ENABLED'):
         raise bb.parse.SkipRecipe("needs the GLib introspection typelib (GI_DATA_ENABLED)")
 }
 
diff --git a/meta-gnome/recipes-gnome/libgweather/libgweather4_4.6.0.bb b/meta-gnome/recipes-gnome/libgweather/libgweather4_4.6.0.bb
index 8aad70466b..fa092bd1b2 100644
--- a/meta-gnome/recipes-gnome/libgweather/libgweather4_4.6.0.bb
+++ b/meta-gnome/recipes-gnome/libgweather/libgweather4_4.6.0.bb
@@ -30,7 +30,7 @@ DEPENDS = " \
 RDEPENDS:${PN} += "gweather-locations"
 
 python __anonymous() {
-    if d.getVar('GI_DATA_ENABLED') != 'True':
+    if not d.getBool('GI_DATA_ENABLED'):
         raise bb.parse.SkipRecipe("depends on gweather-locations, which needs GI_DATA_ENABLED")
 }
 
diff --git a/meta-gnome/recipes-gnome/libpeas/libpeas_2.2.1.bb b/meta-gnome/recipes-gnome/libpeas/libpeas_2.2.1.bb
index e31034e185..68d4277adb 100644
--- a/meta-gnome/recipes-gnome/libpeas/libpeas_2.2.1.bb
+++ b/meta-gnome/recipes-gnome/libpeas/libpeas_2.2.1.bb
@@ -10,7 +10,7 @@ inherit gnomebase gobject-introspection vala gi-docgen
 SRC_URI += "file://disable-lgi-check.patch"
 SRC_URI[archive.sha256sum] = "589eca89b437006edf3755478df037c740a2a84cfa5d202dbad6095e828e2488"
 
-PACKAGECONFIG ?= "python3 gjs lua51 ${@bb.utils.contains('GI_DATA_ENABLED', 'True', 'vala', '', d)}"
+PACKAGECONFIG ?= "python3 gjs lua51 ${@'vala' if d.getBool('GI_DATA_ENABLED') else ''}"
 PACKAGECONFIG:remove:riscv32 = "lua51"
 PACKAGECONFIG:remove:riscv64 = "lua51"
 PACKAGECONFIG:remove:powerpc64 = "lua51"
diff --git a/meta-gnome/recipes-gnome/tracker/tinysparql_3.12.0.bb b/meta-gnome/recipes-gnome/tracker/tinysparql_3.12.0.bb
index a645152378..a17737abb3 100644
--- a/meta-gnome/recipes-gnome/tracker/tinysparql_3.12.0.bb
+++ b/meta-gnome/recipes-gnome/tracker/tinysparql_3.12.0.bb
@@ -38,7 +38,7 @@ EXTRA_OEMESON = " \
     -Dsystemd_user_services=${@bb.utils.contains('DISTRO_FEATURES', 'systemd', 'true', 'false', d)} \
     -Dsystemd_user_services_dir=${systemd_user_unitdir} \
     -Dtests=false \
-    ${@bb.utils.contains('GI_DATA_ENABLED', 'True', '-Dvapi=enabled', '-Dvapi=disabled', d)} \
+    ${@'-Dvapi=enabled' if d.getBool('GI_DATA_ENABLED') else '-Dvapi=disabled'} \
 "
 
 GIR_MESON_ENABLE_FLAG = 'enabled'
