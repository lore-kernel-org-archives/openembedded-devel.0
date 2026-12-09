Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8793.1796819510832221997
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 04:31:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=s1KRONa9;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386ab9ab619so1451331eec.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 04:31:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819510; x=1797424310; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UDqO774AEV1jX6Cmt8IbjWxSFE2gaYjcVJJIEXdNFRo=;
        b=s1KRONa9LhdHRQ0goqlrVUkqfcfANbMBy83A6xyrAISldDvNKoQPMEyX+uWzAQipvV
         8yGBLFFSUH/HRgEurnGKkZOC0NBZS6bdfNMRBXFij/NkOP4Jc/id7aIox7/2YYVL0Ymw
         69VuyHj1w7S56oiNW418hcSXxICrpwtEtN08FUe2U7NanU3PzZ6A1LjOgogliON565Eq
         Ul4O1UT3I3h3bEKhZxyUEk4UZ6WblgwoS/Z3lUVbRZAbcjv6EI6TdHf1DNIAdOOQf6UJ
         ZfItwz5WVIb7tORzod98wqPL9IE8RqgjPI3ESGgkH34vl2at0VhjnwHo9FEgg8NqqWBa
         CVug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819510; x=1797424310;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UDqO774AEV1jX6Cmt8IbjWxSFE2gaYjcVJJIEXdNFRo=;
        b=ihydx+uFrux5oi5N1TM5LCf6hf2ue5k7H+NlB0senIg35RqfCVPwvOk2EPTOz1KY15
         eS+lw2Na+35SpK9rRWejVMIYPbwAWXWXI500J+Eo0Vv41W7NzVcN4FHim2kjar2ojH4Z
         e4HL/D0SOObrVEsQZ0F390aWzF0DYR84G/MLYc1NR2HaQb5VLIZqvaAY45pVqFP6wnRA
         0wEwhH9eu1kJ+Yz2uTIMeWUVnU1Sw1Pu03MK9kLpmmEVqXh9TUvkbYqKMEQeWDbwm1d9
         QWnwLdggAFdUjPDu1ScJhbyN39CuHnCf+qgquHIwasa2DwhIEX9QMbdzzS3G1/FzIZXk
         2Csw==
X-Gm-Message-State: AB4q+uFTJknj9DPEXyXyEgbFJEZKHwQH6gXbdx759R3dupqpZn2scC0E
	oVK5dA/dQgOC6xrFrfvU5KttLUaf68aoPOTIBl5hjMWe1sjnphysDRSgCdU8ID9wrGWzVw==
X-Gm-Gg: AZFdTZcEAwnBxikWd4oi1NKAIuAaxJiD/ptSlYgbllbLZP5FPsFReO2Zch5jyioJjTE
	WYeXdnpgAHm942wX5Kks3oey7bs193LIVXp8IQzkEZUMTdxOYpF38SVxVi3TW5bDUFSUAaRcbRz
	d9A6a79b7GE/AYgE9DO2j9If3kUsYsPN9I1BBSwCJfFRkDi9D3bVL8raThFkfMwHjCA/nRggRoc
	qRIJOqhH+Mzd+BIFp3beAp7hzCJISUvQ9kt0ZNGJ7rTfX+0a0oe8enSIbdh8r9Ia2Vsn3jRFudP
	u9J14+geAR0Ao0NOmHhXtv72AdUXZXNtBDpDYk8VYmWnDLk4uARSv9rwfdntXUsw4Z5h/EaLdYN
	s9ClepbCvhphBUxbQgquJRwi5sOOwFzFrNGbqeuDdKdmyB+hdYZGFrEr8KFr0rP4TgbHRxLcY0z
	BfXataylFRcE7n1n1ixnmeyFPQbrHJ4C4kP6lxZi3bQ3nG0W0+egFoRCciK3hqCioWL0dUi6l/+
	SjTGXJf7PwCSrnnkIaCgVXGM5Sxhflh32oG3gGjZCdAazFYoKEiy+HwQtiUjTg7n/kx2foDWiP6
	FiNHb4vI1zDVXHE6utwGqky5yJ1D5suZ6DUPgZ3Sl0RevnrauBzTMGzsoPcAcLxdZLtjq4izjQ5
	CC3IYakwK1R8hWCTCi8utjrMuX17QXSMZjDrnFkD9raTDNmt8gEE03V0moaXOWWL1fdSMQTokK1
	aEFTA1PC+1z91yi1GSULPQZFf+Mv0g2IB5akxzqlKKsotD7dqVTTX9j+++y7IaS6ssIsF8dyvYF
	0IIFdITtJrR6cyL7Mp554TK8BVhLqSds8Pnz7EIZNeL8/uaEXeqfhDu+lDw3nOiOcM0GX2vfieE
	ptPK
X-Received: by 2002:a05:693c:61cc:b0:387:4916:5f47 with SMTP id 5a478bee46e88-389bc39de3dmr2825351eec.30.1796819509969;
        Wed, 09 Dec 2026 04:31:49 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becab538sm8471963eec.1.2026.12.09.04.31.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:31:49 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH] minio: Upgrade 2026-12-06 -> 2026-12-07
