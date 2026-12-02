Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.31915.1796199483090909409
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 00:18:06 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@windriver.com header.s=PPS06212021 header.b=ZHCdOaMb;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=67960c9804=ghanshyam.banaitsanjay@windriver.com)
Received: from pps.filterd (m0250811.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26qGVI273167
	for <openembedded-devel@lists.openembedded.org>; Wed, 2 Dec 2026 08:18:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=PPS06212021; bh=X5IzamrTBy0rCC06YCKp
	/F8Z+3Rfhql9rLpEJIpJHMU=; b=ZHCdOaMbl6oBF04BtOF9xiYetnVzw00u1Uda
	/3i2V/kCCirj/bZUGO1rfIBD17MeNbT/29kf7rirAGcrfQaUabbtIQ7zKecj9Q/J
	qg7SPx2kvbtU8D2sPnunuLzNO6Ouwhpb+EyYuIQSMzTwPVPMprIyhnbaWZlHuip0
	KAY/O2am61VA/nUIPF6oOfbYXhmIQoC5Hveszea9wCBuDuMn58CHT7ZyQmIW+Qrn
	du4aJUMcKrJHE1aOKds0lBJHyDGHMmCENQCMRKZte5Sug8wJRBiYrnPpTwGIw6lZ
	30JCvnF3+drH3QcVS9aNBCvm8xf2ZnV4YLe6LjMSqhv6S3OV7Q==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11022098.outbound.protection.outlook.com [52.101.48.98])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7m5uxdt6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 08:18:01 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MkYVk+4NZ66fiy31njRwkyEYzhOyIMDnMnQrqA3moHmZpAnK60Cs1cs9KLX0okzbnoO5HylT8gPRTZVHx4mxpuZOph6VNTnAvt0RiIyRIW3E6qqQZjjqZR4u06xfEGdtmKD9dlKc8Yzfjs7YC3DCH/zDZ6rlKoEPvDf8Up3E/ATLRCF9XQ3dKRDSEtc/iCmoW2hFykbdOVKk3a6OyUdNAhdTRa3A6c3MskRlFSZdiNHYuqkN2e6cmSi56JUCl2QZqPZ5eVwqBTl/GGjCHogRkiSQsyEdoxE2ZKePMLbILlyl5Wa25UyT0EXUZ2ws1mDnX2WqCm6816pi1OMHAijIaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X5IzamrTBy0rCC06YCKp/F8Z+3Rfhql9rLpEJIpJHMU=;
 b=sXb8riZfFPXVX55OVZxSEGLBnwG7m2003kV9vkITyo/0Ud87PCqBv7dnbx/uGrPzg3TG+CKgLDn/XoSGBmPhFplipehdjZhYOQ37DkoSIu4ihuap7x/zn93P+JrPkyQ66W/+a/lVhx+80ClckWIZgqTScdqALULnOsfLZCvbDc9PQOz4U2xDTWAf24M7pHLPcOOl/WVdkVhDvngxx7NEiDtX2qFr1D+wsLZKf5obOunx+nzhyVtCTypjNvrFSj1d2u9GqmOH/Y3FkMQfZdCj3i7V46WFMvv3TZ4lDEvNZ6P4kRL6NZwdU1y9rfFfUW3iRzT8auGvOuMPE3dyTzm/Ww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SJ5PPF57F27BA08.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::82b) by MW6PR11MB8339.namprd11.prod.outlook.com
 (2603:10b6:303:24b::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 08:17:57 +0000
Received: from SJ5PPF57F27BA08.namprd11.prod.outlook.com
 ([fe80::d71a:4f1c:d4f8:8e5]) by SJ5PPF57F27BA08.namprd11.prod.outlook.com
 ([fe80::d71a:4f1c:d4f8:8e5%8]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 08:17:57 +0000
From: "Ghanshyam Banait" <Ghanshyam.BanaitSanjay@windriver.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][wrynose][PATCH] iperf3: fix CVE-2026-101276
Date: Wed,  2 Dec 2026 13:47:37 +0530
Message-Id: <20261202081737.1791356-1-Ghanshyam.BanaitSanjay@windriver.com>
X-Mailer: git-send-email 2.40.0
X-ClientProxiedBy: SEWP216CA0007.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2b4::13) To SJ5PPF57F27BA08.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::82b)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PPF57F27BA08:EE_|MW6PR11MB8339:EE_
X-MS-Office365-Filtering-Correlation-Id: 8b408e92-750a-44c1-f8c3-08df504cc575
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|376014|52116014|366016|18002099003|38350700014|10067099003|56012099006|260925022911599003|260925021911599003|260925021311599003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|11063799006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: 2ST1LlEqwEeTb7Uv6T7qJt9qoVwYOLb9iX1jPkuNYx/bMoB8sSZ0PEYoCNSf+khbEx6QbUYjwPt1uv04i9sqzy1v+W7p+i6iVZwZXMQXIJFjakcLbvXMcrJM9tk5iF5WPV5oH6fog4l9Uki59HKapNb+ONq1DIEAmKjQ2MjmOg86mJSXwhNRmH99A4PccZ3iKViQAh2nhULKsdJGVpDwNrlOK8ckT5M9bl+tURWJdcZSgWanZmaGsC9QXFlYiU+OYpNUdSeK/Jmn9GPxrrvtx4SJwWnJZe9XKolDaQRuy8D6zlTXHZVOCKrl67xHJg+zr7Hd8tKOuGH07aW6btgPuG8IJ2vt/HxKZShsLftrllQ5tdNlbROZ7nlwQYW1Uwxk4O66ya8n3UycxMxpsdZhXx7rXUeC9Qn86M59UFH0kYLJSE8qlyCHflv23of8L/RIlFp3yovr9nYX0b1SLmUJjEcy8eHO1FgH40xKd2aMlTEQ2FMUA72tXr05uAXbIUnyS0TRCTBlvb0MiXsPwByaJwZ/27XaYRttG5pzxluqE5pf4Px2jXaYQV3KPdl/Avb2jhX2Gtki/CQ3aBo9XWXK5s1bEJsxJ7QuqU66x9Bol8sM18QuVRQ664LcfFcyxOXzMwEzgbpPWpREyqgPDkKo4Roo1bUmyr09R2ntXj6tfFBIwIe1nuCiydjs4nFPTw9CoKbUBIkvyqJwu1DaYyDPO1zYkeUa5dRH9xvE4HJ20Lw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ5PPF57F27BA08.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(52116014)(366016)(18002099003)(38350700014)(10067099003)(56012099006)(260925022911599003)(260925021911599003)(260925021311599003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006)(13003099007)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?CvbYCrnmGgGWLbV4kmev1rUe4oUJcb5ZVrjvBxaH2NyRbnBP+c6T9Tfwj4y8?=
 =?us-ascii?Q?i8TUnwkZeGb0dqxNy2Cchj1ED1ieSRLsYwukBkNkkHXvcuwUCcXFhgN+9buI?=
 =?us-ascii?Q?FqzmPW4KGdPi9XZm4wZOwO5LnvlyMQGRkieYl3hMVxIJWJDXeCVsJgll+zti?=
 =?us-ascii?Q?wv6ShWER/trzmhlYm1/Sno+2kIMYFyjWTAFsGfK5KUu8573VSZVHsjszlX1o?=
 =?us-ascii?Q?JthKOtSlDua+6dKdkOmhuyvS4+wZbFtMH9V+Hi9vap84UcAp8AmYotg6aMLD?=
 =?us-ascii?Q?jWVsexP/SQJjmIEZyHIXtNI14/IvcA5yPOpFTL76Nch6ADkcnw/NVh2U+67W?=
 =?us-ascii?Q?YtGLdeANNyEjQG1BMZLHmbLGgcGKT7Bz8tYavX8+mb8CcNwX3fNh+E055EN8?=
 =?us-ascii?Q?SWrsH4XzwyOmWQ2wXA8TBo92zOH8vP/wMXRS7lh5YxkMjix0uuhzkI2CyVPk?=
 =?us-ascii?Q?IFPlj2LY/0+0RboYxYbwGA7aZtjnc5AgzFfXzScClsVpOa4iiU4gBwvte3eA?=
 =?us-ascii?Q?R4KrA1Cwgn+FuOA8bfxvfviF49JoqyN+fOlk/TK/x6gXUhfbZYQQwltw56M0?=
 =?us-ascii?Q?wT2HEiutBEmanPcA8NPjXCCrwh9VeqUS4Vf/kiyPta1dUG5eutssj5aRpL3U?=
 =?us-ascii?Q?MCGetx/JuqQu9omxQMB/fRlbl4hPKYOWCq7P1iUO8Q/XkJc8SJ8EayIdVRNI?=
 =?us-ascii?Q?jzTbXMdVl7E9AusojnesmbvUFYiKNv8qJmaf6zizWbqd7/KomD/rTnPXXr8V?=
 =?us-ascii?Q?YKNUvF83hUPGr1D0WMwxWBiCnGipfrbLFbZoroIdkCMFK8sPTKK1Vdt4U4cv?=
 =?us-ascii?Q?UBMQ+vUc+gUg4ZxQB9LdSkOUoEiTwQoiI2hMdsLMBXHwvbmslzUjOsDqSwVe?=
 =?us-ascii?Q?fOLx/yRbExGCAYqQPms5v0qJOlau/KbheDLIrQwpD4mr/J/9IIYppyN++kWn?=
 =?us-ascii?Q?q89Pb5t5mhrAxIQrTPRi4hlnLYUc5ICUrkc5JePK5cOYTcK/ocBNffqS17aC?=
 =?us-ascii?Q?6enZpKJi2ii5i3bkkhWKKX6XP+wBV7KK/6u+Hd9Hhof3JnD2uC0QREEJxCAN?=
 =?us-ascii?Q?1Alvrl3nLMLO5TzDnBprl5R6ONxSbNxb7bVAU+vW9mm8OwwN+Rgy2TyqMrhR?=
 =?us-ascii?Q?87KcV3YLTwweZyGAOtsVyMfgMJHH2iqypAsuVyr3zdB8RkvH/NMfoYlfqrqm?=
 =?us-ascii?Q?Hwp9/rj3paB6D0MmmfejAC1NwURiI+d6y2btAd4a6fZS9S4N8245ehSknPJa?=
 =?us-ascii?Q?JGyftCz4JlttwBKtwuRjrr743bthcyHRrJ3RKAKHf19AzvXzfG+w2tRcEgWt?=
 =?us-ascii?Q?6l421H+UtcvqoRhAmFeKjrb92CJ5ULLpohrmzIhqF6RuiC11oUIXEXIXdZRB?=
 =?us-ascii?Q?tBf3GEZnAiMr5b0X0ZF1/oponWBEoAAuFDOxC5ZYDISy+J7u4hesldtdtPcc?=
 =?us-ascii?Q?BCjthdudb+JlMKbfUKH3qx5J1IX/21s/V4835EdLV0DbAnTuLJFCs4widZ4V?=
 =?us-ascii?Q?AxxAjyuk7xOMW6TyCQV+jIoa7typY+4n4R+GQJeJSlaGQf0DB0jS9MNdOnux?=
 =?us-ascii?Q?63RF3L4YEBX1yyHAedv0Cv+a02IFXV21J6Ze+buV2qsVjiilZaWa1sI9PNEA?=
 =?us-ascii?Q?KR8Xa4sHNJXotRU6INVq14T7z50hWDR9N4/vb+/5qke88daSNdnH1YLk2Iel?=
 =?us-ascii?Q?W1RHAd41wcJYfj4HTfs3DAHLC4H03zBCtB+8g+0BmA+W/3zv4c6R1YJQ5g4E?=
 =?us-ascii?Q?m5iqgDTiBusKdSNr2nSo2B0hQq6Ivm6O4697MS4X4h+YrCaC2/JL?=
