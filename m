Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4065.1797999969538027674
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:26:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=N4bWdtxO;
 spf=pass (domain: gmail.com, ip: 209.85.214.171, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f71743cfafso9229985ad.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:26:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797999969; x=1798604769; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iQp/isHCIENTOfs7qISOFMKy7S/9dUcrwGIGBD3jkSg=;
        b=N4bWdtxOMDvOq1lupMmc7PXsSjel48NiihxmhJactyq1nt74VZeww2fWjgzkEbRFcf
         B3fDpzKRTYOZzurvj3D9B0uP8W3ZSqKRN9X12JG8COPEH/KShQ6UKQhZDcgFCeRnLtHZ
         JEju+YtpC9mqXJV/e6QNdtQPtEfpusJqenqyYy5TuhBBeVrlbZCX08A0FffgA56Gg7zS
         PowEcVsLtvS7jwpa4Pk6cUwLntCj8wwRkJ75WDcfhZs8wtw+804XEZ+mNO3y+vTgDZvG
         bLQ13T0Yg6RjNNdnvg2yOtEBvCD30w6mzJEF/gwSi8BR8OqmhRd81/0E+5pN0U5cMVDH
         3JWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797999969; x=1798604769;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iQp/isHCIENTOfs7qISOFMKy7S/9dUcrwGIGBD3jkSg=;
        b=tHhPMVDoWqT0zJLRvNzeejcmjwljQLC5UzyMjqSOwHJJsTsAF/TN0m+zHrqBwRwM7t
         4iwk7FDUvEhBMOexqctZ2Rre9pzutfZcBJpmamI7iha6FR63rR2SZBNxI5Nh+sJCZI3L
         cGTpt7ET0oyoquNkpWjTET2XwO2B2/Q0r4yNLxnGFjymr4cqJS0Lir/4nxzkc4frjvPR
         E6QhVsLcvwOdKOA+ULXJ0kV1AOUcYqlT4SfOyB7WVWZ8b7sdJ84AmV+U0ZwGFFA9K71J
         sPz9dvv45ru6I9ydFbnE3sEAHPeymQfRrY64L3J6aGGh/i5XRhc8PpBHxYCzj3TlFHKT
         SbYw==
X-Gm-Message-State: AB4q+uGUm7ApXGpWsjLmYPl+6ZNoItI1y21s5BmF+be9i3zt/P6GTdql
	nkerMx1CSZFn3U1t8M1+cTixYiQDIxHB+aiy/qucF3hEcRB7Ni+1puiH82MjXw==
X-Gm-Gg: AZFdTZfbVt3LMe+zez9bgg5fUb076C+zRRg3dti27OTtFV0rTl/CM6eGMviHYhOTEUn
	AtrsjaNF44y6CcqMv7qSDbp0u9ZZuelpzduxLjxwkSm0XMgqtrslMPtsdFaor89ID3HK0+ashtS
	HlruBieUZyl8X6EZgMEvb+0vG1+5rxiLwxL6qHT7wBIBMjn+azC+z+FABbs5jnwvMVSn66VS1Pq
	wdsN2QZQOFhTa36tUqXHEII7us6hutbB3hXFYyyiiNjA3FJ86BhZfBERWlDAXh8g4v0R8e+49Sk
	M/C+t1NG8KN0tAxm7ROC1g4D1nnPrn5V+yrrhvipWUWgTxG60AfoUBB3+IDGv0F6B8WcLWOB8Fa
	lFF4F4Qg+E1LdsWwKOM/iVl8uDBo9R2arEIqW4ZIGSx/CV7y3Drtx8TN9q+Bbf6De6uW3WXKRUi
	dDqMfPXpgahhENQrrlSZeG+2kcKb01J0KplM2DcuQPEO649wS1d5RSsDVy1R19ChdtvDcNoQVRD
	8AKOofI0hUKSMCMWz+YPGAzlZAyjZNxquKbY00pUuz3FQkBFIWEEoqBMQrlNi762Yt8bOo6xUUI
	KpcuEA1YKz7EmlnQYaAJADKOJdSkj3naC1h1iQkve6amsfsZXLqdol55bHwqriUZItUi350RZW1
	ONz863GJJTru2nIG/QXv277vAI69h7d+Dm1PjRMqBPEHcYg==
X-Received: by 2002:a17:902:e805:b0:2f7:163f:e4c9 with SMTP id d9443c01a7336-2f7722cca5bmr42137085ad.32.1797999968833;
        Tue, 22 Dec 2026 20:26:08 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f749003e7fsm50843245ad.64.2026.12.22.20.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:26:08 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][PATCH 7/10] libvncserver: patch CVE-2026-157866
