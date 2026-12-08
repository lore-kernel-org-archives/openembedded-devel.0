Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9524.1796726111260552265
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 08 Dec 2026 02:35:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=khgqn0DE;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=68021ce63b=harish.sadineni@windriver.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B84LKWt2837735
	for <openembedded-devel@lists.openembedded.org>; Tue, 8 Dec 2026 02:35:11 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=nh6uXxx8UHdQ8cTwPyGEJq3PXacxGpXSeAVO0crcYY4=; b=
	khgqn0DEjvkhmtwhxKFaTZVFtdkRkcBM21yv15VG3kRUWpn2Wblbmel1CtQLsfOl
	kcCjUGZbys8pPQVvAmusMVQAVGS7hRTB37IlpPKsUkSF0oWQBPccqbt1WOGuiyIS
	Wn8QBOxmR+R3ZMKR2kX00FvN5FHtbrNzB8z4Gx4Lf8Si9WIu5SCUjBCbX+IAEpAh
	s/tPcp/jO8z7Fe8q8ElmYajU62oIBBuKXgkZ82JbP19Z1aETf6QOmq8Cj/Zuu89S
	yZY3oFwCJ0VAOu+JFxnte8gCxWysDFLA1ssv5dY9FB61uzQg/B+tTVYm8aKx4Qxe
	UVG4O1nBPZBQl+MQqs/6Fg==
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11020100.outbound.protection.outlook.com [52.101.193.100])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jck0j3s59-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 02:35:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fS5bIAtxzu73ffIr2Ca1y1AleFQyt0FufeYz1x5pBnVi5x7xPnLv4mlIUdsf5I9JSExGjcc0OKrhk1OLC826edWAUmcZ52g5VPbbGWSEK6TozNWkMGw4ebEkAeyDEsCAnzlihmx3/GvY5bbDBZAs1ORB4v7PlsTaBOs2cg3dg7gtfbAOateAaAKRVsyuGoiBXmWzsBJbhAT24JQoin3/zUaxvwRBTLRtsXyfjCopwip6g9M1zzJlBW41kOY/ijoG6g5SFw6z39VllPWwH/5dKbrF7SdyDGcm4lnF4s+7oP7p3kfGSJV2qo3LtwqcetOJHRr1pKFd+ZYBi8tJD7F4rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nh6uXxx8UHdQ8cTwPyGEJq3PXacxGpXSeAVO0crcYY4=;
 b=PAwn8F/cLITjI0+kRu1wqqmQeSfM/qqz8zqK+cp/WKalAw85c8BSrYD9B6OkbHJ6WTd4tMnNaaTSmcLXgGu6oj6eMDyubUEghi2AXtcZMpbeNY1eUpdlfPs7WUxaJi3PtEwAhRYTOnZM2+hB2yYR+Ur6uMf91l5m4NCEkXvM3vz7adNvUJhvh10wX9rTh/7t/Cj32Ntu79OarI18fwcOfIYR6uaAVqnZW4hCLY1Q+DNo1VCHGnWWbhth7ccDWfDtqyBlew72MS8NO9qJUHS7AQcgUx74bg+fUZOrSJ5yyeOD8GGSfFKLUvgAAEfsVyK+FGXgDQX1ruCToEV2ZbCPaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14) by MN7PR11MB215295.namprd11.prod.outlook.com
 (2603:10b6:208:5ee::24) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 10:35:09 +0000
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080]) by SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 10:35:09 +0000
From: Harish.Sadineni@windriver.com
To: openembedded-devel@lists.openembedded.org
Cc: SunilKumar.Dora@windriver.com, Sundeep.Kokkonda@windriver.com
Subject: [meta-oe][PATCH 8/8] bcc: Fix rw engine crash on riscv64
Date: Tue,  8 Dec 2026 02:34:18 -0800
Message-ID: <20261208103418.1551126-8-Harish.Sadineni@windriver.com>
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
X-MS-Office365-Filtering-Correlation-Id: 159764be-8927-4e63-3d4a-08df5516ee95
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|52116014|23010399003|376014|1800799024|11063799006|6133799003|261009223027099003|261021121427099003|261021123027099003|13003099007|22082099003|18002099003|260925021311599003|260925021911599003|260925022911599003|261102123227099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: IWfJ9KxbKGggTuR+GaHm98hmerXkYefLn8sE1pP48e9SP22qFQuWDkUlLBhoGaqQcH1HnXQmFCIi7EwezrAqzRDu6oQPBt/P7ecvRERcA4ee9UL4aDBv4c4N9M4mtRNlGONkjS5Op7WY56vTkLYkPFRTXlMH9kri3qGR/pK66emR5c3rjM8VdmLgTRv6PWg2VrOhoxcBdXvYQb1NAD2rtHzBcFNrVI5du86kbIkq7btwvY4mA4gkhCIc09uT56mpT98tsBZyRLJHTKqrFu6VdSd+lPB9AykuFOP35OwNnuOompu6CgxU1OYSxsnoX24+hjiA+pxNN2ocIYXB9Zrp6ggRHXhhj3GZ2AddaQiRK3JsJXGGNr5NilEiViIJL3teUfqDybEfrXBrjKPLFLqwqrFUIoYn8K0G+zbd4eNBtdS83KHJ8BuGtM6vLvQzJQyRO6yBo9EaOGk+4g9ljAoHytswi0uHibhZxpRHimeAHNDhwnDLwqjGaNzAtowseknM7fROy1J86SB1/H0//fMq/2jKVnT/LuZvGgM2axlXL5Kg5hZ2F34CMvlFEP68dQ3/SYBptMkY8y4+4cJ+gGolQ1y52m2Y1QB5BQxo0NoIXReeOben1VzHK5EoiczjEog0BQjzugWx2v1LK6ei7x0CyOzVoVnvDCCnKbTDuveOCz2OG8/53F2QrYjSyymOcCew7dp1IyVtC+bLQU6kRwobNq1y9BTXt2P57PWPtbhsExY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB346485.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(52116014)(23010399003)(376014)(1800799024)(11063799006)(6133799003)(261009223027099003)(261021121427099003)(261021123027099003)(13003099007)(22082099003)(18002099003)(260925021311599003)(260925021911599003)(260925022911599003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(38350700014)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3SYhrUsL7ARYGbTclyTS3d1pD2YlWp7s7J27y4K7KHRoB7XM7Yjv8PtdAoxb?=
 =?us-ascii?Q?9lFq8/9phuDSKcWlW/veF0S5oezZHuq9piFxFkGxfusWWMAhJpYnfZpqI0aZ?=
 =?us-ascii?Q?eLP0f7dokVuOBG4PnOU87+4QQKMMp4AKQ4cHgBeFroOYiuC6uQpiSRmqkl1r?=
 =?us-ascii?Q?PbD+XMppgsfe0aSDDWKs8DrqPxqcHyCZYvdP3M8pm6nXB0pSRGvA198ZbMCa?=
 =?us-ascii?Q?shu+WD9e8gMKwYlOFuo3pfQnkHwYQtuD5iwFqT+BGPAmJs495aFuOUvDBhiH?=
 =?us-ascii?Q?iTtRRdofzlA2fy2iC48a03Gs9btPg8vagJos2KYVBTPLZL79BUcizoE36FLT?=
 =?us-ascii?Q?r3tpL2rKn1dOeMWBD4F7YQ9sHRiQGIQvJVaJVXcT0jbvPwTMvEhlnj/9gkzp?=
 =?us-ascii?Q?zuSxJXIVdrf4YUf1Wks7jsajJVE6/w18YJ9JO/IV8pmLULTquN+mo2s8mauj?=
 =?us-ascii?Q?KnWPVagnlvet2Ejm4HvRIlgfpu9M/u9b9H7dIVNqX+p6KT1P1jqpeye1rqND?=
 =?us-ascii?Q?47/Ciy7BcPe4HI++TJ7MByCxYjZtIl2+JP0/EoasVsJHCbyo9+3nppUcEHPj?=
 =?us-ascii?Q?AiPxQhrtc9/85VzKrobJYhMPz7hEIbiCPfTejpu1lUP33CsqMl0jAmGNySxD?=
 =?us-ascii?Q?mQamKfK7XcY7Ll5SI3TVPhufKRnwK9mKrWhpPSuV6UYJbCYmpqeki0EdfBKW?=
 =?us-ascii?Q?dCK4KvSFIlKDW/hG2izz5QfTi7B2ktJogZm797uq/X2dgivdnumKWQemB8Sp?=
 =?us-ascii?Q?Jj7USkc5KonlSE4o1+zl4hL8PBuTarcUygcTUYJTbKRrX7Lt+7YaK589stq1?=
 =?us-ascii?Q?fpM9xRAguf5tUbXU76vqvtd/T8zQVOCWDRQ15PLCLQTFtFuv4XLujtwzvVpA?=
 =?us-ascii?Q?nSxx5Pz1nAKPQwvsR3XjNqBH/nluhAjTu/hMLj7OpJu/GXjY28GkVu50AqLg?=
 =?us-ascii?Q?ZSda5zsf8A4cfr3ujoasN1O/XB2M5el7xe/6JUetp/g8Ep/klt4JJ60PLv+s?=
 =?us-ascii?Q?d1W9ahEOVmmxmTYmQq1dyVZIZ/5G9QMhcOzGBXTLq5dtWWrxYYOrxtllGdXu?=
 =?us-ascii?Q?POMYvBwOAG1YVXyZfglvvsy2NJsW3RQiouo0wICFJKgzK3aC3E4e+j7KGiuP?=
 =?us-ascii?Q?whJl1gBfoXN0fuXKbNa9nCJ6d7yxN5sRSvQeR8Ch/vzYcmMt4G3T6yGOVjSb?=
 =?us-ascii?Q?qOtTpk//qJremhbeP2+IQLCdzVFeNo2V/EfCDy1iqFO/+6zofSa9554JWNkT?=
 =?us-ascii?Q?plQcp6fSwOi8DnFSlCQV2y64fp3R/512XCqt5gUOt06aaGI8rSzOed5z7MiH?=
 =?us-ascii?Q?TiWen5v2Qp5TK9U8lQCijfB5ayO9EmXYY8vm1dgoyQ2184McX0frbIZfc91f?=
 =?us-ascii?Q?AvMavvIh8mjbrqX+22fy8QWYQvH4aJrBt1pdQInFevR8nBpnKmwilDSFZIyR?=
 =?us-ascii?Q?/APKe2ReQy2l6et349xPY7JMhcg1I9kJipECjIo/RqMXarUmDiuV85hIMSqB?=
 =?us-ascii?Q?5cZtvnzKomAzCNw40JoIip4wNmuKANCZSWdPfbpQIl7geTDlto1HFBHy9hhP?=
 =?us-ascii?Q?XkGgxXgu5GP3HZgTDWL+fyzVNMCqBuagz+6jcG39sxhahKs8XOFMZfhKbP1/?=
 =?us-ascii?Q?VxIPOFy3lYGhl50I+FVc783BiK4cM8qRH9UtildNoR+dHyurnHYM/PqnhCYZ?=
 =?us-ascii?Q?L5jediAc9L9tMoqvop9WTAKNVkFUtScO3ZTCSXTfIXlrq689IQL1cBV4P4Ic?=
 =?us-ascii?Q?OHGTt94L23DXp/swsRUqdmmvbHCLh9s=3D?=