X-Exchange-RoutingPolicyChecked: MJiCszkzDOaVWjOaP7eyMmjwlXRGMDx1dbw/BziG2Jn4DICEglXxrtZelGBjJaqaYpNVBrjigwSCcOZBWOvbMc0xK3LFGMcxEmPEvpABO5oQNSWfuJSOL/4KE0U21F41h69RJoSN5vJMIVmOtu4bw1fuLyDvW8ff0Fp6NRkofltQtq0Ms6LA/DHc08+DxF5qabopaSQe6qxTWozcwrDfkCLXyhN0zZbJE7YHGAb3NWPYASCwr0jkTKdo01CwegASropS7CUErS6i6l3oWBNuHKwgBTB7E/GH9tFzopUxG1jX8b0culwvJR+wDko2hqYWHrukdB+T76wOT5za/KpFyg==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b408e92-750a-44c1-f8c3-08df504cc575
X-MS-Exchange-CrossTenant-AuthSource: SJ5PPF57F27BA08.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:17:57.3364
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rb71UQl0Dt6ExLBgII0pYl+W2d5fq9ajzqqKKOFNdqHtha1p0dgARaq6ewCAyczZoCHu2avbzcmmyBYERA8peZ2eHZR08u2sYi6XTebipFPnEtKSUIu4NzvxP+ddUmOA
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR11MB8339
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfXwYrDCJI6IDY6
 McraTAA4l4Sh5wdB6jLBYH55flKi52Ao5/NjgtdaofHPrXFqi2XR1MzVyUXDghZRUtylnC+mRqD
 OVU0nyMGfKrTGx8jMO5oocRAIxpuMwpQgll7Yy3S0cZXqUzBcl+s
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfXwXrJoNsMnm46
 HUOuxwlHGaKG/Ddmnbvql4CuN0UUPUUAnPNFbUj0989LcCu3+9A3Sb/gZn3O1MMPemJjxybTYfA
 G5wBMvyl6qafetYWJk+zv9AyOIrxQctx0ces/+68uGOMM70dqlGSq7RrA286JbtEjQZ1W1zsgdS
 7h6QOiDXfICHCcBid+asul7LX/jiSq0PctzBpaFCoM+9oUnQ6k4+Dj+IqGGMa5XVZAqs0LfraSc
 6GlqEW2aHAozVIQov9L8/8FeU58nEenddh0XNB6GQ3fmisn0cTeOuLEvVaJTotRN8SO4DrvRFpU
 K4nIsXsCK0D0WSmCRLwOc3CSSZT2gAMp2ZncJTET4gvtYJDXpHXMfOoFHTLP2x+SGlgMluLRi/L
 GjnzvYlu74cWBYLOOhT5ttI5TQ91C5LesfHMSTv3O8SlY4MirXn3Qedc+pfsn5y4GPwJQ1o6Sbk
 xgLC2CPAF1x2gExUdrg==
