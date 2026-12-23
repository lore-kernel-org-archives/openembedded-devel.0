Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4064.1797999977220837747
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:26:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=CxlnRW+q;
 spf=pass (domain: gmail.com, ip: 209.85.214.173, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f596345d15so8150595ad.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:26:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797999976; x=1798604776; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O/wkRxLB4eshUA5jRTRGlh3X2GOELgM1YRvcDTh07BI=;
        b=CxlnRW+q3lTjUHevSqjtwt9G6MFs4yjWIAEKoArWUu+Sa0fYzHKDzpg2MgtXkQSk92
         aePjDkM0jyQzJUFabWqbomUfpGVvKsbo9UcHhU1uhnlc/kK24Vd4XIDTZkYZ/9GQEMz9
         RXxDATJ3exmLA/6iMF7lBvvSX8EPCbRC7tR2amVqLfhXaxDGgBBiv3ArLg8OAfx50yd4
         yu6mAr1hqbaEMBb/nTI9fROLTM7ljfUh/6Vq2OpTF7zQ/1QLAaRd2vIkAZza7y/nJaDf
         E6n6yPfd5V/7nsuzYUfeBs36/IF2awVZVdzQJnVNXLe79lAV/6yUtv411ssoEkdTY/xc
         A8Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797999976; x=1798604776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O/wkRxLB4eshUA5jRTRGlh3X2GOELgM1YRvcDTh07BI=;
        b=A94+AEkQkbHFirDRCGfI59i7kqn234Q7bCXBQ+kL8hDLS+621fsVq+UkHc7FnoqW91
         8LVufS7IHJmGm4r2MQYYx1Eu63VTciFljNo+qCmBm/2JG5hmaGcQEnv0Z3MrZnw5m88q
         cymxycvFWgywM5IKjX8bku5CLO7CRgkNxjdVBi9kjavZGMppOKCMj+TaU5HrbptjYk93
         p9bsgotLzvBqgnAz+AOPNRWqIyCs+M0VPgSz5x82xVR7F/qJXWkvaFiwIz99giXeCMKH
         8O9MPzW/TES4Kefhpg6HP6/6lcBsQWx/zfAUHQUAqdSPTnij78q2a79o/oI7IYrfe6uw
         /IlQ==
X-Gm-Message-State: AB4q+uHtUHFF8Tf+MRv5Wt/OELvWD4iPn3OFZy7dXH56tQGhrJpvOis5
	0HKA2vzLUiZymF2SjshjdAOO1xddvo+MDI5dvaIyqz3WmVWqSZapgxAHC9Wziw==
X-Gm-Gg: AZFdTZcDclJOsOtCwG8y8rhDzh32XbLYjpRjn6zCUi3WDzUpuSgWJw3cQzvbYREE1wz
	JAu7xfsXlbe9UEMwSZ2HqL5+ElPq8QGqkrwitDDr4Gg2y0IISwJkdZKRe7jsZygeNhGJS1jBYaf
	1VbL4llq3SxMBwuioeOqRdmIj/ELDO6Mv5pE1ZwSQydBHTMP0tKztGeag176/N9wr42byf8EhjN
	777LB5hPUgNnuqsDz+H8vKXMQTggCPPriNvN8i6rIwDKeUNmvw+9G48C+i9aPKCI4eBIfS3mGWo
	N3a0NzYIUyUaF3qkznpoFqiedlFS+rE/9aGCf3nOoxOzPOmDVnc4RKsmJK7EaoNdO0XdrCs7srY
	+NHUV/i7I9Yo9IblvKCdp7zTMp71pQcTJWuVu8TwWIXEBwlW6NvuwifZ1vYZCR4J/DA8OxGyKrV
	farNH75VxFjJaHRWsFSmAWlNqNN//1Wz0at2jr7+XzzuYBWu63AgF3Bkst+8CNNOXmzLE7Waz+5
	vibtS1OwM2XKKMMeh5YF7Y4V9F3R9oAy0nCw/wRxDDqJTx9XEf8wR58UNjBCKGguU7MgHUZUusY
	urTUP2UEED2R+2Pz5W62vdtKjFkLLED8/elgv6D3+jK0AH5GaDmhyiHjTllHi8romjv9J2FmOfD
	i7uQ9hujfLffwSMhAmyPihLuqo+1a2QavWza+FGjX3VtA3w==
X-Received: by 2002:a17:902:d585:b0:2f7:6c4b:d61e with SMTP id d9443c01a7336-2f77210a852mr35233575ad.7.1797999976510;
        Tue, 22 Dec 2026 20:26:16 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f749003e7fsm50843245ad.64.2026.12.22.20.26.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:26:16 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][PATCH 10/10] libraw: patch CVE-2026-150718
Date: Wed, 23 Dec 2026 17:25:44 +1300
Message-ID: <20261223042544.906635-10-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223042544.906635-1-ankur.tyagi85@gmail.com>
References: <20261223042544.906635-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:26:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134942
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
