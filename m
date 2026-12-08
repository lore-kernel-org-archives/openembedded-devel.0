Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9712.1796726106093236779
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 08 Dec 2026 02:35:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=fnsmnMcB;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=68021ce63b=harish.sadineni@windriver.com)
Received: from pps.filterd (m0250811.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B84vT142668883
	for <openembedded-devel@lists.openembedded.org>; Tue, 8 Dec 2026 10:35:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=0Pt9eQLcLyRkLmBUoq2R9YsMFj8azRmRzjMwzAdqy9w=; b=
	fnsmnMcBbOt70St9V7G8L72bDU0UAhGLwuZrZ1BA0VhQmawelgIYL65+51rgcMhR
	KWl5mUprmFcVC9KRjsVilU5ADeAbLSsrcv6nxJ3fqBhPbBkAG+AA/pf+d9SOpVU6
	VY1eZVZTaN3K3NsHC17rT9ITL3YZ5j69CJzKRsjdrKLwBSgsdlBzO/paU7HKr2+s
	fDJOMhR5bv+ZoTplJqQL/bCnCWdfUAxtq2mmc5gvOr/hWruoU2qcQaRe06AyBXTA
	kOSRGAfYrpx885mFWmnLSQ89IUn5LwYh7WVZvuK55gdIPvHsk2z3xOGfw0FnswN8
	vFhXa5pNgBoIq3FJLXV3qQ==
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11020074.outbound.protection.outlook.com [52.101.193.74])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jc7tvv8gv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 10:35:04 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Gwh6S9Ku7eKAJvTA0NFjEmWjK4vJPo1gIC4gsf1GWSeVoMA/xt9jLKrcoDchOdAOZ2Cbj+4G0/PS+aqswit+oM5wOF4UW9pi23okJXfr/VBZA6DB9RcaPnRzsOQjooPiayZWSW5BIw/aVuwhQSbMxZrPltrjV5KuSpOiBIroqXNfc4U1BjD0PsyveH+GsojKtFhsRvkry2JlHMEsaoDEE1dMCQALxTMk30lZtHlp4OHYYsWbpWOwnxNfiNk7m4CmVu6BER66JBYx5IGHxGariUwUt10ncrovoYEyCyrnbTjysQLvJDXr95mv511+WAbdMvxO6N7ij71Nibx1+iAUJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0Pt9eQLcLyRkLmBUoq2R9YsMFj8azRmRzjMwzAdqy9w=;
 b=dXz8VCk/jJDQLyspFCLdnkTNF3hFc9G8R29FcAl/npIh4ZBc4Q2A219GFNRhtsTQC7mv1JsyYGV5y2q2qXdBQ5rIRoIoYa9y1/dZExdAVUEM9NCmtD7JYRTuasJ64PdIUW80d9iZ1/XzZE5o+yW4k5YvHW/IAzr2p4BVw1PnKFa1OhvCDLukPGsQNrmL106HHp4cw0nGNHyPl7rYVN7tvNGmJFSvQDEOQQKfhgJZZVoC2YmyHsPFNMWkEZnTQK7oV98VCPwsMYkNcuFCi8ITMzSpcnpMueSIQBXRrxbZrrfRTNZzzZPjGucAC7W8brynEI6zjH67sYK96AGUGXqOxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14) by MN7PR11MB215295.namprd11.prod.outlook.com
 (2603:10b6:208:5ee::24) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 10:35:03 +0000
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080]) by SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 10:35:03 +0000
From: Harish.Sadineni@windriver.com
To: openembedded-devel@lists.openembedded.org
Cc: SunilKumar.Dora@windriver.com, Sundeep.Kokkonda@windriver.com
Subject: [meta-oe][PATCH 5/8] bcc: Fix map key/leaf printing and parsing with clang 20 and newer
Date: Tue,  8 Dec 2026 02:34:15 -0800
Message-ID: <20261208103418.1551126-5-Harish.Sadineni@windriver.com>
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
X-MS-Office365-Filtering-Correlation-Id: 579efc76-47cd-4263-e53e-08df5516eb53
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|52116014|23010399003|376014|1800799024|11063799006|5023799004|6133799003|261009223027099003|261021121427099003|3023799007|13003099007|22082099003|18002099003|260925021311599003|260925021911599003|260925022911599003|261102123227099003|56012099006|261026140227099003|261022105027099003|261022075727099003|261028144727099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: 61I8JfFkm/rUEc7ovxxGLWE0twm5KpL9alVuA924MsqsNav/OYMdufS3PDPdepLoVV+l51/Pk/a9O7Fnzm+muQenJVFMM313PkChwMln9kPWOc+VV6xRUzXD7tcUnfKUNTygrf5lTVQai7CW4zgWpotzuc9TBc28u09TRwqxIlM74ilEefCc4C1k9kVxZJl94XrFWH+B6BoouIy52y3U2HbLo3FQYhIUtKj6aQ3Z+qxpMu8JcGn3LkSNgQRHeQOeHQ4QTsH1XzcKHBVf1A5dMTofUbdggy8bYmb+coX7js2O/J8ctMUW60sAkwzbRMlzb5e0QW0QqsW2/s049REevYamyH8sEjj0ZMtC/2cmUkeVj73lSzDrENOC3H1P36m6Sh3CpEp2Mn2qUu1UCanQejhEuppr2p5NPMEJIlmgu396XOGtdtj9lNkDPeB6D2ayeb+RAlyyjC5fP82oP8WYwABzUs1u77tJh3kI/y5P6/BI0qGvmCWynGmhj6IKddERTYn6NP7TSix5QLYlhToLZ0/uO1yte/gwr72b6q0S+ZxbciYEoReXmw96be1QphUOtuRAEoz5Zz2Vso8xXarOqKQ8P3MFe/tFijGUfPm4AwEHoIJEs6h6ukEBHHzAa/hu3RKQ1ZeI6Nv10PmR6p8GBHJRGpYO3k0hVJ5F1aQl7vddSstuxrQn0bcTJdftgqofTR80Xay5P/bzU/8DdE56hKif/Tv3kvXxenqzHmlnSGg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB346485.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(52116014)(23010399003)(376014)(1800799024)(11063799006)(5023799004)(6133799003)(261009223027099003)(261021121427099003)(3023799007)(13003099007)(22082099003)(18002099003)(260925021311599003)(260925021911599003)(260925022911599003)(261102123227099003)(56012099006)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(38350700014)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?48qLxIxok02QNuwqBYptfncdvSovZxy1lERIvagl1gRQHmTXuwpkoC3fdPN9?=
 =?us-ascii?Q?qz3UZv9or4HXyT3VjDd8s0dKR5YKLHKH0l1lr+PUvetG+axJGCeRJfFmA2FG?=
 =?us-ascii?Q?bF+vMpjOKU+geDrrL+AUq+HfKMLhAgynmcuwvz6iwy9Ru68lqs2Eky5f7tKM?=
 =?us-ascii?Q?BkIb2VR+/UxSMwSUtEDxMcAa3EO607Tj63EMNTLZRcQyHF4E4SHNAWQDT0oV?=
 =?us-ascii?Q?4PRdWzW/Lu+B2vMQhCwS7Op0K2Syym/burpbY1SE/Rx5ZSQPiiua/791odbM?=
 =?us-ascii?Q?sGX/IFGAK3FcfqREgFnG3+dMePYOHDiY3tlOutuaRTZStFC+sjhJnzA5BcJ3?=
 =?us-ascii?Q?yUAhDs+jG2O5EaZydQUg2rENFmsxvrpK2und8udiHi2PjqGEO3PLiGaeF3A4?=
 =?us-ascii?Q?AKPH+pMvuh4VkovuVMbMzmJtt33RrmrjzFgIhQv/UATF+uD0Ztz7WuV9X+rp?=
 =?us-ascii?Q?SdSShu84EL2/3TCrvm3uRRqyX+Pw/reas6bAsbL1W3pA/XLy7+4SXIa37OV1?=
 =?us-ascii?Q?Br8gDZJG2/OSvsP2W+M41C7OMmU67DVPIgiQzacANaxul6gcl7Qg7TbI5wF5?=
 =?us-ascii?Q?v68pUJ3rD31GOOZYzeFTeKdMas+nz6R/DV+pj2+Q2ypkplgomR3TvgsUjlDI?=
 =?us-ascii?Q?00cZnXvmKcIwMTtLvEnbFx5DKYBjR90hWvFdVrvaIsdzSm5csO/J6Hf+B+Vd?=
 =?us-ascii?Q?khjn/AFAPSnu/wY1Lo4sp9apqUE7h6CHiRVLfxREABsIGCVALbxof7XUcXZE?=
 =?us-ascii?Q?8VC9kZRC4eBVXmPzj/ifn7cdXxVe/LjfzQj2AneH30ydKkkAXGkm9wvqpsAW?=
 =?us-ascii?Q?AAjQy+Ep6vkJMBGNIl7uVN8UqTxT+u9+PvLytRILPjbSCOa4oQJ24vRKIoEW?=
 =?us-ascii?Q?FD+zoyRfwR7f9NhuOD/XzK/1YF3rPkk8cpGddu5uGkPj3MjpLIqWGvyCyClh?=
 =?us-ascii?Q?Og945touPnmmccZ0Yea9TQE1Fk0MtW3DO2SfIe6vB/23CPFaWf+3e1N6sLNE?=
 =?us-ascii?Q?3vygJs55xPWaGdqJgb7g6+eeDOnO0m7y0utyXX8RHuO8XtgyO/E0DAf7+eZz?=
 =?us-ascii?Q?3Te1TQm2mOwc9uZkZDIDxbc4AXxOIaIlBjS1Hs+Kr8u5d/Z0S0mQptcCdUV9?=
 =?us-ascii?Q?P3uYhWc7bY21T/KsSYQxs3xRAzVWxrcQkSDAAta93KcYnJzPj3Ao+fQTyja8?=
 =?us-ascii?Q?UshBAGkU4vsLtV/29Z6d7JUw9MM4e04z7ZZYCQbXwOVSttDAC/6WK/1shoQK?=
 =?us-ascii?Q?6B/5SGk1IQTLfH7xZPNlahOWlLzxSAbjUqt82uWgQaVQ6nldYzdyuvhGvAlF?=
 =?us-ascii?Q?rQZsUPpVjsHU0ML3fFuzuenlueyuipZsQ3c2aJgpWZfZJ2c1j/CJHxNOZAa4?=
 =?us-ascii?Q?SsZk48uOCds/LF4RMDr0UpFjV3+9dDc9cOyucCCBG2v/0//X7WM5aLg5m0BH?=
 =?us-ascii?Q?mNcSx36cIxzBq8ESmqTj46Cb2HRBI2r4kUBc9eI8FUXqTswBOdCNi35FhN8v?=
 =?us-ascii?Q?Vm7hI3cDdAwCNRT0Ysza1nnRCrVTw//xDQCK+GGmFegTgVAtuka1cdU80Rbi?=
 =?us-ascii?Q?OW0GRO214eSIh17v2Gqcd6fSb1J/WSGsvFiUHli3dQPPVMCpiky1wRiHQDrq?=
 =?us-ascii?Q?PjOtNWGCTu7wkpM2KPVfolWf7f5a30gmDfMvKElPxGHV7IcpTcADawG5yDix?=
 =?us-ascii?Q?PZhwiJ9pqhuV0A4Un+MIZ/shnp/aoefUMBZjoHY4etHoit960FapijtdXRaS?=
 =?us-ascii?Q?bi/4QLsdiA/iy0EQ4fOY4pv6WdzvfPY=3D?=
