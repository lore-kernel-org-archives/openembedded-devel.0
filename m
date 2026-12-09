Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3835.1796794228984243780
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 08 Dec 2026 21:30:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=I1Fv/Bxz;
 spf=pass (domain: gmail.com, ip: 209.85.215.181, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce16b3e3f93so207489a12.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 21:30:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796794228; x=1797399028; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G9frGivX2xZjgv4UcIYQS1VLLgP7wo9lKZ6kBt/tTqw=;
        b=I1Fv/Bxz3e/C88nLmC8PMQ8CqS+xgpuH/NqaS2q4l2vtqIgtgiHWciYCKmYEPJWERi
         AalR6FSDQ4zdwxgDCrzG9m1XNZOIoi3Ur8cLeO0xaJnd5sxqa49KTghURDkkMQiaExyW
         Eql8hW5+1gPz0DCDd0BRlI3qaEQYNpwIC/qxQGl+YfJ8FV8pNCnbpNuL2YnnsrmCY/t9
         wuQxxVk83AAazlznQp+lv0Phpi7uj/5pKHblPm3+YA1hDfZXkGuTNsFU6WiTrrp/W5Nu
         6iFAphBziXrn/PaYv+0I2mm4J6idMaUdq63unUkGacVUb3fY/gH1u0zFICLDHgot69Ln
         UUug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796794228; x=1797399028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G9frGivX2xZjgv4UcIYQS1VLLgP7wo9lKZ6kBt/tTqw=;
        b=O/cUU8EQDAz9OWbXEjf385FGvitDlC3LqOi+eILDwp78CsOfZ/1INzV9Q5C6Yq34mb
         8yqYDFz9Mc7SmlATV1hWyvONVGbWHI6r+7EczL4d8T5Xm6v5UEBnHkEYP1pYSA4jjmFU
         7qBxiOVNT8jHHw7Qbk2HZDYf540+EA13LNeyKYF4FH2/gG6AMb4800RAbgQ0VsgDwBXO
         0OxdVDRrHyb0v0InU8NHuYzWdUy90vvyJjMv8mXePmB77g5DrnUGZi2wOIQDdzFM59n2
         L7rnES6Ocxs1udPnRfn2QknFWCxdobXUHecqgJApgr1FwjfG3L56fIeSSTKFlgDUY7rD
         7OxA==
X-Gm-Message-State: APuU4Z88PJi9s0DLOJKE8uHkiNUuMFeAq7Mv7gBYy6h0ArGePEb4puja
	+K3Axr8UqK1T7G1p47vbctqe3LKVvzFjOwSVcVUEbdDAW8oIRj1XVLH88YHUfl6A
X-Gm-Gg: AZFdTZefBB3jy2cZvZt46TLbQtmjxJ/pR++d+uTKMd3G5sB+wHOQxvssgYXqR7Ljr54
	hpNJjuoyCE1H/YubHfje3A/7A5ELBwyKk1LfPeKCAE9hEUU0P1a+eoFU9POXa05mO3gQPwBezcC
	9cI+EbtSVAGv59zE4QxSSZj2L8GLmk6tJEKVda2xDHbdNYn0R4LlFkdv/CWFeewMJVw03HjkA0k
	BnAHMgZLUUOzIqiBDGMWZWwB6be/yS345BArKN9q1v7t9DBpQ+ohPa93o7DwNUVhmHW2tTKxO6A
	i6bVPRYsYCeiX/lku+D8GnGTxFqcdwJcsxVEkaQxi/ifcr8ln09N+IBgxbPj7jlaMGpBujn/lCI
	1dSMy9CcTO18TLF+OevP5SRoBzt9CWAh4LG/ImhjbegxTWJjW/4etCENQx7V4Htx3PHPwsCzOIg
	dqS/AKGLgFMiEfuCT6L9RYdojP/DnQresH622KcdcseqQCyrwVIqRAscfia5XfvJFE1GUKCJGfq
	F4BBpZOqzrV/fvYp3SPRONLIoXHG4sh9si/96i6ifaqmtD2+dEVak9kPbC/qc+hEuuJKI2gzch/
	AllFMbwji8SprkVWPHeJrG5By14X7E1ld49J0T4LAFiG5hje05FJvz46jWrCXYE=
X-Received: by 2002:a05:6a20:6a26:b0:41c:1ffa:a107 with SMTP id adf61e73a8af0-41c5c3bb74cmr1885069637.56.1796794228356;
        Tue, 08 Dec 2026 21:30:28 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474d865sm687521a12.24.2026.12.08.21.30.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:30:27 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH v2 6/8] postgresql-hll: add recipe
Date: Wed,  9 Dec 2026 05:30:19 +0000
Message-ID: <20261209053022.7-7-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209053022.7-1-bbnpreetsingh@gmail.com>
References: <20261209053022.7-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 05:30:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134242
Content-Type: text/plain; charset="utf-8"

postgresql-hll adds a HyperLogLog data type to PostgreSQL for
approximate distinct counts.

Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 .../conf/include/ptest-packagelists-meta-oe.inc |  1 +
 .../postgresql-hll/postgresql-hll_2.21.bb       | 17 +++++++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 meta-oe/recipes-dbs/postgresql-hll/postgresql-hll_2.21.bb

diff --git a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
index e09f902b9d..a0c5babd76 100644
--- a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
+++ b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
@@ -88,6 +88,7 @@ PTESTS_SLOW_META_OE = "\
     mariadb \
     pg-hint-plan \
     postgresql \
+    postgresql-hll \
     re2 \
     rocksdb \
     tbb \
diff --git a/meta-oe/recipes-dbs/postgresql-hll/postgresql-hll_2.21.bb b/meta-oe/recipes-dbs/postgresql-hll/postgresql-hll_2.21.bb
new file mode 100644
index 0000000000..5931554358
--- /dev/null
+++ b/meta-oe/recipes-dbs/postgresql-hll/postgresql-hll_2.21.bb
@@ -0,0 +1,17 @@
+SUMMARY = "HyperLogLog data type for PostgreSQL"
+DESCRIPTION = "postgresql-hll adds the hll data type to PostgreSQL, a \
+HyperLogLog structure that estimates the number of distinct values in a \
+set in a fixed, small amount of space. hll values can be unioned, so \
+distinct counts can be rolled up across rows and time ranges."
+HOMEPAGE = "https://github.com/citusdata/postgresql-hll"
+BUGTRACKER = "https://github.com/citusdata/postgresql-hll/issues"
+LICENSE = "Apache-2.0 AND LicenseRef-PD"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=9c7d0689a58b17b7c30512a76e1550c2 \
+                    file://src/MurmurHash3.cpp;beginline=6;endline=8;md5=67a25e904793c309ec77324e0a86bb40"
+
+SRC_URI = "git://github.com/citusdata/postgresql-hll.git;protocol=https;branch=master;tag=v${PV}"
+SRCREV = "2ea763a879b129101eccd7a48639f8da7fbe2354"
+
+inherit ptest-pgxs
+
+EXTRA_OEMAKE += "SQLPP='${CPP} -x c -std=c11 -w -P -imacros ${STAGING_INCDIR}/postgresql/server/pg_config.h'"
-- 
2.43.0

