Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.65])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14824.1798386656383003078
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 07:50:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@axis.com header.s=selector1 header.b=jznVhgAI;
 spf=pass (domain: axis.com, ip: 52.101.84.65, mailfrom: peter.kjellerstedt@axis.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sLLxlwqO7lq6CdbLEGiSkzRKBFXRD55dD3DwTq++mYp0/DHqJircFoWXLqCNxLqy9LYzUmF8w4yHXTOYRb+MR7KalYUnbMeg72GguyRoYiGrvAy+SATyVVryg2pWwlX6lyBR8HJWK/S22/jVmGEcU+T4NOnBZHcK51PQaSKzV7/xA8SPXWJ4Nkj40g0wiUYbAUI4HP+Gb7fgs6qYaYHvKcqoqLzNcigYLkfRiF2Wr6zTHebG4JHD2IFnhIyS1DnhLpi70O9iJGBMvDMCcA7ADgST/CIqNyK6wMxzHTbkXc0pafKaX0nRoohFTWdJeOWAaxhahFksvf5Ciil9bPBEbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ph1sJfizXHptdm6VmPaLRxTIIn6mqKQ1ob1QUYi0Sd8=;
 b=YQC93JeARHJ56xCP5PrdVglpRQZu9Zt8PGP3GvlgMI5HnEbJoulgCTddtX0SnMw6ZNo1ARRl8gjiRNoSQ9pDNRGWZftnEKXQxXweMIK+PBefzu/wsSRvFuFnDWfpsgmdh/6O3Kkk2OsJbEYrul8jRrgO/W4eSBvUJ5zX8iPu5zy3Tq8Xo3A62ZiBa/Oi/2aEHBpxEIfobDdjQbSj+//ESA4bFqn5xKlqwyCGyXjCjBFBx8DTSFpzmEoq7WlwlkNd0dtDpB2v3iM6DQP6O2CXBcdIga8sFJDixwQp37HkAyOfz9jAMaocAz+K8kbrf19utbVvp6hYjV1uM2Vn8zdwvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=lists.openembedded.org
 smtp.mailfrom=axis.com; dmarc=pass (p=none sp=none pct=100) action=none
 header.from=axis.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ph1sJfizXHptdm6VmPaLRxTIIn6mqKQ1ob1QUYi0Sd8=;
 b=jznVhgAI+fP55R7MuwNxvBCBd1UK8eJHSZ3vKQqwq7KAMZvW/UTrD5zx3uCF62kHQ+ZZHjmV+a+AYQ4vVs74sF2dPn2yGzszEFdlcIDeOjpFaIznVM+X6tl4pE6BNlBLAJScSV3TJlUk8IUa+VYDnHBKRp4nSf9HXF6jfIAOgQM=
Received: from VIVP296CA0134.AUTP296.PROD.OUTLOOK.COM (2603:10a6:800:359::14)
 by DBAPR02MB6295.eurprd02.prod.outlook.com (2603:10a6:10:195::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Sun, 27 Dec
 2026 15:50:52 +0000
Received: from MI3PEPF00008499.eurprd03.prod.outlook.com
 (2603:10a6:800:359:cafe::51) by VIVP296CA0134.outlook.office365.com
 (2603:10a6:800:359::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Sun,
 27 Dec 2026 15:50:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 MI3PEPF00008499.mail.protection.outlook.com (10.167.240.184) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Sun, 27 Dec 2026 15:50:51 +0000
Received: from SE-MAILARCH01W.axis.com (10.20.40.15) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.1748.39; Sun, 27 Dec
 2026 16:50:51 +0100
Received: from se-mail10w.axis.com (10.20.40.10) by SE-MAILARCH01W.axis.com
 (10.20.40.15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.61; Sun, 27 Dec
 2026 16:50:51 +0100
Received: from se-intmail02x.se.axis.com (10.4.3.243) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Sun, 27 Dec 2026 16:50:51 +0100
Received: from pc56063-2339.se.axis.com (pc56063-2339.se.axis.com [10.92.3.2])
	by se-intmail02x.se.axis.com (Postfix) with ESMTP id 6A0C9DE9
	for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 16:50:51 +0100 (CET)
Received: by pc56063-2339.se.axis.com (Postfix, from userid 14323)
	id 63B1E12B302; Sun, 27 Dec 2026 16:50:51 +0100 (CET)
From: Peter Kjellerstedt <pkj@axis.com>
To: <openembedded-devel@lists.openembedded.org>
Subject: [PATCH 1/1] AGENTS.md: Make the AI-Generated example follow the documentation
Date: Sun, 27 Dec 2026 16:50:43 +0100
Message-ID: <20261227155044.3380647-1-pkj@axis.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: peter.kjellerstedt@axis.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF00008499:EE_|DBAPR02MB6295:EE_
X-MS-Office365-Filtering-Correlation-Id: f86c4c4a-61e2-4aa8-6adf-08df64312f56
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|261223233116899003|23010399003|82310400026|376014|18002099003|10067099003|261026121527099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|261102123227099003|261026140227099003|261028144727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 5JV2/BYJUlX6ipCm5aldfVyRwHmyYGzT+gURuDT7LlnCV7IF063CA1ax2l+cvp1uSh6Mgu1j6OpBk7qyFAmAVO0qbkQRAhtPMuPMPyKeqUUnAWNja7tYEkgK0Zk8uq9SgaQaP5qeStcpZol82efLJSDKB8d+c8HjRjwV//sxNIBY+1UVCH3lsSJWcwE/65luL6khFsohU8HfqK8qBDuRpknGMKiP++sTy4BXKuMr8zfKR57Zg4Seg4nPTOwvjsYzaHL1p9w6EwuPI8hrnmN9tjz9MhVm8ag+g+SfpiIByRijuwTBpZ+trYWWSqnfkj+DukosOsRQqtmr2unIFnon5eM0y+z1Cx4sCYzAuMFwqVXCoE/YZeM6i3YhQliAwJTCxAv75yZ6gncBQGPJwCbNMOCo2rSxDUnl+/jtQllkmrY5xUims9Mi/S7B+3XqD8Qnr0Pe7OaCfgsixWJqATKjlRry3L37DqzRDLjxZugqxgmV+/HnArEm5kR1vz9//z7iTKcBj8HaYSmf1hupxUiHCgxk20/RpZozXAHSxVVk8T9cHgwdcQvUhF+bPVlzCbGZBGi+qzsHzvDi+CUEcbV2LRLAES/qZHZvFCm1NPR/cypZU0G2UlNlDGTvVA0sPg15TvnuXiCXEB+E73uAFxQOWg==
X-Forefront-Antispam-Report: CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(261223233116899003)(23010399003)(82310400026)(376014)(18002099003)(10067099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(261102123227099003)(261026140227099003)(261028144727099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1nQKVYftnGZziXIaIBW3hCwo0F9sM71Y5j381alqAkIXgyYWC5b5oZFtlFn1NrCxp3nO3NfTamtQQ1a2XoEdt15d2zjqX7ZhVEsUFJrYXiXpbHxBRNdwq4oB8ptVH/PcTLCb49QQ3ZWVRIemwvlgrO5LEfkq12vDB0KHD1tiN1Z0hyIRiT66eCeGSktHFasrBKY9PxN54e6mwTEYVlUwuEbK3OtjHyxxHbts5RMFfsrJxx2dIJEbEoxpx61eM9nZ6gnuWvvYJidRamPAoORNL143tUWfVz8DbRvqpOeE+rPf1jk61YL4RYW4vW0Qs2lG5E1EFqIWoF/5eZLxMe+aY4biXc0f1OQLlDgb1Hzr37Lad3TuRB7mn6GVwQX4SsInjCB/2nuKaDh/D7DIZGm8d51Afw3g6Ahf0yhgo8huOLdB8QMvvdfKmHwFg1wmNxE8
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2026 15:50:51.9657
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f86c4c4a-61e2-4aa8-6adf-08df64312f56
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008499.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR02MB6295
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 15:50:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135084
Content-Type: text/plain; charset="utf-8"

The documentation for the AI-Generated tag [1] specifies that is shall
"identifying the AI tool or framework and the specific AI model used".
Update the example to match the documentation so that AI agents include
the expected information.

[1] https://docs.yoctoproject.org/dev/contributor-guide/ai-assisted-contribution-policy.html#in-patches-and-commits

Signed-off-by: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
---
 AGENTS.md | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/AGENTS.md b/AGENTS.md
index 860dea93ff..1a84d554b4 100644
--- a/AGENTS.md
+++ b/AGENTS.md
@@ -4,7 +4,7 @@
 
 ## Making changes
 
-- No web PR workflow. The project use **patches on mailing lists**
+- No web PR workflow. The project uses **patches on mailing lists**
   (openembedded-devel@lists.openembedded.org) tracked via patchwork
   (https://patchwork.yoctoproject.org/project/oe/list/). Don't assume GitHub PR
   conventions apply.
@@ -46,12 +46,12 @@ ### AI-generated code
 
 - **Mandatory**: any AI-generated code/commit must add an `AI-Generated:` tag
   line in the commit message, placed _before_ `Signed-off-by` (if present),
-  naming the tool used, e.g.:
+  naming the AI tool or framework and the specific AI model used, e.g.:
 
     ```
     python3-posix-ipc: fix feature probing instead of forcing -lrt
 
-    AI-Generated: Uses Claude Code
+    AI-Generated: Copilot, GPT-5.5
     Signed-off-by: Contributor Name <contributor@example.com>
     ```
 
