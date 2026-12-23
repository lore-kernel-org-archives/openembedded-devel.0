Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3895.1797998961692896723
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:09:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=f0jGQ7Xx;
 spf=pass (domain: gmail.com, ip: 209.85.214.173, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f554371927so10799205ad.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:09:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998961; x=1798603761; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S8QiLJDwS3Il1/ZHGXHdD7O/HxsrX2vhKP3hwrKvvK4=;
        b=f0jGQ7Xx11YJXd9jqXA0/FPsLk10FGxLMu7kRSekEAbW3RhW7TAL/qBef131U2qcs2
         B1izFDmJWdbBA4kZKOytXqY+p0CcLoCBy7XKylvE3/K/mTAc87M5zMK3OHRP7a0Bq5W3
         bJGByNCRLvZ5MIp+cpChcN6KXK0YGkKJjEMUTRih3PkwGZxYhVl35ydN5Odh06nPHu6T
         KxzVaQb3EfyvxbY928ztkikGKAl5KC4ckwi5jZI6KawAy+/xn3NKa3+UsbrgtTAQvFxW
         GU6MoFqpoWsuma32/aqmsewKjQGDKSl0tQ258PXpCrZXTajkRWiU/vh6XOb1d7RNfH2B
         x5YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998961; x=1798603761;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S8QiLJDwS3Il1/ZHGXHdD7O/HxsrX2vhKP3hwrKvvK4=;
        b=NClH/iPs0vWuhScwmRUkzn+65i583lW06H3xnHu0gM/6mFjllmzkIQzwqJuelyWs0m
         y0RhaB+eHSpL/06BM7T/Ia4dSSR4KA/VuaOC8fAQPmnCPFpNOYEw0rmd+BiJw1iKjQ6F
         iJzoF323+mlegj8XK/Xh0tzfVQcChx6C1WZdmXSIsdivP7osnsy792srWYwA/z9pACIJ
         F4dComF3wt6cAonG8eNGx1TPaJm66wLsnOfo/pwR2cTygpEkOdD+JtrFaxvUwVxGHcF3
         Z4RiTdNrRaeQocsbUv4y5H1Bcg51MAbiM/r4tmrf3iiBD/zN2eM9VpmX3KO97hbzEl1l
         1T9Q==
X-Gm-Message-State: AB4q+uHmy4wAVlCaJf2IyR3Qs9PWkQR3WWuJcnOmKqQQKCkT7HqL7Tei
	mpKCohR6lwVvPY+63KMajUst9kbPByE3Dnd9H/Y20oVvNY50Ht72jiHGmC+Prw==
X-Gm-Gg: AZFdTZd9cdxGwm1vrUh0C2XSf0rgWNjBIahLEXGJW8Uar44wsqXYNOxutoKSgBUiEIo
	ql4ikM0SaxVdJFTNRHvMuIhJmAIBcZjoSeVlztpb6RGEW/3n//s0gdZnkGT9qSmDWzCvb19Mdh2
	PaXBUy5iLZgXutn4eqXdGblU8Ww85CmnFP4aAxDb7j4I1HwhjnmpTyZ2KpQg7lC8u8xWIRsGHTC
	e7ozFOp9iakX2cfqB/8UFTs8fubKYPczMt6uDA54ZTnpLRof+O8Up4VTygeQFrVNC7azSPlj7dj
	70ZxKCDi/MJj2Hfzmq3wN2YDZ7haO/dhw+VwNCqCQb87LlnJAOxV5BZDqkG2So2CGNtdYCsj7s0
	nAQ/vLM2ZQc0o11mDQItkR8SGnl2qhNcXrIruoSO9aFsVH2+2iU/h+6PZwGpALlVmL9UHUE71yo
	Q/fWj0NlP3S8GEix2WbJ97E9LHUS/8Eat+qSNiMNOF//8zbxX5KGYsh5Ywtehmp8Etv3clNiq+C
	Bqj1hLf2frQWC1zomisvTIpFuNgSdjiUjk0kHuhdWIjE2ddUj/PHfKQ2z3BR/tisT/gacIFKenl
	o4HpXYqEc52Ws4Xij5M580fO23zjnPVRDxffG5oMBqV4QZ351ZhcOaOj/4heaypoMQ5BAvgzq0M
	gK9lLsqtNro/ePP6RsfC/36R/lHkxaxVEMyCQ0DfFrvzv5A==
X-Received: by 2002:a17:902:d4c4:b0:2ef:da34:7573 with SMTP id d9443c01a7336-2f765888986mr37627695ad.13.1797998960746;
        Tue, 22 Dec 2026 20:09:20 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.09.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:09:20 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 35/39] libvncserver: patch CVE-2026-157866
Date: Wed, 23 Dec 2026 17:07:29 +1300
Message-ID: <20261223040733.814184-35-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:09:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134928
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
index ff7327c6cf..4dfb3869fa 100644
--- a/meta-oe/recipes-graphics/libvncserver/libvncserver_0.9.15.bb
+++ b/meta-oe/recipes-graphics/libvncserver/libvncserver_0.9.15.bb
@@ -50,6 +50,8 @@ SRC_URI = "git://github.com/LibVNC/libvncserver;branch=master;protocol=https;tag
            file://CVE-2026-32854.patch \
            file://CVE-2026-32853.patch \
            file://CVE-2026-50538.patch \
+           file://CVE-2026-157866_1.patch \
+           file://CVE-2026-157866_2.patch \
 "
 SRCREV = "9b54b1ec32731bd23158ca014dc18014db4194c3"
 
