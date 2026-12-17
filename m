Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17774.1797503767130898650
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=jtcITbK7;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso759318eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503766; x=1798108566; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uuz51ZPqiyR93vLYNuGlAs49wA6Z5eibDU8dlBW5kC8=;
        b=jtcITbK79a5m1nJKtYECr+aMqKtAGGdGHfdda4swnN61hlWzLjFrXV0loXZqp2j0hI
         P1+92FGF4pGNsQGRPhwiX7Izsnk6otniwQr9RgynjyJbCs+PHRLtU2Cy43H8o9Dnx3Qk
         42kcHNoycTpGIq3cOQ5CSwPXH3DPUbkiF5tmxJUzdceTZxwrX1/4yKFkqQ2C9JHZmKB/
         pWxu1eQbmlGtGxgoLxIBo6UCwz0MflnUBpWRcVO1yXS+rhRJozHvvitlBR+CvkqfBC6p
         KKmEdvqCiP6e0anjes/DIBLLHKeXX5jR4sxn8IAXYJHwXniRRLLZuSJg32cpC2BABNUx
         rM8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503766; x=1798108566;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Uuz51ZPqiyR93vLYNuGlAs49wA6Z5eibDU8dlBW5kC8=;
        b=OJUH/vMk9yIZs3ImulzwbXKPbKAj4YAUPtrMV8UIzJvBrZEdLWf1Fz3FqQGvw5KCnA
         e7w1IVO8WQozchnt1Vsbdo8CZAsaPEiyfyO70AI8OxHVQYaGWIIb/Asf8lJnAB4qNUO8
         ZZHEfwowflLjOCtmYBzkGw4oaGN9tZiCJ6YMTFumBXW8D8YKtJdywZ24iv0Qu5zPO4qq
         pyVZ0/f0kTLX2h4o2DlgwrMYNGUIHzFSQiKEOUFsKFmPuhv2qWYmYrMo4Y+osA8yMn9p
         9q3o32AjJ65FmWAExwAqJxLM9ngcGmrX4AFNJ3yHaYLz9JwRwF+NGcP/8eSHCLtuDDTg
         UgOg==
X-Gm-Message-State: AB4q+uGsW8dgOPwznoVcSxqzZP6mDuYqAy4UJJKIzuqt8wK9ky/FgghH
	EDqIIxG5IW2tG8Uc+vd7OH4umRL+Ew84dLT+NPr49Ef7FdZR83l1zK+8eQghU3kLp/o=
X-Gm-Gg: AZFdTZfhmRPopwLKrdEhvuKuyBMEkwZWYVF5j+y2V3b7GJRAAmO2PxrZN/Og1Xe4Gfa
	oh77H3rSiryCKGqnhhrVKo35lAC10nKNioMAN/YcjnjPLUn8P2E38RmWefYao3nRJEHnfO2r72Z
	crOG0v78217KEzPGpk5wN2zbi8nsUmsRgBjvLU3FIkkIjR4YsqTA3bCFL3J6kC248HnhtjJz95o
	7jbRXiWqycqPt/GRAp9gcwtSPUPkiDNYA2/vPUbGHhTTYYlGoY5p+tPmrLsSkfnJc7cEqO6A4Wi
	F5BUtTwDLKCiHU53glqNMv6agukmeT1BB6yGtp2f/oVbZNph98C9Lz8g5QWgMCxMkdwlsEqrIHa
	NSRy7SZVWyK32IooFe+Gw6p5KJg/g1+t2o3fTkVJlmNQqok5uAFLqC++VUNt7qG4lSfpmVhdKBP
	DrNEJPLONRervAGaxAzMJNFm8u9I3s9X964mgV5CNs5QQX2HgGirhB21sOSEoji67Y0yF34Rk7v
	3Qcp9WMRMBHugmxsd8SKldLDHyTJGVMusFI1bhTL+H+FmvxXWyD3fSgdqU26Zpd9T7w6U5WOCRl
	Mpn3MYqfUcWMsMl7dzkQ6wx49vnFOzFJ7r7sYf1N78kf62Begh4zW0EbncBEYac/zBhPZbxYS7i
	ywmsqFBQiK0tDd6XZvmbZ7fW8uR6SwfdVRUOUX+8GtoCB6xMjn1bThYqmLg1nobM2YSvBD/MHxv
	tssXKRRiBD3DVC8otiN0eVqDftByfi/yLC1I3zMmHyGiCOxT7wJ18b1NCTy5dmhzaHZR/qgH6zD
	Z3C1TPDGixxrTWU1tK/uZwM9bnKKa8WR3eobstSuBsPj1/hP90XwMr+yVoIpu9h4v2KZ3MX9Fm/
	ai/u982kuhST8M0tzCpUT+mwCyLzVA4JXlwPNBTEVCELvLQ=
X-Received: by 2002:a05:7300:cb85:b0:375:ed63:5f12 with SMTP id 5a478bee46e88-38a725f1210mr1822712eec.22.1797503766430;
        Thu, 17 Dec 2026 02:36:06 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a684182a8sm6008358eec.25.2026.12.17.02.36.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:05 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 20/21] xdg-desktop-portal: Upgrade 1.22.1 -> 1.22.2
Date: Thu, 17 Dec 2026 02:35:38 -0800
Message-ID: <20261217103539.603366-21-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
References: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134563
Content-Type: text/plain; charset="utf-8"

