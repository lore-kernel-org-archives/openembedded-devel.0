Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9523.1796726108070491636
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 08 Dec 2026 02:35:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=HRvsPbVu;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=68021ce63b=harish.sadineni@windriver.com)
Received: from pps.filterd (m0250811.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88FMhj3015743
	for <openembedded-devel@lists.openembedded.org>; Tue, 8 Dec 2026 10:35:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=PpJ68rpwJNXKgSgatiP4RsL0HLam6/w2Rp0QgElAYI0=; b=
	HRvsPbVuqUXa8Pz5+Ueb3TPbnG7R1GTWGyOR2wdtHMxqq071R/xqQll4c6sjBNio
	g+pV+Uqpft2k1eyF4AQC8f2TcHUW1njnCDsOLHq/N0JkLAlHTwmAuufyQ+tqEA4l
	5cr89xjxd2+7nGyhnTx98SvafND8i72yN3KkY3Hwqh6Uc4gRdYxSdeSywQD/XEXn
	TzaXAIY9Yue1yaDDtlyw8xCtYFoJiMnyqL4PRmHKNMSZJIGnOhoVSvsgX60G7Lxl
	aXIwSiHct7JkBhVXWzdjXHuuYWVNTrpIfbJvK+qqyAnuMbe+A4TuEZAYUN5sRUKc
	heH5afkRNyTGUzL2VVhFiA==
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11020134.outbound.protection.outlook.com [52.101.193.134])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jc7tvv8gx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 10:35:06 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M/H6O4E+SxUrMBf7U3pJ20zVybzvcTOuJNfcOf4IQoOwhqaQdqI22juK91Ctc8OWzZOIA8Y1nNBAY/O9EvmmY532dtNpp5pED6RjmwBl7Wky7ZknPsv/qE/On67wtm0Gi7wHGAfm0/h4wK0iV1iqCUWygZAoLElCT6M9lqD/OXDc4RUiDhB9Sk8ySjQb5GXuzx0We6RfX87xoKtFn0x5VYEiCI8sMVIFkSoxwXYdT/79C4AQDMHNcejUEa0oqeIF97TPC/M7eNvYVqg+PfROD/ru3gpCc4ZmbHU1AA+z30cn2Xha0KALs3AK+urflbeZEoVJNl7ZIAfD+F26Z75hOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PpJ68rpwJNXKgSgatiP4RsL0HLam6/w2Rp0QgElAYI0=;
 b=yldXTxG6PER/1jr9XIYlb4XIRyBYZyrzJhMmTxrXIoGXD1xB9p4GZFU7l/koKECWi7ZyS4Mjnjo9YHTJtWAY3xEbDvoD0VL4pH93yCyNKFSn6zUZAHAbcGo3vN8bBXEArPObbx+tjrFWPIrxgeoKuwP/l7vtYmvRw9SnmObasOmVIWS1RVBW2UmSx7a+pX9Er3/+cQLi4XScSLxgV5eLi1dte7g5nANU325hv1oRqVG87vurIEt2jS9+yRcojrp1tR7xeoqLnfVcgof7Cbv8rMShr1QeW07HQJxJcdWNxWb9ct4fDcG8zzOLHGdN9mc6HsM2LK7m90FLRviH+aXODA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14) by MN7PR11MB215295.namprd11.prod.outlook.com
 (2603:10b6:208:5ee::24) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 10:35:05 +0000
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080]) by SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 10:35:05 +0000
From: Harish.Sadineni@windriver.com
To: openembedded-devel@lists.openembedded.org
Cc: SunilKumar.Dora@windriver.com, Sundeep.Kokkonda@windriver.com
Subject: [meta-oe][PATCH 6/8] bcc: Fix library resolution on riscv64
Date: Tue,  8 Dec 2026 02:34:16 -0800
Message-ID: <20261208103418.1551126-6-Harish.Sadineni@windriver.com>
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
X-MS-Office365-Filtering-Correlation-Id: b37a9976-aef5-497f-2e76-08df5516ec68
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|52116014|23010399003|376014|1800799024|11063799006|6133799003|261009223027099003|261021121427099003|3023799007|13003099007|22082099003|18002099003|260925021311599003|260925021911599003|260925022911599003|261102123227099003|56012099006|261026121527099003|261022075727099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: I7pgqws9NvgleOKPuvFKYoSGLyIGED7EoOe32vhlEikgjCj+VsfDen+r/MeZq5TntOA8itdPVSSIjUOs9n8AtHLfDyIlRDZLRB1JOLn3qx1YpY07QV7F0MyXKs3oGmx6Ao+VqIg+IipJvld6J+6E30tRm4F1TELDWlYiV+nvL6FOp96prsCXf1NeKTJoURHidmNnx+y0LkW3vh8TUE2jMOhCrOQgMyye2HNFrYjuYKmD6xDhnjMTMsRIXo/gn5u6gdrJB6NIw3GvSvw9pWPKSnjvLb0rCCTOpiVOiK/lwElqHNa61O86gsRfLQxzDfqwmDReRtZsML2TE9ZvIz/9v70DR7FqnhmbzMEVKnQfGyJVUesEc4aWNSx4UU7bwS2zB8+P3mmkgj0Gdxc7mkNIgn/+HUOAXPx1UHVSWscO0Cf9C+ipjjhqCJwyBlmwXfgzKLrS2Fqy0v+q27N1OY0WDszzRIjlTNqAZz9sSgrie9jq98Ch7Kjzai4jvc52/Wq/dIrDhRop5dlCHURkNwyEb/IoxhErbPH35HU3+VMxyMAfxYYdGp96daHLtKshSD42QKd+2vtwdvEctagOgaOPH9UCId3EijjFhQmRaWfbzeJLwFySfHdpvGNuuLeW04jr2BT94TogP1dV3QkAOUkOG/WyoRkWizmuK6lIrujZSCvo8zcqyl/lX1S7tLZKQbtKSxNqv59iztiXTGlmC1PQlkCDSIF4dXIm1+z2QQAn9ys=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB346485.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(52116014)(23010399003)(376014)(1800799024)(11063799006)(6133799003)(261009223027099003)(261021121427099003)(3023799007)(13003099007)(22082099003)(18002099003)(260925021311599003)(260925021911599003)(260925022911599003)(261102123227099003)(56012099006)(261026121527099003)(261022075727099003)(38350700014)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?g0ShUre10BBNZhxvBShqFHJ0mIFiZ/eWEChEdzHCm0+I2qyt+j9KxdYmhGSe?=
 =?us-ascii?Q?tPe0kvTVcsQuMpwyQE/6O6HyVv5e6gc8RuW6luFqWCfyx0/61WOjsfnQxkBO?=
 =?us-ascii?Q?PR6UwWAiNZPc7d2GbwuqN8ppskWaiezk88pHk1KDdNF9cplXcnMimtwygFm4?=
 =?us-ascii?Q?p0gtQbWNhs4WC2mCJfWCBwfuMdqlr2EJcYcy9G3+V9REyhjygdlCAo+g0Zs8?=
 =?us-ascii?Q?OV6lgtU088foHB+sLjOCp7WXoTAXUCK3HJJ0ntVaVSu1Q6on4pCR6LRfDLUm?=
 =?us-ascii?Q?nWlSOKpgFAXj9hKVdbJ+TwTmjTF7L4U4zIH9K1KkwwtlyRSovc97Jwyj4ift?=
 =?us-ascii?Q?/NER/zVOrkz05cFgaCL9anu3E2uBqMQ0YCGPMrqq3pvV23o32CiPbQZY9VrS?=
 =?us-ascii?Q?wF+bLbh3Lhtq6Qu9VYaeT+n1jlTi4tNSnlZZ0D45Au2i1CwSlZ4yNiKLdbzA?=
 =?us-ascii?Q?xfIjvubhs1aHhLyAXDHZiX3Q96aHJdAhtn9dfFJX7H+ez+Zf3Iwcqd7ehh0l?=
 =?us-ascii?Q?QzTJfJRgvLqJZpF8zSkyepAXsx7dYssmjWCMflYG6cVsGvJMRz+9p7UxTTvY?=
 =?us-ascii?Q?BnVNYNQqZDIxChm29OsweRvnFADyVq70wkAjElwgs+7hdahYLgdsSBNdkzDx?=
 =?us-ascii?Q?xtBIwNmrpGaD5SFtOnoAbzjGxAhpfgJPk54pUlyABpEmzGiDdwZPE+4t+dCU?=
 =?us-ascii?Q?J2ApPjAtx2lNC4VbNANv7TdqTZ8kGlHwwT+Av0aMQCvgIuH8Q5TIQESQUK2N?=
 =?us-ascii?Q?uHtvgzZseFdq25mKSTau8PF2HgSzwZVY+xiOg7V85MqvpImhNyy2QUIvYJ2l?=
 =?us-ascii?Q?xGoGaaBXQZAsHJ68xnLgRf+A8AYOp00eFPditDxZHWgFDp+QLsnBUHdBUFtl?=
 =?us-ascii?Q?TatGbkbIvmbydAogMmCYo16F0vTb10TtkdhTYp8ShNn8iTZ5PFpr4WNWPl+2?=
 =?us-ascii?Q?TNnT2gEwU1BscaqHzS/NvZx/w140IoaS9+DcED8N3nucYvbN+k707O7k6sjP?=
 =?us-ascii?Q?HVBGR7M7XHkbxi/BfE/ALcBsN3yt17e5upriaSyp3hwDl9WE5kU1VACUfnPs?=
 =?us-ascii?Q?2pSm8emnihyWF5MZ2cKIWvKc3AAkY0Bv1ks0eJXtuztIlcDI8LkhhFTnCulg?=
 =?us-ascii?Q?DU4u5XvSK4NNToUn3WL3D5+Nbxhd97erOGH/NLCaBJ/Y0Emm+diycsSkL25z?=
 =?us-ascii?Q?W4Cxksxg1tUeccGmzk6J7vlNvwdbUnIEY9yb0tJ3CzYLCMGKp7AuzuhLe1W/?=
 =?us-ascii?Q?cGKdLQ8TQaSJBsYaPMhCK0svdzfwrB/HxlKihHvtTuDsgY4dK7ioXc3pHLj2?=
 =?us-ascii?Q?RHOyuE6omfbNaBqFz1ckDcz8PLsBeOeL6i4Bkbt3c2CE2SluJNc7FxqysDu/?=
 =?us-ascii?Q?vk4esi5dqgo4OP2NZgKlUuVbOurda0rTG4QztaFaTDsMSqWJmTHNmkkHBj12?=
 =?us-ascii?Q?xcrd7ybcmQ8gmum8NrNL//uftaQUU66kkJXOWuhMDxXBaK2MHiJk2L8bVcTj?=
 =?us-ascii?Q?emgRn4nNZ8HnNAwKqGDy8i3vaCVrKYBV/EbzAzudXR1podEl7nck0ciTB4or?=
 =?us-ascii?Q?73doatpxPOJuhtRHd75nF9erd2HJBAAYWRFDiZlaawZQeNuvLQKkZkl274d4?=
 =?us-ascii?Q?tiZL1scGl/E4drevmnkBNCpcHW7D26kzgi1x/0unkwHoo+22o0QsK1X90XTv?=
 =?us-ascii?Q?+q91hxtUGZzGVRJxfwxMi+Ae6s0eaLbfRZye2/Y+LO5MKkAfATWESijwipNm?=
 =?us-ascii?Q?B9WHaoXgSeRZRCWUYfXB8xmy16+HMrg=3D?=
