Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9521.1796726103369190394
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 08 Dec 2026 02:35:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=QIlvlisp;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=68021ce63b=harish.sadineni@windriver.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B89lHXD2951408
	for <openembedded-devel@lists.openembedded.org>; Tue, 8 Dec 2026 02:35:03 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=3X3Ymr8eK587yfvU0ZPr8oPE98LsUgoryCbOrkxMAnc=; b=
	QIlvlispbzKyCbhANatgqKhxkggkXdIdD6LtfIlvp805Nmf2viXzXMVCnSQ35Ifl
	bYSYEfjwCWUaM+z89LcZGAedN9jVW4z4brJ2RmmHoTMNz7fANYVeShPNuzquXl1v
	KWd6i6ZvgYtUY3bfBu5cD3fAwhCCTD6B6w5uEWaoCOADV6wWwSUT6b0mkwdkHa7E
	ZbO/GVVdBH7zWVMvbjcYB38UdyP/rGMgR6JmOO9xkiVyMX/unTlJULISRGkhESaz
	aylF743ltv4t+3hXzwnWxoCMcVOV4eiiThrgyEJNLdkxcug8W+Zc7MqEyw6hQnUO
	/E4dbeodRmgPF43/PoCNnQ==
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11020121.outbound.protection.outlook.com [52.101.193.121])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jces53yvj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 02:35:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qzif2L0MkcAlo9+nCg4jkakCxhfC7WyvBxs2h7CmLoG/JmuBSiEd75OOJojTyby3moGzQKzBhcQPQTVS/fX6aeNamuh1QuItwqoNc+SibD1AQuoby7I+cmB1/Ti4WR5jJnYqls+fGS0USAyCMrW4Uv4NEyTCNHfEfsD4VmK6eyF1Tt+z9dIe1DFvGTSW7UguoQ11lViDZ1AWElVyUyPaYAHCYIPplS9a4GCuzVbhRr7z4y7jrhqvV5ow48iZPnA76ffvnjTCtZZxYgNkNmX+TFd5jgvZ6nGDAGx5K37unVk4Ofdx0qmPhaIRBjl9KmSxdO9ketoUxkliVUMTsF3KCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3X3Ymr8eK587yfvU0ZPr8oPE98LsUgoryCbOrkxMAnc=;
 b=VpTcKOg+Qj2qWJi3s9XbfVReowdyn84h4zM3clXl6oSnEx401DEGaDp6lW4ixmK0IQM6XMwyl7xa5oUt80PRdqsLBuutfo75DmP/LeJXcMI8G48VjX0/5BnrdCjOLZFQ2jou197NgTVXCIMaVNcBpBNlI0SCEZ/VwVWeqRzn8ETjiJ25k21CUMW1nrfNGTr0aYklbMzXKtCXKSXY/aB7SyucJHPHTQMCn07B2k2lQETWgP4pLaHwi6AZNSIHv6Q6J5oSCLpR16T/SzlxDYTvQC0SfrLTw6EtYBdLAnDb+q+stWb5d8B67FP+TegZPR75rZjYh7VdqAfofSPCSwajpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14) by MN7PR11MB215295.namprd11.prod.outlook.com
 (2603:10b6:208:5ee::24) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 10:35:01 +0000
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080]) by SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 10:35:01 +0000
From: Harish.Sadineni@windriver.com
To: openembedded-devel@lists.openembedded.org
Cc: SunilKumar.Dora@windriver.com, Sundeep.Kokkonda@windriver.com
Subject: [meta-oe][PATCH 4/8] bcc: Add python3-pyelftools to RDEPENDS
Date: Tue,  8 Dec 2026 02:34:14 -0800
Message-ID: <20261208103418.1551126-4-Harish.Sadineni@windriver.com>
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
X-MS-Office365-Filtering-Correlation-Id: 5b9c1248-cf6d-448a-81b5-08df5516e9fe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|52116014|23010399003|376014|1800799024|11063799006|5023799004|6133799003|261009223027099003|261021121427099003|261021123027099003|3023799007|22082099003|18002099003|261102123227099003|56012099006|261026140227099003|261022105027099003|261022115727099003|261022075727099003|261028144727099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: 7zZf0MJnpbNUcaiwSTCX8ZmSYahBV9xfUSf/bLDUxDvNCdCmqgKgj7PXZgDcswffTSNFBLZ6Q6pTMVofn07msclIms1yr0AfGvS0J4LUBTexbXLIakCWmxxPHR60lCAS87mt4WiopqP9IMucQHKpFOSt0LGxy+11Aj0V28j5lfakj2N82CB8ryM0ueV5qsbZPO6t51JLMh76noJim1cmAh52U+i6xX4FhYHZwbcC1LWybg4CaGD4mOnUDWrHRhmGY9qnHqFPAQEswgUg6D74jlDj/3drGl1PBCcbCDF5lHTaYNVa1QtQe8uXuL8tLNji9zMi8SVCIZFy7CqG6Zj9meuTJs6wMgiC7NoRVdEk134RAEgURa5dwu4cj6MLR7TFuXQWfSFmx/EcYjGEaZ8dT6xgOnbGafCkTf7xjHqG3an/pCXCrw1tx2nDHySvRmPFla/KdJaHeeTg4NStgG0YfHyq9NeQG/F+HHBo8g/w7rK/8kGZHLhBwpxxLXd0DdePoGza4uhEkTE7BWo6db8upEDSbrC7H+tNveUJwHKAenSV5tmCwcHMF66qlEqxqkw1OrUubD/FS34CdkPWanqyyPa8414vJ/npl7JKBSMt88ej/BELuqzZhajxJddGpfMONfLUvTlgrjQ71RjQKBOmx5ECGcaQhz4C1WdVtNIZ+GIcZFGVgtiB14GNTEOF+pkLjgmV8OURMd51T7OcwVnZYPOo75OTsa9iMpROkx0D82o=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB346485.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(52116014)(23010399003)(376014)(1800799024)(11063799006)(5023799004)(6133799003)(261009223027099003)(261021121427099003)(261021123027099003)(3023799007)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026140227099003)(261022105027099003)(261022115727099003)(261022075727099003)(261028144727099003)(38350700014)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?e+11OXIthH2VSH1euqY9E5/dxdJyrReSSnjOPYW+xEzH0rwstyqmhUUJyU8u?=
 =?us-ascii?Q?hveprdNZ98TafdoWlVE+jjrz6elUa77NC/EUgUSeTSSqzJovHoRLzDrno1s9?=
 =?us-ascii?Q?HHDg8gL390hweB2ZaeQRVQKsN1DfEZLnkmiKALQsjcFBsoTAyMPp6fiFZc/+?=
 =?us-ascii?Q?3NzxfgL/GyfTSMmM7KdM9gU8XMSYv+tReG368kggP2I0LI4lI6x3buhxu+oB?=
 =?us-ascii?Q?RaxkVjxKgi/erKgxfL3VVOJ6Q+t0C0mfOruGLNk3Agoxut2/6pQTY8of6iQk?=
 =?us-ascii?Q?siNB85RPYRLdgeunvizavs9sEm0zwZwUShqpyZ8BQJatyLAbOtuNUsLwXrK3?=
 =?us-ascii?Q?IhJA6ozyzqu7l7ZFX5g0w83dyxylA9bn4OdX86fg+FYdcUd17wJTr1aapClp?=
 =?us-ascii?Q?40Bfyrr/bIDXW2PRwLa9wqUehTaqdkeIYgTjXkWkTTxS1wZFcRAmvvWf/fqy?=
 =?us-ascii?Q?BeGOOWaZGvlDoIjPvY0vanHmxYcnSA4y06E3tVoJZxDXl6E5BHIt6HlWSCwV?=
 =?us-ascii?Q?8YEhp/gf1lZMhmKJA9O0U8GCZFhFXKfnARBiHE6/zWXL4W0X7jw8XKYIWej+?=
 =?us-ascii?Q?3jNSrRAL+QxJYuLpdRCsvLOCAwsZcT+M9z7gUte+fFSnRJYAdz3Ckx3CSzCD?=
 =?us-ascii?Q?7urCegPHoOJ44W9nikTtRSamJQRBEBjT08p05lDWDB9E59Q8nfXrVxHmYlbd?=
 =?us-ascii?Q?YVGr9tfq3UaS/SD8vKx7MWRjYMVWj8yR6BQ7i5zoz8V5iNZa6ZfbSHVQZ3eX?=
 =?us-ascii?Q?7qQUJoL2Ujjak+WcaxOFBhEvgeWd8AsxRayeQ3QER3xaKljsw6KSfnME9U/n?=
 =?us-ascii?Q?qJrmqcU9y5vA+ZRomNI3T4bYyjBa04nqjQNv5UKn3ZRUkFPApEj0/wWex3DF?=
 =?us-ascii?Q?GUlwcjHqa0YoS4o9xVNqp23B2g5vlgv58a3JyiJW1/b/hD+DJNEda2ukjYzd?=
 =?us-ascii?Q?iOllwZhDEyjH65OIAVpTo2bbF+DTeWNo2kEv09AlNMhwgXdMocddU6Fj3yWy?=
 =?us-ascii?Q?cR/KV2Yfiu+UmLDp/0itrmc+OTiVgp7P40E8sK9iIYDrswlhdmoA7WpgbMnc?=
 =?us-ascii?Q?iXc+aoabttKg3U8KW7Aky9aQ9K7w0fG8uSWkLTlTzHQXgJC6PP0wnl6VFgWd?=
 =?us-ascii?Q?rdinF+dD1OhX2VLvYQLmhKZE9xE+JiJEj77SifOgih85WvgzYSvSgRzeNAMm?=
 =?us-ascii?Q?FobmUGBQORpEhwt+9ymEnFpy8WgwHdUCn7Czby7yfACaU/tS8t1evWskhvNq?=
 =?us-ascii?Q?TuRp5paSifiHkmiLKcETyFc4L3tVzeirNpfQxaoMNcYxaFJHU1DVjI0QBfsp?=
 =?us-ascii?Q?CXm/e5A1nswIX0ZQoKGlPsVqq/VMs/ssXe/UZtzJyov8T8wP7iWyiFBk/VCe?=
 =?us-ascii?Q?FnRiTNtSVayXmdnCCWY2RvWNw6lofCgktwuAJ3Iupe1LqcUiIrz1TB3LMvEd?=
 =?us-ascii?Q?FxvmtcHowlE0JkZbY2TubocJHMvlQUe2ncuBTg8w0bOJV76DDEdfuWEmdz+c?=
 =?us-ascii?Q?p+zSpFEwzfawh06N4lOWnZX29svSZmm3J5TyRZficewhXJyjtxU5COF1MK2f?=
 =?us-ascii?Q?h9/jDECbSC/8Fo/86D3ugan6Ahio092zbMDE0BobulPpYl7E5B5r+pTL+Pjg?=
 =?us-ascii?Q?hlXCxeU/R5vGU1Bvb4+FnU2AS9UCbwdjbEbXUejEK/K902w7zTAAhowb3WSu?=
 =?us-ascii?Q?gX/JtPQExUhAMiRLI73WcM38Woxlsr08JAFhsD0wrzoMmxX4Apa3i7d/0e6m?=
 =?us-ascii?Q?+6bLWo6As1jg1gs5WNEt7gkCBi5qPC4=3D?=
