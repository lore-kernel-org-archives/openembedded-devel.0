Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9707.1796726102577652150
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 08 Dec 2026 02:35:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=GcfmC6ml;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=68021ce63b=harish.sadineni@windriver.com)
Received: from pps.filterd (m0250811.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B86LGbH2815654
	for <openembedded-devel@lists.openembedded.org>; Tue, 8 Dec 2026 10:35:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=lxd79/UliOvaw2PJJ8j2QeZDdpJ7+aZESHA7NhHb1C0=; b=
	GcfmC6mlZgDEC/wFVHQ7rRPagtuhuQK43VADAD9XbTKvUQZ4X7qDRt32fyAsEKXP
	PcxesYQvebxNfxmF1yc1VgHmb6lCJ7SHyg/II8O/xBjEMjWGrA/522Dqum9yKjj8
	8nkCvM2ruor+tJZRkF+H/TVS/++ZUW6AYgjGJxTLgcOXXutymiGnyybBqX5hj+N7
	uxzi5m79d1iWEEKbHVZHbJjpF1EMq5ZrPhedmjJv+DRsmZYxqdmRzR0lieokV9PN
	8N7uTJjsTp6diZqGekbqI0zPwX/GHjXmj2dEi/+s95DjxlUKO0xpDOghZETNWTYf
	UK6vWheNtG7YY7BhsgyfmA==
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11020083.outbound.protection.outlook.com [52.101.193.83])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jc7tvv8gr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 10:35:01 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kDVkDSXNvyCvEDZYkxr21Z0lkPmsLl4IpoGeuz8lWndwPRGeBWuA3RDfBXi1nLNlzeG+lXgcp3qBLUsiFsY5QeG7ztV6nHmETdGk/7uqFIkHNsyqaKfq67ZEwZaZG5+dzlwWOisuxoooLMraJqHDPi9WSNo8QApTgh6nVqXjb0VPh3g5XjtH+clekQNVFuoSycImp17gxm3LBVAOkXAgMGBjcAI+j+qcAUZYyy6/QJ9kY44h/MyqI8jsFyZ3HASwYJAEket+Rz9DSfLpU7ti+DNyxOcP01FkpF9iG4SaJqNT5j7oiFXM55yfUMYw2L1LJ52QuWdfMoQM2ruQp0Qy1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lxd79/UliOvaw2PJJ8j2QeZDdpJ7+aZESHA7NhHb1C0=;
 b=gYNaIy0WrwDuvmCnP0JFbrtx1E2baOfrsVeP9dV2AsWzkh9CIPhxlqxdHSstyu3SDSTRe5k9ud6bowBVMWFT1i1Vcq0nM17jc3vZ+J4V742EQk16LfjWmFvAKTbNr8Z3d+g/8M47Nt2JG/6rxSTOJANCpNTSfmTsxzV/8lyoIJw+1Bx/DId9cvAatVzzYPtX2UuKqTMDJxF6YRgQ5wm9X2PKRSsNM55iCv2KcFj0T+uDcNX+LCWTY6eR9IUJU8i0I+Z9UeoxXhruhrdjaKpTzDAiHQIwnCYS1TSZplMae7bsMWZAo2JsANBUKh5QrzYno18APHvN5YB1ipw0scssfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14) by MN7PR11MB215295.namprd11.prod.outlook.com
 (2603:10b6:208:5ee::24) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 10:34:59 +0000
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080]) by SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 10:34:59 +0000
From: Harish.Sadineni@windriver.com
To: openembedded-devel@lists.openembedded.org
Cc: SunilKumar.Dora@windriver.com, Sundeep.Kokkonda@windriver.com
Subject: [meta-oe][PATCH 3/8] bcc: Install ptest tools where the python tests look for them
Date: Tue,  8 Dec 2026 02:34:13 -0800
Message-ID: <20261208103418.1551126-3-Harish.Sadineni@windriver.com>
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
X-MS-Office365-Filtering-Correlation-Id: f03c74c1-5347-4341-42a8-08df5516e8fd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|52116014|23010399003|376014|1800799024|11063799006|6133799003|261009223027099003|261021121427099003|261021123027099003|22082099003|18002099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261028144727099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: 3G4spA6iVVTCgXNuRPG7LOu1B6enfHSFezUlmpdN6WpvOUGeAHAvTgcUtBB+gvvmABaYeIq6SQof666bERm+8e3pShMj434LHgXftlBVAcWcfHoZEImjG5ehscej1BufQ98YewajBJ7Mxg9MdCfhJo/BWxC5WI1QrfNPC+FLIHcQS13VJYZS9dwxrTGtr95G0R4Ztma79pCFPGmyVUYLFNDqOuI2b9VV6YcrNrA8H1h8D9KunxstE0i6AWxkYsUJHopzYcX8re37iZx8SYwH5MSMBUvVaf9X6QI11LKLzbkwDMpKEYWCUnD+xAz7rdA+UKtxQDCaMIA52xUtWLVi8ioTg3bj0c14yZbjE7QBCMdDkQFfAkYMn1KjtkKjcOi43YA8Bi93NACz5xbj0st8H/rOt+M3xh3//nINmqx17EXe2Roa+ATIKHoAgxlRSuHprOW+WCq54wKRlVB1VlLw6R0M6pA+uzFesUq7fL/DzvcnCOYFOdEpI2GT9IrfKrlOWfq98sntAdVPGU4NAUL36eow4Z3TrKqC2KrsLcMFsn8WCO8YJfwPDvtDA8eIwGmLcl0C3buQexTTDGslJZBKYipdfcbLzi1pw2SJ//5V8fcoi5KlsRAazWh7gEjwhqkVHCj0zH0JQj+jYqOaBtjHmlF41IKhWQSJ8tY6l4rCiwZSUt9ENhZL5T4yNnWobAt1XsiE8ntUOPUaCbOdpqYat+uODtle8Fuw1ctHEwBWGUs=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB346485.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(52116014)(23010399003)(376014)(1800799024)(11063799006)(6133799003)(261009223027099003)(261021121427099003)(261021123027099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(38350700014)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?MUZG17n/Ageg6QRNdyK0aKEpna0UDdPZSKSkf6f+orfq/Fs5vzSwjsWOFlso?=
 =?us-ascii?Q?f4qoOehz6Re5mcOm8WXgbQCTCfBVRDFkqvlB0cfhrnatvSAHuJfJV2wdH2zx?=
 =?us-ascii?Q?h/4vznYFrkRwMI/JYis0gclgo/8x5PnEE5VU9HZtWUDxR505U6fNe3nygSah?=
 =?us-ascii?Q?U++o+fOWM7rttJsR4dNnATL5432w6C1yDQ0moPOVtXycluIDUdfogJ19tQkg?=
 =?us-ascii?Q?jPRS6LsxrK9OgY+PScqLCeTYDIevc+xQNXLSOKlQ798lqAAdqeky+mmJPJKV?=
 =?us-ascii?Q?bPcgixtjMiLFojCaC88ovgt7awsHetwL3RjTu7LVHBJRkFvCC3mB/ofoNzTE?=
 =?us-ascii?Q?iFIaYXDgo4mTavBnaEufJyhfSqGASBEE0pL5ebWoqE39AC9Re+L0nqo5OQKH?=
 =?us-ascii?Q?gSwZ/N+c8rQGrMfi/tAllSItYj2CD/1vvnMNtmnzrtkBf0repZztuYHAO791?=
 =?us-ascii?Q?JqKtfDOudY0kilup1yKKv4D4X55wh/19oTiSuUSkL9zeONhdeLLkzxJAwk2Y?=
 =?us-ascii?Q?b5pLFpmhnemm6hVn0i7T/kyvN6JMFxEHspme+QvYxXmoUJ4Nj1bI3IZzkEGA?=
 =?us-ascii?Q?wbQRJwmjISJNwLTxmPcf9zzXDgHNNWc2tsXZeg9MHoVUF4a1tl+Rf+f7uIqC?=
 =?us-ascii?Q?qKZr8f3u2yT40XgE4rX30jaeXi5VjN8Hzfqd5lShjrmS7kO9luzGFrX+UKyB?=
 =?us-ascii?Q?VTq8lFqOMJJq4GSopqDjnsTKQft6rVGgzXvfOwZ+CMqVa6MPisU5A7DUrIXS?=
 =?us-ascii?Q?29KJvx9JaZYWMK/kTcsRwacCVAXlGiPtaq5treligANUR9ZQAr+HL7lfKC3o?=
 =?us-ascii?Q?oGMz4XFLxShM3WQhtO42ikxncvK1MrC4GxGAKmVD1PseKRFOi65P8lK+U75X?=
 =?us-ascii?Q?Vd6jjcLsRCXb5x+9oaZggHJGsTbGMSN+0uYwZZ56F8DMqbWJPLDJA0hztCS1?=
 =?us-ascii?Q?j6YGXFsC5HDAG+QE/jgqjVtX6v1sBij+TdknDL74mFXagukXd9k10t3J4mie?=
 =?us-ascii?Q?sP+hwM2++5r0FUqkpUX1uLS7EV581WmqlFzZJhJEWgAX708cCO2cdthcbJOZ?=
 =?us-ascii?Q?GkTW1t3z8r0U+2oZn4Z93lgZqYiUxWKqeeVpXiTPgyFOHuFu6Hyub+xwqHwG?=
 =?us-ascii?Q?GkL3NmmALkoHs28JB9OYt21jfgwTbEXot0Bi030qNzSkyitqya6IaCZDysAZ?=
 =?us-ascii?Q?zTvzYE38P6M4BB2a+IG5v4v5216I66r4ZXXK0TbPu3aYlf3j0dl8KnRTOWWO?=
 =?us-ascii?Q?JJt7iQ9aykrPv99a7XwNZgpoPAV1OsigE3cv/LEc/ofhjKEgh2Isd2msGoaB?=
 =?us-ascii?Q?s+64J3kQrM4licqHXk+OBBkJY2rz5wAcNNUtj0MHO+3GECXneGB0mQ/W7x5p?=
 =?us-ascii?Q?/0jKlTxrmkeiY32NNReHaCR8jy+dNoZchDCr0mb0COHF+5rcxaZxCRMLqgDh?=
 =?us-ascii?Q?Vv446IRoW67eBf07wB4n06xZJ3zO3v7z9iQDQoDF8yPQVwIOM3DN80UlJUAk?=
 =?us-ascii?Q?qBcLG5bk+Vtma0TstzlBZFMt6ObVOQ5pJ6IPwCsFS/tuEY8fo5vWOpkE09VV?=
 =?us-ascii?Q?UPNdkxJ78ne4gBIXFGquR5+tMk5FZRTdDozG3k8VqPC2C6jqu60WXXH5lqlG?=
 =?us-ascii?Q?2gcOXeeCcH8EBgiu6C9RdnIqMavYtec89I2rbHNDJpbYQG+7TgMmpBp4bKW9?=
 =?us-ascii?Q?KDIg3rfHGXa80hc2pc+kj/he9JCliEeqJ9pkVeqp1P3vBuMic9RZsiklFBVu?=
 =?us-ascii?Q?zK0w23VTz85p8iENzngcAGeNrw8eAME=3D?=
