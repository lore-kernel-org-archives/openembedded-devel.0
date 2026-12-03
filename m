Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11630.1796296579484131810
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:16:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=RSUsRdkd;
 spf=pass (domain: gmail.com, ip: 209.85.215.181, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cde5a7d7849so6257968a12.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296579; x=1796901379; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mb3vlC6I0REvHD7Un+nMtb3oDaZZEauHYJMctSMoQqk=;
        b=RSUsRdkdDv6I0d8kNE0AneZ2E1giNk9PhlxlYIrh+IxF+Q3qT5p46wlRlNh0fHvJbZ
         nWuzfcn+0NAAKYX2lblDjbb4vtjwXqWVo63aTCSW0M2vOmkjl702MsKqLfDexkElDC0L
         X5avV/wS/OVUN06ZwKPsNib5tJR0g5T32prLQbUbME81nFSFPJN8JUiYJLbbFtVtddUK
         Z83JKb+dsA1GQPObv3Nu7OED4EdJ9YRCVAl+YORmLDmK8KdZmRlzXc7pUrcRZLCenSzE
         zlDGdEKFEydJEqlPe8tL7MiMdsGV4bbpZpGizMx/LzOQeryBo13ndt63Phf3W2p4BeEA
         7S5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296579; x=1796901379;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mb3vlC6I0REvHD7Un+nMtb3oDaZZEauHYJMctSMoQqk=;
        b=xmWO/IFFoUrTrA36X7Z4T/wUTGCCdLHei4qnH3FcckTeFqx8RdZ1x06bPnTLS8D5Xd
         8XA0Wrea7eP7Z6/WvbohUmgV+DS+ogA8HzvI3Seph6BDt4xdNB1Mzc/ZGP4kM+wmKY2h
         efDMTZi3nbaWYAeFYWcV7aLDE2hjBdq3o8LN56qo517ycwnbQ3eVGbJtl15z7nXzHMfi
         KtnQSg2DjH+Ue0rzGP1gbRdl0+yQwLY+SqDMeWIoo2ts5UXImygO53mvct9kbGmTMxDp
         9tss0BMTJyH9ITlwY3WPZNDWDB7iuEOW3cqv93ONEg5UhuvuOlTDih69DwMnG9KAhxnw
         5/tg==
X-Gm-Message-State: APuU4Z+MKVgYAUsS+nzyIT0BxLPMpUo0zXG9yymqSY4biGnhkcXqooYl
	s+9OQHVtjhJ9zJtFKIXJunhI6bpudl/g3hvTvEMuGbwptlayHX/u+rKcZo2v7g3b
X-Gm-Gg: AZFdTZcaVUDUzC4k8i6QKkto0GtRltEU3ZD+I/LWkiDSq3fvdPuWEbGzu0xjBQhwGfn
	HEclfRWqrciag10gt3e3a/FiEvidsc3ZHM36Pfa0fldY0iJ3dxIt9fXeP37RD6jvV/09bRD/0Sf
	+DxknvLg0g6icRB05dBQfurpvjuXi2KsEz2LFKC31sInWYprQmEuLPoA5fJeN4j61tccK1joBLR
	fUBZfpkaVr6uiID7c1cL20z2iPFAAmL7vFIsycJ3ashkwLydn5IY5ZUYCNUXD7UeVF5V86qHCKK
	zzvyUNbfkeNi6CS3defrok7da6UGjao2NQUuKKSFlfUhR0eAW4eTMzwOEgOjrLLY8Ff8s89MhEq
	twN8zzC8ixamb1IXn5g5XnRgcXguxFnELGnOv0u/8cd57hIdyNGLSnaUCBZsrjwzJHBYedt9Zjw
	1bU4ZvVnmQIlh6CKGTgnvgUZST/vl0QLsMsWm95tB9ZBJFsAVXsBi33idYgkmZ9FevmWEjNFFRN
	c69KJiWu4UblxZqteXtv5xndWCmKABAzHmmgepWtYzIrSdinsZbgW7WHgvgHvMk7kPaFSyKqYHj
	fHQm+1gE3hRIwZHUl4VkVXCtC/6i4Cb2jfCY+sXri0u+UJIV53AsTJHNAUtP6Sf0AVOCSkZS7ou
	PQ8IOfW0353DtmkEOWFSxbA==
X-Received: by 2002:a17:90b:390b:b0:3b4:1220:36fa with SMTP id 98e67ed59e1d1-3b41c7c27e9mr44985719a91.5.1796296578858;
        Thu, 03 Dec 2026 03:16:18 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.16.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:16:18 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [oe][meta-oe][blacksail][PATCH 39/95] rabbitmq-c: upgrade 0.18.0 -> 0.18.1
Date: Fri,  4 Dec 2026 00:13:10 +1300
Message-ID: <20261203111406.4182597-39-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:16:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133929
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/alanxz/rabbitmq-c/releases/tag/v0.18.1

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit f63f617ed181483effc586f28c2a04bad383112f)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../rabbitmq-c/{rabbitmq-c_0.18.0.bb => rabbitmq-c_0.18.1.bb}   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-connectivity/rabbitmq-c/{rabbitmq-c_0.18.0.bb => rabbitmq-c_0.18.1.bb} (91%)

diff --git a/meta-oe/recipes-connectivity/rabbitmq-c/rabbitmq-c_0.18.0.bb b/meta-oe/recipes-connectivity/rabbitmq-c/rabbitmq-c_0.18.1.bb
similarity index 91%
rename from meta-oe/recipes-connectivity/rabbitmq-c/rabbitmq-c_0.18.0.bb
rename to meta-oe/recipes-connectivity/rabbitmq-c/rabbitmq-c_0.18.1.bb
index afeb5141f4..c58d4e1145 100644
--- a/meta-oe/recipes-connectivity/rabbitmq-c/rabbitmq-c_0.18.0.bb
+++ b/meta-oe/recipes-connectivity/rabbitmq-c/rabbitmq-c_0.18.1.bb
@@ -5,7 +5,7 @@ LICENSE = "MIT"
 
 SRC_URI = "git://github.com/alanxz/rabbitmq-c.git;branch=master;protocol=https;tag=v${PV} \
 "
-SRCREV = "b0b5f3774a216bcae9f31645c4ab581f718bd211"
+SRCREV = "dc22a7fa21522788310ec7f3f49bc3f028150b22"
 
 
 DEPENDS = "popt openssl"
