Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17792.1797503815379979798
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PtMAaXj/;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386ab9ab619so949304eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503815; x=1798108615; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gWzPTj8JQvuhUroyJ0XNi0kqtwcHrFEPxrLSUKbLUiQ=;
        b=PtMAaXj/L/ceUBfwDr12LqEPv9Nj4DYhXTdIP2vsIWbYuBsW9yAZ/EZxqU1oL6cGhB
         gxLbywLcvIOuFKSx2JLi1bOQiQy8DqunSe5PVWbUH+9V0ANbpYrdzLWArv8iVPxmAbfA
         eXFppaS/GcFRnSz7c6kHezoTCIZImpPwqvwYq2FDpoGJtYsQnoC+3LQGvQTJqo2ZWIVV
         UXng2ZypLaAqrzgElrM3IXPWEPq5L6f5vfJ+npW+i96OooaeyjOQjELKMG6U6QdYvDzl
         RbUQ1+o+sO9Tb43W+MgKFHsTcf9GUsJhbne73sMsYkGALlY3EoF+mroo1JRpITMRZjnv
         J1QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503815; x=1798108615;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gWzPTj8JQvuhUroyJ0XNi0kqtwcHrFEPxrLSUKbLUiQ=;
        b=fj9UOxO+lCeUnrqTCRc/pt9rOFhBYM9r53vqIKW2dj7vv8JLIXVAwbr+V9Ngp3t25W
         DBZSzI02YyxDG6hxd3zriBonxgG+kT8diY4MJTqh0jgG2NqPtsCr9S7nzcR3yc0jzLWo
         0hFJ9be5wx7yPlfnHmGxEQVif6e5sgKGuDHrxgW8RvAzS2XMjtwVfe9185lsDKd+C9IA
         xEbObbfyWNP0A0+V1AyGp+/DOSG5SCDQZxZsfeJVaAuYI9QWyRjVEg7M+8Pg6wbBE2MU
         3PTsY/Jph0BSRLAvxCtCeLTHpGhYqqjBkFlOMh/sM0Eha8RBO3YZRj7Bp/m030TjQolk
         3T/Q==
X-Gm-Message-State: AB4q+uHAqPYaFYRPHJf2Sjv9fHtJ/ghAu1yUZCgX30NUx/18tIGTf3UT
	x7oXS0SV6NLCtIwuXwbWRdGPeKvLiUVtX4QZrM2t2t+wQgQ7QVNx4LEfhykWyieWg90=
X-Gm-Gg: AZFdTZeEOIhCUZga8Dwhoz3XjbKuidG7Iv+yhABZgK1YjdRNKmfcD+TnsVhEGqlrLif
	DTqNTSdm2q1sV4O1Bla2IRyUF7YaI5ua5pk3mOL2nKvT6k++gjZqTxAg2K7EXGRvs0diYBh0QF3
	oX1AlNbdp3xVpUIxa8wJmHsGvqkh6X3klcq/mBdl1nDr8dYE+HWoSuyv5CdV75IRT/gGan7OANJ
	qUtBnrZZPYE7iuqcNdUO1zBm60rTwDcGblYLnS23PVXiTdnp0FxJQ0o1h1TX875aVhDh62NVdLK
	hZrf6d+3DjxDDNan6ID+nKC1Vy5CvckS8i6rmhJmYAVDbPw5mi41l33NUsZB+xSe9ffhd66oyEn
	0noqdcMcjQcLiw2p0TvXZQPoSag/WPe8OJbaciPqZs2C9B9Iuzigy9tOIMJ3EWiTnvD1mbjZsQm
	15j3U/rMAU22VKzDkSkAxXaWxe78MWtSgUUaNp04gUViVKv3xvUSUCXx9jzt+8sryyBDxocYE4i
	KG1VATnW8YeyCk+KeXmiiAtIQd8ITq2btENeQ5x4PeZ0Hm8pG3p6QDrZTWfWR/aMXKnjyTqP3Pb
	t/PuVhJL7TkGaRTe3SMpafoDNy8mUguzdnkYYFwGiNyIebymqtY0iMYLW1lGMYoQ6O+RXbmv6Oa
	PYIYOiGATTq3yyjAwA2E27VkCuIZUMqjxe0eS5KdrPYZzlEzotpMGLGw6QXT0tqrnRAPA6yRQ9U
	+gt3PAWp4brWqtzEXVQT+I84s+hBfXgWouBfWaNRRv40f/Tu2Vn0R93i05eHq7hwpPgxN1veLnJ
	TBhf+mZtjOAM51MlEW60TDMrMOQjlGHSsL2l58sw3VyI3W9w9z5X9ze5zoPxFIhji3+LFPynZ9h
	qxTu9u/rsmGuAwLuEP9HlVAWEA==