Date: Wed,  9 Dec 2026 04:31:48 -0800
Message-ID: <20261209123148.1038804-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 12:32:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134257
Content-Type: text/plain; charset="utf-8"

Upstream deleted the RELEASE.2026-12-06T00-00-00Z tag and published
RELEASE.2026-12-07T07-00-00Z instead, so fetching the old recipe from
scratch fails:

  do_fetch: Fetcher failure: ... 'fetch', 'origin', '--depth', '1', '--',
  'RELEASE.2026-12-06T00-00-00Z'] failed with exit code 128

and builders with an existing clone fail in do_unpack with
"No up to date source found: clone directory not available or not up
to date".

The new tag is not at midnight, so add RELEASE_TIME and derive the tag
and the embedded version from it.

Changes since the 2026-12-06 commit:
- Security hardening: bind POST SSE-C conditions, authorize copy and
  archive entries with client-supplied SSE headers, validate upload SSE
  headers and bind KMS key conditions, bind derived credentials to
  verified parents
- Enforce metadata walk quorum, keep quorum errors across joined S3 and
  admin failures, bound namespace lock retries
- Fix webhook worker timestamp races
- Require silo-pkg v3.17.3; bump silo-console and mc modules

Regenerate the go-mods and licenses includes with
bitbake -c update_modules.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-extended/minio/minio-go-mods.inc           | 6 +++---
 meta-oe/recipes-extended/minio/minio-licenses.inc          | 6 +++---
 .../minio/{minio_2026-12-06.bb => minio_2026-12-07.bb}     | 7 ++++---
 3 files changed, 10 insertions(+), 9 deletions(-)
 rename meta-oe/recipes-extended/minio/{minio_2026-12-06.bb => minio_2026-12-07.bb} (92%)

diff --git a/meta-oe/recipes-extended/minio/minio-go-mods.inc b/meta-oe/recipes-extended/minio/minio-go-mods.inc
index ee87d90883..b7f7b502f7 100644
--- a/meta-oe/recipes-extended/minio/minio-go-mods.inc
+++ b/meta-oe/recipes-extended/minio/minio-go-mods.inc
@@ -193,9 +193,9 @@ SRC_URI += "\
     gomod://github.com/oklog/ulid/v2;version=v2.1.2;sha256sum=0af1a4847c9dcf0084230afbe6d9265f433d9f45e2507ce155e3dbbd312aa7c3 \
     gomod://github.com/olekukonko/tablewriter;version=v0.0.5;sha256sum=ba678c0fddd0645293afc2ac50a5943730d755e31059f588f4b4a8c581b65dad \
     gomod://github.com/pandatix/go-abnf;version=v0.5.5;sha256sum=66f3e5a08438d897f3ffe1caec5b57888dc51736370473ddd896dfe809ccf192 \
-    gomod://github.com/pgsty/mc;version=v0.0.0-20261205115855-81296ef3fe79;sha256sum=87dd2c86c4636f6f90e1d73f43ae8b35a58006fcebebcf09cbebff4cc3d3d4b7 \
-    gomod://github.com/pgsty/silo-console;version=v0.0.0-20261205125258-4d0ca60d3c24;sha256sum=2093907272059d165ea6083c55ef22fd6f513c68ac564459d1769ca0c8ed9462 \
-    gomod://github.com/pgsty/silo-pkg/v3;version=v3.17.0;sha256sum=a5682de4197b2d3c69cd3a973d9ed03f44a2539895d4853a749178590df29d88 \
+    gomod://github.com/pgsty/mc;version=v0.0.0-20261206235548-3713ca1e713e;sha256sum=fcaf5f2da765b7ab0b5b11681f650635b50450a482361813611f9ec3f55f0553 \
+    gomod://github.com/pgsty/silo-console;version=v0.0.0-20261207000234-2e9e7c17f5ef;sha256sum=9e3472e2ea7315613147e70885b7e6d24954e522ebd574a13a56cff4bc824d35 \
+    gomod://github.com/pgsty/silo-pkg/v3;version=v3.17.3;sha256sum=fae74dc80c906eaa147f46da23c7bc02cb1b465b81034b40a2f564b04fbcee28 \
     gomod://github.com/philhofer/fwd;version=v1.2.1;sha256sum=9ec2258d5158e79d534c60e4460bb3201eaeaf64ad7f5cce9dc4bea17b877bb4 \
     gomod://github.com/pierrec/lz4/v4;version=v4.1.34;sha256sum=8a7eec842cba4a2d54e56b8158ad9bdf37de7b1cb38f9de8437fad4c20419fb6 \
     gomod://github.com/pkg/browser;version=v0.0.0-20240102092130-5ac0b6a4141c;sha256sum=8524ae36d809564d1f218978593b5c565cf3ee8dccd035d66b336ad0c56e60d1 \
diff --git a/meta-oe/recipes-extended/minio/minio-licenses.inc b/meta-oe/recipes-extended/minio/minio-licenses.inc
index 583da6978c..2151e7a3ab 100644
--- a/meta-oe/recipes-extended/minio/minio-licenses.inc
+++ b/meta-oe/recipes-extended/minio/minio-licenses.inc
@@ -201,9 +201,9 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/oklog/ulid/v2@v2.1.2/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
     file://pkg/mod/github.com/olekukonko/tablewriter@v0.0.5/LICENSE.md;md5=0b3be5790ce7a5a6c959f60a5ce4c138;spdx=MIT \
     file://pkg/mod/github.com/pandatix/go-abnf@v0.5.5/LICENSE;md5=d3af9189e0a449a8402ddf72567f0748;spdx=MIT \
