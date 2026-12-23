Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3890.1797998869667914147
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:07:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=FOsouS5t;
 spf=pass (domain: gmail.com, ip: 209.85.214.182, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f47a86637fso8932545ad.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:07:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998869; x=1798603669; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WyDWAv/t07/HZp8zmsSu6WmEu1aD05t0SztUhqOvH8w=;
        b=FOsouS5tbUTfkPwz5XpRH63admnubvGwEcu7pExsyYrEfdd1T/yg3Ldt5L6JLJp9mz
         2mIo3d3Yv+ksG9jD8JXunp53v4AzY0zKgGJ/D5FDmTOoEvf9p/Hj090A9+3EaYsNHnQY
         fg2ouSTQF0aa50xj8+ckjJaeFL8kWs0cZFOwJx2v5bKOdT4XrePI0KihD/hw4Fvar8yd
         IAhwi/hwI9Am4QjODmPmCmD1w8bmcZrrATfAcFRMa+d5hKMB3JUwJ0g0Y1Z9o2dtYfr3
         +tsEeDpGI+AKbQ6BafgdIsLYE5FOS/c+ULEbeGr4eE0JHsNiE1QFlI4Kay0afcTJdN2r
         Rtgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998869; x=1798603669;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WyDWAv/t07/HZp8zmsSu6WmEu1aD05t0SztUhqOvH8w=;
        b=FFVvPdbKiIWx7LQ161oVxi/1q1Kb/dFrdqNs1PUErKeWa69XgCbbhzt+F65J9CAhZ1
         50qh8uY9+JHOMH6o6Z/cVU9AIAriPiIVrWcj0PvDLUUj3oKStm07Ll6BaYHfBQRAaavd
         u4uX4vwSmbB/4L/GXH1eeC3tfRsZ+AIRtbUlkmBue6T5p3z2Z2vZg/FI8ajEFJ/lJse2
         7m3WDg2E6Y4gzp+MKwnC4/Pl+FmjSxPjvIQM6NejUakxRfcRRwui2ila+q4PDml1NpO/
         6O0zWrKrQiEk9UFwVMsF+ZqIuNZRkb2fKKqkuooRj5oEhqkOvu7eo6uyYlgHM4kf6u/G
         orxQ==
X-Gm-Message-State: AB4q+uGXDe6wge58YytXEG4DLG/Pxlxl2cEzvNuUyim7evp4OyTAmQwm
	1O+6Y9X56lKPM4AsczjpVl2sFg17VIZM50WCHHBIEBo0oRz8ralQ/qN9YSo6CA==
X-Gm-Gg: AZFdTZfSSAyg4q7tikytRVsnkuvYngLbbQGvF+LK+wjwkuVlnTFH+EG+6Pi6itmQY1g
	+tGyxAr/Nt3xxWSWAdmL4P50cN/4c4xH/JbuMCh3Va7u/0qzY2KvfjLvJP84Tk4+yKdJrTdZe+h
	ETsC8WVCUyl/D3myniPKDCersDWn80UyREbHjxUK7DoHcicr7O58I+/MAdmhK+FmCuk7PXHJYm7
	Tx0trSLnPbXgQkCvq9VPbOSDNyQN2INbNlulWngJzjgLlSyzeGDaljBM42t150/MWG3dy5wbNlB
	2XGqVAjkfDZhIlKPQob8FUXRnp0XQPCdjHW3B2Tjy3Du9FGJy8pvDOuBaoIMzbZFEkbJHvYUouO
	2lIyUz2WQ4DWYvKwV6VVHBINrPTs63x3itp7FrFJU6aF1YZO6RwGjJc28BHhQ4eDvIznPiv4Vpr
	yi4P0RP0a/6gxZYPc7BT8z08ZtrVKa+ooUmx0kxpKEmlfxFRGhEjVE+raCXzmKqN489dTNfXquE
	x77qnrmByppEOVp9PyQdOKiEK6yC+ttwrDd0dqE8SuhEy4y/VWXDmlzY1nvV8KnGvPtIk6mtC7o
	pXzKMbgUcsxLhOIpPVKNWDPpn754Ma6jM7m7zQSOPwuCDn9Gd6pgr4XH1q5/jmDecuNY9z/Vg8y
	HzJo8FX1WvRAYEdzTTdV0mj/TZp9is+WQ0IHgOZRpzFSHJjiY
X-Received: by 2002:a17:902:da8b:b0:2f7:6f9b:7526 with SMTP id d9443c01a7336-2f77236ec85mr35026345ad.36.1797998868968;
        Tue, 22 Dec 2026 20:07:48 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.07.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:07:48 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 3/39] libcdio: patch CVE-2026-146825
