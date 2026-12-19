Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10297.1797657130180276404
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:12:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=UlpAWrhH;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a43c0b706so4203974eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:12:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657130; x=1798261930; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W4o08CEJtAya5AwLjo10KkoyKskPpuA5o3FqnCCBtVM=;
        b=UlpAWrhHgmDi2/L+0EXPPDT0ucxH1plVDwPar4Z60774ByLSIvvSxyO0kUIcKPlLor
         4yu/cxc8lM+aeYkh89dszBKcHSY3PaC1hQIvoTqaJc7Vpryh2BpKIO9hnRukl65+BCvU
         8ZB+wL6VDw0bhga/efFm9jKoc3ir/n93PMGrVY6EYgID2s0Yssp5nUC4GpKKOaNaDiQ5
         1e1d5o1JRHpDek/qTnaA4go7lcs0AZb4CqM1v5dw27+JENMCZ4edsWjzWgEX+chy7x7K
         Ab508/4Y0BVYTFpAxN/0xBorrDnQrfYyAH5E1MbMFz/bcPNeMp5VNWtMoLXFs0ZDxh9K
         pAuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657130; x=1798261930;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W4o08CEJtAya5AwLjo10KkoyKskPpuA5o3FqnCCBtVM=;
        b=t774JgyKaImbiWOU2DevRpUKX7/axnXeERgOMyx05oZGgtiArPOI9nYCGQOK3DVG7i
         UM4v1zDmFMmCuGdBg2dpd6n0AL9fKdN4C4Ddc7GXXhNz8Au4wiXPPXR2btlcBDbmFCTi
         x1YCZfF6b6uRfUsoEHBEYGPyrv4+qWDnZy8LD7xjfZSmQYhoIxBetRIiHltc77AiRxcZ
         TK+YkDgvnqxXMDDPe3mLctIDP5uCtS3R4YF672tKrB8V+P4Enpb1/spzRLjE3v/wFFxs
         B2yI9rBHcoGfxVPzKD7HAGbM3f7g70bFGwJOEWhaiERTgvAAyburHlinshYdxmDEMx/3
         3OPQ==
X-Gm-Message-State: AB4q+uEYZuwEUD4g+Wa6XVGnbWx1D2ZePSS6BAq58C6c18IAnAfIrwOQ
	+1P0XEB52j8cqc/3o1iwacZVhlEbp7tN/FzeigChUkXXx19zzMS3fw/F8/miw5iJ0Yo=
X-Gm-Gg: AZFdTZeQ3OZ3WetSgSqBU6jtcKLpTUQYJxuRr87euCHwZjFJKrazoqIciAwDhTEt/IS
	ANed3pV3HXTNYcI/1zv5Oukn3d1/kX7+wjghL3JC5GzX9WWFLoPwZX59fHDjVdqPi2pRR1SOu9T
	3dv4oZWupjGIYFV90fbUMNifLRwJ2v5aqqH5ozjl/xODIEj8vKzvQj+2NYGIAHJt0aMPyb/m9oG
	aAGAnJKz1Zf1paTMcMAKAzX9hGJoe2U6284M2opK/jxrTtfC9n5YnohcWQKlij1ZEESjFAwqyq7
	gmXxWslUos47MGw1Pvwpf/rWhQH/FmDx0C8M+G18yeDDYtRSegST9uiub1B4v8d8LjF8CxjgUBb
	Oa1R7ACfPtFa4/w1ialSZiKIKpjzwOqTxjtFPNZeM4a4xAF8xnWNVSkGc6QsD0k4YU61aoMbE1U
	6DthT75d4+CG2qycBHa+HlY5/3fuJ6a9ikwHwSUwoL1wKdKB0661RrEkePmTx1mjFfB30bR3l3Y
	h2ddDNZv0QAtz86gXhmjjnSJ9awIC1y7QCE9zVO2K33nnHIo4Wm2LRrqxnu68Qfovp45urOf5Kc
	+m8wvUB4GIbNIyPxjR169EMWzzZQNS7uJ+xf4AQqtJc9ag60OT8hnYC4rxSphHocsSKQ5DCUlnJ
	yypzIiDY7TFKgGdTU1/Qu7J+y9gNC+N/nN1+Lnk8HU3aYcugaLY3u5grjD+Y4hBevCBm33kD7li
	7zuZDcwXyxVN30XFmDtpcjne64QhkGxdEaNwaplDgJ+XslDhJay5+bzaRIGV4MpWxJavq5IoBs7
	TGec8kHP/XQqoAhfJW2zsYz0+a7jawPAFnGLKLyLKLPPXjiwK+9kABPX+eq12U73E5/4eQv7NO6
	47GMe6Ig2hdEEahJXoGQ6nGhiQ==
X-Received: by 2002:a05:7301:2f86:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-38a99f970e0mr976164eec.3.1797657129520;
        Fri, 18 Dec 2026 21:12:09 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.12.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:12:09 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 23/32] python3-pikepdf: Upgrade 10.18.4 -> 10.18.5
Date: Fri, 18 Dec 2026 21:11:35 -0800
Message-ID: <20261219051144.75146-24-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
References: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:12:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134690
Content-Type: text/plain; charset="utf-8"

- Security: image extraction (PdfImage.as_pil_image and friends) opens
  each stream only as the format its filter declares, so a stream
  declared as JPEG/JPEG 2000 that holds EPS is no longer handed to
  Pillow's EPS plugin (and Ghostscript).
- Saving with deterministic_id=True raises OSError on write failures
  instead of aborting the interpreter (qpdf 12.4.3 enables
  deterministic IDs when SOURCE_DATE_EPOCH is set).
- canvas.SimpleFont fixes for /FirstChar, /MissingWidth, fonts without
  /FontDescriptor and malformed font entries.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-pikepdf_10.18.4.bb => python3-pikepdf_10.18.5.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pikepdf_10.18.4.bb => python3-pikepdf_10.18.5.bb} (96%)

diff --git a/meta-python/recipes-devtools/python/python3-pikepdf_10.18.4.bb b/meta-python/recipes-devtools/python/python3-pikepdf_10.18.5.bb
similarity index 96%
rename from meta-python/recipes-devtools/python/python3-pikepdf_10.18.4.bb
rename to meta-python/recipes-devtools/python/python3-pikepdf_10.18.5.bb
index 2bed39aabc..21fe094465 100644
--- a/meta-python/recipes-devtools/python/python3-pikepdf_10.18.4.bb
+++ b/meta-python/recipes-devtools/python/python3-pikepdf_10.18.5.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/pikepdf/pikepdf"
 LICENSE = "MPL-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=9741c346eef56131163e13b9db1241b3"
 
-SRC_URI[sha256sum] = "897b3644dc7931f9575fb98489a5f1c225e23be4862d88db95b9f1fc252f985e"
+SRC_URI[sha256sum] = "748c9371412034c9b1c3f4306014c7e2b95582b724d2f8ff05a0e2c848d05681"
 
 SRC_URI += "file://0001-pyproject.toml-Do-not-strip.patch"
 