X-Exchange-RoutingPolicyChecked: UY+SAAmUjHJ4YmgPrR135Kf8W8LCfFZUix5Sq4STs1hdF6bU0AfRqEhOBm6cdZTxt0GgJCVCMG43G/2Rltun6caDxTBerLHxVRVwCqRCRDt48CWHdxx8tfLStmgvGecizE6acGVkotPQsxTes+bfxiEpEsZ0MxKVUBHU1H+ArX5exYedLIGB6WAKi96PZ37MWFnn4F2lKSh0GP/iIvzZzRnFn91/9n5n8Y7xJfS5XIucOxsix4R8WA7JPLwuAj/voMrM6j4Y/ogvWC9vjN+msPw0PzMtPJ6n/6E22yYDzRoZBYuiPG88cTTK0neysQksb0PN9AtOvC1V5DqsldszOw==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b37a9976-aef5-497f-2e76-08df5516ec68
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB346485.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:35:05.4581
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YP/5kp+MTOWDAPh1Xucl59Hs8smrCeO4ZBl9pcq6OmjjM+Pj0jhnp0VmAgUohdrPRd3D32oubh/AJhXdW+TlTPccd09l1g1rwyIfqHZ21gc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN7PR11MB215295
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX/XDp/WoRxcA9
 WdmXAcX3saKNzTRbKIHqbyGFLDTpr6HeZGtFznhUYDkfFyhZ9iSJd93diFcXM1rKdwDfRaqx5fs
 kDwrGf9IMJnogqjAKQ6ceNtnEFpPv1sG+u7NBwxzaVNSlgnewdeqvGU736aOYrhIi9CENUvtbHW
 iASSgzr8fKnsTmtxxvkhlBgp1EdQJkm8dsHG7Pywg+P7tX5ceNfF7312nR7GdtJ5P46lT5WzExZ
 2WULUcgliE+LFqUOrIJ3q4os4RwU3G1j7a12by9qonxoKwvWWULvrb9jfUYl6MTgpTRKYg3foMr
 8KQ7E3uxf/VD7DczvrxR03Etu1HcfU6HAzS9p++VFyicKp4dVRZvlOKb2ezi6yrxkLt1od51Qm+
 Jud0WkXcXBVz9fIpOR2Er3eR3XRbYSx2ZXSoyAOF8tYsM2k7+CXeQ+5ZsokGVyefydx2/k0XnzR
 k0DmNNwsLvf5I7qq4Jw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfXxAiZdkfRaLOr
 fF/IPsTnohmaKWiss0935f0G4FNZjv5iczEppcGgCvYRq16MgS3a6vF8tji+kYj0drjjc/Pxfy+
 O2GfXFROiJ/uAEFyvVlPcxZAbyMgBVGtcBLuTlHVVxVm6B/xrI/d
