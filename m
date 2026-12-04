Received: from mx0b-000eb902.pphosted.com (mx0b-000eb902.pphosted.com [205.220.177.212])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2815.1796406343482173761
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 09:45:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@garmin.com header.s=pps1 header.b=b82rcDMD;
 dkim=pass header.i=@garmin.com header.s=selector2 header.b=tdUtA7pa;
 spf=pass (domain: garmin.com, ip: 205.220.177.212, mailfrom: prvs=7798d92f63=colin.mcallister@garmin.com)
Received: from pps.filterd (m0220298.ppops.net [127.0.0.1])
	by mx0a-000eb902.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4Ei0bE3229116
	for <openembedded-devel@lists.openembedded.org>; Fri, 4 Dec 2026 11:45:42 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garmin.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps1; bh=PYgokSwtMx+Z0GJHMqnSGukGCZT
	D1+O73qIhIc6MWBg=; b=b82rcDMDVbHJO0eRGW3/5lCzDmt3ne5fC4kgO2l3Te0
	Q5cT6Hup10hnQSaB51h0aDn5+PGDW7VIE1o1fQX9MTOiZT6FkHsN0q5cc/RclkEr
	Up+fEDdD0wlIhagYKPodb3tsgJltQOO6+J4qkkR8V+fepXGtg0WnqOZTfDxfeynT
	EW59V0tATAiTwTA8kQRVbTYiABmGxQHgmATgXD9DjfwDhkKs7yc7SCpIV9YHkCJd
	f81Qh8Vk04xJ2iGee/BK+0L/GJxJM7Ss8r7roNvy+ROT+55w3xpL0sYNW/NvPdug
	vD6ARdRNa0kmd2VxMsjlGSZ3Xf1Ao2g5PUpLcqX5IWA==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11020105.outbound.protection.outlook.com [52.101.61.105])
	by mx0a-000eb902.pphosted.com (PPS) with ESMTPS id 4jbu2gh28p-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 11:45:42 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UpWHAsB66kOp5ax8ZrjrfnYcto9dtx9t0aq82V0u0HLVqy/C9/UhB3v8E8supCpHPzrYDMhTY2ke/0aocPglGVAjiFt3g4jQeBEIKyTlHPozamC8X7mPWc1vLsKsDOP+r39/l27fPEnyl2gefh78SeCTaRsAhCdn/4bf2ZMVgipFme3/Jp2mp8z16qvYfGFsjeLTWeOid0XUClhX9Pyep1jSD7XHCA2qKiGm6bxwPcreDUgUygwNrWZScO9J/KTbI1YwqPg8ra7VjVHo5zmNKF8m2rlc49+XqiF9y1gvg3DLQae2zEHCTLUgafc33QjUMx9kbFRFankC8035pIDH9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PYgokSwtMx+Z0GJHMqnSGukGCZTD1+O73qIhIc6MWBg=;
 b=fE+OTDsr7yINMBT14aSEi/Jahy2oPU5eLYBuwmSBqdFQYp2ZIzZ6wok/sRpTmU/Azd+5kvUrT1jj3m88bnNz7pBFiorRvWJUzXCjJTThZd7LxlxfYi+Ejq16cbNSfxAFFfidFP8SEYOKFB1hVqCMcaxYjl9fPxLSStRbQVEI1I/CWve98T0IU+julD4sL0N6s2jc7Xd6ie65hcxkEWo+mCU+9n4aYJ2JoUzqIKLXhRUpEKE9ff93chRM0dB2zOJi+BsNmU10Y36VEIB4Q6JVBTGCz0gaeqlUxCMPApwjp5ANkgQuEkgoVtESkNzQzqN8j+VNdpTaxKQ6fcvDBm9Ljw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 204.77.163.244) smtp.rcpttodomain=lists.openembedded.org
 smtp.mailfrom=garmin.com; dmarc=pass (p=reject sp=reject pct=100) action=none
 header.from=garmin.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garmin.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PYgokSwtMx+Z0GJHMqnSGukGCZTD1+O73qIhIc6MWBg=;
 b=tdUtA7paFO/CosQDR/GjTppcs1bXg9rLlIpnfFYZkkfF4inSzav1jLdShVtJ4xLkzLX93ZG1Jk+2JVCFGj4E3sllYjBk17JsBvVvHTltfBiQgjbi1k8BW2To3cEyZ0JeYyjbGEZHBPi9IzlhwZgcxSlmOsGi5tLr0nczizNbPdCJYIN7x46qoLLdOVGuijRNSXA4IRfEiMM6mjUZtSZvZdshx9a6IA1Aqp5HkxdZZkPEuM84joaMpTq7kg6b/j71bbD9NHMArctILNY0nly0XPISWnbRY1Xc2sOO5pJM3UocB5Yr2AkNdnXbV4RQKr0Nu/JSihLCyGWd9v96PzkVxA==