X-Exchange-RoutingPolicyChecked: HYywQYg4QEjk0wGCWJ/WcFSXgE/sQ16Hq6bC9tTmNyJggFZ5cUpXhP7XpYk+ItIuCbiQYIeTGZWcf+y651i9cieodFk96wN1F727BU15wZ40E4cMOZx61lf5ySx2MOb7+tzYdh3aRCnRpWL3vbS3VTI3680KuZWHferIrgxr+hHXo9aWJCfatxD5eotAGAC5YWcJf93sRpEEziWPuoxyxdF+QuLsykeFAIpi+KzZAKLA4RF+glmTHjfzSJdWxsyjewfq2hHwltws7zsdtL3Ggl9v4AWorLo0CxSbQsz0Rb+mvXphJvQ5QtqE5p/10a39N8H8wpmJhQrWuMHtHEuKGg==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f03c74c1-5347-4341-42a8-08df5516e8fd
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB346485.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:34:59.7186
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Xxerz4uxfsX+xbrZoGIeYxooHnNVJDw098I/GuxzBx9yf61kr8K5KCYTQ/5PX7eV7lzuuvsa4fWQL8t8Yrus8Nv1MQc/9tu6kDXRxP/Cdeg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN7PR11MB215295
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfXyWYjQo9GRmKe
 60oga9s+O/4pwd/i2VVE0JIW0S3mbvTRv8TziClPJxn/NEJPrBrnJzY2DhjOQ3IuFXwK2fpy2so
 ObsixdKJH+cD2EA3WNYuV9B0N59eSLwlzhcleFelplj/NOKiZdJEkhCSDIjG9WnpGxObevRgnYT
 AaEgTa9M8GXcccqBA9RAdwvDiLjmfEHznVGyYwdDY8E4WYCUVeIwvkEkRvhclnwyBdIEUAKeFmH
 UYgmqdIuCpHxN4URCtruoERynFzjiHfge4Du9nZLi9oZr2SA+hegc22CT1oW99dWecjBfVhbhfd
 8xbrxtEQ7WXYjeNroIMYJbXKvgX+v0mLWtMANTvJ6XQ2OHiTzJIBdnoDziD7IWE2OCLkcccN80H
 sRF1cHOLl0h2UfAAw2HcjklSdeacBCyhHk6kaF/GdUVibuSVMwK1ZjLYWmPqjkNSNZ11T0ErxDC
 dKRj83EVFvA9Ioxn+Dw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfXwH9VoMHTfPs+
 L/iM0Pm8TTAwN1/lvuv3dJxweNV7AjWvJvKU9lNoGkr9/7MOHipwJL4RR/AykJDO65goOM8UTYR
 bSM7SHGuh4ThEGp54RYsMJsV9TaKVNdc4wse/SFOscaKF8LVqHh1
