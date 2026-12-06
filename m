Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.675.1796582666013398023
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 06 Dec 2026 10:44:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=nmFqtWGA;
 spf=pass (domain: gmail.com, ip: 209.85.214.181, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0213202fdso14447225ad.3
        for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 10:44:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796582665; x=1797187465; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gU9PiiTQtoxbW+Jac9ZA9sBxAgWplMWpTDpinA1wzSY=;
        b=nmFqtWGAXmawTLEAzn7byzKewBphJ06viWM6Py61J7EQlTzz9hAaF3O9xKKSlqWJFM
         Yk1pbnkpp+vcXUFnG1F05kMkZO5XCwHHKB0hdahJMrqRVeKe6xM/LBj0fyqaHlRcrGan
         5bazSEYbgmrUaW5fRCOhIjq5kzA+xWOTceCdhNswC6ehR0y4Ooq7WR97HDwvobxrtYYc
         JM1qEuEpapzs4NoF3wXk0Wjq8zLF+mYrVHqhw2TE4sWUnrYuu+q2hnR+PNZODe48mt5Y
         Qidj6hzJ0evpaNiTKkmXEEp6h9mq9qeL2qdgFtf1YAMmG2f1c3uOTazDjdRKtuNiFA+K
         btTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796582665; x=1797187465;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gU9PiiTQtoxbW+Jac9ZA9sBxAgWplMWpTDpinA1wzSY=;
        b=TL9cwb7B5+teLNQtZ2qOtRuCnG+eXvtoqOMCyOeEwCXUltsT5t0S0GVAB3IxmEjeyu
         oaOhCzhnOCef7vmEkNTCCY3gsIxuLIQxhKqKBHZA7djMPOZsQux+H1Fi1dsyf3HDlW7H
         L/SqKEwdjOPFfiRvTJjtJg3GW5fVs6hQ725GYaDuYwqJ4tH6iUtIjwz0MeF2y9kUX4dt
         SZEdLd4Ec2DFUt8xeZVQTZtYXmsr+zqjwAa6rT39AEdQXEEWcEtdIEa3CwUsWynBwyuq
         k9EQK9LDU/H/iK7fWDbLUGI/R56AU7t4VKA8BypviLvf64t7Kk40wrmCDYpV0fh5YZ3S
         c4vw==
X-Gm-Message-State: AB4q+uE4QH/WdYQHQSo70tVsJep3//58LkM3u63gqOkEPBJQIZl1rO9f
	eF8A+34QySqOvMEcbn6C//VYAmV29uzc3eEirtPM+LVlH+rDD3UuP8YtNyQ4EBnz
X-Gm-Gg: AZFdTZfSGa6JWffoDxXA5bXQVwiheVI1aVe10Bg7tRWvdTtuSvy25X0FqRtYYVFoc5j
	r4bg022yBezLj8yKzCYuAmTCz1Xk+tbziSETvg8eGUtVWmzs6H0SH/OgPwJj9YEmCxkl3W84M98
	Qm42CDeXtCg5tnhp57LLG/BLG5pVJ0jyXvDmJb9kPuTI0ZCG3OIvrX8DbT4NvkjgsxA+ueX9cBr
	qAc2GrmgGC4ladQgE+W1wSLHUH8f5sRZkjhSPDPyIiAirvuGeIP3ZFVHhrJKdMNQ6rFtMM4b8gS
	sHPjWBfAY62I3RX69iEnDTmgLqFTxWykbQhIcHnPLrO5k+TykcexauEyAfyDO4vr8psOd3w9boJ
	lI1S2gVBPxapdavZjd8Ii4NJhoZXhlypN+LyYI+gIff+4vG1+5Uqp5ftYjjbBgKcTH1G6EOS4zM
	OOtwgnbdW4xewUw+1Mh+O7MC39mmLT+yAcsutXWqM/Pqb/c732YY/XlB9y4JDCnmlfk75B0FBgK
	3L8K/MntlOeaQIvKfi+eru/bKiJ9f39ZnSYlEqssEHYE7/DJr9cWAfNjE3HDy+Fe3DdD3MbyMm8
	B340BYeb3hvQZ8StOQhkuERbM1qFAQbLbqn8/PfEb9uO2Rrsa+8QtjLI5IpUEc/IMOzTdoE4Fj3
	Rnh/Gp+Me
X-Received: by 2002:a17:902:ea01:b0:2ed:2475:e40e with SMTP id d9443c01a7336-2f1ba24f965mr79432575ad.61.1796582665445;
        Sun, 06 Dec 2026 10:44:25 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c626sm36011495ad.35.2026.12.06.10.44.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:44:25 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH 4/8] pg-ivm: add recipe
Date: Sun,  6 Dec 2026 18:44:14 +0000
Message-ID: <20261206184418.7-5-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206184418.7-1-bbnpreetsingh@gmail.com>
References: <20261206184418.7-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 18:44:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134156
Content-Type: text/plain; charset="utf-8"

pg_ivm adds incremental view maintenance to PostgreSQL.

Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 .../conf/include/ptest-packagelists-meta-oe.inc   |  1 +
 meta-oe/recipes-dbs/pg-ivm/pg-ivm_1.17.bb         | 15 +++++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 meta-oe/recipes-dbs/pg-ivm/pg-ivm_1.17.bb

diff --git a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
index a8a66eb92b..a7c982a748 100644
--- a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
+++ b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
@@ -59,6 +59,7 @@ PTESTS_FAST_META_OE = "\
     oprofile \
     pegtl \
     pg-cron \
+    pg-ivm \
     pv \
     sdbus-c++ \
     tomlplusplus \
diff --git a/meta-oe/recipes-dbs/pg-ivm/pg-ivm_1.17.bb b/meta-oe/recipes-dbs/pg-ivm/pg-ivm_1.17.bb
new file mode 100644
index 0000000000..cc8915c38a
--- /dev/null
+++ b/meta-oe/recipes-dbs/pg-ivm/pg-ivm_1.17.bb
@@ -0,0 +1,15 @@
+SUMMARY = "Incremental view maintenance for PostgreSQL"
+DESCRIPTION = "pg_ivm adds incrementally maintainable materialized views \
+(IMMVs) to PostgreSQL. An IMMV is kept up to date by triggers on its base \
+tables, applying only the changes, so it needs no full refresh."
+HOMEPAGE = "https://github.com/sraoss/pg_ivm"
+BUGTRACKER = "https://github.com/sraoss/pg_ivm/issues"
+LICENSE = "PostgreSQL"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=9802afb4f01687471056ec21eb8299c1"
+
+SRC_URI = "git://github.com/sraoss/pg_ivm.git;protocol=https;branch=main;tag=v${PV}"
+SRCREV = "678c37861080aa221b859cefaca98725646dbf7c"
+
+inherit ptest-pgxs
+
+RDEPENDS:${PN} += "postgresql-client"
-- 
2.43.0

