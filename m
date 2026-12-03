Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9401.1796284354089430926
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:52:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=P/49tO/B;
 spf=pass (domain: gmail.com, ip: 209.85.216.45, mailfrom: raj.khem@gmail.com)
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso8525400a91.2
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284353; x=1796889153; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8EntcBBI6TJMEBb8mtP9WQaKmWBe1cgL21nQ3rKnbwM=;
        b=P/49tO/B6lcQFWAwGVbhUNebM5fxQyPE7pKWGmmqkq1Amtau4Hqal3lOIsMYfZH+R5
         YGlqj1UNF+4kA95kq1ALx7UU6SiOc/nzwH3F3uqEcFDyZ7b7UA0qSvkzxXeSKcoxBUCN
         DpvWj5N4nmgi+5FuoL7awBBMr3eTa1aFNfupvHyC9YQX3Tz1Mm29SxS6UgzBQ4P+sqFy
         +1B+S6mf0fecHPWnNy6EAXpwREuNrjK214b9XnxihTm7LeaP0kkPYA+rN+q7jdA1A+9W
         Pf69eJ/1Pr98DhFOOmMBhlDmnVfEL9X3CCKy1DRMlvA6yHpZ9H/L9ha2hYELAw4j8etJ
         CrMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284353; x=1796889153;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8EntcBBI6TJMEBb8mtP9WQaKmWBe1cgL21nQ3rKnbwM=;
        b=GLDoKxoamxuzjzqWllyCRMS1hZVr6hcRe5sDiM5SxNOmL0DLC7d6cC1JRdfqLaVze1
         ic1lsCBmCFmOoaOGJJe8wU3msRBjRkjiP7wKLeqqgiaFdTjdY7eQ2OwaHZtzMXSVc4+x
         gf7sZTgO1moBJ03UJ/qHlBl52F0quN0e4DFlqMa6FILhV2lzW4KsT7zPbLqxO0MIp/jX
         XfvA2Np8vJS2XQ1F6nmWOoLeVu4aPxOpc0uBJsMNWXiWBil18eMVXKbkx1jetbR/gf85
         AiVDcrAUSGeNvgTaRUzZLNViarLvSnrDiBagrIk1izcnyS43Nh2qPJenpedVkt+cGuyO
         itaA==
X-Gm-Message-State: APuU4Z+DwxnS/V1l7KDyGZpzXHBywnhK7TJT0eWFxktm3UpEK25WPPOX
	wRsNzcHPJw14nbBmJRIekJqGQDpGP0yO3ItpK9Mg48SCKK1mGG8l5+7Ozx+PiU6P
X-Gm-Gg: AZFdTZdYOnR+8Sn4C8E2FpRsqLOLIHP9DdB8LD61K31QdNe4gTEgGH7PKELqYDk79vV
	/Na9KRn+NLGJp+GitM0dBaI+xxDXyfvSJA+IbltXv3WhEtVxE1AlunJffqchgwCCdDlIAGCyFzx
	TxmLnI6sUocBm2RiyE5v+cp/3BZL2C17G9env3mPIeSvcpmSFVwJXZp0ePVzUjKhPLmL3Evn8Oj
	91Q1F+mEJr5vXRDP4Spb4N1L1i5a8/oTnBk9qz/eK2+JEP7Hu3mURJrTAtcz1j93uMoCF0nPCuW
	Epa4EGcdRu9JDxtdnAoZ1E0EkM6ifLWRlpGyApGHdp3cDuuEC2is9Qv+Zth2RZ84swFH5S2JvIx
	TApVcEMwwAtTu3V1jhsQiXsyIkDzhNgjO3WzwyqkCZ26tSj7CcGIGftxLr2W0p9FfsSSWu+BzhE
	gFHDhN1FQHlNqLswsOE+fWDadQCxFWl3/NGISYNOhk2bs/QywHCHluDUM72Sv+rNcf7pJCntLFy
	q5QkaOPNzslvHzZ13I2nxwZvWDCL4KCbw2ngksBZix6zLngl6JWwO7KuG7GU5wQVcZnMrrN5wYW
	+zAeIxLuvwUhoV2nckDAYFDuG18jy3Gnp0hOSAlD14mFFN6cmluMlBvCCwJQkTCghAaU7ae0iPK
	ZTk7f4/gIrmBZhjxhDSab6koWd2RfkaHcflMsbPMPGKqWiQCxkLOhvkixuoYtjXyH0uZvSPAL+/
	SUl0oYqk4TLYD65rI0xknz9VCKW1wbUV9MHTOtJgMGdzpksYd5mbSCU9H1bc/jvW+xDr7wXa5Yc
	SAqyCZV+ze4cwScKAbMRUUwDmQKKN+nJQ/w7NdqKLwIXv7UPvi48er00txOMcVTR2u6XlntFyqv
	fpy8
