Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3898.1797998901601432312
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:08:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=YjXC1p9u;
 spf=pass (domain: gmail.com, ip: 209.85.214.175, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f59c999af7so11487835ad.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:08:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998901; x=1798603701; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f+WrMCgnEe6ihCEPLSS9RvaYpUsaZUhg1Pjdr+02k4Y=;
        b=YjXC1p9u8N+1X1mkfQTitMMLllPmQam6YnJ3L0q+hHKe0QBTXZKrmmsLH12jIH7oCG
         c6UOLFbhLMXPldGvPrE7Jm4d7dBvynq35+4ijV2zIoxgsjyeW/cPhoP6d7iziDBS0E3E
         UFm6tFkMaKiKX7bsnPXrn/2CmwTAOzcgnCLMQ8htT5zqYNftmjgpQD2c9eahJwRlWPqy
         BIaXq+d6ANEqMb97vQMPenGwg1dofzl38IJW3eUksYdN9/zLzjcZnuGjabBgQPt5sLwN
         lTXNddNLcux5likgcy25GiOmEaAtEoH7eDWF9/baAm7ywdaXELdLDW1VnlIYalnw7GrJ
         F2Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998901; x=1798603701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f+WrMCgnEe6ihCEPLSS9RvaYpUsaZUhg1Pjdr+02k4Y=;
        b=VLPVOFJMQKfW9x1ouHZGFhBQa3IAuI8bYnj2uEm2pRZMmf3YNqsEy2u1X2g6Vuz8rO
         AKM5o9z6eo96tfXvDvDuOOz4B3oW/LcChFOA4fRXb+4Y8qFmaBY1Q1C+Qkn/+T0SXmiv
         7JqBkYSPZmi4P8nzLOHNKfDl18Qt5gf8hJF5szS6mA/d65VbBf3OjsRHSbLMiUj0tznD
         C4HMAYzWw9dNDNAa3CXVRHHHDBXDrOBHmIs+Hwk6ma8n7wqg4BTwfxTiHpCh1ZYq4hhc
         oxA9oRFVzmWwbFZ5/Cyk9LSrQ3xUJJYfOjwGyE/UtnQaT3pN2q5wl15UNCrTEcBFAswM
         phew==
X-Gm-Message-State: AB4q+uFR6uYZLSiakonbRUVD7lNrRwpH25a4vlKuRGS5jln+0GSQyw9n
	hQ1b80logJB7ZZBVgSrFDFqMq/HXenqBMc7QgRY76FolClqB+od2346aM4TxkQ==
X-Gm-Gg: AZFdTZeEbH+ClvQoxCwtulheTLrUsJb40oZSd0pnkw170+bfXWpqnNL+PoAWrt/iw9T
	bxlUBsklGYesQkbuI9pxwuOolQUpnI2MjBdf/PSw0364yNT4vH/wbwK8xiFTFg3lAwfwpVFWE2E
	0iU9ddHFtZ8ZofxTUmraZe1HjixjgZONqL5l9udycBxbK4uUOVq8SY7Od7YZcF9fwEFEiuzQ4sC
	wlx7lem6buyJTe5k+yQF57ySpQuPFPDwBliPPwUeRtr2y8e7upD3K9b4NmOJNNNXRitY3eOzcIR
	SVjH33oQytDzmEwxSrlEH+iCTRLxskuRcwCB7RGx0pHsEbS+vTCRSUeoqib2yDQuNAxesvFHfzs
	PNnYiDZG5IqIZ7rUgwPIPj6rAsffkxnHsmYQsJjcyztuGaml/eDiPTiLsWUSAHE++fb99GDm+dU
	kGeHQ8qr3s/1OfwUttlBni1TZTeY6Xd2cVnx8X0/eluOV7RjyCAY9iLg0tOBJjoRlc4I2Ty8f91
	p8JZQnuibUSQwm5e2egSAz2q8Yc/Avo5eqaukawPqMOvyvKwZN0yY8cCHT8PO2F7f6aN790ta6Z
	nzjX4RhrKmYLw1RFpN917ddGRgN4pibwbZEhRJ+b+UHMSxWD51giUgVT5bI/BXMNMVKBY+Gu30Y
	N88avrunsEIsMdvmsJSDaDZHktbMKKajScCoVGZE4PMpD0w==
X-Received: by 2002:a17:902:d484:b0:2df:9057:8bf4 with SMTP id d9443c01a7336-2f7723344d3mr37725075ad.43.1797998900989;
        Tue, 22 Dec 2026 20:08:20 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.08.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:08:20 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 14/39] python3-pyppmd: Upgrade 1.3.1 -> 1.3.3
Date: Wed, 23 Dec 2026 17:07:08 +1300
Message-ID: <20261223040733.814184-14-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:08:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134907
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

1.3.3:
- Fix SIGABRT when OutputBuffer_Grow is called

1.3.2 (security):
- Fix a crash when decoding after the end of a PPMd stream
  (GHSA-rhhf-rggw-xcx8)
- Fix use-after-free and input buffer over-read in Ppmd7Decoder and
  Ppmd8Decoder introduced in 1.3.0 (GHSA-56q7-p87j-g8vc,
  GHSA-292h-wr4f-7p88)
- Fix a double free in Ppmd7Decoder when model allocation fails
  (GHSA-8pqq-65h4-fmhg)