X-Proofpoint-ORIG-GUID: ZVX5e3T1ktAsMTc-FF59Shn7g6UgNMEj
X-Authority-Analysis: v=2.4 cv=L5aI0OT8 c=1 sm=1 tr=0 ts=6b17dd55 cx=c_pps
 a=Z408G3IxvFbrXbiWnw16Dg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=klDOsUkWDRETUCZYPvoE:22 a=t7CeM3EgAAAA:8
 a=rTajYAMgnXdsk6WNRSkA:9 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-GUID: ZVX5e3T1ktAsMTc-FF59Shn7g6UgNMEj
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
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 10:35:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134226
Content-Type: text/plain; charset="utf-8"

From: Harish Sadineni <Harish.Sadineni@windriver.com>

test_tools_memleak.py and test_tools_smoke.py look for the tools in
/bcc/tools/ and otherwise fall back to ../../tools/ relative to their
working directory, tests/python. In the ptest layout that is
${PTEST_PATH}/tools, mirroring the upstream source tree.

do_install_ptest copied them to ${PTEST_PATH}/../../tools, i.e.
${libdir}/tools, so every test in py_test_tools_memleak and
py_test_tools_smoke failed with:

  timeout: failed to run command '../../tools/memleak.py': No such file or directory

Install the tools to ${PTEST_PATH}/tools instead.

Assisted-by: kiro-cli
Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
---
 .../meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb b/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb
index 72dcec8f83..3301e23f22 100644
--- a/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb
+++ b/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb
@@ -84,12 +84,12 @@ do_install_ptest() {
     sed -i \
     -e 's@^#! */usr/bin/env python$@#!/usr/bin/env python3@' \
     -e 's@^#! */usr/bin/python.*@#!/usr/bin/env python3@' {} +
-    cp -rf ${S}/tools/ ${D}${PTEST_PATH}/../../tools/
+    # The python tests look for the tools at ../../tools relative to tests/python
+    cp -rf ${S}/tools/ ${D}${PTEST_PATH}/tools/
 }
 
 FILES:${PN} += "${PYTHON_SITEPACKAGES_DIR}"
 FILES:${PN}-ptest += "${libdir}/libbcc.so"
-FILES:${PN}-ptest += "${libdir}/tools/"
 FILES:${PN}-ptest += "/opt/"
 FILES:${PN}-doc += "${datadir}/${PN}/man"
 
-- 
2.49.0

