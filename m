Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3784.1796794230610914922
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 08 Dec 2026 21:30:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=veQ+8obe;
 spf=pass (domain: gmail.com, ip: 209.85.215.182, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce14634f546so206398a12.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 21:30:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796794230; x=1797399030; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E5bmI0xPjbovA33L1yYY1hMsDHJDSd+AlGTZUxK+eb8=;
        b=veQ+8obe/AGyqO92HmOqT20skoIB5v9YROHF7x7s0WZHoe4qZMUnXV31hT/Jv/I/IF
         ymm75nCuGgOIyfb/6ggn0xA9W8CTEwcHS8TO5kYa//15EtPzdkR5746k5iZ5l2tNC4MV
         7uQ6JPrYTTFM6INkcAfJ03tq2HX3zmT+hRMmAHmhqua6C4loWpAeOS12BjAoRSFnhfND
         UPupQFo7HGq5XGxJ1X5Jymwyhh8NMhjre294Ne6ybnLsO4TiT+C5LKngvIg2a4cDLr6N
         2enwhPmMHaXRB3oWKfxpHmYi89hnEr7D2vNeAgJhtHGbqzaPIIl+7EUzAtHXTn5Z0pBe
         gTsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796794230; x=1797399030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E5bmI0xPjbovA33L1yYY1hMsDHJDSd+AlGTZUxK+eb8=;
        b=0EeJQmyWLkUrTgL9wH0Ksx/QugJkZe0qKTD8Wph8xf900tZLROcg2U5OnF00aiE8PA
         GstCrsvPNf8bgt/LZOtGFFaf8z6b1U6SMSQrQyeVkRxAn9C1xBMNMWFRHiwPAjXtSncT
         +gKCiwkEXqsdqTRxed8MObRLOOKVpx58H79IhfGzY69ipGc93uq+c+ZiqQE6cLqyqNFk
         8uVrGdPURpBMEx76nyy8gCZTszVb1wBkncTUmEptwU7YacbcC8ZkhRjppW20jFQwdUJH
         X2zO+bYAA3x8yMIeoGcFg6okE47m/cDeVxjOTuGkGkCcXWiDgW6MAlHU9gm5RtqZZoDr
         lPHA==
X-Gm-Message-State: APuU4Z/3I/G6t9GcCAF39dImaHSZes+AkFB27D3Dxo2Lkd8OykIjCFoS
	v+jTy/JFjDPcsx9Gka1u25deNydKIzQwPlxpl0Di9bMiHuG+nEiHWv5rBjJng8Z4
X-Gm-Gg: AZFdTZc2Qe0cjNDOkY+5LlDDXAB7RMDBaqIVOjlmhfAhLAufQeCgYagmMgKR2xOX6i1
	MBkIGZ48QD/hMJV1IBcbRNUIFvkSVAbCQHtRisuWjemdV1pcCdLXw6/NReM3aHlYOenbDs4sbQW
	KEB2eDSAkaa7JzCoWEj0PKnGvcFTlNWlf/RpmSr7JQRMlwhQ0LS7eN0k67Ht2bsDa/40YzhDSr/
	vXdAILTHzIdD2Ggahfh0NM2Wnxiiq1SX9/KBwDp/Ukq6HxV4wmlOwuU+t5rWVfwsZlWTt0CsZWF
	/jCDJb4s+5s+a8QRZRoLDc4NpPCR0xbHRUO76ykrTuHl4CZotGkSToc4fc3gbMromdHtmwU/Gst
	qfMRLaEJOyGyVN+EavLbrR7j4DqV57tZdtxE5EzigP1RgumkRsApuD8UCC3zGI8wpDJTQcH6u3N
	dkYVkFye8VeNRIJ7Gvyq27lBIz//F1ZBb0dY81t/XUBK2UleAsmXPE3GOa9JBNRwJGrtcTt5QI0
	uahHhRvtjeVP4xAYZyUU6S0z4eROI9RxM62wiY70qIjfgNEELI8bIzhsEhGek79asljiCbl3SVn
	uW9iRL/QzT64kxOB+f1uaccTSjmSMIbYz3bz+lYqetXnSNbv0I0Vgsu0tYHkx60=
X-Received: by 2002:a05:6a20:2d21:b0:3f9:797f:3869 with SMTP id adf61e73a8af0-41c5b0ed84emr1719204637.47.1796794230014;
        Tue, 08 Dec 2026 21:30:30 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474d865sm687521a12.24.2026.12.08.21.30.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:30:29 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH v2 8/8] pg-repack: add recipe
Date: Wed,  9 Dec 2026 05:30:21 +0000
Message-ID: <20261209053022.7-9-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209053022.7-1-bbnpreetsingh@gmail.com>
References: <20261209053022.7-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 05:30:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134244
Content-Type: text/plain; charset="utf-8"

