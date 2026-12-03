Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11654.1796296651876579253
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:17:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=tqGExQJP;
 spf=pass (domain: gmail.com, ip: 209.85.215.175, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cc751eddf25so8734489a12.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296651; x=1796901451; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V1Jl47zZeE1KlU83l6L8uCH5F90INoGMOem7DXXDdf0=;
        b=tqGExQJPedSw8cewiwPtJtMchp9HqbbC4kIOO/vsDlRRzv7KjLEy4lasKC4NWcyxI0
         hLqJ9HrMFJTgE7IZ33grucCIu3gcG1gflxx+FExzzgOQWtVTQvX0Xs/ifnJ93/OaO6Yc
         NDqixSQb2IztAZRLb3U6vNPHK051PDhE6UeNmyQsT36FWavssVHB2yNQFY0/7mZ4kz8r
         oVJWk7P6WfBW/9xfAfuWfB8Zb4axFOkUfPmh6BbDzp4GVtYhjW3mVfNnlyCqBZDMsHW1
         OCcrrbR3KbQvcM9WI9kkmDwV+8sQsX+ojYFr7QdSyIIlbktM1Pq7g62D+5gg4+JrY4ZZ
         6dNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296651; x=1796901451;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V1Jl47zZeE1KlU83l6L8uCH5F90INoGMOem7DXXDdf0=;
        b=oyvcTsL//rO1U2/ukuxUtvPJKo3glDg1qD6fucZeCOXfrFtReJ3aRzw8lAOkOR7uIq
         u2fR49sJb4NwRNTppLdgKmQTFl7nXRoIfzsjg8J3SvLnD/8658u67bRDcz4RuLcVM5jS
         bjzhbiKp63RASpDspqmQPArr1+46+LQzqvX/cYKC7k8lHJLDqnkRQ3EqPBQYgjBV807V
         hemurtCeENvJ4/MkMsBD4X1Apuul2niuwfHHJNDuopgTZ2+/V6obLiIv6/6+bb3QNwZw
         lQpVs1ex3u0jQSYWhfBYQmfVwB0hW9tSQ01Qil2CtwFED6O6N+FtifDzbzfbyi2X7r7W
         trMw==
X-Gm-Message-State: APuU4Z9zHyiHaY0SFd+joU7RfOCXLAvHS7/nwxYNe2/T4X9b5TpQhDuc
	eqYbKj6c0NCEOsjX35wobvwvQypJLboP37ZU9N+U41Spcjg9YPg1DyRWnsl0c2P8
X-Gm-Gg: AZFdTZcD3tF8gkNGMRpyliPTqUW/Auie+pwjmuFPHj9ZExfYRJbGDCTSxi+4d4Vp2so
	fbftlq9wyW6jPf8gCJGpeFaLxBUnQUa4S7ryS4rkuM2dW9nhosaGVdZ0syOmLnEetiPY7fKS1nJ
	llC2NrIX2MzQqUFsov7b3UOsDfnNeoIRMED69fGND/vlCqeOjy6JOgvj7PSsrihD5KJc7leUwip
	SUbKblzWFEwJar4JGGwuzsGK0Iwsa4Wx4iKsFk9kuSqZxUvk6IdQ7Ar0CnqIOJtxVe/2g2bOAjU
	NUG7X8sSFA1xhHcHtrt4S80XcaLgsizJhZV/fxMH6YF5EBo1occ+xeEF5yu6LH3HULpNp8pI9KU
	zVxIBew7P8zogKEqgXslG1yZ+1/AttVbmu9oPhML8lY0iwLYWt+yLE6sUH4IcS2oKRpVKBu/uDF
	hTkAsWT5b59XAHDgEsehGfcfbWlMp/ubFTzs3DYsWutxqrW4wXWC46pJfZB5UDqNySS3QlEKzg0
	xQb1KekTt+d1YOf6QVWjVSZczZh8De3FQqVOrfkhyB2ZeDvDcQ8+fPpPryKS5sRxfyBWN0eAwEg
	zOcjM3pXdhkoVPMwmCrtoKQx+ttEsyB+pGDkJ2mLmuJfq1R/+3wst0svGA00PT8WpTh4KFLcHaY
	mpB1yP+JITsy+iFCaNKX2Yw==
X-Received: by 2002:a17:90b:5543:b0:3ac:7556:8ee0 with SMTP id 98e67ed59e1d1-3b41c8d9bb8mr43737101a91.19.1796296651064;
        Thu, 03 Dec 2026 03:17:31 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.17.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:17:30 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 60/95] python3-typeguard: upgrade 4.6.0 -> 4.6.1
Date: Fri,  4 Dec 2026 00:13:31 +1300
Message-ID: <20261203111406.4182597-60-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:17:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133950
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Bug fix release: ReadOnly (PEP 705) qualifiers on TypedDict items are
now unwrapped, so their value types are type checked again; also fixes
documentation builds.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit b6385ac8e1387c0bf41b1d22769aa19c0ce970f4)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../{python3-typeguard_4.6.0.bb => python3-typeguard_4.6.1.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-typeguard_4.6.0.bb => python3-typeguard_4.6.1.bb} (88%)

diff --git a/meta-python/recipes-devtools/python/python3-typeguard_4.6.0.bb b/meta-python/recipes-devtools/python/python3-typeguard_4.6.1.bb
similarity index 88%
rename from meta-python/recipes-devtools/python/python3-typeguard_4.6.0.bb
rename to meta-python/recipes-devtools/python/python3-typeguard_4.6.1.bb
index 746ea20fb6..2ff9e10b76 100644
--- a/meta-python/recipes-devtools/python/python3-typeguard_4.6.0.bb
+++ b/meta-python/recipes-devtools/python/python3-typeguard_4.6.1.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://pypi.org/project/typeguard/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=f0e423eea5c91e7aa21bdb70184b3e53"
 
-SRC_URI[sha256sum] = "e7414f09111317de3e335de92cd397c5c0ca00b1cc1676de12e1d444a79b3f21"
+SRC_URI[sha256sum] = "d94fd3552c5feb6bada6e8bb1167d9916c08d7442141aeb041b847ba9bd1afb1"
 
 inherit pypi python_setuptools_build_meta ptest-python-pytest
 
