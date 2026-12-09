Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3831.1796794225760915898
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 08 Dec 2026 21:30:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=LCfgMUc9;
 spf=pass (domain: gmail.com, ip: 209.85.216.51, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso1214948a91.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 21:30:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796794225; x=1797399025; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AOJNNVEt3cLZVpF6/8zGoEuL99rraqRNI57GzKcQq1Q=;
        b=LCfgMUc9PjE03E7squ889Eanvsa3Uih5YHuH3UyqJvOqHk4HIdFK+KLeXxZAL6FRd8
         Baz86lw4aOYyztrNi8VI9yQub6ddJCPI6ZmJicmGVYtI8z1j47BrlU/mHw9h14lI6F/T
         nFr11+zASMoIb6v05Lh6oEt65nSK7c6JLr45yqQ7oLDu0OOtnp5xmiM3L1HN45ZsGyXf
         5v1cUneXrq0tvu6/WmMMGiUI/oHwxu8LHazI0fuwJHNHnggdXSJIETaJcDllW+gnfeOx
         OgMh22zVGr5feyM133m1ueZi/xUT3cl+kzf8d2GggDmg5BIY38GsjXAvWBlUwenyaVrd
         HwJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796794225; x=1797399025;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AOJNNVEt3cLZVpF6/8zGoEuL99rraqRNI57GzKcQq1Q=;
        b=umJ9e0n/V8v06znPA62OT7tUbi53fF/rrAf5ezZNRVIFKTBByz0mL3qM3lByDKBfKd
         0xi0z8mCHW9wWImYnUbclC1EnEIHGSp21U0hOtDPcMMFokDyzty+GPzNUdtsJB3jlApC
         5VpzBq2H6KfPcqIMmLM8GlYIyV95ldI8aKY6zLq/bIz78J9cInwYUqvflD/wBYCqDuV6
         Lyl/BueeBZH0P85IUsBRgeoYcxqVccJrYPYrA8qRA7Wkmfqk99N5h2+R5OyWsLQgJ9d6
         Okl1bFRU7/AW2MJ9Ymhl0iqujurJm4dTcCns59xDy1GBr6n33jQegcwJhEvZ44UmJfaa
         XTNg==
X-Gm-Message-State: AB4q+uE8Nj6sDJWPVDHJT5BhKSj5EMCUgSFioftitvRo4ZcVTtke7tMt
	zsk5RVb6ZPV9feeB/TZLWCC5xb/Orjoe3qW5jHgCADlP/puPK43nO8I7Oto2+w2c
X-Gm-Gg: AZFdTZd+rsfsLT+iL0brE3gMyNkrWC26PB/S2R+XNT6F9hgj9P54+JtXDAx8t09M7ZM
	1+MJVaR3fUEZIMWhqAXKwveq68wNek+oRFT1YGA+iaLzbt6Wf26qE76juFKxjKBBKnup6wG96ER
	N5LTmAhEi4HBsuIrxhLGuKDZiZREYySIl0HTFrwAM/CC0R5WU23ArOp6jwYnBVAUGDRXdUUtaYP
	XT8aBe9oXaxwT7uQL0HKu6h86yEZywWPm5r0x6MuL7gHBszi/BOa+FpbUmt5Z/Me7psYdwSnNBA
	Izay3fbK5V9R2MAHELh5C2Wq4Lu51d8+8lk0gKNN/sVbUmo/Slv0rJw+D5JqgR4/NHyN6/Gppid
	wA76B+Ep3mw5afqmkKgtpKgOCOnQgSzQL6llorUZDQ2oJlGwBfmPSsjvm5SQs2G6LvWQk9yqBC9
	MtvMy4KBtNTJDnJa3EnjxaQ4AD70njT4OgQXc+BQmbcCRvtz+/cyeS2MZD5LCYSaYP/g5XBJBXp
	7TXTV7kB7PffRA0DQbQGBt/APx3dkGpk3k2x/ouH8oKlhQEiJSY8Kb4biaSezuhETE26vJqymz3
	xUja6UGMSXLs1TQU9lXy0iK+qz1ZqHl8/2OxNdTvTypkBwgVZyZlxV6Q6aU4CZ+TxomergQOD+s
	sgfufxyas
X-Received: by 2002:a17:90b:384c:b0:3b4:4024:70ae with SMTP id 98e67ed59e1d1-3b84c0d8235mr4223873a91.53.1796794225059;
        Tue, 08 Dec 2026 21:30:25 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474d865sm687521a12.24.2026.12.08.21.30.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:30:24 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH v2 2/8] pg-hint-plan: add recipe
Date: Wed,  9 Dec 2026 05:30:15 +0000
Message-ID: <20261209053022.7-3-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209053022.7-1-bbnpreetsingh@gmail.com>
References: <20261209053022.7-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 05:30:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134238
Content-Type: text/plain; charset="utf-8"

pg_hint_plan adds planner hints to PostgreSQL.

Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 .../include/ptest-packagelists-meta-oe.inc    |  1 +
 .../pg-hint-plan/pg-hint-plan_1.9.0.bb        | 23 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 meta-oe/recipes-dbs/pg-hint-plan/pg-hint-plan_1.9.0.bb

diff --git a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
index 1a498d0370..a52334e6e7 100644
--- a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
+++ b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
@@ -83,6 +83,7 @@ PTESTS_SLOW_META_OE = "\
     jsoncpp \
     libusb-compat \
     mariadb \
+    pg-hint-plan \
     postgresql \
     re2 \
     rocksdb \
diff --git a/meta-oe/recipes-dbs/pg-hint-plan/pg-hint-plan_1.9.0.bb b/meta-oe/recipes-dbs/pg-hint-plan/pg-hint-plan_1.9.0.bb
new file mode 100644
index 0000000000..f43caaa26d
--- /dev/null
+++ b/meta-oe/recipes-dbs/pg-hint-plan/pg-hint-plan_1.9.0.bb
@@ -0,0 +1,23 @@
+SUMMARY = "Planner hints for PostgreSQL"
+DESCRIPTION = "pg_hint_plan lets a query carry hints in a special SQL \
+comment that tell the PostgreSQL planner which scan methods, join methods \
+and join order to use. Hints can also be stored in a table and matched to \
+queries by query ID."
+HOMEPAGE = "https://github.com/ossc-db/pg_hint_plan"
+BUGTRACKER = "https://github.com/ossc-db/pg_hint_plan/issues"
+LICENSE = "BSD-3-Clause AND PostgreSQL"
+LIC_FILES_CHKSUM = "file://COPYRIGHT;md5=54c687e5cf7a79aeee1e9e0d18c3bf2b \
+                    file://COPYRIGHT.postgresql;md5=b961de42bc88612f4beb10259b1f8f00"
+
+SRC_URI = "git://github.com/ossc-db/pg_hint_plan.git;protocol=https;branch=PG19;tag=REL19_${@d.getVar('PV').replace('.', '_')}"
+SRCREV = "4d3e9164dc2dc1b10dfe0c5e7a3cfe7983a8688d"
+
+UPSTREAM_CHECK_GITTAGREGEX = "REL19_(?P<pver>\d+(_\d+)+)"
+
+inherit ptest-pgxs
+
+DEPENDS += "flex-native"
+
+PTEST_PGXS_CONF = "shared_preload_libraries = 'pg_hint_plan'"
+
+RDEPENDS:${PN}-ptest += "hypopg postgresql-contrib"
-- 
2.43.0

