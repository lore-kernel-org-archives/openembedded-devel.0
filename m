Received: from OSPPR02CU001.outbound.protection.outlook.com (OSPPR02CU001.outbound.protection.outlook.com [40.107.159.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.424.1797438980054941789
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 16 Dec 2026 08:36:20 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@axis.com header.s=selector1 header.b=EoMwvW1z;
 spf=pass (domain: axis.com, ip: 40.107.159.53, mailfrom: peter.kjellerstedt@axis.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JCV8Vr6Vg+3vDE9cRkuFY4XkBhmSUeYM5tsdOV3dDCCW5fGhO3+hs1KWbCc/NsmY5rrkOBJfTvSNAwOxPGUcb27q6gdH3Ze1KWzgHbeikgz2gve2iXuKWswqsnPQy4SG83CQvz7tOcOsOJqwp02xVU6YsC1oURXengoKZmxU5fAOvQ0SeDGyU31UncIjSpMCkx3N7r/9Yux00qLYaPSsbFy2EZTFmRcW/GnKAH0Lxo2YB0QfAslo8XUqPnozP71zzqQifRjJFrzMYlz95K+9SPxFkC/cxvSkmvaWZs3ERVvIIXwPCBBs5Zw2fgNqDefz9VT9T0UGx5mwuPRaTz9Gdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Vvsdi1JzPE1arqv2fWaUSIDDV1VNHQ1FxGSay3L0j4o=;
 b=reNGTzGfEuCTKsUG+YmCZrX4uUlQqvmZHGwjTRHtBUroO6SITKWPV5jSbmTGIxni4My6UnJ95qNdyyjczkp3L9+7q/tjgPS0whCglwvDP71yg9TDFAJuseG9ED44RUdBAtLZimj61IrQx02smPxHtxd3H+NVvWg/t+3GAdgQVSW26+gPxy8sqOSs5o6IGw0joo5C6i+Tz9C53rO7/WyAOktGAOUXY2lEo0RFQ7E3wzSi5/R6Gq3KlBnpUbfvzcpYn5H3H3Wq4kypLUayBq2m4lic9V3+mlP/snR6BcGRCFAzSAfxAey59/ArRLJQRtuPL/KvcjYasz57Xqgh+wiCHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=lists.openembedded.org
 smtp.mailfrom=axis.com; dmarc=pass (p=none sp=none pct=100) action=none
 header.from=axis.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Vvsdi1JzPE1arqv2fWaUSIDDV1VNHQ1FxGSay3L0j4o=;
 b=EoMwvW1zW9YqrDwXElvQIq5QUnAzA3uXhDHl89uQmHtCIW+TfSZeMJv0/aAVFYAKVR+WY7ASc+zsWenTBDa9+ZXYHeoaJwdnpI9dU2CfJwomXFKEh0viry6tYqo1GFzuKUE7ASsWANiUQUZz2Eg+WnLafn5S27ElCmmHtxB3BpI=
Received: from DUZPR01CA0304.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b7::6) by GV2PR02MB12339.eurprd02.prod.outlook.com
 (2603:10a6:150:367::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 16:36:13 +0000
Received: from DB1PEPF000509F1.eurprd03.prod.outlook.com
 (2603:10a6:10:4b7:cafe::88) by DUZPR01CA0304.outlook.office365.com
 (2603:10a6:10:4b7::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 16:36:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 DB1PEPF000509F1.mail.protection.outlook.com (10.167.242.75) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 16 Dec 2026 16:36:13 +0000
Received: from SE-MAILARCH01W.axis.com (10.20.40.15) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.1748.39; Wed, 16 Dec
 2026 17:36:12 +0100
Received: from se-mail11w.axis.com (10.20.40.11) by SE-MAILARCH01W.axis.com
 (10.20.40.15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.61; Wed, 16 Dec
 2026 17:36:12 +0100
Received: from se-intmail01x.se.axis.com (10.4.0.28) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Wed, 16 Dec 2026 17:36:12 +0100
Received: from pc56063-2339.se.axis.com (pc56063-2339.se.axis.com [10.92.3.2])
	by se-intmail01x.se.axis.com (Postfix) with ESMTP id 14D832BE3
	for <openembedded-devel@lists.openembedded.org>; Wed, 16 Dec 2026 17:36:12 +0100 (CET)
Received: by pc56063-2339.se.axis.com (Postfix, from userid 14323)
	id 06039120359; Wed, 16 Dec 2026 17:36:12 +0100 (CET)
From: Peter Kjellerstedt <pkj@axis.com>
To: <openembedded-devel@lists.openembedded.org>
Subject: [meta-oe][PATCH 2/3] lcov: Do not generate the documentation by default
Date: Wed, 16 Dec 2026 17:36:08 +0100
Message-ID: <20261216163609.505463-2-pkj@axis.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216163609.505463-1-pkj@axis.com>
References: <20261216163609.505463-1-pkj@axis.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Return-Path: peter.kjellerstedt@axis.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F1:EE_|GV2PR02MB12339:EE_
X-MS-Office365-Filtering-Correlation-Id: acee4713-8621-49f9-6813-08df5b92b2b2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|36860700016|23010399003|82310400026|376014|18002099003|22082099003|10067099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261009221227099003|261009223027099003|12006099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: abXhdm9wmEB5Cb5QqHLy5HBFhdpPuomG972anyqLJsbGSpD1tve02zosIlIUrk6+gP5MdBp0emSI9X45rjL8CKc35YJ036yg1bkuZLGNipsMuHXrAYmCcl+JMr1pGoxADD/+iXQKR2mxzo1SH0dZxgha/hPRVW+u4B5BynVzn5YDRvYlIjnh0llqg7M4LkQrOpDmTprHnYdJrxvfvdUOLzvaZsXi5OYE3emKBscmVdwzrVtfkuBYE0H5mrYHIvCyIKvoLs6XL/4V2bx48uhMMia3pjD2jJhoBv6yRgf8FLl1DgzVWvRwaBpfEW2rUdGWdRUhrLDaTj8fNnK45486mfC558VoSSR6dKptUs+UHAAZcdWH0MMYq1dDEn0us9ftn+6KKKGNRidjG/6T40kX2L6r9os/5jGsgJMcko7Pt+1fVdDIO/Yj/GfuUHMP2uWVfEVsDKkZQacktiM+ty4uHCc5hMOrv/5BVznDtqr7yF272gzRoypk7Iqp0Ca/jWquaA+mDFkMhNwRS8yiS5Ffqkly3++JParIV09sJI6zFA5VXnHe1/dXYJWEfWUEa4JhQaEVLSScHZn8+Ya/DEOK6oNLyJr5aIHED0YLadaETuPfqJ5uQ9zbWV5anZtAB/OgDE+xqaPzI9UzIJfdjEOppdU0q1elfaoFCF1121f1mbD0ZfTluHhSyvCxhk9FNet83uzznJoQ3rxOwVMncwM4lQ==
X-Forefront-Antispam-Report: CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(23010399003)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009221227099003)(261009223027099003)(12006099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: AeN9uOwHb6LV6Q5xhSc7HsJXml/4D6m9pjkByHleB47FkHUroABTu7Rt//wqn2Bmf7mPpMakCQ28jqIjaUd+RyKHu1SfY0EBtsyGCZJjNW5qAfNWhnwUucyQJ6ioobA8RY59rTdXxfChK5+cTtl99KVa99OvtiCXojOXcQHDSyCjtfIsk1VDuwGgljp1fu5nyREGoskXUyn3CqRk7qtAA5FsioY5GaS5s+IT7MUgY4/kpSCZ3Lwe6mN18T2tvS9V87UmkEGwwV01TKgP3MyQzONm7vKbY7MU8y/Yi3D1HMff0rxxO442l3JuJfMNBByzoZV+rk+S4JZUpZ+gS+7i29VymCTxJBxL6GApzMNVDp7vEeU1j0lJkHNz+DElwsPo62gXbPDMANh4soSTHJuqaeYAI8Wu1Wu3FjF1+zRATfVQXuqAzawnAf7GhKJZFiUZ
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 16:36:13.0771
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: acee4713-8621-49f9-6813-08df5b92b2b2
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509F1.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR02MB12339
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 16 Dec 2026 16:36:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134520
Content-Type: text/plain; charset="utf-8"

Since lcov 2.6, the Makefile allows the generation of the documentation
to be disabled by setting LCOV_NO_DOC. Add a PACKAGECONFIG to control
the generation of the documentation.

Also package the documentation (if built) in the lcov-doc package.

Signed-off-by: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
---
 meta-oe/recipes-support/lcov/lcov_2.6.bb | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/meta-oe/recipes-support/lcov/lcov_2.6.bb b/meta-oe/recipes-sup=
port/lcov/lcov_2.6.bb
index e20837a64d..a31a621ff7 100755
--- a/meta-oe/recipes-support/lcov/lcov_2.6.bb
+++ b/meta-oe/recipes-support/lcov/lcov_2.6.bb
@@ -8,13 +8,6 @@ HOMEPAGE =3D "https://github.com/linux-test-project/lcov"
 LICENSE =3D "GPL-2.0-only"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D751419260aa954499f7abaabaa882bb=
e"
=20
-# lcov 2.5's "make install" target now depends on a Sphinx-generated doc s=
tep
-# (docs/_build/man and docs/_build/html); the pre-built man pages shipped =
by
-# 2.4 are gone. lcov 2.4 packaged man pages, so preserve that by building =
them
-# with Sphinx at build time. The html step (install forces "man html") use=
s the
-# sphinx_rtd_theme, hence the theme dependency too.
-DEPENDS +=3D "python3-sphinx-native python3-sphinx-rtd-theme-native"
-
 SRC_URI =3D "https://github.com/linux-test-project/lcov/releases/download/=
v${PV}/lcov-${PV}.tar.gz \
            file://0001-docs-Do-not-run-sphinx-build-goals-in-parallel.patc=
h \
            "
@@ -23,6 +16,11 @@ SRC_URI[sha256sum] =3D "67a45db99b8ef0260c3fac9a2e3749fd=
8fa350a15e235dd3c29b356d97
 UPSTREAM_CHECK_URI =3D "https://github.com/linux-test-project/lcov/release=
s"
 UPSTREAM_CHECK_REGEX =3D "releases/tag/v(?P<pver>\d+(\.\d+)+)$"
=20
+PACKAGECONFIG ??=3D ""
+PACKAGECONFIG[doc] =3D ",LCOV_NO_DOC=3D1,python3-sphinx-native python3-sph=
inx-rtd-theme-native"
+
+EXTRA_OEMAKE +=3D "${PACKAGECONFIG_CONFARGS}"
+
 do_install() {
     # Pass the runtime PREFIX and the staging DESTDIR separately. lcov's
     # Makefile bakes the runtime --bindir/--libdir ($(PREFIX)/...) into th=
e
@@ -79,4 +77,6 @@ RDEPENDS:${PN}:append:class-target =3D " \
     gcov-symlinks \
 "
=20
+FILES:${PN}-doc +=3D "${datadir}/${BPN}/html"
+
 BBCLASSEXTEND =3D "native nativesdk"