X-Received: by 2002:a05:7300:bc83:b0:380:f32e:d257 with SMTP id 5a478bee46e88-38a7262aa70mr1648977eec.13.1797503814597;
        Thu, 17 Dec 2026 02:36:54 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18804308eec.11.2026.12.17.02.36.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:54 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-xfce][PATCH 3/8] xfconf: Upgrade 4.21.2 -> 4.21.3
Date: Thu, 17 Dec 2026 02:36:43 -0800
Message-ID: <20261217103648.603687-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103648.603687-1-khem.raj@oss.qualcomm.com>
References: <20261217103648.603687-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:37:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134601
Content-Type: text/plain; charset="utf-8"

xfconf-query gains --export and --import, symlinks to channel XML files
are no longer clobbered, xfconfd syncs its cache before listing channels,
and the broken float type support is removed. Requirements are raised for
Xfce 4.22.

Drop 0001-build-Make-sure-gdbus-headers-are-generated-before-i.patch,
included in this release.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...gdbus-headers-are-generated-before-i.patch | 116 ------------------
 .../{xfconf_4.21.2.bb => xfconf_4.21.3.bb}    |   3 +-
 2 files changed, 1 insertion(+), 118 deletions(-)
 delete mode 100644 meta-xfce/recipes-xfce/xfconf/xfconf/0001-build-Make-sure-gdbus-headers-are-generated-before-i.patch
 rename meta-xfce/recipes-xfce/xfconf/{xfconf_4.21.2.bb => xfconf_4.21.3.bb} (82%)