X-Received: by 2002:a17:90b:17cd:b0:3b4:1aec:3a43 with SMTP id 98e67ed59e1d1-3b41c9032camr39815657a91.25.1796284353455;
        Wed, 02 Dec 2026 23:52:33 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c731e338sm3191129a91.0.2026.12.02.23.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:52:32 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-xfce][PATCH] libxfce4ui: Upgrade 4.21.9 -> 4.21.10
Date: Wed,  2 Dec 2026 23:52:31 -0800
Message-ID: <20261203075231.3405700-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:52:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133888
Content-Type: text/plain; charset="utf-8"

Development release towards Xfce 4.22:
- Clipboard manager rework: new org.xfce.ClipboardManager D-Bus
  interface (generated with gdbus-codegen) with X11 and Wayland
  (ext-data-control-v1) backends; the library now owns the name
  automatically.
- libstartup-notification is dropped: spawning uses
  GdkAppLaunchContext, also to get a startup ID on Wayland, and sets
  WAYLAND_DISPLAY as appropriate.
- Fix the shortcuts dialog grab and keyboard shortcuts inhibit, and
  use-header for XfceTitledDialog, on Wayland.
- XfceSMClient is marked deprecated.
- Minimum versions bumped for Xfce 4.22 (glib 2.80, gtk+3 3.24.41,
  libxfce4util/xfconf 4.20, libx11 1.8.7, libgudev 238, wayland-protocols
  1.45).
- gobject-linter fixes and translation updates.

Build changes:
- The startup-notification meson option is gone; drop it and the
  startup-notification dependency from PACKAGECONFIG[x11].
- With wayland enabled the build now needs wayland-client,
  wayland-scanner and wayland-protocols; add them to
  PACKAGECONFIG[wayland].
- Add glib-2.0-native for gdbus-codegen.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{libxfce4ui_4.21.9.bb => libxfce4ui_4.21.10.bb}       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)
 rename meta-xfce/recipes-xfce/libxfce4ui/{libxfce4ui_4.21.9.bb => libxfce4ui_4.21.10.bb} (69%)

diff --git a/meta-xfce/recipes-xfce/libxfce4ui/libxfce4ui_4.21.9.bb b/meta-xfce/recipes-xfce/libxfce4ui/libxfce4ui_4.21.10.bb
similarity index 69%
rename from meta-xfce/recipes-xfce/libxfce4ui/libxfce4ui_4.21.9.bb
rename to meta-xfce/recipes-xfce/libxfce4ui/libxfce4ui_4.21.10.bb
index e45a81be95..e047435f8a 100644
--- a/meta-xfce/recipes-xfce/libxfce4ui/libxfce4ui_4.21.9.bb
+++ b/meta-xfce/recipes-xfce/libxfce4ui/libxfce4ui_4.21.10.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://docs.xfce.org/xfce/libxfce4ui/start"
 SECTION = "x11/libs"
 LICENSE = "LGPL-2.0-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=4cf66a4984120007c9881cc871cf49db"
-DEPENDS = "intltool-native perl-native gtk+3 libxfce4util xfce4-dev-tools xfconf gdk-pixbuf"
+DEPENDS = "intltool-native perl-native glib-2.0-native gtk+3 libxfce4util xfce4-dev-tools xfconf gdk-pixbuf"
 
 XFCE_COMPRESS_TYPE = "xz"
 XFCEBASEBUILDCLASS = "meson"
@@ -20,10 +20,10 @@ REQUIRED_DISTRO_FEATURES = "${@bb.utils.contains('DISTRO_FEATURES', 'x11','openg
 
 # TODO: Check if 0001-... can go
 SRC_URI += " file://0001-libxfce4kbd-private-xfce4-keyboard-shortcuts.xml-fix.patch"
-SRC_URI[sha256sum] = "d2072e0c3c27e39e1c38050c660f34806e34e8b1abba660684db586f8c4f7142"
+SRC_URI[sha256sum] = "335b962a53058e2f560fc84f1bf1e4c4f2f5f88eeccb98900f329c48c469af39"
 
 EXTRA_OEMESON = "-Dvala=disabled -Dvendor-info=${DISTRO}"
 
 PACKAGECONFIG ??= "${@bb.utils.filter('DISTRO_FEATURES', 'wayland x11', d)}"
-PACKAGECONFIG[x11] = "-Dsession-management=enabled -Dstartup-notification=enabled,-Dsession-management=disabled -Dstartup-notification=disabled,libepoxy libice libsm startup-notification"
-PACKAGECONFIG[wayland] = "-Dwayland=enabled, -Dwayland=disabled,"
+PACKAGECONFIG[x11] = "-Dsession-management=enabled,-Dsession-management=disabled,libepoxy libice libsm"
+PACKAGECONFIG[wayland] = "-Dwayland=enabled,-Dwayland=disabled,wayland wayland-native wayland-protocols"
