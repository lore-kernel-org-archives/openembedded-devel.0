Received: from mx0b-000eb902.pphosted.com (mx0b-000eb902.pphosted.com [205.220.177.212])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1654.1796416484409519219
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 12:34:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@garmin.com header.s=pps1 header.b=qRW0K6oS;
 dkim=pass header.i=@garmin.com header.s=selector2 header.b=OQ3S4GJT;
 spf=pass (domain: garmin.com, ip: 205.220.177.212, mailfrom: prvs=7798d92f63=colin.mcallister@garmin.com)
Received: from pps.filterd (m0220299.ppops.net [127.0.0.1])
	by mx0a-000eb902.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4JfYR83796816
	for <openembedded-devel@lists.openembedded.org>; Fri, 4 Dec 2026 14:34:43 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garmin.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pps1; bh=PYgok
	SwtMx+Z0GJHMqnSGukGCZTD1+O73qIhIc6MWBg=; b=qRW0K6oSz6PSqaQxr1Cmm
	O8W3MgeP5+cXmqoM2nd2pCqUhp2OCMkGjq+ZBbNcO1nhtAcCXUAD7u66QV6Nxzqo
	10Jt5W9TAkLwd2gm8ZBbRemW+xPbYjO7zxfRLA1f7Pg5X6pcaLlz/k8CaDISoo6W
	+mA0e889XLt6MttyWUp+AoI7vKYW2o1oh1EKhVoWjodi5rUZjEjJAidknW0SKX4v
	2mxksfAVrtITsb73YZ/s6SZg+5Eged1qG5QsAbwFOJ9YgvEl/VDeFHvHNPcDjyK3
	xIfojFGAfVFMuF/S+p6AAjzGORYaAcQHIOxqsqQrfNUNR+Ze7pvqfIOv/OLoPB0o
	g==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11020097.outbound.protection.outlook.com [52.101.56.97])
	by mx0a-000eb902.pphosted.com (PPS) with ESMTPS id 4jc3vb031a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 14:34:42 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l8DePJMc2N5kyrUfg4CMCzQOraAXXWvESpbdtcx1c0QCs2Lfklvf5idhRS61B/XiTyr/7IjlHTCkJMZQohjOltllUZvzaGwcdkR15BcRBmvPkRdGQ2+nlNYLJrCGw5LJuMZw9nlgbEbDQMrxEbc9c5gVCBt/hvuN0LFdTw/Z4JFihMAmfJCTQupQnc+wQIM0vdKGplnHf0THxwmDIuD+hkEc00Q9u3CbfLvnKo6LEmbRzE0kOW+dyOOz5Wtltn6Z+84q6QjAPkjyiw7UmJ8KjbAmLwrkunB5YvybftKirleOrGrgqvCQ/nOL4zpdziWsVx8ojLF31AQ3XWi4Bk9vUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PYgokSwtMx+Z0GJHMqnSGukGCZTD1+O73qIhIc6MWBg=;
 b=m4kS3cKNg905+MRM1XzmPv2N8KbWZ4l/xU0U+2RjVGMntr74Lkc2CjjipTyIpvaSW27D2GM/+NiJClgQTUO08DJibrq73ty+7xXwIpW/6vGz+vvp/Cc6iV46qyoIfI+aer7SvnJrPtUYxbQzFU7461WbuF2VCCAvfOjVbxQ5tcb+9CDrL0GvTTFo5pSZzR4V8Fi1f/xAixbPKLvUeI/tuDp5tItrmjv45iFSoeEaCUEL9nstRN+9a5tgBUxal+aCT11FG5OyGeaoieyUYy2xsgQd4din8RrHMx95rr8C4ym5wTDi0ji/nkr1UivZ2YQnrKE7fl3IqU7BsTtQP8iCiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 204.77.163.244) smtp.rcpttodomain=lists.openembedded.org
 smtp.mailfrom=garmin.com; dmarc=pass (p=reject sp=reject pct=100) action=none
 header.from=garmin.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garmin.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PYgokSwtMx+Z0GJHMqnSGukGCZTD1+O73qIhIc6MWBg=;
 b=OQ3S4GJT8kPT9AefG1z7ohIhapXsKC9PrcH3slUBV8p9Ue0jwjPtLJHI2GJcQGgEBi+ygz/GEgbmiw1bnmDCPAto+HFHuXkHWEGgMthPZOl+pkSRjXMMYXpn6mzNP/QCThxdEUVgaKsmGu2IydX7FafIa22fJPBT5kXAg/tuL8pUzl86gRW+PhaerWWtW2OJ9g2ksKhMViMMlBtjBRH4dpQ9IlMCU4BtWR/03gSd45xpUoFWyVbx+qGuJWCr6dLj5kiBfjfx/xbf07mkSkfVLnfyWbFOiyOlB9aMupLHdjWiA48PDdM0SMkq6aKUpFiBdpBWzFCnesJyQ5720Ccu5g==