X-Exchange-RoutingPolicyChecked: n1aV9tLasM8t9PMJy7qmGg6HD8H9Mx6cR7GGDvPfyVD/RvUsVmTeJUCJg673rIztaj2YjQCx+HLu/ZdDYMvNdRTlK507X63YzDwYDTWMrI9UKqKhQRU4NNLACwFEABk6xT8UCZ1kqFhpxfqi8RfS+OTJwXBt3pUUbiE794cs69M9Pp6bxOk0ZKW8ZvZVTnjipo8bzYi6bwzeQXrlcUEae9jGPJ691Tpyl+lP1nzeLZVs22AysK8mcs/tBVAwih/9BsKrFsGf5sSzVi3SsdOQP3n7wZ6BRPjyYfU858dbu6omc2LIPwgHvFozf6FciuyhyB6WWopopcEzzf+FQAn61w==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 159764be-8927-4e63-3d4a-08df5516ee95
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB346485.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:35:09.1014
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gqwUqtW+blE4G2JOL7cJtdg46oVSnZQALLUa6sNqBPAuJMXUD9NlMuZhjb9RqTloCLCQybFko2CWPZKAStWhj6yB66SKNhqqchAAa+VQCQI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN7PR11MB215295
X-Proofpoint-ORIG-GUID: cv4qtVAqL1d9zaL6EzVrj2OQA6N5lzD2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX2kH8RYvrD4ft
 par82ig+r+cV1+ApPyDqwlBjWIIXiHLOPPan/bigRPjLe6F8/ghuQunwTv3FUKYbLKtgrBNf/QN
 2DzxRD7td4VoqMSBYl+pcCTMkLcKwX2Ewnen1nkUDyhdWXUVjG22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX0AP1F+WRs/km
 ZV/g8+2JtZFxtnsgb2dffeMplDh/q9zCrSfEXra8mriZVCAFSioUad7oB497vWh8UuySzO7fFr1
 RovzGE4M3FQ8pYB5HT6icFV+mRzD2gpoc2nHGNuMJWYw50IXlsT79gHp7dXAysTTrhC/w4bLVTq
 e3YXzIuD9PUfg2pRa3n4heEv0P6Pcgf2hbrrJrx3TfcXlL2ns4yestqUD/VbLXFoNAFHWjrszRV
 foRVOLQQvHpiodOBl0yZowzeBE1jX0ehzmC1CTQGlxCQefPBBthkk27pCLdiSvJciZcHfClWrAr
 /dDVn6WUi0JHrrtFXe71BSyCQng3bGtdMBN5Zzv9CeMzPLBu7GSAHfhC8WwBa99dxHmva9Lui+E
 A33b/4GVXJUScEQwYXpvAPy4MzpLyXFM5scQlXRPjQ2o+z6di3IOESRys+E9LH5TWHcUklwAv8L
 I+SBLi6VLZ2mK/ElzWQ==
