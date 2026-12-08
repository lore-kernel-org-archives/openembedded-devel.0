Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9713.1796726109639233016
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 08 Dec 2026 02:35:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=TvKeH7F6;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=68021ce63b=harish.sadineni@windriver.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87KPtH3155098
	for <openembedded-devel@lists.openembedded.org>; Tue, 8 Dec 2026 02:35:09 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=n2YSfWPVQANuNzQosgb7rEpLexgX6rwBtcJ3hRL47Qo=; b=
	TvKeH7F6oBAPSolbIWemJicEruRi4Gw8ZHBtYjFwMzndet7beRsykrP6XlF11bRQ
	Jpd3IP5UeCBDhn0xj4lvtb7LHFq30sJcidMUrO0j0xEeO9Tbu0iP8TF4G9wlp5nU
	Q2uDbHcV4atX0whMAatbr4qbGCvOrLkCTRLAVB5a3mTZR1beMnn8ttZz4hDP1HOH
	6rVXl9bnTrOc2dBSnQk2fnanI/fcCwO19eKE1x0giw9UL1AxlI1CIACxeZ/dVNL5
	bm/4qhdJ5je6hYa9Y/xHr4DMYQwPGYTVAWnCg8aCQKRl+YHb51GhD1JfAtKD3nIQ
	HcfT61+ax015mWw6OgCE/Q==
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11020072.outbound.protection.outlook.com [52.101.193.72])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jck0j3s4s-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 02:35:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YyjPPIp6ysEy13NSbQG4gz2/S94/w86ZvSsLUZBLt8vEOkPoEkmIMT7w6Yv9ABajuDww1tzF9JDl7rLFnOpFjIEeyCjSkwiDw/3R/IEse8HvTGk7g7xW9Lj2GWUYVBO9f7UzSb9tnZezGYTsFPTDe4nOS0AhKu58VuNcC4dkANyovyF/tY7/B4TbquoFiEdxUJaoJZfNITtejrTJKBga1khNSrovGcKtUeBHvEuylSXMhg7hCXIYTRMtKhv81vF9WIshHeZydMGr/Vi8WdQptzx2TU0NOU1b5L+9Olr7HZcv9QktjOjk2Dx+p6Map3CoBkp0JrXfwc43+Z4ZmEiQFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n2YSfWPVQANuNzQosgb7rEpLexgX6rwBtcJ3hRL47Qo=;
 b=dxOAHZtG/EQnKjQW+BuuFKqGNUw3vEnI8F22XgQKQfGRC5yLjR3q7XwCKPCCaxfS97eYAmTvySU+yspEcTiyvPRKmfEvsuJuDP1DBu8lSRHi/vyMtDTcgKviEmO2jGXv7USvdyV7eaU4XrZNAnUQSKdfANQ843/PZHVIl56bg6fCQSU0OfjooqW8Fc2fFYuDajxyG4Z1lSg//IXwGArMkrT81+bIL9c4RCS9ovr/9oSXwus9idbW5+xROquQrmOZjoSN31fhPVjGcMuSQTz9Zj6wrbskaKRyZXHmofFA9ZrDOYeMFsH3jcZjRUplLAAKddOQWwXetpWP6T78D1YjwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14) by MN7PR11MB215295.namprd11.prod.outlook.com
 (2603:10b6:208:5ee::24) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 10:35:07 +0000
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080]) by SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 10:35:07 +0000
From: Harish.Sadineni@windriver.com
To: openembedded-devel@lists.openembedded.org
Cc: SunilKumar.Dora@windriver.com, Sundeep.Kokkonda@windriver.com
Subject: [meta-oe][PATCH 7/8] bcc: Fix USDT probe tests on riscv64
Date: Tue,  8 Dec 2026 02:34:17 -0800
Message-ID: <20261208103418.1551126-7-Harish.Sadineni@windriver.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261208103418.1551126-1-Harish.Sadineni@windriver.com>
References: <20261208103418.1551126-1-Harish.Sadineni@windriver.com>
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4P220CA0017.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:303:115::22) To SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR11MB346485:EE_|MN7PR11MB215295:EE_
X-MS-Office365-Filtering-Correlation-Id: 6377d885-bcc7-4a73-30b2-08df5516ed84
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|52116014|23010399003|376014|1800799024|11063799006|5023799004|6133799003|261009223027099003|261021121427099003|261021123027099003|3023799007|13003099007|22082099003|18002099003|260925021311599003|260925021911599003|260925022911599003|261102123227099003|56012099006|261026140227099003|261022105027099003|261022075727099003|261028144727099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: QZULG1flgYaonydkyFag+SisNJ28c9NQ0hRB61P2mQHRvgRQL1qDOFAJWkxHU+1RNUwDDBgPjrK09DbH9dTFk3bETO7BLOsIeSRuE9CEZqP9gXr5hoVpJzMjHtsg0KFU7q3QZHuXenrPmgMw2z418Lfnz3nPWAhuIaH4QpnEWC+Qmwl6roKzBBHH6KWWB0dNCsl2/j/NhDBADPzqwD+LVE9EHRyyVCHQBnC6f3OTnvE5CQmrnvgY6ZKV973xwB6MV76B3/qWVT20NZc9Y31FzD2Uc1AhN4ebL4feX+08Ve8ucU51bmXWiThwcC8FqvsvQdIwJd6Iy4mxmcNJLdn1UmhqrtLSB61M75ZNpj5yhNZxIWXKSGeP8cwZOpUlYLMGf+JpH9abeVn3P8ARBSAiFpZiP03a901Ma0YYgg5aX5JLyBLVJx+H3z5Lv/V4kh0FpPLCdnLo6PKi6RZikwhVidMXayRAlqF8xOvfK4IVpATO5c3IcT71SG9Ra3bKGkrdjDxsbmRWs7/f5lEhxTltaQOpSfHz8UIM4TDA380sUW7DEJVEslxuJzMT80PoS1ru/xmiO2boVFbR58+oCEPL0pQV31X1GmVqCkgDL9nw+2b5/zjizHGfiDjcWLADGTytLP0c8k0ksvXRAGVncWsSaEp/EVLfZv+qF/r+n36w2dNHsgDHvowFZel757N2Gk0f/p7wSWALgFLnTo1/vepoAT/sdvcl9PDsPKSI6sbVRDQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB346485.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(52116014)(23010399003)(376014)(1800799024)(11063799006)(5023799004)(6133799003)(261009223027099003)(261021121427099003)(261021123027099003)(3023799007)(13003099007)(22082099003)(18002099003)(260925021311599003)(260925021911599003)(260925022911599003)(261102123227099003)(56012099006)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(38350700014)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?XQobPNf0R7EeJwbFJWOWk1KcK7pug9AjeQFzk67IBBxqeurtL8uacPXLKINF?=
 =?us-ascii?Q?B57E2KHFWbyGi7xF92dyJtkMphP/MyrmmMRwzDyEJrdMK5L2d2ai2HegE/IT?=
 =?us-ascii?Q?wjtIViToD5QR0oe2kzcV81NdFM7OWTB2O4ebMC1N16OqyHG/OJoWvxNyQvCW?=
 =?us-ascii?Q?l3te3cl8YjeWaMEVsZY6vYK0RN+0tO89DAqPfRaFNqFTyw8peOBDC5TyUYwo?=
 =?us-ascii?Q?QNK30tqg5XuhAhatg8EbPii4qCJRBMfGw/ugRxe+f8doS9Ivb8sx3uJCHmCo?=
 =?us-ascii?Q?5Ub2bWtM3vOAHn/KBHUW4T4UqzukBiIi2SwibRKjpS3PX/zckZTBhGff3mnd?=
 =?us-ascii?Q?pzFrxCi0YCQ/rm132h2IEfOF72Z9cG+2ReM61eF2uGzIV3o9HzEUc2u1CzhR?=
 =?us-ascii?Q?eCVGmeKxp9eVDGm3+xAftmpBMnO/2hVZBcbD3vVFB781pv0qt6fW2vOexY4L?=
 =?us-ascii?Q?i/WFA9lNnUiYbWH3JpS9jTuXeVQ/FMl85XmU2SKyv0FtjEOFBN2Ai9FHn+xE?=
 =?us-ascii?Q?GKBCwiYy8znByyh/vgaRFV9U1t3fI0DphCPyUSOfSz4DWCZ66SqZpBBJVD2W?=
 =?us-ascii?Q?u3jwHYP1kBIeXQz/sR09C23qGVcLTCjncMqeAekDOv0CDE2E6KYLnoKb+ZB9?=
 =?us-ascii?Q?UAbkt3p9xp6rCgTjstVKSf4rozuuLWEqrq/sdLx8gWg8sgL7kPBP10YuP27A?=
 =?us-ascii?Q?f0L8vFmrfaTwNj6c9NnaSCOTypj3ymxI1D0kGTvH+7Dd+5vBLywK4IOdjJcc?=
 =?us-ascii?Q?TlQHQrswtVjl90Xy9oMx1WUzFyQfK8Dz4saPM4qIaWfD1YopGmMWqOoGshRN?=
 =?us-ascii?Q?RM5w+VxWNkmLf/vOoEyadC0UbIQU6XfO5AfcGi2LCPWV5uhnOtwKRUDuRPy9?=
 =?us-ascii?Q?eUUMhWjmKRuTdyD6oFDkwpWCS+PmwU1JR+WCbDdjAp63pBEErAlpAe+ZbZdh?=
 =?us-ascii?Q?lgj8qrT5A4B1InaChj2GAiu7E5loiJBujT/mQuq8bJinIpCC2+ZRxLNVLRMv?=
 =?us-ascii?Q?tOkqDAH31Q+vg+e9sIrRFvez+R6axK6joG0ZEwgAwkpSC2oaG9u/4voCUPu8?=
 =?us-ascii?Q?WyIDIPMToeFC+90z203rTU12rzpOpU0bZ/KvmTaaol+lg2Xg6QHSGD6Nc46V?=
 =?us-ascii?Q?00pOLOAmkFrkGCwQM8Cel9K8Yxouy8Jkxme8sf4t/ubstH4Xqxa2DUgoNGnr?=
 =?us-ascii?Q?tMa22gjDyApLGCTM9shFQ/2/fHDHr0WHLKlGtc57srOyBYzmL3HbNKfO24Ng?=
 =?us-ascii?Q?yfOdaIgKJPoqbmiuJuWj7GcUV+7zEcfueF2U/UhKPqBbyWtgeOevYZzX1S0x?=
 =?us-ascii?Q?5nP41ZsN7cnlJaM4KNS3xjL+WfV9xpQSOOLc4DFvwzMVUfICI+UGKm/vwO86?=
 =?us-ascii?Q?IWO9ia4WTwRy5oJ5KMl0WCt0z1B+3Fes3tM/Q04DxoOr9YOlgrmQE3jBvESF?=
 =?us-ascii?Q?1h1wWbBbAXSpFt6MIXG14i9pj5x6GW6N6zssLeWUDlSNqaak0BpKi2iZOge/?=
 =?us-ascii?Q?d+XRpFCu+iREAvjmogiVRRmSv7EbtT1VyYJ1DkoB2V8ci3gv+7zsTorCVBPx?=
 =?us-ascii?Q?av/FipW0fNY4+2bYbtVqsY0j0Y8UVYFaGpUtXK4JGbusMNxke+c7AQwJio0K?=
 =?us-ascii?Q?OZgl5SUCmcvrle9T+Ykr1cnPzq/L4dGoJAV1YHVpEbKAi00+quVEkMWxacq7?=
 =?us-ascii?Q?MOdJ+Vi/NRPdg7pGubt/6XXvo7B54PFgT9aspMF5f1QZhOiiGQxn9mEU8Rkn?=
 =?us-ascii?Q?YvQntl4yQTOKO2adRvoXzFqDJKkPUPg=3D?=