Date: Wed, 23 Dec 2026 17:25:41 +1300
Message-ID: <20261223042544.906635-7-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223042544.906635-1-ankur.tyagi85@gmail.com>
References: <20261223042544.906635-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:26:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134939
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Details:
https://nvd.nist.gov/vuln/detail/cve-2026-157866

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../libvncserver/CVE-2026-157866_1.patch      | 41 ++++++++++++++++++
 .../libvncserver/CVE-2026-157866_2.patch      | 42 +++++++++++++++++++
 .../libvncserver/libvncserver_0.9.15.bb       |  2 +
 3 files changed, 85 insertions(+)
 create mode 100644 meta-oe/recipes-graphics/libvncserver/libvncserver/CVE-2026-157866_1.patch
 create mode 100644 meta-oe/recipes-graphics/libvncserver/libvncserver/CVE-2026-157866_2.patch

diff --git a/meta-oe/recipes-graphics/libvncserver/libvncserver/CVE-2026-157866_1.patch b/meta-oe/recipes-graphics/libvncserver/libvncserver/CVE-2026-157866_1.patch
new file mode 100644
index 0000000000..6faf435ce0
--- /dev/null
+++ b/meta-oe/recipes-graphics/libvncserver/libvncserver/CVE-2026-157866_1.patch
@@ -0,0 +1,41 @@
+From 41a35766bc0e4134d434e6ab3cce47bcaab5cd7b Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Fabian=20Gr=C3=BCnbichler?= <f.gruenbichler@proxmox.com>
+Date: Fri, 18 Dec 2026 18:20:15 +0100
+Subject: [PATCH] libvncserver: tight: only use 24-bit TPIXEL packing for 32
+ bpp clients
+
+rfbSendRectEncodingTight() enabled tightUsePixelFormat24 from depth and
+the colour maxima alone. Both are client-controlled and never checked
+against bitsPerPixel, so a client announcing e.g. 8 bpp / depth 24 /
+max 255 makes Pack24() treat beforeEncBuf (sized for 1 byte per pixel)
+as 32-bit pixels: it reads 4 and writes 3 bytes per pixel, overflowing
+the heap by up to ~2x the buffer size, and CompressData() then sends the
+out-of-bounds bytes to the client. The Tight spec only defines 3-byte
+TPIXELs for 32 bpp, so require that.
+
+(cherry picked from commit ee369da52afde00b65ec71ba605f65a872190dbe)
+
+CVE: CVE-2026-157866
+Upstream-Status: Backport [https://github.com/LibVNC/libvncserver/commit/ee369da52afde00b65ec71ba605f65a872190dbe]
+
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
+---
+ src/libvncserver/tight.c | 5 ++++-
+ 1 file changed, 4 insertions(+), 1 deletion(-)
+
+diff --git a/src/libvncserver/tight.c b/src/libvncserver/tight.c
+index 2dcf1ab8..7b401c4d 100644
+--- a/src/libvncserver/tight.c
++++ b/src/libvncserver/tight.c
+@@ -284,7 +284,10 @@ SendRectEncodingTight(rfbClientPtr cl,
+        uses, on average, twice as much CPU time. */
+     if (cl->tightCompressLevel == 9) cl->tightCompressLevel = 3;
+ 
+-    if ( cl->format.depth == 24 && cl->format.redMax == 0xFF &&
++    /* Pack24() reads 32-bit pixels: only valid for 32 bpp clients, depth
++       alone is client-controlled and need not match bitsPerPixel */
++    if ( cl->format.bitsPerPixel == 32 &&
++         cl->format.depth == 24 && cl->format.redMax == 0xFF &&
+          cl->format.greenMax == 0xFF && cl->format.blueMax == 0xFF ) {
+         cl->tightUsePixelFormat24 = TRUE;
+     } else {
diff --git a/meta-oe/recipes-graphics/libvncserver/libvncserver/CVE-2026-157866_2.patch b/meta-oe/recipes-graphics/libvncserver/libvncserver/CVE-2026-157866_2.patch
new file mode 100644
index 0000000000..af5d80d70f
--- /dev/null
+++ b/meta-oe/recipes-graphics/libvncserver/libvncserver/CVE-2026-157866_2.patch
@@ -0,0 +1,42 @@
+From 094abc55910fdb4623679552c20215ba72882a75 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Fabian=20Gr=C3=BCnbichler?= <f.gruenbichler@proxmox.com>
+Date: Fri, 18 Dec 2026 18:20:30 +0100
+Subject: [PATCH] libvnserver: tight: reject clients with unsupported bits per
+ pixel
+
+With WITH_24BPP (the CMake default) rfbSetTranslateFunction() accepts
+24 bpp clients, but the Tight encoder only distinguishes 8, 16 and
+"everything else = 32" bpp. For a 24 bpp client, FillPalette32(),
+SendFullColorRect() and friends walk cl->beforeEncBuf, sized for 3
+bytes per pixel, as 4 byte pixels and read past its end; the result is
+sent to the client. Refuse such clients instead of encoding garbage.
+
+(cherry picked from commit 1183e8a628afaaf74ff9cb8f613352b6e3584f15)
+
+CVE: CVE-2026-157866
+Upstream-Status: Backport [https://github.com/LibVNC/libvncserver/commit/1183e8a628afaaf74ff9cb8f613352b6e3584f15]
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
+---
+ src/libvncserver/tight.c | 9 +++++++++
+ 1 file changed, 9 insertions(+)
+
+diff --git a/src/libvncserver/tight.c b/src/libvncserver/tight.c
+index 7b401c4d..a1c33518 100644
+--- a/src/libvncserver/tight.c
++++ b/src/libvncserver/tight.c
+@@ -256,6 +256,15 @@ SendRectEncodingTight(rfbClientPtr cl,
+     int x_best, y_best, w_best, h_best;
+     char *fbptr;
+ 
++    /* the palette, full colour and JPEG paths only know 8, 16 and 32 bpp and
++       would treat a 24 bpp client (WITH_24BPP) as 32 bpp */
++    if (cl->format.bitsPerPixel != 8 && cl->format.bitsPerPixel != 16 &&
++        cl->format.bitsPerPixel != 32) {
++        rfbErr("Tight encoding does not support %d bpp clients\n",
++               cl->format.bitsPerPixel);
++        return FALSE;
++    }
++
+     rfbSendUpdateBuf(cl);
+ 
+     /* We only allow compression levels that have a demonstrable performance
diff --git a/meta-oe/recipes-graphics/libvncserver/libvncserver_0.9.15.bb b/meta-oe/recipes-graphics/libvncserver/libvncserver_0.9.15.bb
index 3a34db81c5..1aa819a1c4 100644
--- a/meta-oe/recipes-graphics/libvncserver/libvncserver_0.9.15.bb
+++ b/meta-oe/recipes-graphics/libvncserver/libvncserver_0.9.15.bb
@@ -44,6 +44,8 @@ SRC_URI = "git://github.com/LibVNC/libvncserver;branch=master;protocol=https;tag
            file://CVE-2026-32854.patch \
            file://CVE-2026-32853.patch \
            file://CVE-2026-50538.patch \
+           file://CVE-2026-157866_1.patch \
+           file://CVE-2026-157866_2.patch \
 "
 SRCREV = "9b54b1ec32731bd23158ca014dc18014db4194c3"
 