Bug fix release: the document portal no longer holds the database lock
across access checks (deadlock), expires FUSE dentries instead of
invalidating them and does not take over a working mount without
--replace; Flatpak app info uses a real pidfd and verifies the caller is
alive; file chooser paths are remapped to the host namespace; location
and screencast leaks fixed; app launches restore the original
environment. Translation updates.

The libglnx and gvdb wraps are unchanged. Add UPSTREAM_CHECK_GITTAGREGEX
for the release tags.

Backport the pending upstream fix for musl (flatpak/xdg-desktop-portal
PR 2258): 1.22.2 uses glibc's TEMP_FAILURE_RETRY in document-portal-fuse.c;
include glnx-macros.h, which provides a fallback definition.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...fuse-include-glnx-macros.h-for-musl-.patch | 26 +++++++++++++++++++
 ...1.22.1.bb => xdg-desktop-portal_1.22.2.bb} |  5 +++-
 2 files changed, 30 insertions(+), 1 deletion(-)
 create mode 100644 meta-oe/recipes-support/xdg-desktop-portal/xdg-desktop-portal/0001-document-portal-fuse-include-glnx-macros.h-for-musl-.patch
 rename meta-oe/recipes-support/xdg-desktop-portal/{xdg-desktop-portal_1.22.1.bb => xdg-desktop-portal_1.22.2.bb} (91%)

diff --git a/meta-oe/recipes-support/xdg-desktop-portal/xdg-desktop-portal/0001-document-portal-fuse-include-glnx-macros.h-for-musl-.patch b/meta-oe/recipes-support/xdg-desktop-portal/xdg-desktop-portal/0001-document-portal-fuse-include-glnx-macros.h-for-musl-.patch
new file mode 100644
index 0000000000..868a37284d
--- /dev/null
+++ b/meta-oe/recipes-support/xdg-desktop-portal/xdg-desktop-portal/0001-document-portal-fuse-include-glnx-macros.h-for-musl-.patch
@@ -0,0 +1,26 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Duncan Overbruck <mail@duncano.de>
+Date: Wed, 16 Dec 2026 19:33:52 +0100
+Subject: [PATCH] document-portal-fuse: include glnx-macros.h for musl compat
+
+The `TEMP_FAILURE_RETRY` macro is defined by glibc and not available
+with musl. It is included in glnx-macros.h for compatibility.
+
+Upstream-Status: Submitted [https://github.com/flatpak/xdg-desktop-portal/pull/2258]
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ document-portal/document-portal-fuse.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/document-portal/document-portal-fuse.c b/document-portal/document-portal-fuse.c
+index 9add850..dbd33d9 100644
+--- a/document-portal/document-portal-fuse.c
++++ b/document-portal/document-portal-fuse.c
+@@ -42,6 +42,7 @@
+ #include <gio/gio.h>
+ #include <glib-unix.h>
+ #include <glib/gprintf.h>
++#include <glnx-macros.h>
+ 
+ #include "document-store.h"
+ #include "src/xdp-utils.h"
diff --git a/meta-oe/recipes-support/xdg-desktop-portal/xdg-desktop-portal_1.22.1.bb b/meta-oe/recipes-support/xdg-desktop-portal/xdg-desktop-portal_1.22.2.bb
similarity index 91%
rename from meta-oe/recipes-support/xdg-desktop-portal/xdg-desktop-portal_1.22.1.bb
rename to meta-oe/recipes-support/xdg-desktop-portal/xdg-desktop-portal_1.22.2.bb
index 0ae75118ed..7486ce12f4 100644
--- a/meta-oe/recipes-support/xdg-desktop-portal/xdg-desktop-portal_1.22.1.bb
+++ b/meta-oe/recipes-support/xdg-desktop-portal/xdg-desktop-portal_1.22.2.bb
@@ -31,9 +31,10 @@ SRC_URI = " \
 	git://gitlab.gnome.org/GNOME/libglnx.git;protocol=https;branch=master;name=libglnx;destsuffix=${BB_GIT_DEFAULT_DESTSUFFIX}/subprojects/libglnx \
 	git://gitlab.gnome.org/GNOME/gvdb.git;protocol=https;branch=main;name=gvdb;destsuffix=${BB_GIT_DEFAULT_DESTSUFFIX}/subprojects/gvdb \
 	file://0001-meson.build-add-a-hack-for-crosscompile.patch \
+	file://0001-document-portal-fuse-include-glnx-macros.h-for-musl-.patch \
 "
 
-SRCREV_main = "1d20fadc304f6601452b5db65ed91197dba77041"
+SRCREV_main = "0340706c212713ed76c5303417dea4c6ebd8edca"
 
 # this revision comes from subprojects/libglnx.wrap file of the main source repo
 SRCREV_libglnx = "ff64d52116ae74f0d25e24f089db28921ea171ff"
@@ -42,6 +43,8 @@ SRCREV_gvdb = "c6f2359cc1d00f16e0a0e2527fa0bc1882b8b5ab"
 
 SRCREV_FORMAT = "main"
 
+UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d+(\.\d+)+)$"
+
 FILES:${PN} += "${libdir}/systemd ${datadir}/dbus-1"
 
 EXTRA_OEMESON += " \