Drop 0001-Ppmd7-Ppmd8-Fix-SIGABRT-in-OutputBuffer_Grow.patch, the fix is
included in 1.3.3.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit c5a9e44ee84d63898f2bc7d5cda5029e2ed3f89e)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...md8-Fix-SIGABRT-in-OutputBuffer_Grow.patch | 70 -------------------
 ...yppmd_1.3.1.bb => python3-pyppmd_1.3.3.bb} |  3 +-
 2 files changed, 1 insertion(+), 72 deletions(-)
 delete mode 100644 meta-python/recipes-devtools/python/python3-pyppmd/0001-Ppmd7-Ppmd8-Fix-SIGABRT-in-OutputBuffer_Grow.patch
 rename meta-python/recipes-devtools/python/{python3-pyppmd_1.3.1.bb => python3-pyppmd_1.3.3.bb} (84%)

diff --git a/meta-python/recipes-devtools/python/python3-pyppmd/0001-Ppmd7-Ppmd8-Fix-SIGABRT-in-OutputBuffer_Grow.patch b/meta-python/recipes-devtools/python/python3-pyppmd/0001-Ppmd7-Ppmd8-Fix-SIGABRT-in-OutputBuffer_Grow.patch
deleted file mode 100644
index a31ac621d6..0000000000
--- a/meta-python/recipes-devtools/python/python3-pyppmd/0001-Ppmd7-Ppmd8-Fix-SIGABRT-in-OutputBuffer_Grow.patch
+++ /dev/null
@@ -1,70 +0,0 @@
-From f9c6a0549503f00a1ab0ad58a98a30ee99b96770 Mon Sep 17 00:00:00 2001
-From: Leon Anavi <leon.anavi@konsulko.com>
-Date: Thu, 9 Jul 2026 11:37:04 +0000
-Subject: [PATCH] Ppmd7/Ppmd8: Fix SIGABRT in OutputBuffer_Grow
-
-The decode loop could abort in OutputBuffer_Grow() when a resumed
-decode thread wrote past the current call's max_length. Stop early
-once that limit is reached instead of trying to grow the buffer
-further.
-
-Also fix Ppmd8Decoder_decode because it never updated needs_input
-when input was fully consumed, unlike Ppmd7.
-
-Fixes test_ppmd7_decode_chunks and the equivalent Ppmd8 case,
-which previously aborted deterministically partway through decoding
-testdata2.ppmd in small chunks.
-
-This work was sponsored by GOVCERT.LU.
-
-Upstream-Status: Pending [https://github.com/miurahr/pyppmd/pull/131/]
-
-Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
----
- src/ext/_ppmdmodule.c | 16 ++++++++++++++++
- 1 file changed, 16 insertions(+)
-
-diff --git a/src/ext/_ppmdmodule.c b/src/ext/_ppmdmodule.c
-index dafa1c5..94f7f18 100644
---- a/src/ext/_ppmdmodule.c
-+++ b/src/ext/_ppmdmodule.c
-@@ -531,6 +531,12 @@ Ppmd7Decoder_decode(Ppmd7Decoder *self,  PyObject *args, PyObject *kwargs) {
-             break;
-         }
-         if (out->pos == out->size) {
-+            /* Already reached max_length for this call; stop instead of
-+               growing (avoids rest<=0 assert in OutputBuffer_Grow) */
-+            if (self->blocksOutputBuffer->max_length >= 0 &&
-+                self->blocksOutputBuffer->allocated >= self->blocksOutputBuffer->max_length) {
-+                break;
-+            }
-             if (OutputBuffer_Grow(self->blocksOutputBuffer, out) < 0) {
-                 PyErr_SetString(PyExc_ValueError, "No Memory.");
-                 goto error;
-@@ -1276,6 +1282,11 @@ Ppmd8Decoder_decode(Ppmd8Decoder *self,  PyObject *args, PyObject *kwargs) {
-              break;  // filled expected
-         }
-         if (out->pos == out->size) {
-+            /* Same guard as for Ppmd7Decoder_decode() above */
-+            if (self->blocksOutputBuffer->max_length >= 0 &&
-+                self->blocksOutputBuffer->allocated >= self->blocksOutputBuffer->max_length) {
-+                break;
-+            }
-             if (OutputBuffer_Grow(self->blocksOutputBuffer, out) < 0) {
-                 PyErr_SetString(PyExc_ValueError, "L1586: Unknown status");
-                 goto error;
-@@ -1303,6 +1314,11 @@ Ppmd8Decoder_decode(Ppmd8Decoder *self,  PyObject *args, PyObject *kwargs) {
-             self->in_begin = 0;
-             self->in_end = 0;
-         }
-+        if (self->eof) {
-+            self->needs_input = False;
-+        } else {
-+            self->needs_input = True;
-+        }
-     } else {
-         const size_t data_size = in->size - in->pos;
-         self->needs_input = False;
--- 
-2.47.3
-
diff --git a/meta-python/recipes-devtools/python/python3-pyppmd_1.3.1.bb b/meta-python/recipes-devtools/python/python3-pyppmd_1.3.3.bb
similarity index 84%
rename from meta-python/recipes-devtools/python/python3-pyppmd_1.3.1.bb
rename to meta-python/recipes-devtools/python/python3-pyppmd_1.3.3.bb
index 5af79d0453..459ce59202 100644
--- a/meta-python/recipes-devtools/python/python3-pyppmd_1.3.1.bb
+++ b/meta-python/recipes-devtools/python/python3-pyppmd_1.3.3.bb
@@ -6,10 +6,9 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=4fbd65380cdd255951079008b364516c"
 
 inherit pypi python_setuptools_build_meta ptest
 
-SRC_URI[sha256sum] = "ced527f08ade4408c1bfc5264e9f97ffac8d221c9d13eca4f35ec1ec0c7b6b2e"
+SRC_URI[sha256sum] = "c988577567e013445d32e1beeb4b9713bace51a418a7596d353ed139c906b18c"
 
 SRC_URI += " \
-    file://0001-Ppmd7-Ppmd8-Fix-SIGABRT-in-OutputBuffer_Grow.patch \
     file://run-ptest \
 "
 