X-Exchange-RoutingPolicyChecked: AneYV/DUurZMi30sY4oahzdB4iOaXfAakLzJ271ReFT6iycJPFo8fdWICdQa006oweG5LZ7DiotuGTkCbWGjjqF4LJIaUqyKVYD7QufDiJjBBC1Y/RsaTU+MquMEPJ5ze8tRVJ2y8DtWEzWbmky1TXFH5t4IKpdZURj9/bqvAh6j9WsWbALF8wr0qWIkzNJDBJqaMFKhN/VAGP+vV2YPknpiCdja+fTtJ2jYVuSWqn6GFd+B1X5b0UIRARjFnE9YA50uHcy1tozvyjKHX9bAWhQ+Zu8J/7On78lFSBrE/0i8AmVTp2IbP6DiYuD/8454unLTpPhGJ8ckfvaBG4aKwg==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 579efc76-47cd-4263-e53e-08df5516eb53
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB346485.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:35:03.6462
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ov0ry1ZLSoMW5QSVoOvAR9KnjHde98nAqffVtMweeSxce848RGHTI/jRGhOi+otGDl+LS0V7vmsxQCsD1f8LLkhef/Is2+StrAk2OpAePNc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN7PR11MB215295
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX75p7DlQXI10W
 3TTgXCMZp6Lxip5tSyKIjK6cz70sMsbO1YtwuvIRh8Wur+w20vLc/okg173gvx0uobQxArz84XC
 vkWxdJXqRDQHuAn77mx/AQn+iarqC1MiZH6fRfBXWCpaKMGKMId3xmKvZjH1TvtLzpQ5FMSzJ3/
 W14VfXctqrFFyaMV9SZUBOUGbgnCTKWHIvhEYNby0wjvlnrEG+126p9SCCc+aprIy2TI9A719br
 2c4jSuSO0uJ3KQpslosAFyofLth8p8mqydtB553yToPAwfkvZ6oBQD8BXuqmRfAkqehCT+6xD4Q
 naOxodvT58upDXTPSn7kasD+weRqMXrJ+z/61195biFHy7K2+3JjOsf/0nG/gCX2S/UpnNVGoo1
 4PgflzC8+zxLXiQnbX6QJJvDH9ZTl5VSAHWPrcsWBfxpX+GkohAtG27vB//lQwR29U9q/Sxnuwm
 KnVcsMg8FtnAKQwRnNA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX48EBCGbJs7vh
 3hGfVQ93oVav3QP5TDGRBW7R8gr8Jmb0w7Mcb5jxPb05q6yOFU0VptkWG4CcThojLsiXRrvIYaK
 2ZAjSxAnuaxL4HGLKNTnCrZ36O7il3LaZWA8bN6diYmKTdjQJl2W