X-Authority-Analysis: v=2.4 cv=b5YncdGx c=1 sm=1 tr=0 ts=6b0fd439 cx=c_pps
 a=JnPQUT+nmGgr9A6OKrSlWA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=WN52PlUurRMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22 a=klDOsUkWDRETUCZYPvoE:22
 a=NEAV23lmAAAA:8 a=PYnjg3YJAAAA:8 a=t7CeM3EgAAAA:8 a=vtXoPY2jAAAA:8
 a=MxgSmPlwdzWV9hl-b5cA:9 a=3ZKOabzyN94A:10 a=xE34mhsjmDcA:10
 a=FdTzh2GWekK77mhwV6Dw:22 a=s4FxMMpuSwg4a78zj2vJ:22
X-Proofpoint-ORIG-GUID: P2MLINf8Uv8s-pW9wc9eIy73ztc_NMqw
X-Proofpoint-GUID: P2MLINf8Uv8s-pW9wc9eIy73ztc_NMqw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020032
X-MIME-Autoconverted: from 8bit to quoted-printable by mx0a-0064b401.pphosted.com id 6B26qGVI273167
Content-Type: text/plain; charset=yes
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 11:28:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133832

iperf3 3.21 (esnet/iperf) contains a remote, unauthenticated heap use-aft=
er-free:
the server's per-test watchdog server_timer_proc() frees streams without =
cancelling/joining
their worker threads,so a blocked worker dereferences a freed iperf_strea=
m; fixed in 3.22.

