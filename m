Received: from GVXPR05CU001.outbound.protection.outlook.com (GVXPR05CU001.outbound.protection.outlook.com [52.101.83.20])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.423.1797438977529219774
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 16 Dec 2026 08:36:18 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@axis.com header.s=selector1 header.b=kJPIuKiZ;
 spf=pass (domain: axis.com, ip: 52.101.83.20, mailfrom: peter.kjellerstedt@axis.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NS8U3K8QrOSzYIzsgFshCdppMvS60Cc9TxYfrg2QbfbSWE/0bwMqkuAl1nTgiIaE44GA70/FWBkS1rolIiLzcDI/t2xu4sOSk7kcvAwiLFETRKLeCwDecdB2GB1yr4RNE260WGBQZvxgF0tOAhg5SSkYhLI+Z+A9LQBN5FhuTCXyK0/xlHv0uZXvFQyV4DlFUB4mJmKS0Y3uPNya63puTlMAK5URTbcyYmMz8SzOR3COHy+oDgGQiHciLrRIob+4OxCNXgBAvXEsvSIbyYkCUJfF36/xXd3NnwmG+qRONe2/VaM6TLQcGDyzlYFP6Z6dBvaoA+pFJFqOMCFEzFV8xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zjJz/PMruh24YSf2M4yvke80QLjC6e50+stotI/5AXc=;
 b=hxUX8e1NZUux3RVyY2bJ/MMaOTHz98lwzhIVRkn4EcqgCFZdu53wNxIQO3/d3CPRDMXmWP667jw1p+FrtITeoxcpDevhGnViZ2rFCV9DUYjIAy6mX7APgDExBq5ECe1LTtD3tNRUFhgsBRAVmKEFOqVtkhwzqrwrA3DNbQmvx+9iSTe9RlvjGwMR0g+uG982vbQYoaCQEzkPXy0V2Z7BGiwjL57MupP35B1nbrI1juy6ZdkTWskJ6wrNJMzSfYL5A+layN9fx1XjEwMTzcgFOmKW7+nDvlDmRo2IHpNC7mmXic3n0hzOwXZticA1C0AWqmEKly3U7BJZGLY5lYaM1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=lists.openembedded.org
 smtp.mailfrom=axis.com; dmarc=pass (p=none sp=none pct=100) action=none
 header.from=axis.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zjJz/PMruh24YSf2M4yvke80QLjC6e50+stotI/5AXc=;
 b=kJPIuKiZiPVCEpvp+0wWIS/Ds6JdtHAmwr0Vrx74OpCg92d/evmmXdP7BlkA7D4ehutai7CKMIq9ld4zC+9dibcJ8YLlDY5YX/PUqGl0bAse/ZONvKqYo9lQzTMMS4KZAlLiR/1My8MjZ1t35xJlaqer36CYbg40YvAVkQGYNUA=
Received: from DUZPR01CA0293.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b7::7) by AM0PR02MB5812.eurprd02.prod.outlook.com
 (2603:10a6:208:17f::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 16:36:12 +0000
Received: from DB1PEPF000509F1.eurprd03.prod.outlook.com
 (2603:10a6:10:4b7:cafe::87) by DUZPR01CA0293.outlook.office365.com
 (2603:10a6:10:4b7::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 16:36:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 DB1PEPF000509F1.mail.protection.outlook.com (10.167.242.75) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 16 Dec 2026 16:36:12 +0000
Received: from se-mail11w.axis.com (10.20.40.11) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Wed, 16 Dec
 2026 17:36:12 +0100
Received: from se-intmail01x.se.axis.com (10.4.3.243) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Wed, 16 Dec 2026 17:36:12 +0100
Received: from pc56063-2339.se.axis.com (pc56063-2339.se.axis.com [10.92.3.2])
	by se-intmail01x.se.axis.com (Postfix) with ESMTP id 17F4D2CC1
	for <openembedded-devel@lists.openembedded.org>; Wed, 16 Dec 2026 17:36:12 +0100 (CET)
Received: by pc56063-2339.se.axis.com (Postfix, from userid 14323)
	id 08F3512AC36; Wed, 16 Dec 2026 17:36:12 +0100 (CET)
From: Peter Kjellerstedt <pkj@axis.com>
To: <openembedded-devel@lists.openembedded.org>
Subject: [meta-oe][PATCH 3/3] lcov: Do not install the examples
Date: Wed, 16 Dec 2026 17:36:09 +0100
Message-ID: <20261216163609.505463-3-pkj@axis.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216163609.505463-1-pkj@axis.com>
References: <20261216163609.505463-1-pkj@axis.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Return-Path: peter.kjellerstedt@axis.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F1:EE_|AM0PR02MB5812:EE_
X-MS-Office365-Filtering-Correlation-Id: 8211a33c-97f3-4388-1596-08df5b92b24a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|36860700016|82310400026|23010399003|376014|56012099006|11063799006|18002099003|22082099003|261026121527099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: /EtkJTpB6foMeUu/AR/qyW8q7UVQPs9FAg5Ij+5dqCX88IISxidqfRWuMzAvKQ2UEQuTiI72qw4blOzWYC3Vtx+Y0Ji6rK7zZs1YPieVZoMOQONbpdtit/Twqw0OaZUXfB451Pg1WpqcmzhcOqfkus4ONgOzW/Y1K4DEx/J9yX3BIi7Bqi7/a5M93dypPx1A23Z+mAExa/2eXaW8t6P00nTFL4VfWHdh1HEq9z2WhY/tjQQSySBZaeWExMBOoJ4ND2efr7f/3xGOSt6G3BdzMH+QhyPuC4N02Y3Un8fnQmiLgd2x9P7JYCIpmQIInE82JqdDQcxwtbqAIxCPP6w29Z0l8CxoNNZ8pfZuuhuUBhvWXo7Yfd87rX26Zf1iYm7aKCSKqwjBHO+N+cuJQBm0GCwnFL08m3I20E5Wqm+OnrGNKL43gmSqmGjdsEX+as9qBY+pELH0r38sdgsytjhcHJkgCH0aQMRUMnKVlwSfbiWkGOW7f2YyxLsEtMggVbMNE5jvmoRdMC64y1x03ds8EGMKHLYTyzEM2KHzsiqAFfw3xm3rJeuSnnwZcd9YAbThRx3PJELs3LckeyMnjEpJ0iW8Z0g8SV0aRTBkFUitia7NjK5VhC1lfIaUrr+F6Jk1LeiiT6uXLElRqP3u/JEaUXdsgSChsb634R4Ot8wzGwzxL7PRnZnxpRoXsAwzuHPo2EtfYCQbly3pEYiD0Qj15w==
X-Forefront-Antispam-Report: CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(376014)(56012099006)(11063799006)(18002099003)(22082099003)(261026121527099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: +yq8VIV2Fzt3NtLh/Ia5hGBQvfpbqNq8NInwhH6Ejdx5/ObRWdD+egP6yWHPJSS/e1gJPyTPl39yzG9KvAdimmhNeLD5dZ5W2r1ChgobTpY5hE0x3MD/jm7sobaf3jbYRohJEhBV4st8i23k8QNmFzyuVMQFGv2dcZ7Qb4pBoUuN4XP9AwvAOd68AAzkOCZ00IOkkTa2+iU8NfQ2slC7YF6xVhxlqgKI49IBR3UV1OEMJ53AwBSgO3FOm+/0e9M9QOg25HTuv0iFEcm1yxmXy1hSwTYzDV7kNQNQMsXQMuxu4wt9qFKdFD42nPt57yL5lHdnu054eV7QFNO9LeWiZQPEuyXXCrsSYgG5y4AseCXOJqVHic8I60nPF09LJZJtm193pvEku0pWl4BtrEpsTjjFw1dpf+LId5DC4seIqSnGYgNthDc1OVyFi8SfYYWu
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 16:36:12.3956
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8211a33c-97f3-4388-1596-08df5b92b24a
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509F1.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR02MB5812
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 16 Dec 2026 16:36:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134519
Content-Type: text/plain; charset="utf-8"

Signed-off-by: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
---
 meta-oe/recipes-support/lcov/lcov_2.6.bb | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/meta-oe/recipes-support/lcov/lcov_2.6.bb b/meta-oe/recipes-sup=
port/lcov/lcov_2.6.bb
index a31a621ff7..efa48b28d4 100755
--- a/meta-oe/recipes-support/lcov/lcov_2.6.bb
+++ b/meta-oe/recipes-support/lcov/lcov_2.6.bb
@@ -31,7 +31,9 @@ do_install() {
     # The upstream test suite is shipped under ${datadir}/lcov/tests and i=
s
     # not needed at runtime. Its shell scripts pull in unwanted file-rdeps=
 on
     # /bin/bash, /usr/bin/bash and /bin/env, so drop it from the package.
-    rm -rf ${D}${datadir}/lcov/tests
+    rm -rf ${D}${datadir}/${BPN}/tests
+    # The same goes for the examples.
+    rm -rf ${D}${datadir}/${BPN}/example
 }
=20
 RDEPENDS:${PN} +=3D " \