X-Authority-Analysis: v=2.4 cv=XvZvqlF9 c=1 sm=1 tr=0 ts=6b17dd5e cx=c_pps
 a=bmymNe+n8fG9O7CF6YQ1pg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22 a=NEAV23lmAAAA:8
 a=t7CeM3EgAAAA:8 a=kdh1y6K6BOac0as4XdEA:9 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-GUID: cv4qtVAqL1d9zaL6EzVrj2OQA6N5lzD2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1011 suspectscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 malwarescore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 10:35:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134231
Content-Type: text/plain; charset="utf-8"

From: Harish Sadineni <Harish.Sadineni@windriver.com>

The cc ptests "test bpf table" and "test bpf percpu tables" fail on
riscv64 with SIGSEGV at the first update_value() call.

The string based BPFTable API uses the rw engine, which JIT compiles
sscanf/snprintf helpers with MCJIT. bcc does not set a code model, so
LLVM uses the riscv64 default, Small (medlow). That code model builds
the address of the format string with lui/addi, which only reaches the
low 2GB, while MCJIT maps its sections near 0x3f00000000. The truncated
pointer makes libc's __vfscanf_internal fault.

Add a patch that selects the Medium (medany) code model on riscv64.

Upstream-Status: Submitted [https://github.com/iovisor/bcc/pull/5616]

Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
---
 ..._engine-Use-the-medium-code-model-on.patch | 54 +++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc/0006-cc-bpf_module_rw_engine-Use-the-medium-code-model-on.patch

diff --git a/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc/0006-cc-bpf_module_rw_engine-Use-the-medium-code-model-on.patch b/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc/0006-cc-bpf_module_rw_engine-Use-the-medium-code-model-on.patch
new file mode 100644
index 0000000000..7c7e6457bc
--- /dev/null
+++ b/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc/0006-cc-bpf_module_rw_engine-Use-the-medium-code-model-on.patch
@@ -0,0 +1,54 @@
+From af38984387636eb8b903316d71a3b14242be4f01 Mon Sep 17 00:00:00 2001
+From: Harish Sadineni <Harish.Sadineni@windriver.com>
+Date: Tue, 8 Dec 2026 00:17:54 -0800
+Subject: [PATCH 4/4] src/cc: Use the medium code model on riscv64
+
+On riscv64 the string based BPFTable API (update_value(), get_value()
+and remove_value() with string arguments) crashes with SIGSEGV in
+__vfscanf_internal.
+
+The rw engine JIT compiles the key/leaf sscanf and snprintf helpers
+with MCJIT. finalize_rw() does not set a code model, so LLVM uses the
+riscv64 default, Small (medlow). That code model builds the address of
+the format string with lui/addi, which only reaches the low 2GB of the
+address space. MCJIT maps its sections near 0x3f00000000, so lui
+sign-extends the low 32 bits and the helper passes libc a pointer such
+as 0xffffffffa966e000 instead of 0x3fa966e000. Other architectures are
+not affected because LLVM already picks a large code model for JIT
+there.
+
+Use the Medium (medany) code model on riscv64, which addresses the
+format strings PC-relative.
+
+Fixes these tests on riscv64:
+  test bpf table
+  test bpf percpu tables
+
+Upstream-Status: Submitted [https://github.com/iovisor/bcc/pull/5616]
+
+Assisted-by: kiro-cli
+Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
+---
+ src/cc/bpf_module_rw_engine.cc | 6 ++++++
+ 1 file changed, 6 insertions(+)
+
+diff --git a/src/cc/bpf_module_rw_engine.cc b/src/cc/bpf_module_rw_engine.cc
+index 4ff55f94..675041df 100644
+--- a/src/cc/bpf_module_rw_engine.cc
++++ b/src/cc/bpf_module_rw_engine.cc
+@@ -421,6 +421,12 @@ unique_ptr<ExecutionEngine> BPFModule::finalize_rw(unique_ptr<Module> m) {
+   builder.setErrorStr(&err);
+ #if LLVM_VERSION_MAJOR <= 11
+   builder.setUseOrcMCJITReplacement(false);
++#endif
++#if defined(__riscv) && __riscv_xlen == 64
++  // LLVM's default code model on riscv64 is Small (medlow), which builds
++  // addresses with lui/addi and needs them in the low 2GB. MCJIT maps its
++  // sections well above that, so use Medium (medany, PC-relative) instead.
++  builder.setCodeModel(CodeModel::Medium);
+ #endif
+   auto engine = unique_ptr<ExecutionEngine>(builder.create());
+   if (!engine)
+-- 
+2.49.0
+
-- 
2.49.0

