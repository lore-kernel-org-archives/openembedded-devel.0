Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11649.1796296640311043152
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:17:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=kiZ0XTSx;
 spf=pass (domain: gmail.com, ip: 209.85.215.170, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso5931098a12.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296640; x=1796901440; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D81y2/lor3rh4hWKXgGLVrLLCf6bAcf/n3BueFWHfjk=;
        b=kiZ0XTSxkZH6ghUXAiBFZca4EtHS/DcJi05pof6IW8fYybsDN0wfMJ6Rz6Xz558Y8y
         TOmk3UGNV4iLCX9pUaVtFctwyv2rbfhmS5ccXN/qNiX2ihKIPpcoGHHC8+rU7z6zoFji
         ZXYcWr6bSV8DWbShauFlPQB4BDMOZFDdCeR1Pxa9YdROfBmLX8Me4rd7fH40++m7K083
         5grf83mTra4eLq1c6Xi0cQ8CA1zVOM4C373Tt0vF4wVnsroHpGQkmpid9UuALKyaiqpq
         q+JNpvDKmLQbiPnz71ZQhY93W9m9kMhEzKXv5P5kBPCV/I0ivm0jS88mr0fKHuSLBrsp
         bHUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296640; x=1796901440;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D81y2/lor3rh4hWKXgGLVrLLCf6bAcf/n3BueFWHfjk=;
        b=C48ha9C/4CVpd43AcP8kcxFNEoQanYRm2AxJiq9be2OSjFMuJXl7qRDyfTBWwkgur4
         3df11sLGiq+FAQp8YKigC/HDZMQHVYIpCJWj+M/q4D1xevWoPHoZSnhtwwh0YSlvk2EI
         G6FhuAEu6NHhCgy+/iPY/Ssdkkj006zI2NQ7SkTVv5q6Qs2LNJnRF654CChL8qJnvkTF
         lvnXMFDCEl7c6nzUUBcwVvXi68892UBs4PBEyBJViFQCN0BenA5dIkENB8PIIvI7w6HW
         ta956o6RqhwBc496sW2LJj2rDqpYjaCOkCbRvwLUmWRmIfsGZennex0kBbVEgFHx36+/
         rmnA==
X-Gm-Message-State: APuU4Z8nGtqRD4Bdip8VAEHHRhx76FMRwc7NvEHAlTdmNXIYLJ3IjSh5
	k0jXZuGGX/Zgessomi0GRISW579YxSTxX1fgHQsqufs/TezWZlH/u62HUQCS/FG7
X-Gm-Gg: AZFdTZdM6ApmwnL7UiYi8cT2gCJDrYVVTzjG0kS8quZrT+lB81ijitOCQKsUV3PsN4F
	AnI6b3xdK67ozFNNViB9fFcz20NOZeh3SCSNYvwO11CYb+uNvk7Q2FI/BGG4fBVZ61BjzInPEbF
	X/JrsxOPstT4lR8ZXU8MH4J2G8NJDHyGubF1cYZsoB7sA5zWhNx/m7ig2DeU5sVxa7khbVIxpIK
	6OFZRgpymBrxOjHYHt/yR4HYEhVZXODXJ5cu5pTTLWRugoL/zRdqy8cYVBdBrwGngQ4iuEm6Zj2
	4YIwQgGaOskNeRVER2pT5j5D1rwkq7fyz+XGumSHw/SKLIakou8vAt1GdTizB0W0+qJVdoJHUN/
	9xnTw6miG5hmfwTgcYRatgVAWUuYWNOzVwJgvPTn+1tY6jNqNlAsDatBlyzt63SYdJ2e2odsUF8
	yFR/jC8BeHhifIcnLIbaXu2tUIL5WFZwrLtd5XX5kcjnXtuV2ZXNDfRppbziJs9SZW3AHaof1nq
	D6rIyNBNcjCrl97ZSUcN1cTVkFB8bYUny0WEmubHz6ZX3XVb9HxhoPC6drM9cy2iy15ri1sNVqO
	Qbl5Nhb0Jn7uN4ItcaPudHCwCSP+lkx3JQlLjqSZoI9fcVY1VTXdTs4D9dAvDdrUuJz93KSMAcf
	p359CdSoMNGat62tIbr8pnA==
X-Received: by 2002:a17:90a:ec88:b0:3b3:b0f4:1bed with SMTP id 98e67ed59e1d1-3b41c8d4855mr41213649a91.19.1796296639729;
        Thu, 03 Dec 2026 03:17:19 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.17.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:17:19 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 57/95] python3-sqlparse: upgrade 0.6.0 -> 0.6.1
Date: Fri,  4 Dec 2026 00:13:28 +1300
Message-ID: <20261203111406.4182597-57-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:17:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133947
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Changes:
- 0.6.1 is the final release: the project is no longer maintained,
  no further security fixes are planned.
- Security: dollar signs are escaped in the "php" output format to
  prevent PHP code injection (CVE-2026-112307).
- Security: fixed quadratic CPU use in format() on statements with
  many unclosed quotes (DoS).
- Fixed IndexError/ValueError in format() on some malformed input;
  sqlformat no longer empties --in-place/--outfile on failure.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 563d99980dc158c27d3dc27aa1c02ad7d026ce4f)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../{python3-sqlparse_0.6.0.bb => python3-sqlparse_0.6.1.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-sqlparse_0.6.0.bb => python3-sqlparse_0.6.1.bb} (83%)

diff --git a/meta-python/recipes-devtools/python/python3-sqlparse_0.6.0.bb b/meta-python/recipes-devtools/python/python3-sqlparse_0.6.1.bb
similarity index 83%
rename from meta-python/recipes-devtools/python/python3-sqlparse_0.6.0.bb
rename to meta-python/recipes-devtools/python/python3-sqlparse_0.6.1.bb
index df196dfa36..9308684d99 100644
--- a/meta-python/recipes-devtools/python/python3-sqlparse_0.6.0.bb
+++ b/meta-python/recipes-devtools/python/python3-sqlparse_0.6.1.bb
@@ -4,7 +4,7 @@ SECTION = "devel/python"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=2b136f573f5386001ea3b7b9016222fc"
 
-SRC_URI[sha256sum] = "113c35c75365ab9cc9c7231d68c6428fb11c085fc8e9eb1ad659b7ddbf6cd2b9"
+SRC_URI[sha256sum] = "ca722573f848ff2d30e40ea30f53a104b7dea7635ea9285891263eb2c58fb6e7"
 
 CVE_PRODUCT = "sqlparse"
 