X-Exchange-RoutingPolicyChecked: EzaMPmQlXQvON8qoX/2q1WZHHI3YVSeX/uhvVwaX9BHrdXUuVbMgOGeZCXo/CuUDBvwZeLVm5l7yejKMqZZ3rlayLqHxDaCzBwkGYA0aBZ0xf4DfX4Qm0pSMgu6ESYXfubiIVvhjAE0KupCbNrwWaRlm0g3DO4WzhSowPG9gyRJQ9lyIqpYL+2ozBua5Kz4plrFLtM/usD2PNARg9ieo/fXAz3AflL/NHAd7y/TqlBPaNee6oFg5VOeLsNABFUYso+Eo+I6sclE82Th9G0pbO5tghEMQg/N9xLgJlfiaoVBDkZmJ5G7IOdnDXVJLnpXm3F64ztmPxxT/OXW1wY0JeA==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b9c1248-cf6d-448a-81b5-08df5516e9fe
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB346485.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:35:01.4139
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: icYbQsS4WC110RvsdRxWSYYp2chhf47uaL5dvni2unZwduK0MVeqszt5GPltkKmh9yIZxa6XVbR0fd1L0yOkPy0zM0SMLi1C2szSNtBOqz4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN7PR11MB215295
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX4TGZ8Xrg88eU
 Rpf/YupWtdAEVMLG5Pbrza5UbiWDfhbssUQFFKrMayYPbuOMsvOl5kevjef+OUK3CfJSfKA3t1K
 oAx6QKDqqbMRh30vHIcwmMSZnLUbVI58LA7ULW7+Y9Ubkq2bCymu
