Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3857.1797998874714320522
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:07:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=r2P9I8hV;
 spf=pass (domain: gmail.com, ip: 209.85.214.174, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f7607efdb3so12195195ad.3
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998874; x=1798603674; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O/wkRxLB4eshUA5jRTRGlh3X2GOELgM1YRvcDTh07BI=;
        b=r2P9I8hVXz240ayDV2hvFIs+aKMWYm/pFxivSHWs65q/4UaNF1OOZutEV1b0iN3UJE
         QzmrqD4TnB0jhIb4j11gnCapGwUwv5m4lrEa1eoD8FQMD4xx9OuMlbaTg5Pn9MATpaXt
         h15COXeJOkn1x4uCEcDjNkOrl+jEv/E7KzCoW+wIJhUVP51BLjfPCBEyvbngOpt2Q07h
         kWKr90xFExPrgX+DFbBV+r2qJG2CIpNeX2SE5m5j9iXmy+oN4s8rX81Xgy3OZr0zPc/Q
         eHhkTkgk1ck70PJI3nPD9Xzl09YHhNCMuIiH4IUJcnIXrVhg1WVr7/3b3+dYyCzXXtmb
         he1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998874; x=1798603674;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O/wkRxLB4eshUA5jRTRGlh3X2GOELgM1YRvcDTh07BI=;
        b=vzmoWH99irwEgJhST03SNf736dpok07ykGsqoZ7hImQHs6yTmX+1CyuFnwvORCjidj
         uUlu9LrENyperXqH6q4A5AsWKp0bJaNg/kcNGG7IdxqshkQJrSjshW5Nzigyf3kVL2U4
         GkF3NXfb8cR2JdHFnR7OrjiXgb+sTJ66xF+WtaZQH2iMDKWVyRvktNrFxml3wslzvJeJ
         9SbimmABcZtI325JRn9WYkAPOPD6iBOZRfmi73do6web2UABCoVR4/PRINQYDFMIlfhS
         XcYM/3a7PLKg8/lu7H2KDdk9FVcnOlQK+74bgbrE/pwUk76ssjwmIexsSO0GkkrMyC94
         k11g==
X-Gm-Message-State: AB4q+uGN8k2u9FuU2FLkLl2YHsYlxAcTRh5jiWIkw7hUs1QyJXNUIDwB
	8vcZ+wcGs6kr7ezZb/EvP9Ti8bxZUUxCJH5G32/kLwBUjFZwG4XuwaAj/XvrYQ==
X-Gm-Gg: AZFdTZcrJfGNQNYoIKilJZJpb1WALibvA1W8Vx1k+o+hSMRZzHgzlTJAEoxpncTzVFn
	NpuRjVa8EAUpqfMR0jaw8ODRwW+wstMWcniTHu04JaGDkRNsmTEzUsH6cVRreW8IY43fYen6CXK
	okzPHD0ZUKkW4e1fVC8q8Zphym8RFj1m2aZWRrRnqdqBZy8nZnkWiF/Vx5nxNV+/5RLFekP20kc
	nFlkBGCl0zwAmAAaiVzHxqUEG5OvRudUQL53m/RlCY3sKGYEECmLiJCKLudOfyBQZlQofBVO3Rl
	4uJI/T29rlW0HM7Qq5gCwoDYh44a0vnKflxDWBvciAUTCBAQulSzVHpo9dg1g5m2M6jZO9KAnaL
	TiW2216lk6gcpQkSX6tTJrsLqzeJBmLl3FxE7Jh7Gz8RFD5ki5mZoXTGanHT05svrneSlFkA/ue
	Xs6BZ5mkR42GDy+/jzYxlN324+C+UuEeowvyWxen1NLxg7ZIT4OJ8wOMBQzh6dEKOxZyTRSVvYK
	VCFEIzLCJXnd1IwzU2n7tpuKXWtLrEZtKsGpLqRWZYfElzr45fyTZgp3eOGHetFp7WTKUt80Tcl
	UTcWClFs4C2iLK0DgrSpRFIoi59p3/EUSsQepYFc82ojDwLghV2xHaj4ljAdEAmCuBjqvJnhZzh
	Gd0q2vXEBZVnInsYz2H2tWMNlBp5kav0kUGK9+oXOu/c2Yw==
X-Received: by 2002:a17:902:ea0e:b0:2f0:3c38:9133 with SMTP id d9443c01a7336-2f77236efa2mr35887655ad.43.1797998874129;
        Tue, 22 Dec 2026 20:07:54 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:07:53 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 5/39] libraw: patch CVE-2026-150718
