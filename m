Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3919.1797998943993849744
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:09:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=qA1nvghQ;
 spf=pass (domain: gmail.com, ip: 209.85.214.176, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f738ca2b60so7921225ad.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998943; x=1798603743; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FtzoTE3V4W41xwlKehO1qvmXGnEbjuGeIcTNGQ3IX+A=;
        b=qA1nvghQQ82PW4PaBqfKtxOvNs7vuEFd/g4vtMcm7YEAElmU7RoH3ztDTrn7Vnd6JE
         mxDmMAi7uqRgUrEc7+ROeYkAiypO0h0U1CImP6AWDKbX2dFaKf9OtqB/UdfWIAkZuSY4
         mf1+gbKOb3Yd1k9xQdAKFME3/l05dO7LDap8yD5U2+aU2DFIm2IM5xV1qcPlmQI6cOX4
         XTxiyAUmtkH/sPxM55mCXeF0whPdQluXOrLjpw0lnNHl0JIROha4zYYx1+l2K9Zace6r
         ZzoClsKDm6u4f/BEwZ+BYnKfxUCuiUxByZhrMDAMt1tSzlU+R5r35cLvFZsweN12yA9f
         VF5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998943; x=1798603743;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FtzoTE3V4W41xwlKehO1qvmXGnEbjuGeIcTNGQ3IX+A=;
        b=CMSmY/z+y1yiJOaakxQ4C0OOmxQ5S6HMa+a5zHZ+EviMr6hi/dc3JpUy1cWZ5A3J8B
         qZOW3B417G4GiQBWYeOougNZCHnV8XXSlMmJGy3GvevhOhQNLCxrZH4oiXSOehx/Fhko
         YYdOfIQ2l5R5JsSDFB7NnoTN19U7cY9mEqC45w2LzIyVkrLzqPDMsxnDq2z0ztPLolJu
         rUSpcRw+54eX4nT8Tg19kHnLo9FZ5StAKw814qTmX7VQrHLos7NbA38L/iS5F3WINHdB
         QQNLcPpnLappNGisudoHoAGauCyl23ihqQt054/Jc/+V45uLQbVGoF7Ipr7ETPuFfkXe
         ByVw==
X-Gm-Message-State: AB4q+uEj4buFXoRuOKzH9JMpuPU7rvJ1locZyOIITcNv32Znl/tlZBma
	C2OxWN4Y5j+M9oKW/jNebzSyr8jbUY3Ni3++P0GsVpHnZS1puQhJn6DvqAMVww==
X-Gm-Gg: AZFdTZeuKNsi4DJ+DbUr6vVrPZaz5nqyACp+2xqDBTpvWuvTgqqbeB5rRIfS+DrQPJJ
	E//e9hg0MoXtwicSPtlFX0oZq1VWRDNzGbHtoalz3Urykfs41ByuLKQabcZZ47CMuQR/haxUjha
	q6AmfiJgqNa/0PP1l/eaAkrtrq8tpxgcDBtjuOZuPJUf1pOT+HvPDVmWy52M8kmI0hzyJrxIqyT
	n/rvP2FSff+oqsdwQ65qzCePl5bGSnuhbaM9mxJGzwwXR9JL6jp8VMLH9JfHguKJxMGKA45gKgb
	8n7/k0hvavD+b/2i6rUeDfP9UCxG+We2SHSZEwdRqhfKFDFfGMWQsSQqODsyht26lFWDsefBf+x
	cyI7HrG7SHRWqJIL0/JQkzRGgUW4IUX5REAWQJVs06su3S3JIpov5cxYvu7oMbiAJzjMRFJOycq
	jUVLSeVzZEsqY6XwLYMiDnKAwPyzJ5IiMf56XErlJK2hKoncQ/6oS3gJc5FCmz0fgsVaBZ3up/9
	aw8OCbz0qfHjTWq9AStu2trQtcGAsXCa9kN12/5apfu+tB1F2+I0ioSpUTX0s46+WhaCIDh9aow
	UWhr0w+L85/Tt2zCwZMUz1tXzi/v04/xYdyv8nxUDRBY6voocMfRzBsSWE0sxQ+IdQkc6VqBqYb
	+0gTyMts/ktv8mG1iB/1qp6nU+UEAR5Xf0Y/mnci8eEi87xHb
X-Received: by 2002:a17:902:d2c2:b0:2ef:e285:7086 with SMTP id d9443c01a7336-2f77237bf35mr34397425ad.13.1797998943301;
        Tue, 22 Dec 2026 20:09:03 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.09.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:09:03 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 28/39] qpdf: Upgrade 12.4.2 -> 12.4.3
Date: Wed, 23 Dec 2026 17:07:22 +1300
Message-ID: <20261223040733.814184-28-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:09:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134921
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

- Security: bound shared object counts in linearization hint tables
  (memory exhaustion, GHSA-248r-xqc3-9538) and reject PNG predictor
  parameters with a maximum 32-bit row size (heap buffer overflow
  introduced in 12.4.0, GHSA-xx67-gh88-599v)
- Honor SOURCE_DATE_EPOCH: use it instead of the current time and
  generate a deterministic ID for unencrypted output
- Fix a 12.4.0 regression where duplicated dictionary keys could lose
  whole dictionaries
- JSON output fixes (real number normalization, valid UTF-8), locale
  independent parsing of reals, faster --pages with many pages
- Fix QPDF::replaceObject changes being lost for objects in unread
  object streams

Add an upstream check regex for the v<version> tags.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit dd918bd9964230f2466b14ac0c1a6a3f19c63a46)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../recipes-printing/qpdf/{qpdf_12.4.2.bb => qpdf_12.4.3.bb}   | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-printing/qpdf/{qpdf_12.4.2.bb => qpdf_12.4.3.bb} (89%)

diff --git a/meta-oe/recipes-printing/qpdf/qpdf_12.4.2.bb b/meta-oe/recipes-printing/qpdf/qpdf_12.4.3.bb
similarity index 89%
rename from meta-oe/recipes-printing/qpdf/qpdf_12.4.2.bb
rename to meta-oe/recipes-printing/qpdf/qpdf_12.4.3.bb
index 713214ea7d..b1d07d8d5d 100644
--- a/meta-oe/recipes-printing/qpdf/qpdf_12.4.2.bb
+++ b/meta-oe/recipes-printing/qpdf/qpdf_12.4.3.bb
@@ -6,7 +6,8 @@ LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=3b83ef96387f14655fc854ddc3c6bd57"
 DEPENDS = "zlib jpeg ${@bb.utils.contains('PACKAGECONFIG', 'gnutls', 'gnutls', 'openssl', d)}"
 
 SRC_URI = "git://github.com/qpdf/qpdf.git;protocol=https;branch=main;tag=v${PV}"
-SRCREV = "4eba95899886e851cc41d76886483b347612f2a8"
+SRCREV = "ef1d5e746fff340928cbc8ee4dffe82074abbbc7"
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 inherit cmake pkgconfig gettext
 
