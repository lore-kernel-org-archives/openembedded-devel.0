Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17750.1797503731532108983
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:35:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=puH6olyc;
 spf=pass (domain: gmail.com, ip: 74.125.82.48, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so583289c88.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:35:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503731; x=1798108531; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lbPlHAG9EIp0bKykRFmYdoE0u01hxaCuNHJ4U/mffso=;
        b=puH6olycFar4gGcGGcLDq/6ARKf/aeFVq/iElqFmA0XdqzZLT8eixvk9anpE6SpZWB
         FNy+1D0eIDZzL/rLJ6LF7tgb/ARUVz3cupDIvBWQP2YmeXJa2KxqxQe86JZtoinXfFF+
         44QdYO4O0I1Y3VO00zQ0g9YTtDrdVn+znnK88d5BhR2kADGEvFl5PmS2KdUla7YkUdST
         GKZHKjbV6ys76QT3l+7H+aEgdndscQcSx1ue6sPLbz2U2B0Zqs92Soa5+97ANtpMfbcY
         4PLwPxl7Ys8FCGzHgJrEUHf1T9bmNTidDUv4zVw04uGyeene5C3PRs6f1iAI6qeYchn5
         nM8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503731; x=1798108531;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lbPlHAG9EIp0bKykRFmYdoE0u01hxaCuNHJ4U/mffso=;
        b=zxOgwP+b+NYj3LmY9m21vejC6nM8shR55GAt7NbihJyHGkzdDT3k9laRc3EvKpV5XB
         g7x0OYiNXNnoVv5rJZZoBZMsmwtborMjTl6FuNBlIpAk3PmQPy9GRnIGwZMYIY1Teeav
         4NEXV4CPtRCVH6/w2xiYhS9UrWnT1RiLpjTrIPAJoTr1VxPppmFiMpvYrYLte/BqmbMA
         hu6crpVI9C2zW2RkJdE5u4auVBOUr5ho0XGeCR0zxNTnjGjpWGtLJMfLbCtlKQ9PbimM
         wYxWWm3f9YNXgamAgynGM6FL3kANZdMtPQhnyCKYqVt5lW1CFm4lFBgsPWlMU1+SKia1
         +3AQ==
X-Gm-Message-State: AB4q+uHjnBX/XGVYpibS4ZcNQKfVZjNhQXlxhA7GfZXB8fdunuVpZb1n
	8ZWrD9YlgIIDoIEBjjhO9VB9OjNRPvOvJv5BDjhyJc3KfxzEhSD3OuppfrzhMXcnhHE=
X-Gm-Gg: AZFdTZf3c0EMAeOEeLz8/8IzeIg/aKJhwrtfAh0cRnil1XqbWHXlcSMTdA1vzTj4hx2
	5ONYSRu1iZkzv7qEKJVUStHeEG1GcQ5SG40zkmpatuSzIRTPXjQufXaSKUA8W31JOXEbbFE6Esh
	2JUt+YO1dRLqNd/UtiIe7trWONmTC63DgH7suNLKjx+8SLSnBGMoVkYC3cVINURUl3OYIqnKvTy
	7y61GFekiAwZszonGoEMs3rsyR03Ly8CnMEY87AJ4c7ce+/JfUMaop5pVtFmSj+itM/kTg0+K6m
	TLwbbAD7ilElW4zdB+oOnmQLi7P4+g4fDdjvKMsTtnKdgrzjhcR0sLFIwJhePdnzqhLprmuSml5
	k1C8Ung00Wh+X7AwNmHBdV4u17wNKFp00bwm54hEv2o//+4p3jWLHpdroXrnuSiSAQ7e1XHOuLd
	Kh81kuiboZSLtd0KLf0NKDoAjnsQrKMIiHKRVPVabMKMIOb2mY7wcFnO18m8tyZFlLlGKyKv6eD
	2ITsHVkj2sxTVvIhpCRGwnJOMjKPZaSUeCwaFrjYhociiCCmaza5FZyR3b9Lw8rNsVJQgQz+nzd
	Cy3coV1u7NghlXVm3+FGKKDnvt5BOZacqWoW1/Bog8HwM84U40Mw3XINegtc5Qvo13Xe4QRkAjP
	hfAeNp3zA3DrPbVuweeouMDkGZjuWy9jYTAdxjVithBWxeXIVxDTrLq2ZIEDap/pnRbOHc68z2V
	phzN/VwpO8aea1EfH/8yXdE6vnMTqnQBNnRKbJipHwRJjeYbmybmBVyS9IXz0tf/h0OqgLJYLar
	n564/z8e3PAX2c34jCSxkz6EypOEPhawpimmfJWgS1akhFEdQViM3SKZPH1Lr6OXr3XzUMHAWKD
	reacZ7qIrA+3dzic633mQ8nJRQ==
X-Received: by 2002:a05:7022:b14f:20b0:160:a80f:3ed2 with SMTP id a92af1059eb24-1bc07d5d402mr1251479c88.10.1797503730581;
        Thu, 17 Dec 2026 02:35:30 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm17085283c88.2.2026.12.17.02.35.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:35:29 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-gnome][PATCH] evince: Upgrade 48.5 -> 48.6