Received: from PH0PR07CA0053.namprd07.prod.outlook.com (2603:10b6:510:e::28)
 by CH2PR04MB6490.namprd04.prod.outlook.com (2603:10b6:610:69::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 20:34:40 +0000
Received: from BY1PEPF00026957.namprd05.prod.outlook.com
 (2603:10b6:510:e:cafe::6b) by PH0PR07CA0053.outlook.office365.com
 (2603:10b6:510:e::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 20:34:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 204.77.163.244) smtp.mailfrom=garmin.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=garmin.com;
Received-SPF: Pass (protection.outlook.com: domain of garmin.com designates
 204.77.163.244 as permitted sender) receiver=protection.outlook.com;
 client-ip=204.77.163.244; helo=edgetransport.garmin.com; pr=C
Received: from edgetransport.garmin.com (204.77.163.244) by
 BY1PEPF00026957.mail.protection.outlook.com (10.167.244.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 20:34:40 +0000
Received: from KC3WPA-EXSE02.ad.garmin.com (10.65.32.85) by cv1wpa-edge1
 (10.60.4.255) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 14:34:40 -0600
Received: from KC3WPA-EXSE03.ad.garmin.com (10.65.32.86) by
 KC3WPA-EXSE02.ad.garmin.com (10.65.32.85) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Fri, 4 Dec 2026 14:34:28 -0600
Received: from ola-jnrkg73.ad.garmin.com (10.5.209.17) by smtp.garmin.com
 (10.65.32.86) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 12:34:28 -0800
From: "Colin McAllister" <colin.mcallister@garmin.com>
To: <openembedded-devel@lists.openembedded.org>
CC: Colin Pinnell McAllister <colin.mcallister@garmin.com>
Subject: [meta-python][PATCH v2] python3-gcovr: Add missing runtime dep
Date: Fri, 4 Dec 2026 14:34:27 -0600
Message-ID: <20261204203427.1288114-1-colin.mcallister@garmin.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204174512.906391-1-colin.mcallister@garmin.com>
References: <20261204174512.906391-1-colin.mcallister@garmin.com>
MIME-Version: 1.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF00026957:EE_|CH2PR04MB6490:EE_
X-MS-Office365-Filtering-Correlation-Id: 2d8cad7d-888d-4703-94d7-08df5246057b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|36860700016|82310400026|23010399003|376014|22082099003|18002099003|56012099006|10067099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|6133799003;
X-Microsoft-Antispam-Message-Info: 86O6IXlR7ENOP7P08QSnlypYDWuKxY8MIQWdSe8z368PiEwSd907/Ocpz6z5fdKEH7ym2Xlk2xN2unVlwVHgQZkERwY3+ll1WdyAytg3PFBxXFGr88xsJzfK4ZONYWPjmzEfxtZxTsxXiuoyRLQy/j37SB+NMirTY6bMB9VF+fsp91Z0imVUAhZX08oEqayLJWZABqSFdg5dARN54JcXrqQck1C6YU8F1nHYatpL4NQCjDvccosagrTc368OQAlSKvMCR4YDe5+900XIY2m0hn/thoYI7YTMlVKFT44L/ouSl+llexGRFlr2hk5UhNNW3QOE0lALmP4hfkp9shf4DLZr1WBk/Y9Q0Ps4k5l4U+/SesvldeTbX8iWEXJYxuUT5wYZcsnPpcBxaXsCzmQ8dG7zQoXDSBqVywzqce5saUi7Tm87d0xK9adDa11BQVEcUan2838E4jqamcRpAxJbyI7v9RMYzM000BPbqHRSAWW0rdknEGlTeoPMDvOkI4/QOwSQiXYkm9z1UcZHhCpx1ZKuz1yHs5RoHM+LalE3+KCO/7+AyUCbBO/S5hfbSbCRBvRPoBKRDRXVU20dYSOY6AY1kPiC4vAxQUVHKZF1gvKegdbX/e+aVvGvv8pX1gjabpgJ80KYMc0zwXnO3sAxFqB6agLwBAMc79lqXdQ2A58e9ySPFmXyKPnpvT1CoJak+Wmcu+dmHy/54+8mVRVaFA==
X-Forefront-Antispam-Report: CIP:204.77.163.244;CTRY:US;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:edgetransport.garmin.com;PTR:extedge.garmin.com;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(376014)(22082099003)(18002099003)(56012099006)(10067099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: crC07NSXPddwA7T1KHRFSZN+G0QlXn90/+FhrpaMpJn2UPoOqkDEIybDI1UUGcLfurCbEjUIf8WxAKZ60fXoMjr8s38h2tnyZ/gLuI7wOW2X6X8GpmL593CftkGyxQx0wrtjMw8QZRh8b/wc/2WF9LxfmLBjJqvwG/4Lhg3D1jDnx8AwcKCTlPQ77S0xvVhFDR4uKorOXAqn9iB9TK/Plk0gg0THnxclxKOKDl3s7F5yHZaRwN08g6Dz5vR4t1099sZcOo8ZiwWGtbdOIw3SQHVkROHVPjIRLRCpTqPKUyzXq2b3Qg/f2urTLHveNCK0wJgEKthvEVnggRYPv6HDhcn3y04barF6H+hWG3Xgvp+dX8+Xeaoig+XDR7+ZJ4E3LpQjlXYQiijjSg5sOJO0Z6FnOBTy2KDWtYL89r3QmaKyZmz4li7UZAnXwxyjVgTn
X-Exchange-RoutingPolicyChecked: Bi9Kyn1M2u7pnQwnzPiAPwOTs/5BP2zhCtGd7+QxXQ8eKeqE+M0Z/jxPeCIcFXgQyUuRCZ+X7mrhVB81fThpMP/pv4VJ2vUVZ5bf/cff4JbEaIdI2xF05LXfvpDintCQPG+3DShYdqG9TQvWjWSmHAd/zFyddAlgxjjUjYpTmUBG/fYTJ/wmyDX4CyIi3bFTwVd59TKci7w1lVz91sIyytjEayiYafp9hikzefYae3DdkKuqs5gPGX+OEaMZA8tI7daU3mXpi2F/4ayxFVKRWlXI+So+nT7YAL4tOaCSXFAEkIfFrBGRRgcMYb5cZ0i9NFAit9nKZP5GgR9uBuCmaA==
X-OriginatorOrg: garmin.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 20:34:40.1747
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2d8cad7d-888d-4703-94d7-08df5246057b
X-MS-Exchange-CrossTenant-Id: 38d0d425-ba52-4c0a-a03e-2a65c8e82e2d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=38d0d425-ba52-4c0a-a03e-2a65c8e82e2d;Ip=[204.77.163.244];Helo=[edgetransport.garmin.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF00026957.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR04MB6490
X-Proofpoint-ORIG-GUID: GDdfLFzwy1lm-s5sWOImZEWFqEr-mm9G
X-Authority-Analysis: v=2.4 cv=Ap97T+9P c=1 sm=1 tr=0 ts=6b1323e3 cx=c_pps
 a=ydgU9ZzZ8ygNmgwE1kSFDg==:117 a=YA0UzX50FYCGjWi3QxTvkg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=qm69fr9Wx_0A:10
 a=VkNPw1HP01LnGYTKEx00:22 a=mT958ORwFhrKhj1UMJhN:22 a=YfTmIFYy1-V6Nr2o1wUd:22
 a=NbHB2C0EAAAA:8 a=2IJhdFEJls3hyhxxaJEA:9 a=5yU3S35YU4bGjq-dph-N:22
 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA4MSBTYWx0ZWRfXxUUHHttI8otp
 VeSduQdkXYeMHvJX5FwB0JZEuK/au/Te0YenlcKA79G0M0rwJHxzY15vQVyOhWctOrG67/dF2r7
 de8l6SFHuQluB+Cz6FMqk7dbOW0yUMIUQWhLOaLOmQeFih+/fSVaZtpAJPRugbxdr4VW737JChm
 5GRYPpaj7AAOR4LzwqYhLRZpTQMVJIp7Gn9uVhAfID+jr6z16AeoYUJB6dpjqLjW0vWmmuzZslO
 96yB7hh8fD7hWLYukkpLsRYr1b8vL1bn/0dFThXKBnNcyvoxDdKdE0aRy0P7znac+zXzb8SWK8C
 DSEwFEb++wtYOvbLXFMUwbxVW3kg+wR9B4k9kqDjgYat2GoQoAw2Dpv5kro/geHdP1LX5zNFwY+
 hlTdD7p0KOU6OFfwbHeHBmg5HhIfl4Fu3Q5kBsYUPqFx4FW74+zfEqov+4cU+23uV+Tckphcg7l
 9xEe6D9O/CInr8gOkDhkHkHbBKGO6Yvdf/G1a8GQ=
X-Proofpoint-GUID: GDdfLFzwy1lm-s5sWOImZEWFqEr-mm9G
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA4MSBTYWx0ZWRfXwTdZ/Jb03xlk
 KbMG+tFVO6N3bOTTRVumLDhvsGzI7lattPYG6S18iESJt3ui4f1I/deTG8JAQYVSRTRn9JWRLwj
 8UmGDaMgM8X+dlRGuIe7It5KbO4BA/s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 clxscore=1015 malwarescore=0 phishscore=0
 spamscore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc=notification route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612040081
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 08:32:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134114
Content-Type: text/plain; charset="utf-8"

tomllib is imported by the gcovr module so it should be listed as a
runtime dependency.

Signed-off-by: Colin Pinnell McAllister <colin.mcallister@garmin.com>
---
 meta-python/recipes-devtools/python/python3-gcovr_8.8.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-python/recipes-devtools/python/python3-gcovr_8.8.bb b/meta-python/recipes-devtools/python/python3-gcovr_8.8.bb
index cdfc007986..3af6a951f9 100644
--- a/meta-python/recipes-devtools/python/python3-gcovr_8.8.bb
+++ b/meta-python/recipes-devtools/python/python3-gcovr_8.8.bb
@@ -26,6 +26,7 @@ RDEPENDS:${PN} += " \
     python3-multiprocessing \
     python3-pygments \
     python3-setuptools \
+    python3-tomllib \
 "
 
 BBCLASSEXTEND = "native nativesdk"
-- 
2.56.1