-    file://pkg/mod/github.com/pgsty/mc@v0.0.0-20261205115855-81296ef3fe79/LICENSE;md5=eb1e647870add0502f8f010b19de32af;spdx=AGPL-3.0-or-later \
-    file://pkg/mod/github.com/pgsty/silo-console@v0.0.0-20261205125258-4d0ca60d3c24/.license.tmpl;md5=827e9e66e41a17097098394f08613ed0;spdx=AGPL-3.0-or-later \
-    file://pkg/mod/github.com/pgsty/silo-pkg/v3@v3.17.0/LICENSE;md5=eb1e647870add0502f8f010b19de32af;spdx=AGPL-3.0-or-later \
+    file://pkg/mod/github.com/pgsty/mc@v0.0.0-20261206235548-3713ca1e713e/LICENSE;md5=eb1e647870add0502f8f010b19de32af;spdx=AGPL-3.0-or-later \
+    file://pkg/mod/github.com/pgsty/silo-console@v0.0.0-20261207000234-2e9e7c17f5ef/.license.tmpl;md5=827e9e66e41a17097098394f08613ed0;spdx=AGPL-3.0-or-later \
+    file://pkg/mod/github.com/pgsty/silo-pkg/v3@v3.17.3/LICENSE;md5=eb1e647870add0502f8f010b19de32af;spdx=AGPL-3.0-or-later \
     file://pkg/mod/github.com/philhofer/fwd@v1.2.1/LICENSE.md;md5=cfd452e4c91aa5191e3af8f3e4b67a9a;spdx=MIT \
     file://pkg/mod/github.com/pierrec/lz4/v4@v4.1.34/LICENSE;md5=09ece85f3c312a63b522bfc6ebd44943;spdx=BSD-3-Clause \
     file://pkg/mod/github.com/pkg/browser@v0.0.0-20240102092130-5ac0b6a4141c/LICENSE;md5=2c6b03e6a9b13bd75b50a8dbeed074da;spdx=BSD-2-Clause \
diff --git a/meta-oe/recipes-extended/minio/minio_2026-12-06.bb b/meta-oe/recipes-extended/minio/minio_2026-12-07.bb
similarity index 92%
rename from meta-oe/recipes-extended/minio/minio_2026-12-06.bb
rename to meta-oe/recipes-extended/minio/minio_2026-12-07.bb
index 2530761076..9368fdb22d 100644
--- a/meta-oe/recipes-extended/minio/minio_2026-12-06.bb
+++ b/meta-oe/recipes-extended/minio/minio_2026-12-07.bb
@@ -9,9 +9,10 @@ LICENSE = "AGPL-3.0-or-later"
 LIC_FILES_CHKSUM = "file://src/${GO_IMPORT}/LICENSE;md5=eb1e647870add0502f8f010b19de32af"
 require ${BPN}-licenses.inc
 
-RELEASE_TAG = "RELEASE.${PV}T00-00-00Z"
+RELEASE_TIME = "07-00-00"
+RELEASE_TAG = "RELEASE.${PV}T${RELEASE_TIME}Z"
 SRC_URI = "git://github.com/pgsty/silo.git;protocol=https;branch=main;destsuffix=${GO_SRCURI_DESTSUFFIX};tag=${RELEASE_TAG}"
-SRCREV = "a8b3e68743afe89e216d5013ad3a5ede4612b540"
+SRCREV = "ce33110a0f5b7a16a162846ade0e1b07117266c8"
 require ${BPN}-go-mods.inc
 
 UPSTREAM_CHECK_GITTAGREGEX = "^RELEASE\.(?P<pver>\d{4}-\d{2}-\d{2})T"
@@ -39,7 +40,7 @@ python go_extract_lic_modules() {
 }
 do_compile[prefuncs] += "go_extract_lic_modules"
 GOBUILDFLAGS:append = " -tags=kqueue"
-GO_EXTRA_LDFLAGS = "-X ${GO_IMPORT}/cmd.Version=${PV}T00:00:00Z \
+GO_EXTRA_LDFLAGS = "-X ${GO_IMPORT}/cmd.Version=${PV}T${@d.getVar('RELEASE_TIME').replace('-', ':')}Z \
                     -X ${GO_IMPORT}/cmd.ReleaseTag=${RELEASE_TAG} \
                     -X ${GO_IMPORT}/cmd.CommitID=${SRCREV} \
                     -X ${GO_IMPORT}/cmd.ShortCommitID=${@d.getVar('SRCREV')[:12]}"
