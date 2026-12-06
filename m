Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.705.1796582663556187210
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 06 Dec 2026 10:44:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=wPTWNWsS;
 spf=pass (domain: gmail.com, ip: 209.85.214.182, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f05b465cd1so17587465ad.3
        for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 10:44:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796582663; x=1797187463; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AOJNNVEt3cLZVpF6/8zGoEuL99rraqRNI57GzKcQq1Q=;
        b=wPTWNWsSNOJz9oUDlA/zOTFSDaQTj0uOET103AmNFfdpdodw0hC0Q5G6x3RZVId9jH
         3Xt2vU5BAJbssFvXhrutr8EpQEzDLeLlg9ur+Qsqd/hiJh4zcksAQcOwUgiMfe7WA74N
         NkuJtwgd0sR2EdN7UlG8SCKUXByJqqmKOme0QNGUDjhnrqvESoI3MleKoNP1xILoRn0T
         5nDBPOMfjuUIz9bAz4GVdNTbS1H5IycirQtMyWbJqBjmUq+a9oQsD9EPB9fU70bPe5N1
         mjsyuiLKaUxtyurAX4nK+uMgRBMuyiuZxQE+IGutfQgMpQ/LscVx/0qzXU8n8qSeZXqT
         qGRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796582663; x=1797187463;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AOJNNVEt3cLZVpF6/8zGoEuL99rraqRNI57GzKcQq1Q=;
        b=SUAFa8FFWJNneQE8GPkzcv9Gaf/eNKIodO0VToZ71dXoVQy6VK4BxhZMiDXIWVGL5x
         Q5sK9ja85hRmdGU6hAdraVZpkBWepN+/lUnvDfUQ/jqEd4bgP9RXY/QNc2iN/n0OogY4
         r1wOl+BNRBnJ+w7N4/8fib/nYYbjtYhxw4Uj545QCQ6TXHH6ZCq+NM04hKOWbmdYg6jD
         kty5uaomfHoKigrUs9WFmurzZao/hjdWCWZD0yCfJZRo8SVpV/T2IkNrCUPyBkveyvlf
         yIoZ3HzwrHXLr+tA0E1btRBaAQbzKgqpEzSMFChf9d9UGYejYLisRsLKBRcTWBvZW56I
         6KGg==
X-Gm-Message-State: AB4q+uF3jmOk0nxDoM/j9W1O655GmQno4vkR4BkWDraoedWanU7W6Zqo
	tZvUVo4eQJjm4Qo03u/uAFoAe0fXMT374yFZiKRSjQYHTS3P9LsLB5mk4C6NyHxW
X-Gm-Gg: AZFdTZfdQ+dEaUIpDU6Mg2i+z9ytRkigs1PVuUOD9sY20sDe1k2IYNWditHsz7XoRAM
	cFlwn+l4swKPhxDvIFBZ6owlTYlPmw1KPkAXIuSNWaZUjJWyyqUQoM23iuCy9Orobq09xX1Spxx
	pOll8IuGUx5k74HLoH9tXlMYY+gpJ8YpHAjb1v2/dEsBu6hgT3y1OABbP62W+DPDKcc61Ys5Uy2
	8k4SRysMdb7LyZgcoq+5cW4q2W/wl5gofPZuaL/+ZUgM7WIYhaN6FR0McRqpoGkg4T5SzyLMYly
	uJUj/h8JWhrKLo7X8FTUG+qqU0+IP9GajRZSyZzt1gkbGhnP75xZyDPfwlwI0YHzr4a4W0zNCrD
	02oFO4DD+QZQJvtlSa3sHRRIGmdp1ia40fwOlDKLZ/VcREmLekFeymxgMo1CHYAxlW64eHsXaLS
	c8tMAifGhjqrLKNDroqNJH2x0EKqRNXxKqwJxwotWGp+paxX+wooDvOOPgP5eP7rwzQGB2NEo4X
	LctmDg3RCcQC+LLWd+OsGpNBjQFRCMygK5uehGqsVmrF2IBVWhlShjkpYA9W8RSsWdRRbf5Px1Y
	CV5ozWz7ymsegmoERQwzueBHtsIOIFOcFHGOPWaTjrFemeLkGSIZag0TX8FDYxE=
X-Received: by 2002:a17:902:e845:b0:2f0:21d5:7cc0 with SMTP id d9443c01a7336-2f1ba1f0437mr83749505ad.41.1796582662841;
        Sun, 06 Dec 2026 10:44:22 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c626sm36011495ad.35.2026.12.06.10.44.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:44:22 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH 2/8] pg-hint-plan: add recipe
Date: Sun,  6 Dec 2026 18:44:12 +0000
Message-ID: <20261206184418.7-3-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206184418.7-1-bbnpreetsingh@gmail.com>
References: <20261206184418.7-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 18:44:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134154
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

