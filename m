Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.72375.1797937145959498718
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 02:59:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=pLIU8u+A;
 spf=pass (domain: gmail.com, ip: 209.85.208.41, mailfrom: frederikbraendstrup@gmail.com)
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6c8e6b96538so660525a12.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 02:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797937144; x=1798541944; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dDziNMZ7P2PU4F7rXc7lgGwEAZR5T4v2S4oKta4v4FQ=;
        b=pLIU8u+APAQnWIJJvm0jkojBoETrKgfGWmca8OM6035ioVMSuwbDn81x5KqO+GSTen
         qoOTtAVq8524xL6rTVkdnYd2Tf5YXKmK2hHtz0Fj1YBDzeNPjs4juDly9XJUX+OBmkZ9
         AmUGxmu4u/oDemZwW7P7steb0qps0UvUXOcYtuQLqTX/am6xA56EDuO9I4c2Jq16oMGH
         hA5aQQ0uQQSomdZ1uXVzHgMQFJB6nlRysAwHNdEYc7D0CSShU/zGRqxPc5pWe/+G3GlE
         X7agY1GpY8kTNQ6o9SQfZ1pK23QzdK3ek/p30ss2SWOy9eIBHJxNu3HXT2XtFHzRNrAZ
         KVfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797937144; x=1798541944;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dDziNMZ7P2PU4F7rXc7lgGwEAZR5T4v2S4oKta4v4FQ=;
        b=k8xL/+Gn/lGMmT8LjwErT1VRMJ+tu+HyUgJJuDOmd1BiYjCEmS0pAi+jCb/5tjeW0E
         fYAFUlXDP7sfhSZ4PIXXG9bQC+0LyTJjmPNi1Iud1x4cN6WRuvKNrH0MP5lblyZrvQLZ
         Qq4qR763ec+AAfN3wgrZO8uorRe8xOAAKKo85Lel/V7km8HpwAgaU50+eji5/iUXbSHp
         uhnYf8XveH9SpkKYOdPp2v46ZLeR6O2BDyQ4av61wFXQU5pOOhTie5L6epW93cXKRNMA
         YogSGuyjcRDZT6nUoWNtpwJBCczpwWElPMlbfWN6511vfO08aL1hqehju4+LL4o8I/sm
         tf5w==
X-Gm-Message-State: AB4q+uFCtCa66ZB+Enyi2cHMPb/DS8c3OE5B6kmZyX5UPZpChVYLpr6K
	0RPAm5Us/Txk7Jb090tQhK6PHlRLhsK0nvu4IPm2x0uaveMg9MEvFLwBVZ/rYA==
X-Gm-Gg: AZFdTZfEY2HnJNMYA5vd76Sj9ZLBidsBaeBHXvCl7JI2S2lIghRAsTpJLasGxYr0bFd
	nLQYuJ8IO355+h4TTrno5nACg8dq7FNSgpoPWS99jBO9kidHOH0wLnFtxrflCSnc4+ctguxg1k9
	BbK/Irz/BMGmhWrKgiTo0frzwPZ6acBg9dJ7asm5/nodsZzq5YfvIun/Fpg97RSK1lDoGshX1S0
	psAlFaIW7+kmAlf1N7dEhSLMVU0pnKsPnELZXEk6+J0o7j04RjvzPoVa76hQ3BJEsxKxdhCoyFS
	8MkZ+qmIZTR+TT4H5EC6JZE3NSAvqf5GstBhPrUYjIR5m3WrUoJpzuDjufa9sstLmsskr+yImoF
	vqcJcGxmqzGCfuhQOrWoaaB7JwzwnydoxN9S1vecUHKVg2hYwM/G5xBBUWPovZHSBCaEhq9ziIS
	trzr5+2Z8jQtx2sYTloD67rqyscTWO2+sj2J0Q+DwbPoGuhGxHNvH2UOMGf3N/CazDTfbsW7Txm
	hEaHs7MB9XdM+BRMHpZZRN5BwzCqQEyWKR0Nht5f2VwJhGKb3MCiB4wqG2sYcH+1bWbOueRWJMf
	HQYC23MulIumcsqW01zXClZYbJvE+Q3aYhgPArIrxYIu8HNpKmtD9xWFqEPo4CfteM5JHl1IMQh
	wHH9qnE+U1c5sKH2jZ8oM/WUOJjKBCsx7FUgAgYA+
X-Received: by 2002:a05:6402:cd8f:10b0:6c4:6d13:fae9 with SMTP id 4fb4d7f45d1cf-6d300084bc5mr618797a12.40.1797937143791;
        Tue, 22 Dec 2026 02:59:03 -0800 (PST)
Return-Path: <frederikbraendstrup@gmail.com>
Received: from ws.taila4487.ts.net ([80.166.137.147])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d38d442503sm215561a12.17.2026.12.22.02.59.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:59:03 -0800 (PST)
From: Frede Hoey Braendstrup <frederikbraendstrup@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Frede Hoey Braendstrup <frede@vokalo.io>
Subject: [meta-openembedded][PATCH] fluentbit: fetch v5.2.2 from the 5.2 branch
Date: Tue, 22 Dec 2026 11:58:04 +0100
Message-ID: <20261222105803.2096274-2-frederikbraendstrup@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 10:59:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134854
Content-Type: text/plain; charset="utf-8"

From: Frede Hoey Braendstrup <frede@vokalo.io>

The commit tagged v5.2.2 is on the 5.2 release branch, not master.
Use that branch so BitBake can validate the pinned SRCREV during
do_fetch.

AI-Generated: Uses OpenAI ChatGPT
Signed-off-by: Frede Hoey Braendstrup <frede@vokalo.io>
---
 meta-oe/recipes-extended/fluentbit/fluentbit_5.2.2.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-extended/fluentbit/fluentbit_5.2.2.bb b/meta-oe/recipes-extended/fluentbit/fluentbit_5.2.2.bb
index 209d78be0c..d277944154 100644
--- a/meta-oe/recipes-extended/fluentbit/fluentbit_5.2.2.bb
+++ b/meta-oe/recipes-extended/fluentbit/fluentbit_5.2.2.bb
@@ -19,7 +19,7 @@ DEPENDS:append:libc-musl = " fts"
 
 SRCREV = "959d430e1bf106ce359efd04da1feb0a394e138c"
 SRC_URI = "\
-    git://github.com/fluent/fluent-bit.git;branch=master;protocol=https;tag=v${PV} \
+    git://github.com/fluent/fluent-bit.git;branch=5.2;protocol=https;tag=v${PV} \
     file://0001-lib-Do-not-use-private-makefile-targets-in-CMakelist.patch \
     file://0002-flb_info.h.in-Do-not-hardcode-compilation-directorie.patch \
     file://0003-CMakeLists.txt-Revise-init-manager-deduction.patch \
-- 
2.56.1