X-Proofpoint-ORIG-GUID: 6vIkK0kbbOYuwXe0pDIQJmXh-W7DMXJr
X-Authority-Analysis: v=2.4 cv=HJFWhYtv c=1 sm=1 tr=0 ts=6b17dd56 cx=c_pps
 a=EgIJVKDiB2rM9xu8Bbqf7A==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22 a=t7CeM3EgAAAA:8
 a=NEAV23lmAAAA:8 a=Zqpz650ZGQFs3UpnrJ8A:9 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-GUID: 6vIkK0kbbOYuwXe0pDIQJmXh-W7DMXJr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX04ZHa4r7HCuL
 mb08GO8qcSHmpAVOtd+bUj+fo04Y+jq8HrB3zAIg+M9J7mtMiy4WyPa9wltLh5LczTWjnReD2ok
 N3fW81G9TH4Aux5nT272lRl1cDBaL4WZgNWLfSro/6uspFdvUUCuupZ0cu/bl8N3L1bVWDpxXEN
 Q4A57N8prf4LnEaJoXINl2sn8kSQ7CF3RRTXRpGeirh8QmXdRlAbPs91+094qAjcVqQpQZqdH7x
 44eh1Te8QxfMgOa4cCJvug9104rt6HluAjY/IgkXd6hMkBfNYLc3gWOwT+06AWKCPHuI/F+aTLo
 bLZgw60A7yY7h3XfzY4H72ZaAmI8oQcqFGmSs82OBnRKrV4zx0m+4Fc3hsdJHzsrGeaWFVefyqz
 2Phx7215kwKO2PomACGpwU114hxHkWe92SkgcT/ADEgoKxWs6yZo/6svHobUn81D6DaIu6+nuF+
 IRfKasb47WtyD4tP5oA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 malwarescore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080034
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 10:35:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134227
Content-Type: text/plain; charset="utf-8"

From: Harish Sadineni <Harish.Sadineni@windriver.com>

tools/bashreadline.py imports elftools to look up the readline symbol in
the bash binary, but nothing pulls python3-pyelftools into the image, so
the tool fails at startup:

  ModuleNotFoundError: No module named 'elftools'

This also shows up as test_bashreadline failing in py_test_tools_smoke.

Assisted-by: kiro-cli
Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
---
 .../meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb b/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb
index 3301e23f22..68516aa247 100644
--- a/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb
+++ b/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb
@@ -16,7 +16,7 @@ DEPENDS += "bison-native \
             xz \
             "
 
-RDEPENDS:${PN} += "bash python3 python3-core python3-setuptools xz"
+RDEPENDS:${PN} += "bash python3 python3-core python3-pyelftools python3-setuptools xz"
 RDEPENDS:${PN}-ptest = "kernel-devsrc packagegroup-core-buildessential cmake bash python3 python3-netaddr python3-pyroute2"
 
 SRC_URI = "gitsm://github.com/iovisor/bcc;branch=master;protocol=https;lfs=0;tag=v${PV} \
-- 
2.49.0

