Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11570.1796133562347223730
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 05:59:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=q9p6lQyJ;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=679579fbee=roopa.kalmath@windriver.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D2GoL2770597
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 05:59:21 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=PPS06212021; bh=c6ddKwPCfKWEy+5rrb9U
	2+OyATqeJUgV2v1JBWaCOp8=; b=q9p6lQyJcwueeFYBkqbPxs/uvS8HDFHpNH4K
	Bl90My7lpkSOnslaSRiItlYG98INA/r8QpSAeTPMlgwBvPEo96vjrl42r6l92Xmk
	b2JBHFW9NXW8ODRwO7q4MBs/yyKXAufuLWExoTKberi9ck2Ol2gac+RvmHRH3dWL
	UG72tLfE2B3g5dI7CdeRmm9wwbLxeZl8UmtM5rkIyRqqkSZat5zuzO1fh0lSFj2J
	9qgvKbKnwIrTVbeRweeU4zbM4ZNrTFdqhawSTsugoyEEWGd0LABcv/ZByG5oxhb+
	80AISsZf2r3tqYZQnowgHtO2rAgUxocCwJtM6n5A4t46tr1xTg==
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11021072.outbound.protection.outlook.com [40.107.208.72])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7ybhvewc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 05:59:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sJqnXKL0agrvMiLALHJTz4DDmq/yW7E2CqYZFl8yZ96m6LWj1JZcm75UEeoE2kOtSe+LBhZxOU7sTbUJLmoJK+3Dc791lTZh+RTTnGrDzfroJ/zQjXSxkDZDtYbGJiT7eicE93bEkaKHkj0tWpLnHowUQXzP+g9n65EL/hPZ5Hklqug+2Y+IiQ/fTND2oCAva1AyiyhFaSPdtluvLmJSuEPdAcaR/AgxJJGZJB+StD67xnKocO+2IsBM6azEqaRsLH8LZmsHhZ/AidfLn8qCKmrPQBJn6Dwyaj0+MIgyzsb24VQeLMcFRxNpCgmYK0fy/umZ6kylXTV+NLn0VqCh2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c6ddKwPCfKWEy+5rrb9U2+OyATqeJUgV2v1JBWaCOp8=;
 b=cTOBUaqXI/FjlrhaojrAUSguI1fYr9TfWr1OTNX3AjKDMPw/5NPUVsZM8P9ciUK475KqETpHEmmH9ihPIVqdVPKDRj2SiPSIqOO94EG2iPWiY7pDVcffdH2u9hlMmmb1ompYjDcTItJFuYnUy4S39o11ZwnTCFP40HJ0qVlJitqvetDIsjSGHSauFl9LBp9yf0EBST3FIx7tLQioig5g1U8S4zeFXavKVIDnju+vHTauDHYzIfoegO4GyulfkihzeH6aRkgEVXnhKHhmgHsfpm8z0qTqd9ERyg0DVWnkHb5ke3bhu95Cu/snBid4Adr3hSoMGXSbkkp0oSX3Cn7EDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA1PR11MB796993.namprd11.prod.outlook.com
 (2603:10b6:806:51a::24) by IA0PR11MB7934.namprd11.prod.outlook.com
 (2603:10b6:208:40d::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 13:59:17 +0000
Received: from SA1PR11MB796993.namprd11.prod.outlook.com
 ([fe80::95f6:cbad:d705:67cb]) by SA1PR11MB796993.namprd11.prod.outlook.com
 ([fe80::95f6:cbad:d705:67cb%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 13:59:17 +0000
From: "Kalmath, Roopa" <Roopa.Kalmath@windriver.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][wrynose][PATCH] python3-pillow:fix CVE-2026-112403 CVE-2026-112398
Date: Tue,  1 Dec 2026 19:28:54 +0530
Message-ID: <20261201135855.119033-1-Roopa.Kalmath@windriver.com>
X-Mailer: git-send-email 2.49.1
X-ClientProxiedBy: SEWP216CA0024.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2b6::6) To SA1PR11MB796993.namprd11.prod.outlook.com
 (2603:10b6:806:51a::24)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR11MB796993:EE_|IA0PR11MB7934:EE_
X-MS-Office365-Filtering-Correlation-Id: c705fd1f-ef48-46fe-634f-08df4fb34a2d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|52116014|38350700014|10067099003|260925022911599003|260925021911599003|260925021311599003|11063799006|56012099006|261021121427099003|261009223027099003|261102123227099003|261022115727099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|18002099003|6133799003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: sP/WBURk3DlIbSySS96ekMgzl8QcsEiF/BMfjC05kH/kDxjWBcYUKbrf01XhUo5d974By/BZAWONtq40rjTTJ0fi/Mt/EAaNsmHHE3ZLoL4p+SezdWLTmNRS+zzK5dyejcc7vOe2UP2Z8AGIA2X2oSMQrGDyR7RAqeP8zl0nrZsr40bsscmiinsCDyDwxXF32Tg1cvLEi8yD0s0f2zATmD98WFO0FVC/WHoML3X5jDiVY/HrX63hTd3RdeR8SoTR8FYbvqLEkGHz0A0lmERne4NlAOFo/bo02HdveVer2M7kGKQhTzASMWpvN+2VyDrt3MqOxjrkDH8YoDuJmd/B9KOD9n71xflFe+e4YNLWefKtNSQCyR8d+WKq09vF38HxQbWUcGrLwsUCgc97xPDe8LdleLHiWVHz8zH/GqLfd6kDpSqm1LXvKj+Q5mez4I+EMZm3RGbRPQenOljMEeHyA90uK1QGvT6WmptGkTFBEAFNKoXAp5joQsyuhtJqOXSD91BXpgx60aEEb+MwXQsgfoE5JotXnsSIzNk9cuCBjVEiXXI5gr0gpw5LC1/RybxyloDqacbn7YtgvjAPUyziu5bsvpvcRcLeocQb71/f8PET5+zSQCFNWk7xR8saEFZTcpwbGCEBZsmm+iwiAVvHt6OSMq1EKxEDu/oit2B7BUNVFXqU7Vjh5eM3HT6dPIeJ8FopxWlzYXbGKL0XBNC2h9eW5TjyROsYIKyk09N2r00=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR11MB796993.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(52116014)(38350700014)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(11063799006)(56012099006)(261021121427099003)(261009223027099003)(261102123227099003)(261022115727099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(18002099003)(6133799003)(13003099007)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3KOmUQtUTR+njXH8aqLGplEHWvUoNMlerruoUayG00S8vXuPSRoYvQzu2Baz?=
 =?us-ascii?Q?3Wpx5gbzXv5VxFBlQykok4ptWdQUTRXbMwIz7IrzCTf3jLVrBgg74fwyrbCF?=
 =?us-ascii?Q?KsNluoELAGoUVDK3I4x6kTwE1mHVWqA3RiT3X01GqIit/0YhCbrVHtsH9o4O?=
 =?us-ascii?Q?SQo9hmUiT8z/HROMFf+ZxoMQKMI9HqprbNriJa2Hxc6i1YCy4ww74UHK0s/M?=
 =?us-ascii?Q?Awfl7XriLlT630hNsiDWlXugavMu8B/3pEFUtaP39UFbQhgAw4w2VbAPlz5e?=
 =?us-ascii?Q?oAE3e17Qal4QEHBHdzmSp9mxShBr6+FWZahRFLbNDu66P/2vrNhx8E/VBLgt?=
 =?us-ascii?Q?YLhNnjGDm4Pys3/uaZMvYAh1H6Hx+g4rejhYfzOiuXgrSELSYSNwFF4vUbYK?=
 =?us-ascii?Q?2fqvyQkFjsXpDsCPWISPt4FaQYqljEVDGf8QOhQKfVfAkriaBACgEFIBD7nM?=
 =?us-ascii?Q?SV3T/B/9NR2JfkFu1apLvNSy1/8BqPz2TCp+nL9gCX9I4NqbW9SjZB1tCGjn?=
 =?us-ascii?Q?VyELG6iha4zs7wbXhfTWwJWdZV0IWvvKGSizrQI6XaeDt7GlTSPZj4lvfBYi?=
 =?us-ascii?Q?JRXhQzAXnBIrYsLQoZYV1095+J2mn4udRnWYTc265s1blxlFsbKV76hEJXWq?=
 =?us-ascii?Q?h6vMiCY5ZvpMprBw7FljQneuTt9lz27N05tEQ1ZLivL/jI3gh/Wjf+MagjH5?=
 =?us-ascii?Q?SRA2wZ52i5J7bN2Arv2JmwAtY43LJ3JrPNmG17R1mn1rJqN5XyxffG6xMfeH?=
 =?us-ascii?Q?5/1svnbEPnwt8tn4k9fj3BFHDrHaxjh1ngaZ+dNzrsdF/SQHcb5+Rd6Erzul?=
 =?us-ascii?Q?rV2ZCqtB+wbbSlkW/xT6DRCP9Ad5zl9FZIL/WBQndY/6lCskucH62XKg8Jb0?=
 =?us-ascii?Q?YLGIQ3OfNmUKhsceKAMdbp+oIRIt5Jiq65C7wRTddQB0Z9AehxtfCPqWMP7M?=
 =?us-ascii?Q?nDp4i8YZjI28sgtKwkFOi2w9neBL2xLY5KH9SIAoZjdJI+z0O+EdsnHQV0Uq?=
 =?us-ascii?Q?9G/lB5GZQBuWi6S3CZP4dhhCjmhntRh+wYQNkSxk4blts86JOTa0/dtO0qXP?=
 =?us-ascii?Q?Ib/VV5Oy4rTWWDikz3P0BdqOIPRqZQS8Wu3psYxj/Mr2x1wGVzcR7t/fB88s?=
 =?us-ascii?Q?0wbxQmxXKq0Tt+AsD1IJoSOr5f1HPyHaKuK26P6Ni2JyYpS7IKnW2uH+LU/C?=
 =?us-ascii?Q?BMKRo6TXsGvc0YL49znlTzXFlZyEugm4lUuunTx8FGtJ2RbJcLofG2TzcfjV?=
 =?us-ascii?Q?KE9B3/rcL8pdqVdRbeJq716OCe3CcwcW0sbQHNnKc3L7iyzn1ORclp3edNO6?=
 =?us-ascii?Q?Cvkk1Eev1Vu7mnXJAMaa7Fo4Ze7woKVeEX5IVq5OiCMCn9nBTJ4HixpKGfQq?=
 =?us-ascii?Q?KdvIDqUNmwFnRB8v3i5g09A7+0ARPDOKUuNkx0tbFH0/LYWznYPS0j4IxAnh?=
 =?us-ascii?Q?KG0akfqkcFvsXBOoM31gaEHgBf+OtZhK1556J/5AhG7WndsN14ufg1//LqRU?=
 =?us-ascii?Q?sh3DgXgm5ad3XcLrX6yY2aV9MVVRA+Gr4icgRrA3QpW/adeBfJlV413LobD5?=
 =?us-ascii?Q?xhf2Dhm1A0VeKuyPE6Y4HosqilksZMvewhC2phTfacbV9XkpJ++8HRp02rGv?=
 =?us-ascii?Q?RPu4gMln7m6Qeido2digJ5Pja0TgzEYj+66PrjIE76TwprMBVTn2huFaglqR?=
 =?us-ascii?Q?bbb5hBAZFGleZSEsMCqgdZ8+amnY3g7tN/4DLevRoZeMeL1Th66gbiUEQvb3?=
 =?us-ascii?Q?ovw7ua5btfYr3f9lNbg6DkUv9dH99Ys=3D?=
X-Exchange-RoutingPolicyChecked: PnYvmqkO0b5IH9Grn0UKy6yz+cAJ2xk3qJsGZdLWw11TH/y2l2qtT12dBgS0DdNyxn9hBwA0rEosLMO7cNd1Wp2BH8/MNEp/sd5NfFlv1aaUpyTgQkArIvm7nFFfLcRAzIuKp9RpgtgutIKVsAbkWqEcY+8ertU+bBRVOikQqs9Qk+Av95LKx4th6mgM0ve54QNLCjjdU7O5G2qMoz1GdvmvydGCHwKOf/G7RHGVwsOIsOZauyj23PPhvhjOqsd/exFpYj7KYZ+wDIKDaScVQ9PRfhKMDZI+KG6bDs7q9IyB4VNu4laKk8lS3Kn9rAE2gtnVBM358WjXzlKBE4x+tw==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c705fd1f-ef48-46fe-634f-08df4fb34a2d
X-MS-Exchange-CrossTenant-AuthSource: SA1PR11MB796993.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 13:59:17.4550
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7+x5sXfKiskOzJT4vaHGyRdRA08XkdVl1Er85M+cwHVOKBg7uifL4D55CmHJvDDYXmVwoE93bLqZRp+uBUqnPxNMQHCCPfT6i/fimLTJUro=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB7934
X-Authority-Analysis: v=2.4 cv=TbEDJhQh c=1 sm=1 tr=0 ts=6b0ed2b9 cx=c_pps
 a=iw7oLBvYkO7Cn1VXvgkbEg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22 a=NEAV23lmAAAA:8
 a=t7CeM3EgAAAA:8 a=FvlJRdF6AAAA:8 a=YgUHPIzzOw9RoO8fJgcA:9
 a=FdTzh2GWekK77mhwV6Dw:22 a=QLZTDCKk5HCdsrdKW35d:22
X-Proofpoint-ORIG-GUID: jftCpGq7Y2d0HgQOYcwNKdZWpRSNSUvx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NSBTYWx0ZWRfX/dV6SECgPg3a
 1l//TX+pponhwI0cNGkbZTbW/wl0DHvc87mZchKyfD5jH9b/bs4+T4ch3dtjllLDEYSrW2T2vnP
 y3X+Mq2w8iplTQqyDtAQ5Zcu5YUdMgrLh8Y00S/rBgO3niar0O2eU+7h5teWSCDMIhVI102YiG5
 D0M3Ypa9dwBqbSkMdLfenj/hGixuO7vZRKgeQCR9rD2ahK/80QhEpVZHxQXUicASi+weXjZTjlR
 4paAOF0/vYXT2mMVXW/x1jvHSnXbgE4CWNaMGwsprB935unh1KWpo43Tk2MsGcNFZ0kqIe4Q32F
 tlOuRfv4VgmA+lRbbEbRgpEGwarpl6fW0U9BKqDftEwzsLfjwmEYYBMB8+UI8ms82rhsSJeMAv4
 aLb0RFhCRBWZ3nodzm+126VU8sOcwvBpUHM5c1D/SUdytfnC/hyf4qRUcaHjNZGW/zTN1SAyC1k
 gKndD8yk3QkG+sOmm9w==
X-Proofpoint-GUID: jftCpGq7Y2d0HgQOYcwNKdZWpRSNSUvx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NSBTYWx0ZWRfXySI+bnO+NZYt
 rC0/rqCRnpykjGU96JWKREh4Q5FE2iZjhOoQthsiRUmXsCSFluSKok05+SCXxniy000sKNwEHbU
 F+DwEaJ9eMQh+gb0Mk7eJIZWSUMKWCxpOM1DkaiQJxBfD+nc0Y9/
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 adultscore=0
 suspectscore=0 clxscore=1011 malwarescore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010055
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 14:01:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133751
Content-Type: text/plain; charset="utf-8"

Reject JPEG streams whose scanlines are wider or have more components
(#10131).

Upstream commit:
[https://github.com/python-pillow/Pillow/commit/242a059aedc1935097d9aa1dc3f099750467ba75]

Signed-off-by: Roopa Kalmath <Roopa.Kalmath@windriver.com>
---
 .../CVE-2026-112403_CVE-2026-112398.patch     | 80 +++++++++++++++++++
 .../python/python3-pillow_12.2.0.bb           |  1 +
 2 files changed, 81 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-pillow/CVE-2026-112403_CVE-2026-112398.patch

diff --git a/meta-python/recipes-devtools/python/python3-pillow/CVE-2026-112403_CVE-2026-112398.patch b/meta-python/recipes-devtools/python/python3-pillow/CVE-2026-112403_CVE-2026-112398.patch
new file mode 100644
index 0000000000..06e7d6031e
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-pillow/CVE-2026-112403_CVE-2026-112398.patch
@@ -0,0 +1,80 @@
+From 242a059aedc1935097d9aa1dc3f099750467ba75 Mon Sep 17 00:00:00 2001
+From: Andrew Murray <3112309+radarhere@users.noreply.github.com>
+Date: Tue, 6 Oct 2026 16:25:03 +1100
+Subject: [PATCH] Reject JPEG streams whose scanlines are wider or have more
+ components (#10131)
+
+Co-authored-by: Andrew Murray <radarhere@users.noreply.github.com>
+Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>
+Co-authored-by: Jeffrey 'Alex' Clark <aclark@aclark.net>
+
+CVE: CVE-2026-112403 CVE-2026-112398
+
+Upstream-Status: Backport [https://github.com/python-pillow/Pillow/commit/242a059aedc1935097d9aa1dc3f099750467ba75]
+
+Backport Changes:
+Context-adapted to the Pillow 12.2.0 tree. The upstream commit targets
+Pillow main. The functional security change is carried in this file:
+   - src/libImaging/JpegDecode.c
+     (ImagingJpegDecode: reject the stream when output_width exceeds
+     the tile width, or when output_components * output_width exceeds the
+     scanline buffer size, before decoding scanlines.)
+     The upstream hunk applied unchanged, with no offset and no change
+     to the logic.
+
+Test changes:
+   - Tests/test_file_jpeg.py: test_wider_than_tile is carried over from
+     upstream. The test body is unchanged. Only the hunk context was
+     adjusted, because the @mark_if_feature_version decorator sits
+     between test_truncated_jpeg_throws_oserror and test_qtables in
+     12.2.0, so the test is inserted above that decorator.
+
+No functional difference from upstream in the security fix.
+
+Signed-off-by: Roopa Kalmath <Roopa.Kalmath@windriver.com>
+---
+ Tests/test_file_jpeg.py     |  8 ++++++++
+ src/libImaging/JpegDecode.c | 11 +++++++++++
+ 2 files changed, 19 insertions(+)
+
+diff --git a/Tests/test_file_jpeg.py b/Tests/test_file_jpeg.py
+index 5103a76..e5ceaba 100644
+--- a/Tests/test_file_jpeg.py
++++ b/Tests/test_file_jpeg.py
+@@ -559,6 +559,14 @@ class TestFileJpeg:
+             # Test that the error is raised if loaded a second time
+             with pytest.raises(OSError):
+                 im.load()
++    
++    def test_wider_than_tile(self) -> None:
++        # The decoder's scanline buffer is sized from the tile extents,
++        # so a JPEG wider than its tile must be rejected
++        with Image.open(TEST_FILE) as im:
++            im.tile = [im.tile[0]._replace(extents=(0, 0, 64, 64))]
++            with pytest.raises(OSError, match="broken data stream"):
++                im.load()
+ 
+     @mark_if_feature_version(
+         pytest.mark.valgrind_known_error, "libjpeg_turbo", "2.0", reason="Known Failing"
+diff --git a/src/libImaging/JpegDecode.c b/src/libImaging/JpegDecode.c
+index 05cb375..bf12ea9 100644
+--- a/src/libImaging/JpegDecode.c
++++ b/src/libImaging/JpegDecode.c
+@@ -241,6 +241,17 @@ ImagingJpegDecode(Imaging im, ImagingCodecState state, UINT8 *buf, Py_ssize_t by
+                 break;
+             }
+ 
++            /* The scanline buffer was sized from the tile extents and the
++               unpacker, not from the JPEG header, so make sure the lines
++               libjpeg is about to produce actually fit in it. */
++            if (context->cinfo.output_width > (JDIMENSION)state->xsize ||
++                (size_t)context->cinfo.output_components * context->cinfo.output_width >
++                    (size_t)state->bytes) {
++                jpeg_destroy_decompress(&context->cinfo);
++                state->errcode = IMAGING_CODEC_BROKEN;
++                return -1;
++            }
++
+             state->state++;
+             /* fall through */
+ 
diff --git a/meta-python/recipes-devtools/python/python3-pillow_12.2.0.bb b/meta-python/recipes-devtools/python/python3-pillow_12.2.0.bb
index f1d5b66434..150fd1cd2e 100644
--- a/meta-python/recipes-devtools/python/python3-pillow_12.2.0.bb
+++ b/meta-python/recipes-devtools/python/python3-pillow_12.2.0.bb
@@ -18,6 +18,7 @@ SRC_URI = "git://github.com/python-pillow/Pillow.git;branch=main;protocol=https;
            file://CVE-2026-59203.patch \
            file://CVE-2026-59205.patch \
            file://CVE-2026-112393.patch \
+           file://CVE-2026-112403_CVE-2026-112398.patch \
            "
 SRCREV = "3c41c095064200a02672d89cc5ff629eaf4b0d4f"
 
-- 
2.49.1