Date: Wed, 23 Dec 2026 17:06:57 +1300
Message-ID: <20261223040733.814184-3-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:07:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134896
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Details:
https://nvd.nist.gov/vuln/detail/cve-2026-146825

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../libcdio/libcdio/CVE-2026-146825.patch     | 32 +++++++++++++++++++
 .../libcdio/libcdio_2.4.0.bb                  |  4 ++-
 2 files changed, 35 insertions(+), 1 deletion(-)
 create mode 100644 meta-oe/recipes-multimedia/libcdio/libcdio/CVE-2026-146825.patch

diff --git a/meta-oe/recipes-multimedia/libcdio/libcdio/CVE-2026-146825.patch b/meta-oe/recipes-multimedia/libcdio/libcdio/CVE-2026-146825.patch
new file mode 100644
index 0000000000..111311e81e
--- /dev/null
+++ b/meta-oe/recipes-multimedia/libcdio/libcdio/CVE-2026-146825.patch
@@ -0,0 +1,32 @@
+From 024bbd76507b9ba5548a90e32713b7a2532c2b04 Mon Sep 17 00:00:00 2001
+From: rocky <rb@dustyfeet.com>
+Date: Tue, 24 Nov 2026 08:38:17 -0500
+Subject: [PATCH] Guard against using a NULL udf_dirent psz_name
+
+Problem and fix supplied by Try2take.
+
+(cherry picked from commit cfe052866b0b012126e716ef15a6c0e4d0510516)
+
+CVE: CVE-2026-146825
+Upstream-Status: Backport [https://github.com/libcdio/libcdio-C/commit/cfe052866b0b012126e716ef15a6c0e4d0510516]
+
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
+---
+ lib/udf/udf_fs.c | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/lib/udf/udf_fs.c b/lib/udf/udf_fs.c
+index bb5551a6..c8a39f9f 100644
+--- a/lib/udf/udf_fs.c
++++ b/lib/udf/udf_fs.c
+@@ -846,6 +846,10 @@ udf_readdir(udf_dirent_t *p_udf_dirent)
+        p = (uint8_t*)p_udf_dirent->fid->u.imp_use.data
+          + uint16_from_le(p_udf_dirent->fid->u.i_imp_use);
+        p_udf_dirent->psz_name = unicode16_decode(p, u_len);
++       if (p_udf_dirent->psz_name == NULL) {
++         udf_dirent_free(p_udf_dirent);
++         return NULL;
++       }
+       }
+       return p_udf_dirent;
+     }
diff --git a/meta-oe/recipes-multimedia/libcdio/libcdio_2.4.0.bb b/meta-oe/recipes-multimedia/libcdio/libcdio_2.4.0.bb
index 7d345e2455..19761ed241 100644
--- a/meta-oe/recipes-multimedia/libcdio/libcdio_2.4.0.bb
+++ b/meta-oe/recipes-multimedia/libcdio/libcdio_2.4.0.bb
@@ -4,7 +4,9 @@ SECTION = "libs"
 LICENSE = "GPL-3.0-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=d32239bcb673463ab874e80d47fae504"
 
-SRC_URI = "${GITHUB_BASE_URI}/download/${PV}/${BP}.tar.bz2"
+SRC_URI = "${GITHUB_BASE_URI}/download/${PV}/${BP}.tar.bz2 \
+           file://CVE-2026-146825.patch \
+"
 
 SRC_URI[sha256sum] = "8e6a305f81e45a78b41ce696d34497cc208d97075469d7304c11a6d44bf006ac"
 