Date: Thu, 17 Dec 2026 02:35:28 -0800
Message-ID: <20261217103528.603282-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:35:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134536
Content-Type: text/plain; charset="utf-8"

Backend hardening and fixes: comic book archives (crash on archives
libarchive cannot open, untrusted entry sizes), DVI (fonts without
characters, oversized glyphs, specials and font lengths larger than the
file), a use-after-free when removing a PDF annotation, and a DjVu page
leak. PDF tagged structure is now exposed to accessibility.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../evince/{evince_48.5.bb => evince_48.6.bb} |  3 +-
 ...__GLIBC_PREREQ-unless-__GLIBC__-is-d.patch | 36 +++++++++++++++++++
 2 files changed, 38 insertions(+), 1 deletion(-)
 rename meta-gnome/recipes-gnome/evince/{evince_48.5.bb => evince_48.6.bb} (91%)
 create mode 100644 meta-gnome/recipes-gnome/evince/files/0001-test-Do-not-use-__GLIBC_PREREQ-unless-__GLIBC__-is-d.patch

diff --git a/meta-gnome/recipes-gnome/evince/evince_48.5.bb b/meta-gnome/recipes-gnome/evince/evince_48.6.bb
similarity index 91%
rename from meta-gnome/recipes-gnome/evince/evince_48.5.bb
rename to meta-gnome/recipes-gnome/evince/evince_48.6.bb
index 8883ff80e5..0def7f0eaa 100644
--- a/meta-gnome/recipes-gnome/evince/evince_48.5.bb
+++ b/meta-gnome/recipes-gnome/evince/evince_48.6.bb
@@ -33,7 +33,8 @@ REQUIRED_DISTRO_FEATURES = "${@bb.utils.contains('DISTRO_FEATURES', 'x11', 'open
 def gnome_verdir(v):
     return oe.utils.trim_version(v, 1)
 
-SRC_URI[archive.sha256sum] = "0c7aba9485d0b6fb9f3e0ee75be916544744dc2ed9d58a2f9936a2e0434ac4a6"
+SRC_URI += "file://0001-test-Do-not-use-__GLIBC_PREREQ-unless-__GLIBC__-is-d.patch"
+SRC_URI[archive.sha256sum] = "94aa305ecab7588fd72862489bb1cc75148a8f3a5f993ed33e6a30d2671c473f"
 
 GTKDOC_MESON_OPTION = "gtk_doc"
 
diff --git a/meta-gnome/recipes-gnome/evince/files/0001-test-Do-not-use-__GLIBC_PREREQ-unless-__GLIBC__-is-d.patch b/meta-gnome/recipes-gnome/evince/files/0001-test-Do-not-use-__GLIBC_PREREQ-unless-__GLIBC__-is-d.patch
new file mode 100644
index 0000000000..14e7bf5c43
--- /dev/null
+++ b/meta-gnome/recipes-gnome/evince/files/0001-test-Do-not-use-__GLIBC_PREREQ-unless-__GLIBC__-is-d.patch
@@ -0,0 +1,36 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Tue, 15 Dec 2026 09:50:13 -0800
+Subject: [PATCH] test: Do not use __GLIBC_PREREQ unless __GLIBC__ is defined
+
+The preprocessor parses both operands of && in an #if, so on libcs
+without __GLIBC_PREREQ (e.g. musl) clang fails with:
+
+  error: function-like macro '__GLIBC_PREREQ' is not defined
+
+Nest the version check inside the __GLIBC__ check.
+
+Upstream-Status: Submitted [https://gitlab.gnome.org/GNOME/evince/-/merge_requests/891]
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ test/test-ev-backends.c | 4 +++-
+ 1 file changed, 3 insertions(+), 1 deletion(-)
+
+diff --git a/test/test-ev-backends.c b/test/test-ev-backends.c
+index ed9a7b1..6a11b2f 100644
+--- a/test/test-ev-backends.c
++++ b/test/test-ev-backends.c
+@@ -19,10 +19,12 @@
+ 
+ #include "ev-test-utils.h"
+ 
+-#if defined (__GLIBC__) && __GLIBC_PREREQ (2, 33)
++#if defined (__GLIBC__)
++#if __GLIBC_PREREQ (2, 33)
+ #include <malloc.h>
+ #define HAVE_MALLINFO2 1
+ #endif
++#endif
+ 
+ #define RED   0xff0000
+ #define GREEN 0x00ff00