Received: from PH7P220CA0126.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:327::11)
 by SA0PR04MB7468.namprd04.prod.outlook.com (2603:10b6:806:ef::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 17:45:38 +0000
Received: from PH5PEPF0000002D.namprd04.prod.outlook.com
 (2603:10b6:510:327:cafe::3f) by PH7P220CA0126.outlook.office365.com
 (2603:10b6:510:327::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 17:45:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 204.77.163.244) smtp.mailfrom=garmin.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=garmin.com;
Received-SPF: Pass (protection.outlook.com: domain of garmin.com designates
 204.77.163.244 as permitted sender) receiver=protection.outlook.com;
 client-ip=204.77.163.244; helo=edgetransport.garmin.com; pr=C
Received: from edgetransport.garmin.com (204.77.163.244) by
 PH5PEPF0000002D.mail.protection.outlook.com (10.167.243.7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 17:45:37 +0000
Received: from KC3WPA-EXSE04.ad.garmin.com (10.65.32.87) by cv1wpa-edge1
 (10.60.4.251) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 11:45:47 -0600
Received: from cv1wpa-exse01.ad.garmin.com (10.5.221.21) by
 KC3WPA-EXSE04.ad.garmin.com (10.65.32.87) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Fri, 4 Dec 2026 11:45:19 -0600
Received: from ola-jnrkg73.ad.garmin.com (10.5.209.17) by smtp.garmin.com
 (10.5.221.21) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Fri, 4 Dec 2026 11:45:19 -0600
From: "Colin McAllister" <colin.mcallister@garmin.com>
To: <openembedded-devel@lists.openembedded.org>
CC: Colin Pinnell McAllister <colin.mcallister@garmin.com>
Subject: [PATCH] python3-gcovr: Add missing runtime dep
Date: Fri, 4 Dec 2026 11:45:12 -0600
Message-ID: <20261204174512.906391-1-colin.mcallister@garmin.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF0000002D:EE_|SA0PR04MB7468:EE_
X-MS-Office365-Filtering-Correlation-Id: 4ac3f177-e3d6-496d-5e59-08df522e6830
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|82310400026|376014|36860700016|1800799024|6133799003|18002099003|10067099003|56012099006|261022075727099003|261009223027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: OTLeuj9HRxayIn/JyQApKkOZAQ1dwSTo8WisS2bcTN5i/ailkIOBujntu7lVLibyq+zoaIBpNhKiCo0w8r671+tbgAFNKjeNkSZph7WoklPBAySCN/H9SyVnpOvAooUTswFFWWZ/IPlUzGqSvRfjXxyQnvJd8Wu729KJLUBVeUl26F9snSnWkwf16GOFU6+7wTdhuIUa5WuolLHzKcipSjsSnKQzdAZ6mqo3kWlQjEYzyOdY9Adk1JgPdAXA+USlZ8xRZ84MANA4Pzdygqj1OOEdigSikIyd5dtiUXEIqoemO78Fylfi0ZCLCd8kiMVR0DweK1E4jx/fiRJ9lzX0x3VQ2Y2PdDwMF4dLXJHXC43DXLUSy7U98b35+FNS5FhDPRKj5LNNN50qba2/p6jGh5WHEooq5cldPUuqRC9o6o56AgRTCZNC15xZDipsH9ELHTBmPYVgYQsCxf5PqS2kicQyau7Eosg7tKxybpdwjT/O/Qqb195kMzLp6lHw9foa7YEDNNNchBG87gIpdnl3NSFzPSeCKmL7qJgYeiZBqSxWEH1/OF/+IIXM7niTZJxLwy3ZqCCilBcPWXxNAGIwAkGuMGDOQG9KqmOP3Jui2Vpb6gODXruLKGtbKdtLoaFEs9ovXzN8b2eGNjCZDkHNjwoBDprr3/wSH6r2QgqVk0OOCaWbf3Ah6VZsYfykvX3ENz7dXywX/cZp/HKFWER4Kg==
X-Forefront-Antispam-Report: CIP:204.77.163.244;CTRY:US;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:edgetransport.garmin.com;PTR:extedge.garmin.com;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(36860700016)(1800799024)(6133799003)(18002099003)(10067099003)(56012099006)(261022075727099003)(261009223027099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: NYrpvO3bCvXg+oz84+FGIh1mCx5FPAHyLwGUu8to3WN6JjLVrcDqYK7b9R8ToWaw/vuUJDR5XVd7pD1GZV+V4QgBRE08/uzrC6S1grNrQVvorFqddb/dmeT1RTLBylPdOuMqE/mzFvl5Jk8QQmVChYENPyJry/BA75E/AM5sI4RoFsF9WY/oOXPtv9W1zidltyQ30LO6xCncJmbl5blg2I26yZprlGv21pfaPCbzZ5A8A2uHGfZ7LTjDbwjlhamoTnmM936ttki5Kiqy6ve5FxkMktUp0XYPJ2LlXa2uN/GpoTuQhy8Efv2fAIC8e8usq+7jg9mt954i/qmwy6V2cp4VVuHBIhNqjX0vpM+lDrRG+dJAwL9Rt5YHCJPAucuT8X/slE28cw7b2Q1xfcvAzdnVxBrPt0BgzxR3QbGvw+UpKYMsmVquJRMDDcRrlkeH
X-Exchange-RoutingPolicyChecked: SfPjG0VJ7GK6VLI4iNQvSFw0/Zb+mt8bOMflxuJ4KL7RwoLu2sMOedMQmXgNOkyaPx1THJmkHZ3yN5FCUcZWf/9sF6NObpzzlwIoBtM9EO7jcRoE8uqf7uoadqK8QDGqt8qi9iclp9fg1jiP6OjuM9aBZdB/l9yILpsojdJQPi75e/OYdMtFwo1QlkqwdaymE2rkxPyfSOVJgmv76AuKDnbksELOKs5j5McjYziFf0UjoWq99DZ792Uqvopb0+c4i1xbewn/RWUIDEsl471YFB5ljLKOxhh3c1cQMejRhKq+0cdrMDkC0+2sBM91f82Hfzxviz3b27uzZW4ofnM2rA==
X-OriginatorOrg: garmin.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 17:45:37.8248
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ac3f177-e3d6-496d-5e59-08df522e6830
X-MS-Exchange-CrossTenant-Id: 38d0d425-ba52-4c0a-a03e-2a65c8e82e2d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=38d0d425-ba52-4c0a-a03e-2a65c8e82e2d;Ip=[204.77.163.244];Helo=[edgetransport.garmin.com]
X-MS-Exchange-CrossTenant-AuthSource: PH5PEPF0000002D.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR04MB7468
X-Authority-Analysis: v=2.4 cv=WPLqzXsR c=1 sm=1 tr=0 ts=6b12fc46 cx=c_pps
 a=SfbXOumlQYQ7ptoTXzRROw==:117 a=YA0UzX50FYCGjWi3QxTvkg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=qm69fr9Wx_0A:10
 a=VkNPw1HP01LnGYTKEx00:22 a=mT958ORwFhrKhj1UMJhN:22 a=-qBwG8KMVPI9w3eMNSEA:22
 a=NbHB2C0EAAAA:8 a=2IJhdFEJls3hyhxxaJEA:9 a=5yU3S35YU4bGjq-dph-N:22
 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3MCBTYWx0ZWRfX5GEO8Wl3CvUU
 1zXXM9YsboR2gYLuIqnwwS3PoTZHfg+Gv8VMQ4ExRLCis1YjptbIDUvPKoRC+83oRZGi2QQyjYH
 5vM8ggE4ThBVqFz4e0Zjy92ydXLCQSA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3MCBTYWx0ZWRfX7jl0sr9vaHl6
 dDBFq7GsINNYfsUAn5P6sUdRJf5+jalqJ9KM6khua+zh2qcnZdRX06wyCELU3cX3qHrkLxWWBmb
 A9TdBMbUILUhh5a367OSHoxawj4aYkMus3SZyPaDsswJQ5h1iKe6njo9/iwNnYkCjkyZN7nqFET
 SaVrSDax6EzZb1TBPxXrGO6XcoGuqL52YHofhfA5q0ba6pcXCuVvncZAQro32LcyOhb09XHIxFh
 uN6kUchRE2GxQawBn7TM9iHBLr7NK5o8DRpsEQfePBC7gVVD4pnhcE/cENQKnOePKA/9CxebTnO
 j8Efc4cVTNgwXEWY3CGFDv4LU1055Q3TueWO9HXHWiXs/quroiSbz17ECmTg806vugLTSu5GUPf
 xDyYX/TNCfBgXIxQe7lW//Hze5p9+TuRiQ0xDzROoybTzhmlTFGzrUDNZSvZWn9dyNhCgDKpQL7
 a5KUNlNpkMCBRMf4er6NZguFZAXRytzGbLekbmX4=
X-Proofpoint-ORIG-GUID: OZIZsRrurz8h2rL_GBmmeYQfaMmwmARX
X-Proofpoint-GUID: OZIZsRrurz8h2rL_GBmmeYQfaMmwmARX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 impostorscore=0 suspectscore=0 spamscore=0
 priorityscore=1501 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc=notification route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040070
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 20:09:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134086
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

