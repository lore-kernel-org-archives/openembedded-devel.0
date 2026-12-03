Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11877.1796296710433413157
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:18:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=n9cUPPz2;
 spf=pass (domain: gmail.com, ip: 209.85.215.171, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso9521578a12.2
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:18:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296710; x=1796901510; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dv8PbkQMp+ySvPyCqj0ZSUM4mAi3M3rwEMTMkhSUetY=;
        b=n9cUPPz2QB7ArFQbQF935sSZQHr7bubSz10I9Ld4rDRPguW67FgdjKvGpHzT8/oJu8
         N6hy1yyBnBqueRwNf3nlQSdZ0AgRYNOHwUcCkc2qq+Xu0kda+ZiZhWSVwwK8M2gBLkbG
         zDG6GqFgFrajnU4TwoNECPezBu8LqnuEcrVu5ZPS3OnuO+iJqyGZPwpDf6nOU6w+v6GD
         suLDR1C71Qvuhn3TViehNQSJl3WSpFgihFJDVFc0SihVfCC2N8pzgdrobqcUhLDNrkxt
         ObWo6HmI1zU5BzUtYIHOjFMcGodAevBzUwQ2kRCdzLUhbacKqg8Q+gu7mIf4J6g9WqNR
         FNeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296710; x=1796901510;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dv8PbkQMp+ySvPyCqj0ZSUM4mAi3M3rwEMTMkhSUetY=;
        b=GmjWkcjfCorJ+BnGM5EhGWujsG0P50JjtdjT690lccyQ52Cg2JOevAVAJD5FJVdIpY
         4eqVmGm4CdnSmwqUcCOk6qb4Ot7bq2r8rms6POBSgFPoGTuHMnHaxUqgr8GQZ3/W+pqZ
         JBvUhletq7aMbWOwtg0LyCfGkjdYiBy/WVbpjBjcfVw8tZLIfmFgYxuMmIqx9OriKKCK
         RjSSx2iQf5DahedNU77ZAVGXxMrtGgGdoTCJKY+mWaLXlWF6S5PWbAtNLzykwCyJgx8j
         pRvY9pZhj/7DLzMyoa5s1XeSt53I/9dDQSBD/P1t+LD3bFwnvIpq9pvVPti98UfUzAj3
         bQqA==
X-Gm-Message-State: APuU4Z9lulYjIPjCwDa5LenQvyjoawsEgQJ0N0s1W7MbjMLwxea3uMTc
	Stf/XvMwHdCPCmloajE6oF+GXpugl4ygaIFrn7ULUMozSQ224hDPFfyEp/QFDoIq
X-Gm-Gg: AZFdTZfmKvBHOHiwPfjsaNOBQR8LRtsO8u1TuX8y8mTqeyQHrKX5HtmIaG9DWZiVQXV
	avn/Ca+CZKK5Q/LTlFLZUNJKvjJhT4cIY+pkskQ240BAhypL38m2SHV0gGD+VNX/QftwLZEM0jf
	Bgg7PnsjWbXaA/u9OxkeEwyXiPT0i65v8ts8E9VVTFGIwF0f1/2NrkxJq6JuoKWq3bH5ve8/6iI
	BPTWIs7nkEYPFayNdrdGPq7yfK+C3Mq2z/Xl2yDgq4A3LNsaUFQKfKEvKDdaOzqC4lew2UnwOVc
	l74E77u5KpSgJHhMFJE5f+w5hzOIvXlYLZyksIeKTVbrym2l+OpHn3r1IKNIAu3o5Pq2JRX/QIC
	wGkkbkV5cVY8mL42+KW6I2W/NgFDDsArYC2fsFusnPjNiMjxIoyV1CIEtzFUL99uaUqlFoYOH0E
	0m0TZpfiM/wa7KsCLmy6EuHfgKSw+X2PT5o50mYXQXfPciVblTCmTnK4RzVu1BRthR36Re259l9
	bWNWAROgTISVBv7cCWYLu7Ve1RE9XeuAZU7NXaGRULagnK4HyFlYkmjKc6xKepm5LFwT3f8ZE89
	VoDqy7omb4kLVvgVdCJ/eusdvt0BOYU5bJDpuspP7HtXb5dot8wSXJSfez0vndQvlwhZ2JaPxYs
	CHjzfl9vZcrdZLsAnfASm1g8X
X-Received: by 2002:a17:90a:d446:b0:3b5:cef6:12b5 with SMTP id 98e67ed59e1d1-3b5cef63313mr1393126a91.66.1796296709779;
        Thu, 03 Dec 2026 03:18:29 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.18.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:18:29 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 79/95] python3-pylint: upgrade 4.0.8 -> 4.0.10
Date: Fri,  4 Dec 2026 00:13:50 +1300
Message-ID: <20261203111406.4182597-79-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:18:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133969
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/pylint-dev/pylint/releases/tag/v4.0.9
https://github.com/pylint-dev/pylint/releases/tag/v4.0.10

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../{python3-pylint_4.0.8.bb => python3-pylint_4.0.10.bb}     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-pylint_4.0.8.bb => python3-pylint_4.0.10.bb} (93%)

diff --git a/meta-python/recipes-devtools/python/python3-pylint_4.0.8.bb b/meta-python/recipes-devtools/python/python3-pylint_4.0.10.bb
similarity index 93%
rename from meta-python/recipes-devtools/python/python3-pylint_4.0.8.bb
rename to meta-python/recipes-devtools/python/python3-pylint_4.0.10.bb
index 9ae03295e7..ad6b9999ee 100644
--- a/meta-python/recipes-devtools/python/python3-pylint_4.0.8.bb
+++ b/meta-python/recipes-devtools/python/python3-pylint_4.0.10.bb
@@ -3,8 +3,8 @@ HOMEPAGE = "https://www.pylint.org/"
 LICENSE = "GPL-2.0-only"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=c107cf754550e65755c42985a5d4e9c9"
 
-SRCREV = "ecb84baf74ae152a511e5fdada5000c85250a48f"
-SRC_URI += "git://github.com/pylint-dev/pylint;branch=main;protocol=https;tag=v${PV} \
+SRCREV = "fdb12bcac060e9c5f03658ae4422d0343db41de9"
+SRC_URI += "git://github.com/pylint-dev/pylint;nobranch=1;protocol=https;tag=v${PV} \
            file://0001-Adjust-test-expectations-for-ptest.patch \
            file://0002-pyproject.toml-Keep-tool.setuptools.license-files.patch \
            file://0003-astroid-4.1.2-endlineno.patch \