Backport the patch to fix CVE-2026-101276
https://github.com/esnet/iperf/commit/9bea2d9a49d54870e2405c209fa60bf134a=
8a1a1

Reference:
https://nvd.nist.gov/vuln/detail/CVE-2026-101276
Signed-off-by: Ghanshyam Banait <Ghanshyam.BanaitSanjay@windriver.com>
---
 .../iperf3/iperf3/CVE-2026-101276.patch       | 33 +++++++++++++++++++
 .../recipes-benchmark/iperf3/iperf3_3.21.bb   |  1 +
 2 files changed, 34 insertions(+)
 create mode 100644 meta-oe/recipes-benchmark/iperf3/iperf3/CVE-2026-1012=
76.patch

diff --git a/meta-oe/recipes-benchmark/iperf3/iperf3/CVE-2026-101276.patc=
h b/meta-oe/recipes-benchmark/iperf3/iperf3/CVE-2026-101276.patch
new file mode 100644
index 0000000000..9bb8935335
--- /dev/null
+++ b/meta-oe/recipes-benchmark/iperf3/iperf3/CVE-2026-101276.patch
@@ -0,0 +1,33 @@
+From d08588aceee48fa45832cae5e32616abb33cb0fc Mon Sep 17 00:00:00 2001
+From: swlars <swlarsen@es.net>
+Date: Fri, 10 Jul 2026 18:01:19 +0000
+Subject: [PATCH] Fix for possible heap buffer overflow in iperf_auth.c.
+
+Thanks to Claude and Ada Logics -- found by Anthropic using agents to
+study the security of open-source projects, with Ada Logics validating a=
nd
+reporting -- for finding the issue and reporting it along with the fix.
+(ANT-2026-FXH14FHV, CVE-2026-101276)
+
+CVE: CVE-2026-101276
+
+Upstream-Status: Backport [https://github.com/esnet/iperf/commit/9bea2d9=
a49d54870e2405c209fa60bf134a8a1a1]
+
+Signed-off-by: Ghanshyam Banait <Ghanshyam.BanaitSanjay@windriver.com>
+---
+ src/iperf_auth.c | 3 ++-
+ 1 file changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/src/iperf_auth.c b/src/iperf_auth.c
+index 84083a12e..51d1a1b6e 100644
+--- a/src/iperf_auth.c
++++ b/src/iperf_auth.c
+@@ -339,7 +339,8 @@ int decrypt_rsa_message(const unsigned char *encrypt=
edtext, const int encryptedt
+     output_buffer_len =3D RSA_size(rsa);
+ #endif
+     if (encryptedtext_len > output_buffer_len) {
+-        fprintf(stderr, "Encrypted text of size %d truncated to %d; lik=
ely invalid input.\n", encryptedtext_len, output_buffer_len);
++        fprintf(stderr, "Encrypted text of size %d exceeds RSA modulus =
%d; rejecting.\n", encryptedtext_len, output_buffer_len);
++        goto errreturn;   /* or: return 0; =E2=80=94 never read more th=
an output_buffer_len bytes */
+     }
+     rsa_buffer  =3D OPENSSL_malloc(output_buffer_len);
+     // Note: +1 for NULL
diff --git a/meta-oe/recipes-benchmark/iperf3/iperf3_3.21.bb b/meta-oe/re=
cipes-benchmark/iperf3/iperf3_3.21.bb
index de266551ae..c39ba7c26d 100644
--- a/meta-oe/recipes-benchmark/iperf3/iperf3_3.21.bb
+++ b/meta-oe/recipes-benchmark/iperf3/iperf3_3.21.bb
@@ -15,6 +15,7 @@ LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3Df2eb355b6d3b=
9d63b6b7a861cdc62440"
 SRC_URI =3D "git://github.com/esnet/iperf.git;branch=3Dmaster;protocol=3D=
https;tag=3D${PV} \
            file://0002-Remove-pg-from-profile_CFLAGS.patch \
            file://0001-configure.ac-check-for-CPP-prog.patch \
+           file://CVE-2026-101276.patch \
           "
=20
 SRCREV =3D "d39cf41526626b4e5a130f115d931cd6cbdffc19"
--=20
2.40.0