X-Exchange-RoutingPolicyChecked: AEcef45Amtp0K4uNrDI1IvyQwhZdgmLFPYOiC2foknmSOPhlxr4h69MtxQyOAqE1ezBSSO1Cpy8JTI+YsTKIxzzsq7iHIcxkx/ymTLawgkM5vAHvWDih2KFGYPfAnJ0U8eT7hPJtIKZePh/P8EOx7EfzoLb456u8IAN4Pnqu8fzaZjET6bthL9L7VzJmTRhp1Ijq6yRmk3eK84TYzur4hySuB9nZbZwF4SCfVjTsZjxWAV3cP8+WKtWpsSu1C874+bUWFVZxLjq49yRgx8Vuvtljs7pK2/+pnBn7RbBLZ9srWheGtiQZVC8LhKfPWpsTAcnFvbSM5Lpx74wzjp6zjw==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6377d885-bcc7-4a73-30b2-08df5516ed84
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB346485.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:35:07.3219
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FL4Zf27Ti8wQVNsIe4eRKXmCF4C3AFGFULHLuN5VPr5QQ8/ioZX2oPnjsF8zcbcTmUTyMAKAagXDsPy8VMVjqwlQLkus4ozxWYju9c3raU0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN7PR11MB215295
X-Proofpoint-ORIG-GUID: KBpgSNQCXD5RI8iyIpKZAdOXudGLZ9va
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX6esGKCN73hTS
 K687mJuQXEcIihuQWbyXBgG4KdASdw2HuMm/ikTFtquKhlP6Fe8pbsTizQBrk2kInb5wTWXoQi/
 8nDJ4RvXX7N220AmYgBd9gvfN0RIXz8s8tIilbqkqtNF4gWP1phr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfXyJei48mOmaCx
 6MaSp1Og1fAeEzSHhar1eZijwYKlCQboqRI9h297oYwe7FOhVLfV6crpjNw6iTdNVVEg0ub4Fjr
 dmd0sAPPSnVxNbhgfbSPTGDIxyQMpn4ck3VYpx4kBWb+lcmNa4GvFQWIs9E207txQf8nOSrTxHU
 oOYw7Xdt5PYtNKoLmFXs7vc5GGTTPznSBn/uKwTtWtOOXbbb8V1e02Uo/sXDgmIcv9+qQ0qivik
 lKCwv6bRrrtjLUnO+n21F3RZ8ft2XEHMmfokOIE8GejyVir9bm+qW7XgsnXj1Wvcj6wphMeeSKt
 6Z0cSp9Jzawn8wXincxsMO7XcpzedpHH4veA5kafbPkiMF7si0Ird5Ma+OPFhkUDaliizfmh51H
 LKGRQFoz6f7QQzHxXY0vmWzFbZSP/ox2dLdyVpn2CHVCkyBAgSTyv5z3eBx0Q+hmE2fxkvSFbo2
 UglaUxKL3YuWPvsfn7A==
