Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11799.1796296506584513234
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:15:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=KUvNZuru;
 spf=pass (domain: gmail.com, ip: 209.85.215.178, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cdd9d0c9bbdso8060265a12.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:15:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296506; x=1796901306; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+O0UqDZR6zQUQePjDEM/PQVl45jzFErxSNsO4JQbPrc=;
        b=KUvNZuruJtQ5BnzhR9IjL2kFW37bDwvsqObDeduM6IjRsiUKByGuaygNFOdW6ctria
         w3yulv8RRN3jk9uMMcRbqX0gnfuGlgUvGDIQacAVVya5qVBpEdDCtbKYQujUAZNQLVpj
         KSAi0Vbl8bVKkjeVSjoWi/WQjdgRLz4HqoAGfh8laPCH7KRzIQAGYK6UKe0FjmH/+887
         CvBFML+qGG3jUu94mXUvnxtbXMOXYgjp5lLyrSJsG19gbEwUP7FVrvV80f0tusxEk/+y
         CQFcAg5lPpsGTMo5i6G+bjyl2ZgYJmajd1L0f+vVNAZ8XwyiNl6sZYaGFA9C/hduc6hk
         Xhyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296506; x=1796901306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+O0UqDZR6zQUQePjDEM/PQVl45jzFErxSNsO4JQbPrc=;
        b=yqWyIzc632FnqIhpyrrdPvd8Zpu1Dj1ZFgArj2QryqOlcnQObAMN6/7ccjPgxVakOs
         +TjA9r3BywP5JSfBqLEkBiqNktojiIWwZ7UZ7rG7NKvzQljjkN6UhKgNA/XaIXnI0HdB
         OnfS8OblnReILPn3gdXDa5ovCic6svDMOyxCsO6KByjrxALclK0HG3+Z3/+AFo8ZdCxE
         bZ2I97PiQTvm/oBvynfqc23TpCWj6Aw2otMUN+/Xm8rxaNspq/M6Jo7T5MGCTNwfQz8U
         DvEa1R6X7SjbqzqaxruCehNEWikg+18areqyCLcHxb7MHZb32LRxgVMNaugc3nl60LJX
         1CkQ==
X-Gm-Message-State: APuU4Z+eqUD+sP+0B0jSVQXk0RVWKMIA06aASFbsX8ljsKFdoqLB0Vki
	aM8yojkcZ9q+ArndZb1Ns4amvG1qPxl1fUWto42UhEUyxqgdL4+PCfb0YLTRuXgu
X-Gm-Gg: AZFdTZeaLdlgQrHQ/B6kkkf6/HUpa5ve96CDUpmCs+Rk65kho2WgVQBWsmfPPXe3axm
	MjfasR4ZwtFSN/zLE5Pphc7Oiqnzv8dIBnR/isiTl/xAK8SnaprhQGdS2oR974GEUNzDCz0DsTz
	8ZqcNVYeC9i/eNifX3tINYujgHmq//PWc8WR3JaJywTe7hKfie5wGdcxg7/vOhoVxsswVnLpjIE
	q/l6RkzxhR6wGmGm09rJs2RpyvX6eHJowow3thUzXRQx5g0kVlCwEJwVed+rScagafSIXgHxdB/
	NcUA8+EeukA2blPv1ryFHHRWiZ+ywCcN4hFxfnnTgE7NbOkWXGN8VipWivQ0nBpai5XCFnBakWp
	g0M+JtE/pwcKO/aU6KYsNYMTk08kdd/Uoa8w9bK46ySClzB0uwjDRBoLoZuGhReAB19Oo11UDGV
	sJE3/JQQOFfKVnF+gX/q2kgtfP8HsJITWts678ZsqIMZVMQfXMwdq9Jwoxo2caExi6S3otwvJkw
	f/Q9KJkxfLaZg06tdTyeAvq3136cN8yz4JTSk0S8uRTsAmSUDeKqw+00jb+tkKOjf1uQ45Lp+dM
	67fpcqqhJ+UrxAvq56OVl1eEZtyVNzvFV9odidwxMk/N/fsyK8kjnDjLO+jpgAR9EImz/Tluzor
	e3PE8a6Qdaph2xKA+7OM/zQ==
X-Received: by 2002:a17:90b:17cd:b0:3ac:6fcf:91d2 with SMTP id 98e67ed59e1d1-3b41c8fe3d1mr46582286a91.19.1796296505984;
        Thu, 03 Dec 2026 03:15:05 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.15.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:15:05 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [oe][meta-networking][blacksail][PATCH 16/95] cifs-utils: upgrade 7.8 -> 7.9
Date: Fri,  4 Dec 2026 00:12:47 +1300
Message-ID: <20261203111406.4182597-16-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:15:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133906
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

* mount.cifs: validate username derived from the passwd database
* mount.cifs: reject option delimiters in username and domain

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 2ef565f25c697af5a04e6340434c23d207eceb22)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../cifs/{cifs-utils_7.8.bb => cifs-utils_7.9.bb}               | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-support/cifs/{cifs-utils_7.8.bb => cifs-utils_7.9.bb} (97%)

diff --git a/meta-networking/recipes-support/cifs/cifs-utils_7.8.bb b/meta-networking/recipes-support/cifs/cifs-utils_7.9.bb
similarity index 97%
rename from meta-networking/recipes-support/cifs/cifs-utils_7.8.bb
rename to meta-networking/recipes-support/cifs/cifs-utils_7.9.bb
index 7fe76377e1..6c6edf9f68 100644
--- a/meta-networking/recipes-support/cifs/cifs-utils_7.8.bb
+++ b/meta-networking/recipes-support/cifs/cifs-utils_7.9.bb
@@ -4,7 +4,7 @@ SECTION = "otherosfs"
 LICENSE = "GPL-3.0-only AND LGPL-3.0-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=d32239bcb673463ab874e80d47fae504"
 
-SRCREV = "be9d47cc3c8f3842e8c6418885525130eeae87ed"
+SRCREV = "0f211c3b9a7ebe326abea12d306f621067b62f29"
 SRC_URI = "git://git.samba.org/cifs-utils.git;branch=master;tag=${BP}"
 
 DEPENDS += "libtalloc"
