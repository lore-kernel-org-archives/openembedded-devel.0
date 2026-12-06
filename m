Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.676.1796582668188960369
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 06 Dec 2026 10:44:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=HeqoTFXn;
 spf=pass (domain: gmail.com, ip: 209.85.214.176, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f066274caeso15024295ad.2
        for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 10:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796582668; x=1797187468; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G9frGivX2xZjgv4UcIYQS1VLLgP7wo9lKZ6kBt/tTqw=;
        b=HeqoTFXn4eFhuwo67ExXcAFGW0ewmviHC7vk1yfRIpNsRg5fNLpoXpWlrxcu6O2l9H
         4SmpW8FRicvzIA//XCGId8czU2qFn6sqIlgNCcTJbzT6Ajf1fwvIUnSDiimp1D0wlvfI
         UObuu2gcdAVLkMAHg6i97PsHvbHVy6HVyz8Hd0uU+GywMhtPYiLE0gCxSyNmFPzDiF2A
         XST7PPcqA2mLywu8DF1cc9Hmx6XJvCHWRJQWjXQ5J7pWMZoSFUEMQIgA0RPeVVgyeiEt
         2b7nHI3fheUsPcFjWRCyfPDpSp3/AeVbLs8OxIwQM1Tq0nLf3NylG5XgfBqMBSEdQLuZ
         RgPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796582668; x=1797187468;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G9frGivX2xZjgv4UcIYQS1VLLgP7wo9lKZ6kBt/tTqw=;
        b=I4lBNI3K9wiI4x/JHgNyBJ3Phgx5Qs1gHVPkuTOXs1hqXkU83ycJ01FaARqW3z22tC
         4heFDyHZOmDlFP6E6F1PBjpgwJaebIxEBgeotsZBG5gj+joZqrssVTwWw1PRY4vuhqQz
         kg4k4eak1IRW1oR6x5VwYHly+iVmeme6fkdTT+wlnlQc94PXgT57Dxx4E+e19gUxT8zM
         VwvCHvjkbQetzGFeDOP4Rk4Ha3iZJ4RjmSgiWGksRvdorLSnyXH1kjEJePnCydl9EnOy
         qWBE7Hh78JZX+dcnYXtYffLN+PEe7ZFJEZMmcL178RoCjwPueLwNyoiWJ9v1QvjGV+1c
         qtaA==
X-Gm-Message-State: AB4q+uHcCEttQItuCFPoQGymghHd7u0g6lGn/v1k4SVmcZnwyEoNWr3j
	z9+3xF8gUq0RilMyRqe1PsVBMpBk2709Y96VsNaQDutrXp6rd1hGv9Z3OE5bLrSf
X-Gm-Gg: AZFdTZdfN0IZetuhimiwSfzyCOI2QCRoDBeZ0JBOimNpyQAzMc2tLacEfpgIDIhDq2f
	JEPG5dMls4HOhXhcs0SNFRc/woZu0NQ41kZrGxpoHoCxNvvZgW5l02YgidIkGTrKzBF0tFg/u1Y
	7mfT71mT+73AT4Xs/Bd2hCa68KuHzhospYLqIyCDI68KuoxcsZ2cdvD7TLLlTTDnVbgxRM097Di
	5J8NLkwVQqZqDNFW90Ov93tnz/lmtn+lhlbEEfvZXA8XXe2EAudlsPDcwaCrlo3rTcBOWHqwswp
	Kcwf0FFwvTIJVKQW8aDPRw2UtRlzNCLiP8gento++K7u6bJ6kt/GNSD8jUrZr32Mr3rWr3AAR9u
	tVvfx1jsGYzW9d4YbVOd/ykXi8es0rH3JzV9wb5KlpXlY/Wz05mWHLVTgj1h5B/HZ90rawVLULA
	Au1FuDYzJEkAdrZXt0WhTaQbGaEQq/5J4s/P/zrHhQyu0Tx4mlQICqUKHJn3D8DjIT6Y7kG865z
	5Bt+d9ga4vmBhSYjSpIJt718ikDnF8S5FC2SKR3VFct7Q6QcOBdPGPclVBm0B+LRQHvW4bL5RVd
	0MXkr7Dp9ArBnQycHT80gr3b9233s6YisYo7i0VojxoATOp+A2Vm1EBG0rWGgmw=
X-Received: by 2002:a17:903:2450:b0:2f0:4a4f:635 with SMTP id d9443c01a7336-2f1ba227f2dmr82973525ad.49.1796582667546;
        Sun, 06 Dec 2026 10:44:27 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c626sm36011495ad.35.2026.12.06.10.44.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:44:27 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH 6/8] postgresql-hll: add recipe
Date: Sun,  6 Dec 2026 18:44:16 +0000
Message-ID: <20261206184418.7-7-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206184418.7-1-bbnpreetsingh@gmail.com>
References: <20261206184418.7-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 18:44:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134158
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