X-Proofpoint-ORIG-GUID: nSGBw_9O4uuui_UU5DWuxqi8PxsYO0GT
X-Authority-Analysis: v=2.4 cv=L5aI0OT8 c=1 sm=1 tr=0 ts=6b17dd59 cx=c_pps
 a=1AroyRkDHmFDIQmzFtfJ8w==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=klDOsUkWDRETUCZYPvoE:22 a=NEAV23lmAAAA:8
 a=t7CeM3EgAAAA:8 a=1pYnTtfP7sLNziEyB6oA:9 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-GUID: nSGBw_9O4uuui_UU5DWuxqi8PxsYO0GT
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
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 10:35:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134228
Content-Type: text/plain; charset="utf-8"

From: Harish Sadineni <Harish.Sadineni@windriver.com>

bcc's rw engine generates the code that converts map keys and leaves to
and from text, using the LLVM IR type of the map's global variable. It
assumes the leaf is element 1 of that struct.

Since clang 20, clang emits zero-initialized padding as explicit fields,
so with an int key and an 8-byte aligned leaf, element 1 is a [4 x i8]
padding field. The leaf is then printed as a char string and only its
first field is parsed back. This makes "cc test bpf percpu tables" fail
in the cc ptests, and test_sscanf fail in py_test_clang:

  AssertionError: 0 != 3