pg_repack reorganizes PostgreSQL tables and indexes with minimal locks.

Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 .../include/ptest-packagelists-meta-oe.inc    |  1 +
 .../pg-repack/create-tablespaces.out          |  5 +++
 .../pg-repack/create-tablespaces.sql          |  5 +++
 .../recipes-dbs/pg-repack/pg-repack_git.bb    | 31 +++++++++++++++++++
 4 files changed, 42 insertions(+)
 create mode 100644 meta-oe/recipes-dbs/pg-repack/pg-repack/create-tablespaces.out
 create mode 100644 meta-oe/recipes-dbs/pg-repack/pg-repack/create-tablespaces.sql
 create mode 100644 meta-oe/recipes-dbs/pg-repack/pg-repack_git.bb

diff --git a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
index 2d6deffefb..7191a96765 100644
--- a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
+++ b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
@@ -88,6 +88,7 @@ PTESTS_SLOW_META_OE = "\
     libusb-compat \
     mariadb \
     pg-hint-plan \
+    pg-repack \
     postgresql \
     postgresql-hll \
     re2 \
diff --git a/meta-oe/recipes-dbs/pg-repack/pg-repack/create-tablespaces.out b/meta-oe/recipes-dbs/pg-repack/pg-repack/create-tablespaces.out
new file mode 100644
index 0000000000..144ae20704
--- /dev/null
+++ b/meta-oe/recipes-dbs/pg-repack/pg-repack/create-tablespaces.out
@@ -0,0 +1,5 @@
+SET allow_in_place_tablespaces = true;
+CREATE TABLESPACE testts LOCATION '';
+CREATE TABLESPACE "1testts" LOCATION '';
+CREATE TABLESPACE "test ts" LOCATION '';
+CREATE TABLESPACE "test""ts" LOCATION '';
diff --git a/meta-oe/recipes-dbs/pg-repack/pg-repack/create-tablespaces.sql b/meta-oe/recipes-dbs/pg-repack/pg-repack/create-tablespaces.sql
new file mode 100644
index 0000000000..144ae20704
--- /dev/null
+++ b/meta-oe/recipes-dbs/pg-repack/pg-repack/create-tablespaces.sql
@@ -0,0 +1,5 @@
+SET allow_in_place_tablespaces = true;
+CREATE TABLESPACE testts LOCATION '';
+CREATE TABLESPACE "1testts" LOCATION '';
+CREATE TABLESPACE "test ts" LOCATION '';
+CREATE TABLESPACE "test""ts" LOCATION '';
diff --git a/meta-oe/recipes-dbs/pg-repack/pg-repack_git.bb b/meta-oe/recipes-dbs/pg-repack/pg-repack_git.bb
new file mode 100644
index 0000000000..cca9c9be07
--- /dev/null
+++ b/meta-oe/recipes-dbs/pg-repack/pg-repack_git.bb
@@ -0,0 +1,31 @@
+SUMMARY = "Reorganize PostgreSQL tables with minimal locks"
+DESCRIPTION = "pg_repack removes bloat from tables and indexes, and can \
+restore the physical order of clustered indexes, without holding an \
+exclusive lock on the table while it works. It is a PostgreSQL \
+extension together with the pg_repack client program."
+HOMEPAGE = "https://reorg.github.io/pg_repack/"
+BUGTRACKER = "https://github.com/reorg/pg_repack/issues"
+LICENSE = "BSD-3-Clause"
+LIC_FILES_CHKSUM = "file://COPYRIGHT;md5=809c5aa034ea3a382a8a6209a730a193"
+
+SRC_URI = "git://github.com/reorg/pg_repack.git;protocol=https;branch=master \
+           file://create-tablespaces.sql \
+           file://create-tablespaces.out \
+           "
+SRCREV = "bdf2ce2b53b7faa5963dc0c3d0b6405d98ff1c01"
+PV = "1.5.3+git"
+
+UPSTREAM_CHECK_GITTAGREGEX = "ver_(?P<pver>\d+(\.\d+)+)"
+
+inherit ptest-pgxs
+
+EXTRA_OEMAKE:append = " PG_LIBS='$(libpq)'"
+
+PTEST_PGXS_DIR = "regress"
+PTEST_PGXS_CONF = "wal_level = logical"
+
+do_install_ptest:append() {
+	install -m 0644 ${UNPACKDIR}/create-tablespaces.sql ${D}${PTEST_PATH}/tests/sql/
+	install -m 0644 ${UNPACKDIR}/create-tablespaces.out ${D}${PTEST_PATH}/tests/expected/
+	sed -i 's/^REGRESS="/REGRESS="create-tablespaces /' ${D}${PTEST_PATH}/ptest-pgxs.vars
+}
-- 
2.43.0

