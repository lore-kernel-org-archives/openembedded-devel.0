Received: from OSPPR02CU001.outbound.protection.outlook.com (OSPPR02CU001.outbound.protection.outlook.com [40.107.159.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2562.1796457822552510859
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 00:03:43 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@leica-geosystems.com header.s=selector1 header.b=KFo3SPkW;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: leica-geosystems.com, ip: 40.107.159.47, mailfrom: johannes.schneider@leica-geosystems.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rcrUdrNSmqsb7v8r5sOdTM/pfmY69hZyqHYmUntqopjGAelFjUsERQMkAFdWf1aGXVVvWremMx3bPF3sLVFex3h5RqgfPUrCZP2GXIksKFCfsV3bdIuuta8T+mKNWIGwUO98Vp5+3/j08jzGtR6w+1uDA27JCTBw3s7HgMXjz0T8aT4VpWTU+bqAhFhSk/W4cHlNuv7EzwK1HyVie/MXrOQSPqwTonOH6gYsQowdE3ODAjs65nUEKYqdYseaiEMiB+cXqdyDozvX2nZACjc3oj/mkEdJhn/3PMhknS9zrZRnaILkbu9TFxwOkycVUTYOeozXO9jLJ1UVFnas770Rww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r771fmBKMhiosvGLWf7wA93+JJsrzFosXofY/CuCVGc=;
 b=OB2Ce1YbMu7Y51Xd+ECwY1jT4nyvM7NfNO1gwZC7t7/dBexWmQ7BBTL+iQlDqHUkOzv6tKYMIdMoIYQ4fd5pZoaSKq+ZqCVe32fsr5DZuQtO78w4a27wEA1e0UrRKXZCA7jt0Zq1q9PGabGTR8cHsmnPjbCvKzosws6HqS6K7KXJIRSnzNIPL8MopgTA/UZSxYXkLOaQ4AhWk/Mu9szig8nXcNbJP7MXdmdaQ0O8u/TK2TuoLiKzFCvob2C1DeKU070XL+TbYPMWnqboZy/Q2SwIYdDym8R1+v8LuZQthF/FM010S+Ln7qWojliFVF+xb9sqtMIK2Nd7ygGEAThDEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 193.8.40.99) smtp.rcpttodomain=lists.openembedded.org
 smtp.mailfrom=leica-geosystems.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=leica-geosystems.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=leica-geosystems.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r771fmBKMhiosvGLWf7wA93+JJsrzFosXofY/CuCVGc=;
 b=KFo3SPkWUAMHg1tkcF/qHySQr7Dosy0OWtbkGW+gd7R+h7LBDkBC1JVLGYttRBetUjl47CV9vEAqTcybAy7xEfa2pFaP+wQmAQZqV0nCGR1B3CeSmEimJHHahM60miSpulSsRCxyivSU0tHICJKWnHbbdmlAZ6Yc2we8Sqc7Q/8=
Received: from CPAP307CA0006.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:3::14) by
 PA2PR06MB9293.eurprd06.prod.outlook.com (2603:10a6:102:401::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 08:03:31 +0000
Received: from CPH1EPF00000519.eurprd04.prod.outlook.com
 (2603:10a6:380:3:cafe::64) by CPAP307CA0006.outlook.office365.com
 (2603:10a6:380:3::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Sat, 5
 Dec 2026 08:03:30 +0000
X-MS-Exchange-Authentication-Results: spf=pass (sender IP is 193.8.40.99)
 smtp.mailfrom=leica-geosystems.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=leica-geosystems.com;
Received-SPF: Pass (protection.outlook.com: domain of leica-geosystems.com
 designates 193.8.40.99 as permitted sender) receiver=protection.outlook.com;
 client-ip=193.8.40.99; helo=hexagon.com; pr=C
Received: from hexagon.com (193.8.40.99) by
 CPH1EPF00000519.mail.protection.outlook.com (10.167.241.228) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sat, 5 Dec 2026 08:03:29 +0000
Received: from aherlnxbspsrv01.lgs-net.com ([10.61.228.61]) by hexagon.com with Microsoft SMTPSVC(10.0.17763.1697);
	 Sat, 5 Dec 2026 09:03:29 +0100
From: Johannes Schneider <johannes.schneider@leica-geosystems.com>
To: openembedded-devel@lists.openembedded.org
CC: Anuj Mittal <anuj.mittal@oss.qualcomm.com>,
	Johannes Schneider <johannes.schneider@leica-geosystems.com>,
	Roman Nazarenko <roman.nazarenko@leica-geosystems.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][wrynose][PATCH 1/2] discoverable-disk-image: drop do_unpack deptask
Date: Sat,  5 Dec 2026 08:03:28 +0000
Message-ID: <20261205080329.1886963-1-johannes.schneider@leica-geosystems.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Return-Path: johannes.schneider@leica-geosystems.com
X-OriginalArrivalTime: 05 Dec 2026 08:03:29.0566 (UTC) FILETIME=[1D2CFBE0:01DD848F]
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF00000519:EE_|PA2PR06MB9293:EE_
X-MS-Office365-Filtering-Correlation-Id: fc77daee-9630-4cb5-3342-08df52a63fde
X-SET-LOWER-SCL-SCANNER: YES
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|82310400026|1800799024|23010399003|376014|18002099003|6133799003|56012099006|11063799006|261009223027099003|10067099003|261102123227099003|261026121527099003|261022075727099003|261022115727099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: 7VZj0jotrTLb/63r6Zd3KA9z1OgEk7xROKz8XFf0xeX8/GngWAbG/w3FTe/dD6nP3x5e1W0lGQ5eBVfJIVoJY5yHS0tvymbrSuscSEq90zTqfPJE+tEJjE9tNMaJRH7RU5hYzDUkRa9g1pdmBNDGkY+7K7iWGq4MBEE/i3DhjjokE60CCEW/BpIl/AQNspjDJqqO++dX3GK87+se+6cFzYygRmpUPBeBJj8cF6K9TP8Z2eHmEaQbxyGckaRw1vfZshNNMqOAMP2FzEI4zZrY9DB4LU8LJDYQE4x4XCmrkcXGJvaZWamoHm+86tOWptE44QXHzK9LtCR2EutDIXzxjvjKjDed+O4SvrITDqMf40Omqg4mKjrPLMN/A6Kj3xEJhTLcKrA+95jxy00vvxUSMM2LfEcVjZIVurksRsUqh/K5wj6465Mw7JGmJwWTRPq1qUcI1d/CX1Mrv/EHKIY+toeiTJxIGmdOMOzl06nGKN4AxK21tVkxd1vsRLp22vGqqfqx4kRi+Qa9bMJCWlBVvwBb7A8b6E2aWQ5xjYs1h4RiIQDUp6JRPWjZ08ms/EdLMo3oHujRcpWibt44Y82AD3/2ll2rltKrDEuwskpwAxEn/ELkhCZ2j7whfr9D2Zs1x797BaykM6yl6a+ltBA5BX4Hb+HPQhfXJQ2Fb3qM8BO3aq7VByq9/og4LBtZIYYED0PI3o7bEL8TY+uIXMWbjw==
X-Forefront-Antispam-Report: CIP:193.8.40.99;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:hexagon.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(1800799024)(23010399003)(376014)(18002099003)(6133799003)(56012099006)(11063799006)(261009223027099003)(10067099003)(261102123227099003)(261026121527099003)(261022075727099003)(261022115727099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 8K7JHQ5eAASCajSDdelCMzs5nnbhy0vcxdKIbOiAIexwFT0mE4dagDLrgW2EBhejbX7DQhk0myxyH7x2ru5pXHZ2B6P6wWkGCzPFeGjBE30JFzxo5wbO+SrFrz8bOgiXs7qlC8zBLyFhLKYsvbUC1BR1jkZYHXRlz+9dOVRU+CGKZFuZICoiDyj1+tSeGa1Zeztwqkx78KS5LNUpVWRXh0r5UM7o7dQ7TSj4cxB5LqTDrvfoWl/07R3w3JGCoqEkbZd2ywHdbQyHLeFqJzajANwIr2ksHcWC64rDbYgiC8sD3P+M6k5lc7WwDZ1sKPe9lRhNTKbalMp5HIPXqGBhlPOLqPBVUb/aQwJZLb9zqwdTleJPbCjDcqYx2J8yQ9Mzs30P5KESdrkNX3XGw5ooNppUwXoiYJZUgUN8ES5YcH2M4NXL9tSsq/FdIMp8uNWU
X-OriginatorOrg: leica-geosystems.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 08:03:29.9039
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fc77daee-9630-4cb5-3342-08df52a63fde
X-MS-Exchange-CrossTenant-Id: 1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a;Ip=[193.8.40.99];Helo=[hexagon.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF00000519.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR06MB9293
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 08:03:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134109
Content-Type: text/plain; charset="utf-8"

do_image_ddi depends on do_unpack of every recipe in DEPENDS. do_unpack
has no setscene task, so whenever do_image_ddi runs, do_fetch and
do_unpack are executed for all of them, even if everything else comes
from sstate.

The sources are not used: the DDI is built from IMAGE_ROOTFS, and
systemd-repart, erofs-utils and openssl come from the native sysroot,
which do_prepare_recipe_sysroot already populates through DEPENDS.

Suggested-by: Roman Nazarenko <roman.nazarenko@leica-geosystems.com>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Johannes Schneider <johannes.schneider@leica-geosystems.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit d3d340b5c1989a6b589eba4ac309e81270a71734)
---

Backport for wrynose: without it, every do_image_ddi run fetches and
unpacks all of the image's DEPENDS, even when everything else comes
from sstate. Cherry-picks cleanly.

 meta-oe/classes/discoverable-disk-image.bbclass | 1 -
 1 file changed, 1 deletion(-)

diff --git a/meta-oe/classes/discoverable-disk-image.bbclass b/meta-oe/clas=
ses/discoverable-disk-image.bbclass
index 1f3a7b08e1..02ad900d0f 100644
--- a/meta-oe/classes/discoverable-disk-image.bbclass
+++ b/meta-oe/classes/discoverable-disk-image.bbclass
@@ -134,4 +134,3 @@ oe_image_systemd_repart_make_ddi() {
 }
=20
 IMAGE_CMD:ddi =3D "oe_image_systemd_repart_make_ddi"
-do_image_ddi[deptask] +=3D "do_unpack"
--=20
2.53.0