Add a patch that finds the leaf type by its size instead

Upstream-Status: Submitted [https://github.com/iovisor/bcc/pull/5613]

Assisted-by: kiro-cli
Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
---
 ...rw_engine-find-the-leaf-type-by-size.patch | 78 +++++++++++++++++++
 .../recipes-devtools/bcc/bcc_0.37.0.bb        |  1 +
 2 files changed, 79 insertions(+)
 create mode 100644 meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc/0003-cc-bpf_module_rw_engine-find-the-leaf-type-by-size.patch

diff --git a/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc/0003-cc-bpf_module_rw_engine-find-the-leaf-type-by-size.patch b/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc/0003-cc-bpf_module_rw_engine-find-the-leaf-type-by-size.patch
new file mode 100644
index 0000000000..01aeaa65a7
--- /dev/null
+++ b/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc/0003-cc-bpf_module_rw_engine-find-the-leaf-type-by-size.patch
@@ -0,0 +1,78 @@
+From 2c89d7756ec8c8b9683ff1b5f0e19b44b4fc35aa Mon Sep 17 00:00:00 2001
+From: Harish Sadineni <Harish.Sadineni@windriver.com>
+Date: Mon, 7 Dec 2026 22:19:31 -0800
+Subject: [PATCH 1/4] src/cc: find the leaf type by size
+
+BPFModule::annotate() takes the key and leaf types from the LLVM IR type
+of the map's global variable and assumes they are elements 0 and 1.
+
+Since clang 20, clang zero-initializes padding in C initializers and
+emits it as explicit [N x i8] fields (llvm-project commit 7a086e1b2dc0,
+"[clang][CodeGen] Zero init unspecified fields in initializers in C").
+The map globals are defined with an initializer, so with an int key and
+an 8-byte aligned leaf the global becomes:
+
+  @st = global { i32, [4 x i8], %struct.anon, ptr, ... }
+
+so elements()[1] is the padding. The generated reader and writer then
+treat the leaf as a 4-byte char string: a { u64 a; u64 b; } leaf is
+printed as "\x02" and only the first field is read back.
+
+This breaks "test bpf percpu tables" in test_libbcc and test_sscanf in
+test_clang.py.
+
+Pick the first element after the key whose allocation size equals
+table.leaf_size instead. Padding before the leaf is always smaller than
+the leaf's alignment, and therefore smaller than the leaf, so it can
+never match. Without padding the leaf is still elements()[1], and if
+nothing matches fall back to elements()[1] as before.
+
+Upstream-Status: Submitted [https://github.com/iovisor/bcc/pull/5613]
+
+AI-Generated: kiro-cli
+
+Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
+---
+ src/cc/bpf_module_rw_engine.cc | 18 ++++++++++++++++++
+ 1 file changed, 18 insertions(+)
+
+diff --git a/src/cc/bpf_module_rw_engine.cc b/src/cc/bpf_module_rw_engine.cc
+index 9db67160..4ff55f94 100644
+--- a/src/cc/bpf_module_rw_engine.cc
++++ b/src/cc/bpf_module_rw_engine.cc
+@@ -18,6 +18,7 @@
+ #include <vector>
+ 
+ #include <llvm/ExecutionEngine/MCJIT.h>
++#include <llvm/IR/DataLayout.h>
+ #include <llvm/IR/IRBuilder.h>
+ #include <llvm/Support/TargetSelect.h>
+ 
+@@ -454,7 +455,24 @@ int BPFModule::annotate() {
+       if (st) {
+         if (st->getNumElements() < 2) continue;
+         Type *key_type = st->elements()[0];
++        // Since clang 20 there can be explicit [N x i8] padding between
++        // the key and the leaf, so the leaf is not always elements()[1].
++        // Find it by size instead. Padding before the leaf is always smaller
++        // than the leaf's alignment, so it can never match leaf_size.
+         Type *leaf_type = st->elements()[1];
++        const DataLayout &DL = mod_->getDataLayout();
++        for (unsigned i = 1; i < st->getNumElements(); ++i) {
++          Type *t = st->elements()[i];
++#if LLVM_VERSION_MAJOR >= 16
++          uint64_t sz = DL.getTypeAllocSize(t).getFixedValue();
++#else
++          uint64_t sz = DL.getTypeAllocSize(t);
++#endif
++          if (sz == table.leaf_size) {
++            leaf_type = t;
++            break;
++          }
++        }
+ 
+         using std::placeholders::_1;
+         using std::placeholders::_2;
+-- 
+2.49.0
+
diff --git a/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb b/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb
index 68516aa247..c247dbf676 100644
--- a/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb
+++ b/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb
@@ -27,6 +27,7 @@ SRC_URI = "gitsm://github.com/iovisor/bcc;branch=master;protocol=https;lfs=0;tag
            file://run-ptest \
            file://ptest_wrapper.sh \
            file://0002-tests-cc-bind-UDP-socket-before-sockmap-sockhash-upd.patch \
+           file://0003-cc-bpf_module_rw_engine-find-the-leaf-type-by-size.patch \
            "
 
 SRCREV = "306a2819f73d9525430693e6399d58caf6e12b3b"
-- 
2.49.0