diff --git a/meta-xfce/recipes-xfce/xfconf/xfconf/0001-build-Make-sure-gdbus-headers-are-generated-before-i.patch b/meta-xfce/recipes-xfce/xfconf/xfconf/0001-build-Make-sure-gdbus-headers-are-generated-before-i.patch
deleted file mode 100644
index 35bed60b11..0000000000
--- a/meta-xfce/recipes-xfce/xfconf/xfconf/0001-build-Make-sure-gdbus-headers-are-generated-before-i.patch
+++ /dev/null
@@ -1,116 +0,0 @@
-From 6fc6e4408ea021ee8a210e691f1a13b807121a3c Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Ga=C3=ABl=20Bonithon?= <gael@xfce.org>
-Date: Thu, 19 Mar 2026 18:33:41 +0100
-Subject: [PATCH] build: Make sure gdbus headers are generated before including
- them
-
-Fixes: #48
-
-Upstream-Status: Backport [https://gitlab.xfce.org/xfce/xfconf/-/commit/6fc6e4408ea021ee8a210e691f1a13b807121a3c]
-
-Signed-off-by: Zhang Peng <peng.zhang1.cn@windriver.com>
----
- .scan-build-false-positives |  2 ++
- common/meson.build          | 36 +++++++++++++++++++-----------------
- xfconf/meson.build          |  5 ++++-
- xfconfd/meson.build         |  1 +
- 4 files changed, 26 insertions(+), 18 deletions(-)
-
-diff --git a/.scan-build-false-positives b/.scan-build-false-positives
-index d925d3f..7ab5ec6 100644
---- a/.scan-build-false-positives
-+++ b/.scan-build-false-positives
-@@ -1,5 +1,7 @@
- # gdbus-codegen generated code
- xfconf-gdbus-bindings.c:[0-9]+:[0-9]+: warning: Value stored to .+skeleton.+ during its initialization is never read \[deadcode.DeadStores\]
-+xfconf-gdbus-bindings.c:[0-9]+:[0-9]+: warning: Value stored to .+skeleton.+ during its initialization is never read \[deadcode.DeadStores\]
-+xfconf-gdbus-bindings.c:[0-9]+:[0-9]+: warning: Value stored to .+skeleton.+ during its initialization is never read \[deadcode.DeadStores\]
-
- # gobject-introspection generated code
- Xfconf-0.c:[0-9]+:[0-9]+: warning: Access to field .+message.+ results in a dereference of a null pointer \(loaded from variable .+error.+\) \[core.NullDereference\]
-diff --git a/common/meson.build b/common/meson.build
-index 08acd5b..fe30c38 100644
---- a/common/meson.build
-+++ b/common/meson.build
-@@ -22,6 +22,24 @@ xfconf_visibility_sources += configure_file(
-   command: [xdt_gen_visibility, '--kind=source', '@INPUT@', '@OUTPUT@'],
- )
-
-+xfconf_dbus_xml = configure_file(
-+  configuration: configuration_data({
-+    'XFCONF_SERVICE_NAME_PREFIX': xfconf_service_name_prefix,
-+    'XFCONF_SERVICE_PATH_PREFIX': xfconf_service_path_prefix,
-+  }),
-+  input: 'xfconf-dbus.xml.in',
-+  output: 'xfconf-dbus.xml',
-+)
-+
-+xfconf_gdbus_sources = gnome.gdbus_codegen(
-+  'xfconf-gdbus-bindings',
-+  sources: xfconf_dbus_xml,
-+  interface_prefix: '@0@.Xfconf'.format(xfconf_service_name_prefix),
-+  namespace: 'Xfconf',
-+  annotations: ['@0@.Xfconf'.format(xfconf_service_name_prefix), 'org.gtk.GDBus.C.Name', 'Exported'],
-+  install_header: false,
-+)
-+
- xfconf_common = static_library(
-   'xfconf-common',
-   xfconf_common_sources,
-@@ -61,25 +79,9 @@ xfconf_gvaluefuncs = static_library(
-   install: false,
- )
-
--xfconf_dbus_xml = configure_file(
--  configuration: configuration_data({
--    'XFCONF_SERVICE_NAME_PREFIX': xfconf_service_name_prefix,
--    'XFCONF_SERVICE_PATH_PREFIX': xfconf_service_path_prefix,
--  }),
--  input: 'xfconf-dbus.xml.in',
--  output: 'xfconf-dbus.xml',
--)
--
- xfconf_dbus = static_library(
-   'xfconf-dbus',
--  gnome.gdbus_codegen(
--    'xfconf-gdbus-bindings',
--    sources: xfconf_dbus_xml,
--    interface_prefix: '@0@.Xfconf'.format(xfconf_service_name_prefix),
--    namespace: 'Xfconf',
--    annotations: ['@0@.Xfconf'.format(xfconf_service_name_prefix), 'org.gtk.GDBus.C.Name', 'Exported'],
--    install_header: false,
--  ),
-+  xfconf_gdbus_sources,
-   c_args: [
-     '-DG_LOG_DOMAIN="@0@"'.format('xfconf-common'),
-   ],
-diff --git a/xfconf/meson.build b/xfconf/meson.build
-index e3ecd55..15cafa5 100644
---- a/xfconf/meson.build
-+++ b/xfconf/meson.build
-@@ -39,7 +39,10 @@ xfconf_version = '@0@.0.0'.format(xfconf_so_version)
- xfconf = library(
-   xfconf_pkgname,
-   xfconf_sources,
--  sources: xfconf_visibility_sources,
-+  sources: [
-+    xfconf_visibility_sources,
-+    xfconf_gdbus_sources,
-+  ],
-   version: xfconf_version,
-   soversion: xfconf_so_version,
-   c_args: [
-diff --git a/xfconfd/meson.build b/xfconfd/meson.build
-index 6e46a58..13e614e 100644
---- a/xfconfd/meson.build
-+++ b/xfconfd/meson.build
-@@ -56,6 +56,7 @@ executable(
-   sources: [
-     xfce_revision_h,
-     xfconf_visibility_sources,
-+    xfconf_gdbus_sources,
-   ],
-   c_args: c_args,
-   include_directories: [
---
-2.50.0
diff --git a/meta-xfce/recipes-xfce/xfconf/xfconf_4.21.2.bb b/meta-xfce/recipes-xfce/xfconf/xfconf_4.21.3.bb
similarity index 82%
rename from meta-xfce/recipes-xfce/xfconf/xfconf_4.21.2.bb
rename to meta-xfce/recipes-xfce/xfconf/xfconf_4.21.3.bb
index fbc0cffccc..b69c73ce10 100644
--- a/meta-xfce/recipes-xfce/xfconf/xfconf_4.21.2.bb
+++ b/meta-xfce/recipes-xfce/xfconf/xfconf_4.21.3.bb
@@ -11,8 +11,7 @@ GTKDOC_MESON_OPTION = "gtk-doc"
 
 inherit xfce gtk-doc gobject-introspection bash-completion vala
 
-SRC_URI += "file://0001-build-Make-sure-gdbus-headers-are-generated-before-i.patch"
-SRC_URI[sha256sum] = "99aa4366e909ba7b9f746aba48b610b9e9d2933aeb283c7fa5f37a7c3dc7a3a6"
+SRC_URI[sha256sum] = "5c318b0d1057cbf686d4d921e4edd3b72c9443f5e86fd8d8f9ca9c25e50f9fcd"
 
 FILES:${PN} += "${libdir}/xfce4/xfconf/xfconfd \
                 ${libdir}/gio/modules/libxfconfgsettingsbackend.so \