Date: Wed, 23 Dec 2026 17:06:59 +1300
Message-ID: <20261223040733.814184-5-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:08:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134898
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Details:
https://nvd.nist.gov/vuln/detail/cve-2026-150718

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../libraw/libraw/CVE-2026-150718.patch       | 29 +++++++++++++++++++
 .../recipes-support/libraw/libraw_0.22.3.bb   |  4 ++-
 2 files changed, 32 insertions(+), 1 deletion(-)
 create mode 100644 meta-oe/recipes-support/libraw/libraw/CVE-2026-150718.patch

diff --git a/meta-oe/recipes-support/libraw/libraw/CVE-2026-150718.patch b/meta-oe/recipes-support/libraw/libraw/CVE-2026-150718.patch
new file mode 100644
index 0000000000..6c44dfe004
--- /dev/null
+++ b/meta-oe/recipes-support/libraw/libraw/CVE-2026-150718.patch
@@ -0,0 +1,29 @@
+From 83575a1989e36164d29dbeebeca4df2685ca48ad Mon Sep 17 00:00:00 2001
+From: Alex Tutubalin <lexa@lexa.ru>
+Date: Thu, 26 Nov 2026 13:19:48 +0300
+Subject: [PATCH] CR3 parser: check sample table existance in frame/track
+ selection
+
+(cherry picked from commit 491ad23801bbe17be504cf8bf0285a398f83964f)
+
+CVE: CVE-2026-150718
+Upstream-Status: Backport [https://github.com/LibRaw/LibRaw/commit/491ad23801bbe17be504cf8bf0285a398f83964]
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
+---
+ src/metadata/cr3_parser.cpp | 3 +++
+ 1 file changed, 3 insertions(+)
+
+diff --git a/src/metadata/cr3_parser.cpp b/src/metadata/cr3_parser.cpp
+index e48962f9..d85c6ca7 100644
+--- a/src/metadata/cr3_parser.cpp
++++ b/src/metadata/cr3_parser.cpp
+@@ -32,6 +32,9 @@ int LibRaw::selectCRXFrame(short trackNum, unsigned frameIndex)
+   uint32_t current_sample = 0;
+   crx_data_header_t *hdr = &libraw_internal_data.unpacker_data.crx_header[trackNum];
+ 
++  if (!hdr->stsc_count || !hdr->stsc_data)
++	  return -1;
++
+   if (frameIndex >= hdr->sample_count)
+     return -1;
+ 
diff --git a/meta-oe/recipes-support/libraw/libraw_0.22.3.bb b/meta-oe/recipes-support/libraw/libraw_0.22.3.bb
index c0601f71a8..f65f6b8169 100644
--- a/meta-oe/recipes-support/libraw/libraw_0.22.3.bb
+++ b/meta-oe/recipes-support/libraw/libraw_0.22.3.bb
@@ -2,7 +2,9 @@ SUMMARY = "raw image decoder"
 LICENSE = "CDDL-1.0 OR LGPL-2.1-only"
 LIC_FILES_CHKSUM = "file://COPYRIGHT;md5=1d66195044cfbe4327c055d1c9c1a229"
 
-SRC_URI = "git://github.com/LibRaw/LibRaw.git;branch=0.22-stable;protocol=https;tag=${PV}"
+SRC_URI = "git://github.com/LibRaw/LibRaw.git;branch=0.22-stable;protocol=https;tag=${PV} \
+           file://CVE-2026-150718.patch \
+"
 SRCREV = "cf02d66eb5c19d4e46df7aee0582e47a4918509a"
 
 inherit autotools pkgconfig
