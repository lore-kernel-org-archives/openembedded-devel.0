Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.704.1796582662440287650
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 06 Dec 2026 10:44:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=yfoxNasD;
 spf=pass (domain: gmail.com, ip: 209.85.214.182, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso17027495ad.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 10:44:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796582662; x=1797187462; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qNWnkOOoUMs5zH0iZGR/EX5qXOVpP6OOcEPHIOvNilg=;
        b=yfoxNasDw1DNQXUQC2Ka1Hr+kthdNrkuTPpXBniRG+oJprVywcwmjaSxEY50gtkcxI
         GzaseBamJprHwPxmRdT6LECk4vf7yjuLUxr+AnJywH5l/vPBx+wIVIFHsu+pktrZQMNY
         b0aJinJohY0AIPF7FnitBtVybHBFNUHO528F1eWHga8o+qC/sMyosHxQo4uiiEu05PTb
         NX9t8PZregeIE16gPvPjwysvUfdUWYsRX2C0y5Yum4MZErC+7fhMpI5ortg71+999SZR
         DxiIzqSmmLBv7rvYR0DVOKCHIb2nxmQp8hVAXfZt3ZANiqWfh89A9rKfQa5uuYRn6Q0Y
         rOIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796582662; x=1797187462;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qNWnkOOoUMs5zH0iZGR/EX5qXOVpP6OOcEPHIOvNilg=;
        b=gCkAR375LJOcxp3Ro2GA8bZwHLlatB3n34YSprR4M7mFsgevVhHRtkVxLTa7RYOSJa
         y+1s5MlNU56LK6IermSeeUe3q44vnV98a+eO7tWhOx/V6s0Abiv2wRFbhYHNfJ6Wp6h3
         +E43SCOC9fJQ8wb9di7dqduz7a6rTwjegW0ZUQ0V7D+leUY+eQCU4lRgLILbtea/SDrQ
         jc5bjwADP6GhMSTf0jJxlrjq5WyNk8azpklf7HX9V6QklnBsYZ6tCFfiRg8cDM37ttrb
         lDHKA62jtZcCY0fZ9DLYZHuWUJUJQQVtWWnmqtIMlM73Ms0xYQbBYNIz/q2SCMLczqCZ
         5+eg==
X-Gm-Message-State: AB4q+uGBNfEi7v+GAXWhCzmR7D6O13TiJ5sfd5BnrS4MNDaESbG0vmP8
	5l7RvEYOh8sMUMypUpIrkMa3t3g75sn5ohtsKlKLDnB0RtyXMd8J+RsDn5FWHniD
X-Gm-Gg: AZFdTZeY7W6CK5K9eoBym+jBSJFmlHV1Fu/tqqDgye0dxlhJa54fiqCCbSujksjOp30
	1gOdXVTmCB6DD93UYZYMSDWQHh/yEwESAghQK2bRugHjdKFQXRMn9YL8VCSggK+2/4NFz6eajuY
	quclgF3KyVPEy/evDyi8ojiwjr6gkWS0DQTaGuLDRKb1/CNazwfW2URqICGCxN6Iv3OtAQJJvr5
	/s+/XCQxss/E3Ap/VEf0N0BY9vw/wdbi+Q5vDP4LYIXTZElC48OvuAy13p9FpCv2ckTl1DD1sNl
	xkqWHPgePB38xYl0935/96dsC30ooc4NIKcI1G2dxH5B4oSp+oM4rPKMJqeP95nWu+DMC51dSNd
	ryUwwY+EINxWv5I4y58qBOuMNjSK6jOJ6O1XQKj/TyvgAiNc/DkwGJ7Yjs6WeHbogZCSZ7XlwHF
	M2+gUeT+l+szMtPzYhTQPpc8bCQ3BY6RgO5dQD+pjGG7Y4oI3/cI8mvq3m26Loo2DCaGdpK6iCB
	tESPdrZeTRlsPLUcA7WaaWKyVgcSQSngJtual9HtaYaQXvifrFjzvuUn8fmuaYlVSMssrPV87Jt
	LtcWdM7OB5rfgNXqW6gPrczknzaHvvSNTqIbRHUUPFdk0z2/Dl1mzI9u/LC9xXk=
X-Received: by 2002:a17:903:2b0f:b0:2f1:6b63:150a with SMTP id d9443c01a7336-2f1ba28158bmr58778025ad.20.1796582661733;
        Sun, 06 Dec 2026 10:44:21 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c626sm36011495ad.35.2026.12.06.10.44.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:44:21 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH 1/8] hypopg: add recipe
Date: Sun,  6 Dec 2026 18:44:11 +0000
Message-ID: <20261206184418.7-2-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206184418.7-1-bbnpreetsingh@gmail.com>
References: <20261206184418.7-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 18:44:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134153
Content-Type: text/plain; charset="utf-8"

HypoPG adds hypothetical indexes to PostgreSQL.

Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 meta-oe/conf/include/ptest-packagelists-meta-oe.inc |  1 +
 meta-oe/recipes-dbs/hypopg/hypopg_1.4.5.bb          | 13 +++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 meta-oe/recipes-dbs/hypopg/hypopg_1.4.5.bb

diff --git a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
index 09f78517e3..1a498d0370 100644
--- a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
+++ b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
@@ -25,6 +25,7 @@ PTESTS_FAST_META_OE = "\
     gcab \
     googletest \
     hunspell \
+    hypopg \
     imagemagick \
     jemalloc \
     jq \
diff --git a/meta-oe/recipes-dbs/hypopg/hypopg_1.4.5.bb b/meta-oe/recipes-dbs/hypopg/hypopg_1.4.5.bb
new file mode 100644
index 0000000000..a1fa8892ba
--- /dev/null
+++ b/meta-oe/recipes-dbs/hypopg/hypopg_1.4.5.bb
@@ -0,0 +1,13 @@
+SUMMARY = "Hypothetical indexes for PostgreSQL"
+DESCRIPTION = "HypoPG adds hypothetical indexes to PostgreSQL. A \
+hypothetical index costs no CPU or disk to create, and EXPLAIN shows \
+whether the planner would use it for a query."
+HOMEPAGE = "https://github.com/HypoPG/hypopg"
+BUGTRACKER = "https://github.com/HypoPG/hypopg/issues"
+LICENSE = "PostgreSQL"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=fd5e330374c6705d84fcf650c9daaa1b"
+
+SRC_URI = "git://github.com/HypoPG/hypopg.git;protocol=https;branch=REL1_STABLE;tag=${PV}"
+SRCREV = "9ab5c4fd3701b14ca3c996da360bba9fa5e9b970"
+
+inherit ptest-pgxs
-- 
2.43.0

