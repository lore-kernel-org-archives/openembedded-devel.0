Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.26681.1796174759989175999
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 17:26:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=TQzBojCQ;
 spf=pass (domain: gmail.com, ip: 209.85.215.173, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ccca948203aso8613385a12.3
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 17:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796174759; x=1796779559; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1+age7qeCU46lZMfYL2jBGU5tkiqT9+xLChYGQhxx9U=;
        b=TQzBojCQbYRbEeF6VsZlTCb8jlEJaAWhdpwqH7fKrWJrAR/0aHFZT7ZMDcY9j7eWBT
         WWRG9VKBVREKfkdB209nK8X4lZX29wUo3TF3+zeXkKNGrVBbUr7LzftvxjmYS0nOdJSA
         l/yWmRaFuyicpWWYDHt3DtaSyN65VB38ouHYqHS6B8bHn/9HX4/vTR97n9APPfbA1M1z
         J1pGrJBYVCfV1Bs49VDnNBpu0XbakArphdthgKF/j8xQgNOdmIMRGLqVv3GQuDRz9KwH
         CioqeXVWJqnuHBULlxpWXQRXUv5dmzsnu+7nbt5A0ddJR+oEDVaxH1iOujSvJ8QFsA4o
         VwzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796174759; x=1796779559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1+age7qeCU46lZMfYL2jBGU5tkiqT9+xLChYGQhxx9U=;
        b=C9igk4chcUdEuIkWhs2V7USsyzxLMp3In2h3fMi5ojswhX9yOjwOjPu9VAg3l2WM5C
         U5XVU5FTi+GFH/XU4X8s1xn5rl7dZn3Z2Di6SxWFWwtiGMROBYqXfD8u0WgzeRefRwEj
         Nt/itmjUDfm9CFndOmaDkl6PcHgxHHv0tTA/lvaIKPk6t04e9Und6YnjQQpaSd6/KYwz
         1xuzoB7GmkD2fdZkNJyw8I7PdJe+msDz7yJR9PEWv82a1wewfQNXY7LHxWqRRnNoV0XJ
         oq5wM6lIY0E5a1uM9yJpzK1++dFULXfT++2Pg4lt7VfMtosXcqpodtF9wg4SsnIzFA3U
         NaCQ==
X-Gm-Message-State: APuU4Z8d4/EtJ63KvLEIvDpW54SybsjWynZtLf5+NEQu/WyyeU1XaewR
	TSX9Io6L7P/cVhClc5CwcXYFCw1RmgWIzq0150qUnfpTQz2YXVx2acRjIP0FsIRzPOFPSA==
X-Gm-Gg: AZFdTZeYf1dGxcRHObm9m5IFeOTE8DM+j6XGYr7ho103DEpNV34/HZWOJwyjOUa1Z/M
	F13ynXKgxWWzKuy3zzWHVhNSjLFXfWT9USUAK1bAYoY6Fx+3IYw4jrQ9hVPrrRa10uij5ThOPXQ
	84S7rmfgf1ARoeEMA7ZfXTqfz5OcyRehvy1GOVZnmvQN7lV5d43sJQMB/poqKr5QqXIoERX+7ol
	IBgSHi4eaHO1QWNGIjzo1yhnVOwcQaHp85Z23somotO0FJfjE1vu6bCvlR/BXHce+wV01DUImx/
	yrSj0f2jc0Te6eYwZ5qT/i5OV0QiIDcNkMr4g7UeYA7RY7+DA7SwrXr9DknF1tblNiJuQAyeW3H
	Rn1J5lsUGO72btHYCiNoHPjVipulGxMybirUz98M9Q8Q59kVg/z3jwuhTdrsy0HnA/JCfsdEupq
	EaaBjGBk7VDUnh8PsAF0J9mq6wG6bLwxeVDlFIcDEa+Lldgoit8071kuSO3Jjyfe/nT2hNpiF+7
	4kg5CJ25qvrSMjggWx+9MMpQakFfbfBXm3fwbL4SE0ZKhs5r8/xYvwc00/YojJ8qj8KEOGe1GFy
	n+6kWakGd8CgyhIkuq0uwuWyWbG9yT1Qyr1vzZK8pocZYpK7m78QszNVxSMFwSY=
X-Received: by 2002:a17:90b:4b05:b0:3a0:516d:9f88 with SMTP id 98e67ed59e1d1-3b41c911c9emr36028848a91.26.1796174759180;
        Tue, 01 Dec 2026 17:25:59 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0a33fsm60875753a91.6.2026.12.01.17.25.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:25:58 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH v2 1/3] postgresql: package pg_regress in postgresql-regress
Date: Wed,  2 Dec 2026 01:25:55 +0000
Message-ID: <20261202012557.7-2-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202012557.7-1-bbnpreetsingh@gmail.com>
References: <20261202012557.7-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 01:26:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133787
Content-Type: text/plain; charset="utf-8"

Extension ptests need pg_regress without postgresql-server-dev, which
now recommends the new package so installcheck keeps working.

AI-Generated: Uses Claude (claude-opus-5-5)
Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
v2: postgresql-server-dev recommends postgresql-regress

 meta-oe/recipes-dbs/postgresql/postgresql.inc | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/meta-oe/recipes-dbs/postgresql/postgresql.inc b/meta-oe/recipes-dbs/postgresql/postgresql.inc
index 00545ec74e..8d9ca10955 100644
--- a/meta-oe/recipes-dbs/postgresql/postgresql.inc
+++ b/meta-oe/recipes-dbs/postgresql/postgresql.inc
@@ -359,7 +359,7 @@ postgresql_fix_sources () {
 }
 PACKAGESPLITFUNCS =+ "postgresql_fix_sources"
 
-PACKAGES =+ "${PN}-client ${PN}-client-doc ${PN}-server-dev ${PN}-timezone \
+PACKAGES =+ "${PN}-client ${PN}-client-doc ${PN}-regress ${PN}-server-dev ${PN}-timezone \
     libecpg-compat libecpg-compat-dev \
     libecpg libecpg-dev libecpg-staticdev libecpg-doc \
     libpq libpq-dev libpq-staticdev \
@@ -421,6 +421,9 @@ FILES:${PN}-timezone = "${datadir}/${BPN}/timezone \
     ${datadir}/${BPN}/timezonesets \
 "
 RDEPENDS:${PN} += "${PN}-timezone"
+FILES:${PN}-regress = "${libdir}/${BPN}/pgxs/src/test/regress/pg_regress"
+RDEPENDS:${PN}-regress += "${PN}-client"
+RRECOMMENDS:${PN}-server-dev += "${PN}-regress"
 FILES:${PN}-server-dev = "${includedir}/${BPN}/server \
                           ${libdir}/${BPN}/pgxs \
 "
-- 
2.43.0

