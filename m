Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11644.1796296622958359431
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:17:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=OrcirHS9;
 spf=pass (domain: gmail.com, ip: 209.85.215.179, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cdebab6fdb3so3816949a12.2
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296622; x=1796901422; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eMUd5Ff9JiG6/IERN+j/dwRLj8X3TPFLYutqVCz6oMg=;
        b=OrcirHS9uKOMWVQfrlKk2qLRYVTcdtfjEAdF0e16fmRj4uoXe4JJ9zAV0OHbCAk6H8
         JYQ+1yzHfttC3Sra3DUYrbkrEDikTlPYJk0Occqqc9xglKSW9qzwqHnL91wPxJzwKRma
         nr18N3F/iXqEJbars1grSvYUuW303u9ZZhf5LAH6/gphrsduN/ZabQhmIIjBNDIojnym
         4kRfqBjMi79O9wTtaaj3IKeEkKDOkRhilno4aUv98WYN9GC48dxCZafaIeYWEMdHdYKQ
         aL/y5RpLrOaOzknHYheWBiSFGswp6S8LetSAIE4b3IT8oJgBLgzDB0T5/wTIc/pBoa2J
         rQpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296622; x=1796901422;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eMUd5Ff9JiG6/IERN+j/dwRLj8X3TPFLYutqVCz6oMg=;
        b=xWJSsa3Cu2JfWMCPKGE/JIICVE3THgS5I9tirQ/EFV4UA3hSZUA+GCAZ8iE3Hi5M49
         zq1OnsO1GXNtFWSvbczZm/j72G0xi3SKhSlpcAommgzGKtDDaCnb5pNzD9jDh9h5ZrE2
         wcu8YCYOTt3JiRHH6AD7mvl+thuaA+yVo5RMY2Nws5t9ixdfiRFBuzFtJX/IecQ8HeND
         V3X6quJ6WCcO60D5C2EIfiVth3l/hABic1QKrSpIal82J09JXeffY8Pnk5Ck5wgebKWY
         T4fFfd3ZVypGcrQpvl/ckhenjpCDnktBKc9hza4oW0LWzx8RjPwcxih8LJ/Esn4l1JiP
         tbmQ==
X-Gm-Message-State: APuU4Z/wn6WiXJWLCDOvF+LyfO+3cXBDVvRrWJnX/yXVaowEjJI/JGPl
	WIc2rVx3yXBff0WjnDzzckEjjsHI2tQlTuG59oY7hGDNz+6tVnq/BK0B2RxFIuBo
X-Gm-Gg: AZFdTZdSwpZoFFTHssE0EWZTL32OaaVzFmrgfhzgO4miuLkPWOlE9giH/3L4d7LOBYM
	gPaWa7aVJdAdRhE9NFkWNiu93v7ff0HR5FU9c2noZbbbXjfj+D0taheGmiJ/MKuvwQmecVrJskC
	zHwmhGl5CpvhMd3QxwTCFRdd9+WhAOuAKquV5uK+p++JMUCIZmggfKohDHAYjrJRjVqdX8eKBtD
	M2hcTkIZvJBzSbY5cCnLxijnMIV7bDNorBxuOsiJOB9JUSuoz9+is5jhq7nQ9RJecL9mI456pUC
	66fE7McgR72didswRL4xt2FruOkxqICBpg9rQWnrZauZlXfbmSWl6R+x9aP6Zf5UegJa6imardt
	/dXMiG4MXt/2iisHWr3InhTrkjw77dh3ooR8sqPaW6Xg99D8b+FqwAcMjuypaGZ5fAD/x4htDRz
	uuJfdbHxqFwM1O2PD+XrNzP/bbkrueWGfBCsjBjEVWshBTH7Y4Yc6SDSeUGE0iOnUvjxW8O6yyN
	q/LUcuyBZt32cJpbY2hazHcwAOEq5aRepxcpZE8WkZHP7qnvYuzRQYy9acC9Z2hH4w9wFAGKx2C
	w15WZV9Rt+mHPzt7VRQf27r3eCurufzc7IcHbaTKmryl1+Z3A5HGSWgpby374R43O6pIU5qbL7y
	uEz6DlVLOf+YLrMX79JniDg==
X-Received: by 2002:a17:90b:1cc4:b0:3ac:ffb8:1809 with SMTP id 98e67ed59e1d1-3b41caea9e3mr38137824a91.39.1796296622314;
        Thu, 03 Dec 2026 03:17:02 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.16.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:17:02 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 52/95] python3-py7zr: upgrade 1.1.3 -> 1.1.4
Date: Fri,  4 Dec 2026 00:13:23 +1300
Message-ID: <20261203111406.4182597-52-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:17:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133942
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Changes:
- Security: arbitrary file write above the extraction directory via
  a symlink chain (incomplete fix of CVE-2026-23879, GHSA-jwx8-hv8g-
  gjjq); containment now decided on the real path and member names
  with ".." components are rejected.
- Security: memory exhaustion when opening a crafted archive header
  (GHSA-6pr6-cqpq-x889); extraction hang on a crafted COPY stream
  (GHSA-v999-q5cj-95jg).
- Fixes: PasswordRequired raised when writing with a crypto filter
  and no password; extraction workers capped at os.cpu_count();
  archiveinfo() on empty archives; non-seekable WriterFactory
  handles; Bad7zFile on truncated headers; dry_run honored.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 38bfcdf09de341207cb782c44a688ee7df4fa8ea)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../python/{python3-py7zr_1.1.3.bb => python3-py7zr_1.1.4.bb}   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-py7zr_1.1.3.bb => python3-py7zr_1.1.4.bb} (95%)

diff --git a/meta-python/recipes-devtools/python/python3-py7zr_1.1.3.bb b/meta-python/recipes-devtools/python/python3-py7zr_1.1.4.bb
similarity index 95%
rename from meta-python/recipes-devtools/python/python3-py7zr_1.1.3.bb
rename to meta-python/recipes-devtools/python/python3-py7zr_1.1.4.bb
index 1cbbe12fe4..102d4964eb 100644
--- a/meta-python/recipes-devtools/python/python3-py7zr_1.1.3.bb
+++ b/meta-python/recipes-devtools/python/python3-py7zr_1.1.4.bb
@@ -5,7 +5,7 @@ SECTION = "devel/python"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=4fbd65380cdd255951079008b364516c"
 
 SRC_URI = "git://github.com/miurahr/py7zr.git;branch=master;protocol=https"
-SRCREV = "e278bc05cc937ecd1ee62bc6a058db3a21e66614"
+SRCREV = "c717d21171bdc66b6370040dc95a6ce9036f4d40"
 
 CVE_PRODUCT = "py7zr"
 