X-Authority-Analysis: v=2.4 cv=XvZvqlF9 c=1 sm=1 tr=0 ts=6b17dd5d cx=c_pps
 a=Zdr5CJPvojCt9J1NFubJrA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22 a=NEAV23lmAAAA:8
 a=t7CeM3EgAAAA:8 a=sW2vbS89C2HAbMPUEV0A:9 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-GUID: KBpgSNQCXD5RI8iyIpKZAdOXudGLZ9va
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 malwarescore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 10:35:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134230
Content-Type: text/plain; charset="utf-8"

From: Harish Sadineni <Harish.Sadineni@windriver.com>

The Folly StaticTracepoint.h headers bundled with the bcc tests only
emit probes on x86 and arm. On riscv64 FOLLY_SDT() expands to nothing,
so the test binaries have no .note.stapsdt section and the USDT tests
fail to find sample_probe_1/2:

  cc test finding a probe in our own process
  cc test find a probe in our own binary with C++ API
  cc test find probes in our own binary with C++ API
  cc test find a probe in our process with C++ API
  cc test find a probe in our process' shared libs with C++ API
  cc test uprobe refcnt semaphore activation
  cc test usdt partial init with fail init_usdt

Upstream-Status: Submitted [https://github.com/iovisor/bcc/pull/5615]

Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
---
 ...ts-Enable-Folly-SDT-probes-on-RISC-V.patch | 62 +++++++++++++++++++
 .../recipes-devtools/bcc/bcc_0.37.0.bb        |  1 +
 2 files changed, 63 insertions(+)
 create mode 100644 meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc/0005-tests-Enable-Folly-SDT-probes-on-RISC-V.patch

diff --git a/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc/0005-tests-Enable-Folly-SDT-probes-on-RISC-V.patch b/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc/0005-tests-Enable-Folly-SDT-probes-on-RISC-V.patch
new file mode 100644
index 0000000000..072dbcae5d
--- /dev/null
+++ b/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc/0005-tests-Enable-Folly-SDT-probes-on-RISC-V.patch
@@ -0,0 +1,62 @@
+From c00934cba71f3af4f458754115e566a294890a3c Mon Sep 17 00:00:00 2001
+From: Harish Sadineni <Harish.Sadineni@windriver.com>
+Date: Tue, 8 Dec 2026 00:07:37 -0800
+Subject: [PATCH 3/4] tests/python: Enable Folly SDT probes on RISC-V
+
+The bundled Folly StaticTracepoint.h enables SDT probes only on x86,
+x86_64, arm and aarch64. On riscv64, FOLLY_SDT() and related macros
+therefore expand to empty statements. As a result, the test binaries
+have no .note.stapsdt section, and USDT tests that look for
+sample_probe_1/2 fail.
+
+Enable the ELF implementation when __riscv is defined, using "nop" as
+the probe instruction, as on the other supported architectures. No
+change to argument parsing is needed, since bcc already handles
+RISC-V USDT arguments through ArgumentParser_riscv64.
+
+Fixes these tests on riscv64:
+  test finding a probe in our own process
+  test find a probe in our own binary with C++ API
+  test find probes in our own binary with C++ API
+  test find a probe in our process with C++ API
+  test find a probe in our process' shared libs with C++ API
+  test uprobe refcnt semaphore activation
+  test usdt partial init with fail init_usdt
+
+Upstream-Status: Submitted [https://github.com/iovisor/bcc/pull/5615]
+
+Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
+---
+ tests/python/include/folly/tracing/StaticTracepoint-ELF.h | 2 ++
+ tests/python/include/folly/tracing/StaticTracepoint.h     | 2 +-
+ 2 files changed, 3 insertions(+), 1 deletion(-)
+
+diff --git a/tests/python/include/folly/tracing/StaticTracepoint-ELF.h b/tests/python/include/folly/tracing/StaticTracepoint-ELF.h
+index 47828309..d26e2389 100644
+--- a/tests/python/include/folly/tracing/StaticTracepoint-ELF.h
++++ b/tests/python/include/folly/tracing/StaticTracepoint-ELF.h
+@@ -29,6 +29,8 @@
+ #define FOLLY_SDT_NOP                 nop
+ #elif defined(__aarch64__) || defined(__arm__)
+ #define FOLLY_SDT_NOP                 nop
++#elif defined(__riscv)
++#define FOLLY_SDT_NOP                 nop
+ #else
+ #error "Unsupported architecture"
+ #endif
+diff --git a/tests/python/include/folly/tracing/StaticTracepoint.h b/tests/python/include/folly/tracing/StaticTracepoint.h
+index 86f8e40c..f8051bdb 100644
+--- a/tests/python/include/folly/tracing/StaticTracepoint.h
++++ b/tests/python/include/folly/tracing/StaticTracepoint.h
+@@ -16,7 +16,7 @@
+ 
+ #pragma once
+ 
+-#if defined(__ELF__) && (defined(__x86_64__) || defined(__i386__) || defined(__aarch64__) || defined(__arm__)) && \
++#if defined(__ELF__) && (defined(__x86_64__) || defined(__i386__) || defined(__aarch64__) || defined(__arm__) || defined(__riscv)) && \
+     !FOLLY_DISABLE_SDT
+ 
+ #include <folly/tracing/StaticTracepoint-ELF.h>
+-- 
+2.49.0
+
diff --git a/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb b/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb
index 275fc083aa..40375ef6d9 100644
--- a/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb
+++ b/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb
@@ -29,6 +29,7 @@ SRC_URI = "gitsm://github.com/iovisor/bcc;branch=master;protocol=https;lfs=0;tag
            file://0002-tests-cc-bind-UDP-socket-before-sockmap-sockhash-upd.patch \
            file://0003-cc-bpf_module_rw_engine-find-the-leaf-type-by-size.patch \
            file://0004-cc-bcc_proc-Recognize-RISC-V-ld.so.cache-ABI-flags.patch \
+           file://0005-tests-Enable-Folly-SDT-probes-on-RISC-V.patch \
            "
 
 SRCREV = "306a2819f73d9525430693e6399d58caf6e12b3b"
-- 
2.49.0