X-Proofpoint-ORIG-GUID: QYAL8sdepLWHqdes8wVR1KBE_ByoDW5P
X-Authority-Analysis: v=2.4 cv=L5aI0OT8 c=1 sm=1 tr=0 ts=6b17dd5a cx=c_pps
 a=Z/t8MQXuUKLmKunBt3LJ5A==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=klDOsUkWDRETUCZYPvoE:22 a=NEAV23lmAAAA:8
 a=t7CeM3EgAAAA:8 a=MAVMJj8EkThYqhxwJtoA:9 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-GUID: QYAL8sdepLWHqdes8wVR1KBE_ByoDW5P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 clxscore=1011 bulkscore=0
 spamscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080034
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 10:35:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134229
Content-Type: text/plain; charset="utf-8"

From: Harish Sadineni <Harish.Sadineni@windriver.com>

bcc_proc.c only treats an ld.so.cache entry as 64-bit if its ABI flag is
one it knows about, and RISC-V is not one of them. On riscv64 every
entry (flags 0x1003, "libc6,double-float") is rejected, so bcc cannot
find libraries through the ldconfig cache. This breaks:

  cc shared object resolution with the generalized function
  cc versioned shared object resolution with the generalized function
  cc resolve symbol name in external library

Upstream-Status: Submitted [https://github.com/iovisor/bcc/pull/5614]

Assisted-by: kiro-cli
Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
---
 ...cognize-RISC-V-ld.so.cache-ABI-flags.patch | 54 +++++++++++++++++++
 .../recipes-devtools/bcc/bcc_0.37.0.bb        |  1 +
 2 files changed, 55 insertions(+)
 create mode 100644 meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc/0004-cc-bcc_proc-Recognize-RISC-V-ld.so.cache-ABI-flags.patch

diff --git a/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc/0004-cc-bcc_proc-Recognize-RISC-V-ld.so.cache-ABI-flags.patch b/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc/0004-cc-bcc_proc-Recognize-RISC-V-ld.so.cache-ABI-flags.patch
new file mode 100644
index 0000000000..7bb4cc7049
--- /dev/null
+++ b/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc/0004-cc-bcc_proc-Recognize-RISC-V-ld.so.cache-ABI-flags.patch
@@ -0,0 +1,54 @@
+From 9c0adc9d503d75641cf4d55195f6d6a0c36deeda Mon Sep 17 00:00:00 2001
+From: Harish Sadineni <Harish.Sadineni@windriver.com>
+Date: Mon, 7 Dec 2026 23:59:16 -0800
+Subject: [PATCH 2/4] src/cc: Recognize RISC-V ld.so.cache ABI flags
+
+match_so_flags() only accepts a 64-bit ld.so.cache entry when its ABI
+flag is one of the known 64-bit ones. RISC-V is missing, so on riscv64
+every entry (flags 0x1003, libc6,double-float) falls through to the
+32-bit check and is rejected. As a result bcc_procutils_which_so() and
+bcc_resolve_symname() cannot find libraries such as libc via the
+ldconfig cache.
+
+Add glibc's FLAG_RISCV_FLOAT_ABI_SOFT (0x0f00) and
+FLAG_RISCV_FLOAT_ABI_DOUBLE (0x1000) to the 64-bit cases.
+
+Fixes these tests on riscv64:
+  shared object resolution with the generalized function
+  versioned shared object resolution with the generalized function
+  resolve symbol name in external library
+
+Upstream-Status: Submitted [https://github.com/iovisor/bcc/pull/5614]
+
+Assisted-by: kiro-cli
+
+Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
+---
+ src/cc/bcc_proc.c | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/src/cc/bcc_proc.c b/src/cc/bcc_proc.c
+index fe1d6c84..767177fc 100644
+--- a/src/cc/bcc_proc.c
++++ b/src/cc/bcc_proc.c
+@@ -447,6 +447,8 @@ static int load_ld_cache(const char *cache_path) {
+ #define ABI_S390_LIB64 0x0400
+ #define ABI_POWERPC_LIB64 0x0500
+ #define ABI_AARCH64_LIB64 0x0a00
++#define ABI_RISCV_FLOAT_ABI_SOFT 0x0f00
++#define ABI_RISCV_FLOAT_ABI_DOUBLE 0x1000
+ #define ABI_LARCH_FLOAT_ABI_SOFT 0x1100
+ #define ABI_LARCH_FLOAT_ABI_DOUBLE 0x1200
+ 
+@@ -461,6 +463,8 @@ static bool match_so_flags(int flags) {
+   case ABI_S390_LIB64:
+   case ABI_POWERPC_LIB64:
+   case ABI_AARCH64_LIB64:
++  case ABI_RISCV_FLOAT_ABI_SOFT:
++  case ABI_RISCV_FLOAT_ABI_DOUBLE:
+   case ABI_LARCH_FLOAT_ABI_SOFT:
+   case ABI_LARCH_FLOAT_ABI_DOUBLE:
+     return (sizeof(void *) == 8);
+-- 
+2.49.0
+
diff --git a/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb b/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb
index c247dbf676..275fc083aa 100644
--- a/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb
+++ b/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb
@@ -28,6 +28,7 @@ SRC_URI = "gitsm://github.com/iovisor/bcc;branch=master;protocol=https;lfs=0;tag
            file://ptest_wrapper.sh \
            file://0002-tests-cc-bind-UDP-socket-before-sockmap-sockhash-upd.patch \
            file://0003-cc-bpf_module_rw_engine-find-the-leaf-type-by-size.patch \
+           file://0004-cc-bcc_proc-Recognize-RISC-V-ld.so.cache-ABI-flags.patch \
            "
 
 SRCREV = "306a2819f73d9525430693e6399d58caf6e12b3b"
-- 
2.49.0

