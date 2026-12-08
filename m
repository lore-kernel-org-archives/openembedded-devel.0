Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9518.1796726097690576778
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 08 Dec 2026 02:34:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=ZF/QgJUE;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=68021ce63b=harish.sadineni@windriver.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JWQGt1916435
	for <openembedded-devel@lists.openembedded.org>; Tue, 8 Dec 2026 02:34:57 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=sqeGrMfCz
	vGk7GEfAcDZKI6e7cpIjs3kKvOrY8H+5nw=; b=ZF/QgJUEB5fO8q6BtgUUtUggp
	7qyyqvfjDVQNcQyGm13E8J0kv3u3ekVV7AAKR7zr8r5UlceB3+4duQSxabsxrOp2
	M9HpRVtBf+9imvUQHxagSc+H1tT/fvmZrCuqJEXzbJuE/ux12AOpiewkEaX9AbN/
	HJA/VGfRr0k9Wvtpq+Uw4gKf4JkVZc497RHYR32ZdfeAKzsFlt1+tm5cWNNRZyOD
	Skj8Ky7ySAILzsbnwQKwrkllbCJ8GYgbBhZGaaLsPvBULjI+LusOVrf/AraIfvXa
	QPR47OEDuYT0te0LiZ1D0C4LAKp0vhH4ZzAnE8AL5uOcBjk0yWJ3zXUYFUc8Q==
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11020115.outbound.protection.outlook.com [52.101.193.115])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jck0j3s3j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 02:34:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UYsdbGyLUvnZEGLoH9cXGe9aFSHPv5ul3Tg/+OX0K+IzqM3G37mW+MCrdFr4wq8wF36poluXiAzDpLOTbrpdIHRGY3WY588/izG9/o0P4vQ2hgNEsE9hqP2rA6jV2ubWvKm++9mgGUg23wDozYKY4s8xbPKF6RmiXXuBzQ2o2U2I2lyZODa/eXDyyusjZ1QRI2VO2G22T3JPSre6IRqvM9l5h7TALkWRcjc0wgBxqHlR2K/CgR6lSvjuYHjr5DA/bNhnl3czmpa9a2gTK3HSkus76Fb/vIdHTKp5TRSigmcPHmsBQNkkaSQyGNU8h4W4KZaSBGAKvRlFh5zTGSQjXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sqeGrMfCzvGk7GEfAcDZKI6e7cpIjs3kKvOrY8H+5nw=;
 b=f1+GCMFFqnJfi4/fXcO2jmFCUJhiepugVlHyyHOo6KSawBv28+2Js35dz8sVTdpejFrNZb0B8ORrpwpcVZ4+D6wTv3/0Cp03sJj6TXSdQlzYtGgcNiNJiELFD0o5ZjGTvRHUAO/Z2zw7z4yrpcPmFDpvjb2gblACETFmuCNRmI8ag2ISCfDQnJi2TButnPAY8UVKHd0yUfGkIzsoAFD3LyxJDZnfQqUfbGCHchARtE9YTEWnFZOC0qwgPstH+Vt3InVDkoCaQQPhG8FAq4KQoeFFXmSLzWM0XbLbelUUQNIg0avzbCeKl6CxrkywHIUNyhlMn+akB3dwt9pUzI9T9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14) by MN7PR11MB215295.namprd11.prod.outlook.com
 (2603:10b6:208:5ee::24) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 10:34:55 +0000
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080]) by SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 10:34:55 +0000
From: Harish.Sadineni@windriver.com
To: openembedded-devel@lists.openembedded.org
Cc: SunilKumar.Dora@windriver.com, Sundeep.Kokkonda@windriver.com
Subject: [meta-oe][PATCH 1/8] bcc: Backport fix for sock map/hash ptests on newer kernels
Date: Tue,  8 Dec 2026 02:34:11 -0800
Message-ID: <20261208103418.1551126-1-Harish.Sadineni@windriver.com>
X-Mailer: git-send-email 2.49.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4P220CA0017.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:303:115::22) To SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR11MB346485:EE_|MN7PR11MB215295:EE_
X-MS-Office365-Filtering-Correlation-Id: 5fab5d95-c38c-4d4c-5db2-08df5516e63b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|52116014|23010399003|376014|1800799024|11063799006|6133799003|261009223027099003|261021121427099003|261021123027099003|3023799007|18002099003|260925021311599003|260925021911599003|260925022911599003|261102123227099003|56012099006|261026140227099003|261022105027099003|261028144727099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: CAyyzda649qOzsTaQmv7WNQP0kDPUvRLhiD9JtLdWdoQwTKKBdBLEAbMJBuZl15OtMj93IBCYKx2YFiWDUuU+/ERkbUfuOg4w2k2NUUIi2nPdE/VKtQR24htqf0cNGBwbHZnOX6qjEdexjMC4jFgBc2KwHEIS2mFyEK1wv1hO+AP5y52yXS4mJ7h9kG5H2acWygedmDF2KM6/PaCziaTgaCWV1dUTK/mLEAqFUKhB+Z186rNElfT5Y01h/cBEoEm+61dyte2/CTbHeqiIpP1fGwWWaxpNiOAh7/qmc0/I+oub6RNqpRkhRjygtstDCDZSNLGmxUv5RYkD5bEJGwsxb+UTj/MEpFYpiXvG7amwtH4miNHLrYuWtaT3XrPjQ0pXGC/l9hoNguKE66fMW6grOnOIrReN8xsJQ6MlKQFPhWmxs7HP3QiAsMmEUn9dKpKPGd5vF7+ciUIiuh9haA/QlgbQDza3RkT8C3Vdlw2ggC4tRf8pA6ZaSoOaiikuddDSqyXP5xhy2gXBHe3B3PhZL5ycyh3TGQQeW4R6itUN2XxZ1Ya0vpEHnXm1IfEXoeRENBwSGV1uelldciKgfFrRIcXC037ESIfV+t95oQoa5sizeeLW3l1yR4lpxIqRcTN6G+rJWPqDTfc5EUImCFQI4davn0DJctHK+hbQBW2PVm78vVjiNpkP65ZX795kWu1
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB346485.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(52116014)(23010399003)(376014)(1800799024)(11063799006)(6133799003)(261009223027099003)(261021121427099003)(261021123027099003)(3023799007)(18002099003)(260925021311599003)(260925021911599003)(260925022911599003)(261102123227099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(38350700014)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?8tbtoCGuEV7IBO6gQZCjMWC++T5TkKRSR1FB0VcgWviIANw2q6o3YjvuoRfg?=
 =?us-ascii?Q?VOmhUWXwClOKZJi69AAaj/hmFr2w//4WsH6ryDC2lxOA7zoB+sgs1xxC1/r9?=
 =?us-ascii?Q?5lqWxFlm1gwFLseavd+WdQpAxLU4sxtNiHbpAJ/qYUFJJhwRSa0Mo4LOqc4f?=
 =?us-ascii?Q?nxRsKGo+t3jo9Ne26gh49CCYyX0qNEFfU2Y7q1G/uIvICKZ2r4u4315W7Wo3?=
 =?us-ascii?Q?rXQiUdM+2KzBiro6AK4USjD5T9UZp8vUTIaI9GmhtGSKtqWSFPh3wfpDk4Hb?=
 =?us-ascii?Q?X1bC17BRwtpHWnFU/F2s1aXrFu3KkzYIHtssT6t8TLXh7iWEPCPTJ7PNbcP2?=
 =?us-ascii?Q?9BU+zpxYiXmvJnEiQ3JKYJfRM09nifbU7lRkHipsnoYnsRL1seb40WpHDb5Y?=
 =?us-ascii?Q?wnYMbL4N9fQdxYjWcYs2ejlLmMNL/BDMBtlANwk/IGk84KL6N21LdPXTHHqe?=
 =?us-ascii?Q?KiAcPxA4JeIeC5aHJ7HlPg8Rh5VsmIVh9ITa5CGGBPIK0B0gp9ONIFmUjiD+?=
 =?us-ascii?Q?0nfbGk2JUVzM/vC9ZQ9odUmUsIUohb4VnmXzYZ6UFaEsLeN8PTCZvpkUnFDa?=
 =?us-ascii?Q?rywFzcjZsL+WOclbg8GPJ9DqbCmoSuFbJ6qKfe8mfAN5ftX+Nq6iZzGT/zyN?=
 =?us-ascii?Q?FYaJkJwK4/58npg83yo+GwbHnOkjxYXNTWARCFKK1CgKezHEKUX3yeXlv7uf?=
 =?us-ascii?Q?DBl6IQ+/WpRF/FT6d43Cygc7btDfYceUj13+EJlS6Dk2u0CaoFiw3xGEA9+F?=
 =?us-ascii?Q?56J7HcGthU2douX9bKFetXv1xluSMPswR7m2Z0Bdc5IR828yD2cAkbsUvwfJ?=
 =?us-ascii?Q?2pSZ2ZCY7IME37szTrtEF5/H4y60anuU6DCQa/fEd89ZlNEfw3qyDAY9V4O4?=
 =?us-ascii?Q?1zIRjtyMizYZJr2NxnBestZeyJ4eJgBV/cjYbSGm+Rrb7SXGaKt2DcG7qbGE?=
 =?us-ascii?Q?xTlCHgM8zVUIDgal8BSzK6JwKjknOW1iQFkKMvZFukc8r/cy4Lkve14fQrXq?=
 =?us-ascii?Q?Vi7t4mQ8yJ3ZqW7dmKzoesNDLcCneXIHM3cb1PYR6hcAa+eKI4XOXAVQ3MMx?=
 =?us-ascii?Q?5g6wTBI5CFijWULpm7X2lVYpG/WSWtfUaIV2gPTzk5/pWPZa59RWoyGxH6rC?=
 =?us-ascii?Q?Nq/1hbRmQzQS5dVVnUfdqXNUPwQ/Ouax6soO36y51OOHEQmeUE+rsgalVZxV?=
 =?us-ascii?Q?ah4BNaV6BFfTu21XDx/ae7LansOqmVS3VCNq8sAUXNtJBDizGOv9GtNa1YD4?=
 =?us-ascii?Q?uCVYGwGVdoC5Y04+dRXHyrkpckhJzJbh3pex9KeEnB62waVE/wNOUtQjs5J/?=
 =?us-ascii?Q?BzjsCRD0pKw/HVJcQENhvvvNmtpctnaOkOtdHuywyZFncZj+ovaqcv4VbHqr?=
 =?us-ascii?Q?vygwNrqEuDLsleLk7qamsv9lXv7or86YvAKzxAmHJDeLpldzCp7s1cmDHuyU?=
 =?us-ascii?Q?DINOgXEmQLe8pc1oOm/cQPkijevgOi2ADrUbbCrIF3GowHoUgUZNilDeHD7A?=
 =?us-ascii?Q?Qdxp5z8Y5qkHVsR6JIHyOAZQ1+KwTnNLQuBTVZ+Q2qG0cDOVjk1pdlmKk6DR?=
 =?us-ascii?Q?f0SH6w2jIor4z21WEbB3Xqm6cHcKfqJ99ocqbX5xJWgH3qFjUj5E9uyAcl8H?=
 =?us-ascii?Q?B0JSmc9PFtU7W5E9ldhRwouQ+c2h4d8GQ3OS66BbMzCpTiXeEzTn1aWQyYHP?=
 =?us-ascii?Q?gEyybIvuqnInf5N9GZQPLAbgg3+bY8UzAi4AiGfVYtky2nRc1elHBUOe2XVV?=
 =?us-ascii?Q?9RR0r13PIBTIIa2H0keR+38y+7+3qy0=3D?=
X-Exchange-RoutingPolicyChecked: nxGbtL0gb6Azh/dESP13k4FwRGhuLZUCeUMdpNSa8MS34X0Am48sDqmVOtkmJHN+ZpJSRe3pF7aEq9JJ3+l1Nnn0Udds3IpMWVUwCT8XBuUajeVpoGfrTlvfdQ4PeZmbu7O8nG9c1QAufs7BRkFv7WwFJxBPuGzwF9qU+KUeT70v4yViiG1B4I+V2pR0tWLcvnFdwn5nqotvLvGxPBdFfDWvHy0ut2lPbP6YVlOIGolTyNW+xqxVVEXxMo5TvAbDCOVtZUAxvz3bcpA33JcEzVEvsonu4KUQtsQqQgOyQgDpN/LhE1yfL9duIhVeG1di991KZnOQzf/sWKk/7p8a3A==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5fab5d95-c38c-4d4c-5db2-08df5516e63b
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB346485.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:34:55.0924
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aZx5iNyvNoWVIntRJnjN4W2Bm/pQfdM67CrsKDWjpsGj0scizIVIUPZFYmCVerTC0dEKE4S7ihPKHLZhvJ/uvaxKQ1yE9TGpDXrqL5y0P8s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN7PR11MB215295
X-Proofpoint-ORIG-GUID: 0XIGvjdVkXccZjseGxsJxbrZDukHCDSS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX6R6mKjpbSKhj
 XhU8w0AF4WKH1InUIc7RtNz+g0GIjxENY6SHj7PaS/dkClp+hlEDpfhE90Lk17poUfsrAQruhc0
 45KBY0uiJgvTY60gegmO0oCNhb7J9TLQ1CGXmYqdbRRCkpnEmHNc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX88Xwf1NiPGjJ
 vdnc8TrNRMWd+3h/Y4R03N6z4Bx4/sE6RUnfDp0OXlQc/kdszn/0oGGauJ+s9SG8zjMiQQKsPLj
 9pyGUEbg+wyEI4/WvilWXleZIMtF+obnASR0i0PjuieGjNAFp3BiNiNL1EgOcfAcs1LssOTd9OO
 09neCD+HTF0RF+pKTHhVqIStGbgzn5/m+Hl86riyjFTdCA+P7DS4RM8jxJ6lMWhYA6S2JeaZYrN
 0lpOPZm/DaYoiXTIMIiprd6f4ZWkAuvgfW+QfSYBnqnCpoBPNPQgIplqj7fIUW0nUqNxySMVp9G
 NA1gzhwomzDMDhAlLcONzk/tO7ZlLaC0zMHM8rBuctyJj+tSIR11n3PcyZLh1bSFA7vCdSuAwpE
 6l0rGz0e/zkDrcqqsRgHCwDZbEwH0UBCRs7twggVghdvRUZ9IbwxMm0znDTG8t0Rb9jpLSf8Wlg
 SCsCujc91cvI0a96X8Q==
X-Authority-Analysis: v=2.4 cv=XvZvqlF9 c=1 sm=1 tr=0 ts=6b17dd50 cx=c_pps
 a=1UxUaKSOIsEpFYfBxZ3OzQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22 a=NEAV23lmAAAA:8
 a=VwQbUJbxAAAA:8 a=t7CeM3EgAAAA:8 a=57SyGIRnAAAA:8 a=p-pWfvCpD1g8QKhPqyMA:9
 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-GUID: 0XIGvjdVkXccZjseGxsJxbrZDukHCDSS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1011 suspectscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 malwarescore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 10:35:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134224
Content-Type: text/plain; charset="utf-8"

From: Harish Sadineni <Harish.Sadineni@windriver.com>

"test sock map" and "test sock hash" in the cc ptests fail on newer
kernels because Linux commit 66efd3368ae1 ("bpf, sockmap: Reject
unhashed UDP sockets on sockmap update") rejects the unbound UDP socket
the tests insert.

Backport upstream commit 3ecc9a41e57b ("tests/cc: bind UDP socket before
sockmap/sockhash update"), which binds the socket to a loopback port
first and closes it after each test.

Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
---
 ...P-socket-before-sockmap-sockhash-upd.patch | 91 +++++++++++++++++++
 .../recipes-devtools/bcc/bcc_0.37.0.bb        |  1 +
 2 files changed, 92 insertions(+)
 create mode 100644 meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc/0002-tests-cc-bind-UDP-socket-before-sockmap-sockhash-upd.patch

diff --git a/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc/0002-tests-cc-bind-UDP-socket-before-sockmap-sockhash-upd.patch b/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc/0002-tests-cc-bind-UDP-socket-before-sockmap-sockhash-upd.patch
new file mode 100644
index 0000000000..e5fbd5f8e3
--- /dev/null
+++ b/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc/0002-tests-cc-bind-UDP-socket-before-sockmap-sockhash-upd.patch
@@ -0,0 +1,91 @@
+From 3ecc9a41e57bb98ec70a518262e68b4c077d654c Mon Sep 17 00:00:00 2001
+From: Eunseon Lee <es.lee@lge.com>
+Date: Mon, 16 Nov 2026 11:11:25 +0900
+Subject: [PATCH] tests/cc: bind UDP socket before sockmap/sockhash update
+
+"test sock map" and "test sock hash" fail on kernel 7.0 runners with
+res.ok() == false. Linux commit 66efd3368ae1 ("bpf, sockmap: Reject
+unhashed UDP sockets on sockmap update") rejects the unbound UDP socket
+these tests insert.
+
+Bind the socket to an ephemeral loopback port first. A bound UDP socket
+is accepted since 5.7, so move the expected-result boundary from 5.15
+to 5.7. Also close the socket after each test.
+
+Upstream-Status: Backport [https://github.com/iovisor/bcc/commit/3ecc9a41e57bb98ec70a518262e68b4c077d654c]
+
+Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
+---
+ tests/cc/test_sock_table.cc | 24 +++++++++++++++++++++---
+ 1 file changed, 21 insertions(+), 3 deletions(-)
+
+diff --git a/tests/cc/test_sock_table.cc b/tests/cc/test_sock_table.cc
+index e0aa41a47257..a4a6cc37ad92 100644
+--- a/tests/cc/test_sock_table.cc
++++ b/tests/cc/test_sock_table.cc
+@@ -15,6 +15,7 @@
+  */
+ 
+ #include <linux/version.h>
++#include <netinet/in.h>
+ #include <unistd.h>
+ #include <sys/types.h>
+ #include <sys/socket.h>
+@@ -25,9 +26,10 @@
+ 
+ #if LINUX_VERSION_CODE >= KERNEL_VERSION(4, 18, 0)
+ 
+-// Prior to 5.15, the socket must be TCP established socket to be updatable.
+-// https://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf-next.git/commit/?id=0c48eefae712c2fd91480346a07a1a9cd0f9470b
+-#if LINUX_VERSION_CODE < KERNEL_VERSION(5, 15, 0)
++// UDP sockets can be added to sockmap/sockhash since 5.7, but only once bound.
++// 5.15 briefly allowed unbound UDP sockets (commit 0c48eefae712); that was
++// reverted by commit 66efd3368ae1, so the tests bind the socket first.
++#if LINUX_VERSION_CODE < KERNEL_VERSION(5, 7, 0)
+   bool expected_update_result = false;
+ #else
+   bool expected_update_result = true;
+@@ -60,6 +62,12 @@ int test(struct bpf_sock_ops *skops)
+     int sockfd = socket(AF_INET, SOCK_DGRAM, 0);
+     REQUIRE(sockfd >= 0);
+ 
++    struct sockaddr_in addr = {};
++    addr.sin_family = AF_INET;
++    addr.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
++    REQUIRE(bind(sockfd, reinterpret_cast<struct sockaddr*>(&addr),
++                 sizeof(addr)) == 0);
++
+     auto sk_map = bpf.get_sockmap_table("sk_map1");
+     int key = 0, val = sockfd;
+ 
+@@ -68,6 +76,8 @@ int test(struct bpf_sock_ops *skops)
+ 
+     res = sk_map.update_value(key, val);
+     REQUIRE(res.ok() == expected_update_result);
++
++    close(sockfd);
+   }
+ }
+ 
+@@ -102,6 +112,12 @@ int test(struct bpf_sock_ops *skops)
+     int sockfd = socket(AF_INET, SOCK_DGRAM, 0);
+     REQUIRE(sockfd >= 0);
+ 
++    struct sockaddr_in addr = {};
++    addr.sin_family = AF_INET;
++    addr.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
++    REQUIRE(bind(sockfd, reinterpret_cast<struct sockaddr*>(&addr),
++                 sizeof(addr)) == 0);
++
+     auto sk_hash = bpf.get_sockhash_table("sk_hash1");
+     int key = 0, val = sockfd;
+ 
+@@ -110,6 +126,8 @@ int test(struct bpf_sock_ops *skops)
+ 
+     res = sk_hash.update_value(key, val);
+     REQUIRE(res.ok() == expected_update_result);
++
++    close(sockfd);
+   }
+ }
+ 
diff --git a/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb b/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb
index eec8ef4a32..11ce8b6de2 100644
--- a/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb
+++ b/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb
@@ -26,6 +26,7 @@ SRC_URI = "gitsm://github.com/iovisor/bcc;branch=master;protocol=https;lfs=0;tag
            file://0001-src-cc-Fix-MCContext-constructor-for-LLVM-23.patch \
            file://run-ptest \
            file://ptest_wrapper.sh \
+           file://0002-tests-cc-bind-UDP-socket-before-sockmap-sockhash-upd.patch \
            "
 
 SRCREV = "306a2819f73d9525430693e6399d58caf6e12b3b"
-- 
2.49.0

