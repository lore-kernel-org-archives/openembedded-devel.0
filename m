Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.22])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.427.1797438985518093721
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 16 Dec 2026 08:36:25 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@axis.com header.s=selector1 header.b=S3i/8bhZ;
 spf=pass (domain: axis.com, ip: 40.107.130.22, mailfrom: peter.kjellerstedt@axis.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VNH/L5Eohj6ExPIJ5sqVdR56+I5BXeDV/qd30zn1xJdwe9+Uh4o4YOwgZXwBIHcHQ5wc75FFnI6CKC97GOEU3136ml4Fz7W8lATJYIwUUSSz6rI8Mp6aeIuSrcgknRLFuY797DjH0tZsDj8Q13IV8V+htDbXpaG1JWExvYN5gu6C3ji6pFSBaLlC/+VxBTBnkvPsG2AWs+LBfOPIzmjhQVL3/se3WlZYgZSqU2mGbEXJW/3SuIM88F9gxBfGikt9EAubcPK0DYXZSt5PoswC08Q154Z+HAIe6gPhAGs2b2oXZ8Gr9JsKE3cgR3mkrju/nc+/RVgpVh3cx/3KoA/TnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LNsG9XmW7PEMhAZ9MtGfg1SipR+DBjmpP7vCBeUPCtI=;
 b=SbohlY3VVSJJnLM2+UfsM6VxzkHEW/HTO0FsAmG9cutyqhPfoZRFm9C8KElCLNbqV+DQLj8OgAYyfj6onEYsbWwr/nzs0sQM117kzmStPW4GbGe0Pjv9oC46LnIN4K61eQMAIjzKM4g5q1hgFZw9o+Q5/0ofMl0OoyXiM0xT9uwKwXqHZo1+91addTeE+ps3DjqAHjcnsVr1CssMzVyOu+G22/u0da956ptO3G1FP1vb1/GJK5xi9mBxNHX/eECdUvjBJzfrdr1rCvenCYBWRHlF16VLByajH343oCZ4ji6/ldTh7WLshSDPW+3XsQHX4XxbFcj4pgwzvSXysradpw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=lists.openembedded.org
 smtp.mailfrom=axis.com; dmarc=pass (p=none sp=none pct=100) action=none
 header.from=axis.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LNsG9XmW7PEMhAZ9MtGfg1SipR+DBjmpP7vCBeUPCtI=;
 b=S3i/8bhZeHj5PNYfAFBm3sZMkc2PcoUvp38RyBcFwklG8tCaomvMeLDKuxGZyrPzDd7iUn3o3jg+r7N9Ri4L6cmxHJCfVuUlUAlZO8EpWcbZILhnlnQQDu7lcT2d5MJIk9d81c6jupsz9CerZ9IYGyv384uU664qHbuVZzb/O00=
Received: from AS9PR06CA0627.eurprd06.prod.outlook.com (2603:10a6:20b:46e::31)
 by GVXPR02MB10992.eurprd02.prod.outlook.com (2603:10a6:150:21b::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 16:36:17 +0000
Received: from ZR1PEPF0000E45E.eurprd04.prod.outlook.com
 (2603:10a6:20b:46e:cafe::1) by AS9PR06CA0627.outlook.office365.com
 (2603:10a6:20b:46e::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 16:36:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 ZR1PEPF0000E45E.mail.protection.outlook.com (10.167.241.54) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 16:36:17 +0000
Received: from se-mail10w.axis.com (10.20.40.10) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Wed, 16 Dec
 2026 17:36:12 +0100
Received: from se-intmail01x.se.axis.com (10.4.3.243) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Wed, 16 Dec 2026 17:36:12 +0100
Received: from pc56063-2339.se.axis.com (pc56063-2339.se.axis.com [10.92.3.2])
	by se-intmail01x.se.axis.com (Postfix) with ESMTP id 13CC12594
	for <openembedded-devel@lists.openembedded.org>; Wed, 16 Dec 2026 17:36:12 +0100 (CET)
Received: by pc56063-2339.se.axis.com (Postfix, from userid 14323)
	id 0208312AC34; Wed, 16 Dec 2026 17:36:11 +0100 (CET)
From: Peter Kjellerstedt <pkj@axis.com>
To: <openembedded-devel@lists.openembedded.org>
Subject: [meta-oe][PATCH 1/3] lcov: Reorder the variables
Date: Wed, 16 Dec 2026 17:36:07 +0100
Message-ID: <20261216163609.505463-1-pkj@axis.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Return-Path: peter.kjellerstedt@axis.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E45E:EE_|GVXPR02MB10992:EE_
X-MS-Office365-Filtering-Correlation-Id: 6aa6249e-eaa2-4155-1f39-08df5b92b50d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|1800799024|36860700016|23010399003|376014|56012099006|11063799006|12006099003|13003099007|18002099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261009221227099003|261021123027099003|261102123227099003|261009223027099003|261022075727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: VgrVuvbarDTQySqyhwwFhn35vD+A9hPPhhHfcXfpoVnPngDhkD8/gzgsOqKi8xtFvaJq90OURJaDpERMdB6BDNzUcuA9MwalvhZCrSQQap4vQ0C4fJRzi7nCO8ZpcnVvX3G9bu7c8Tv9iRGzpRH6RFTuDODqpCI5wJNphYB/Ub5M67NfusGEt8FjgZD65TZmLNPfLmKtBXHi48oTH+AvEsThB0qy6nH44v8ry0usGUXT40tpaIHdaK8J0klqaSeP8neRbQ+BZiVmJciFcwwkgglHYGqPeOnZGyksIJPYPho+nrQz/OJ44afoqQ+8TdVwbMsZ0sLeWl1GttjQbPN6kVpqFbP/+/Elul5Pk/VPzlLdI8rxZUDdBDCLrUv/IuNkcCs4KwjewpUTkq9a/qjqViZYbvwy2nre7OgO3G3pyGg2U8Arliff/qTy3YDdy7vxlP9wTIXUXnMnT+588fIjP0dy64gGXUwLJGOYjPJ59aYvnXu0UTUESrNCDr0M6b2NGmtSzYd7JY4mIExk6wIIfVPXloblxYoLOZgu4rYpnuHZcTC45Qf5mdJTPHmkgPk3SH7MeDiQx19OQ4vHGPRzgGAXTk6oQqvE8LxH9jRJI9EhA1POqj2+0rc3GYF23B1N8b+dayhZSLCpP4htgvj1/p/1tChiVWosC1HkKAT9CnBKGRxGdDdy7/xMGaCKr+0GiCZMtVPOboYKhcjU+i7ZVw==
X-Forefront-Antispam-Report: CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(36860700016)(23010399003)(376014)(56012099006)(11063799006)(12006099003)(13003099007)(18002099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261009221227099003)(261021123027099003)(261102123227099003)(261009223027099003)(261022075727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: hhEFTGEy3kXmod1VdLT9QGdqelw/ImdgJuST/YGG43ARn3DJlfkHokeQWq3aV8COrsgb+DU5g7Pma1A5eJVr4TecRSuvA1phsQip97xWjdM1KLD2l8H5KKPzxKHvZj4QLKnec5svwzIdRfB+eS4LPnDCmNHG6kWWXW/W/ewzMQ8cduDsV8OGYVt5/Q7ztH+ToJpLnVAkaDTYxO9lT/ieonZJnk+kadFly8hJYOmx7/fDVqNE4MGBIyLXnv/z74cZmL6U5BaOReoIWhdNjks7M9zmltMKcrTdjyVrLumYipjrNkpBBQ3JuruXHYp6gpvvWWxsdiZ7K4x6VdyaF4xrNaIs0LktgEVg7rMaqm0aLvCMnPoIn7Bg5RwWV3dcg5hjTu7zeNtVpOi1GQKdTaFzxCOGvmvOA9+PbuBA+A2wXvGnSJy6N4maxZOLZp5evAlv
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 16:36:17.0253
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6aa6249e-eaa2-4155-1f39-08df5b92b50d
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource: ZR1PEPF0000E45E.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR02MB10992
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 16 Dec 2026 16:36:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134521
Content-Type: text/plain; charset="utf-8"

* Keep SUMMARY and DESCRIPTION together.
* Move RDEPENDS:${PN} to the end.

Signed-off-by: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
---
 meta-oe/recipes-support/lcov/lcov_2.6.bb | 43 ++++++++++++------------
 1 file changed, 22 insertions(+), 21 deletions(-)

diff --git a/meta-oe/recipes-support/lcov/lcov_2.6.bb b/meta-oe/recipes-sup=
port/lcov/lcov_2.6.bb
index 17276ddcdf..e20837a64d 100755
--- a/meta-oe/recipes-support/lcov/lcov_2.6.bb
+++ b/meta-oe/recipes-support/lcov/lcov_2.6.bb
@@ -1,10 +1,10 @@
 SUMMARY =3D "A graphical front-end for gcov"
-HOMEPAGE =3D "https://github.com/linux-test-project/lcov"
 DESCRIPTION =3D "LCOV is a graphical front-end for GCC's coverage testing =
\
 tool gcov. It collects gcov data for multiple source files and creates \
 HTML pages containing the source code annotated with coverage information.=
 \
 It also adds overview pages for easy navigation within the file structure.=
 \
 LCOV supports statement, function and branch coverage measurement."
+HOMEPAGE =3D "https://github.com/linux-test-project/lcov"
 LICENSE =3D "GPL-2.0-only"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D751419260aa954499f7abaabaa882bb=
e"
=20
@@ -15,6 +15,27 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D751419260aa95=
4499f7abaabaa882bbe"
 # sphinx_rtd_theme, hence the theme dependency too.
 DEPENDS +=3D "python3-sphinx-native python3-sphinx-rtd-theme-native"
=20
+SRC_URI =3D "https://github.com/linux-test-project/lcov/releases/download/=
v${PV}/lcov-${PV}.tar.gz \
+           file://0001-docs-Do-not-run-sphinx-build-goals-in-parallel.patc=
h \
+           "
+SRC_URI[sha256sum] =3D "67a45db99b8ef0260c3fac9a2e3749fd8fa350a15e235dd3c2=
9b356d97755c75"
+
+UPSTREAM_CHECK_URI =3D "https://github.com/linux-test-project/lcov/release=
s"
+UPSTREAM_CHECK_REGEX =3D "releases/tag/v(?P<pver>\d+(\.\d+)+)$"
+
+do_install() {
+    # Pass the runtime PREFIX and the staging DESTDIR separately. lcov's
+    # Makefile bakes the runtime --bindir/--libdir ($(PREFIX)/...) into th=
e
+    # installed perl modules and manpages, so folding ${D} into PREFIX wou=
ld
+    # embed the build path and trip the buildpaths QA check.
+    oe_runmake install PREFIX=3D${prefix} DESTDIR=3D${D} CFG_DIR=3D${sysco=
nfdir} LCOV_PERL_PATH=3D"/usr/bin/env perl" LCOV_NO_XS=3D1
+
+    # The upstream test suite is shipped under ${datadir}/lcov/tests and i=
s
+    # not needed at runtime. Its shell scripts pull in unwanted file-rdeps=
 on
+    # /bin/bash, /usr/bin/bash and /bin/env, so drop it from the package.
+    rm -rf ${D}${datadir}/lcov/tests
+}
+
 RDEPENDS:${PN} +=3D " \
     libjson-perl \
     perl \
@@ -57,25 +78,5 @@ RDEPENDS:${PN}:append:class-target =3D " \
     gcov \
     gcov-symlinks \
 "
-SRC_URI =3D "https://github.com/linux-test-project/lcov/releases/download/=
v${PV}/lcov-${PV}.tar.gz \
-           file://0001-docs-Do-not-run-sphinx-build-goals-in-parallel.patc=
h \
-           "
-SRC_URI[sha256sum] =3D "67a45db99b8ef0260c3fac9a2e3749fd8fa350a15e235dd3c2=
9b356d97755c75"
-
-UPSTREAM_CHECK_URI =3D "https://github.com/linux-test-project/lcov/release=
s"
-UPSTREAM_CHECK_REGEX =3D "releases/tag/v(?P<pver>\d+(\.\d+)+)$"
-
-do_install() {
-    # Pass the runtime PREFIX and the staging DESTDIR separately. lcov's
-    # Makefile bakes the runtime --bindir/--libdir ($(PREFIX)/...) into th=
e
-    # installed perl modules and manpages, so folding ${D} into PREFIX wou=
ld
-    # embed the build path and trip the buildpaths QA check.
-    oe_runmake install PREFIX=3D${prefix} DESTDIR=3D${D} CFG_DIR=3D${sysco=
nfdir} LCOV_PERL_PATH=3D"/usr/bin/env perl" LCOV_NO_XS=3D1
-
-    # The upstream test suite is shipped under ${datadir}/lcov/tests and i=
s
-    # not needed at runtime. Its shell scripts pull in unwanted file-rdeps=
 on
-    # /bin/bash, /usr/bin/bash and /bin/env, so drop it from the package.
-    rm -rf ${D}${datadir}/lcov/tests
-}
=20
 BBCLASSEXTEND =3D "native nativesdk"
