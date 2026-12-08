Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9705.1796726100456961590
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 08 Dec 2026 02:35:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=q4J6dMvU;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=68021ce63b=harish.sadineni@windriver.com)
Received: from pps.filterd (m0250812.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVngF1229896
	for <openembedded-devel@lists.openembedded.org>; Tue, 8 Dec 2026 10:34:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=HN0po9lo/7cKeL0WRUAEpTCLs9C7DR2muS83SFWxpMM=; b=
	q4J6dMvUuJ9pfZelunW67SUjWBaccT0QIiNxN6PRgdWtPrKm2XL1W1Q4pwcJrwkk
	W2bYpcmnA+0WZBQEY3ThTy3sG3EHTMPRaOBRcdcHCHHom0M9lX5izmoQGvuhIZkP
	HRicxSlD34pWAJC9RsYKbkWLSIEmXqVNJLcRNhGABDIZbkXPberfB/zlcYZXVCHs
	5mOTHxkH6IsuqPwUYi8CQ27pLRkuBQ3AFDKVAnZA5xb61/UgACStuJ4X3mUTwJv/
	halNkCGToFsZSznIfVfcZoSOguEgJPJVAu2F74zX1v4G3IPlsF30Sx8lvb0Q+ebK
	MFSMYxjJjAKDaWl3soFY2g==
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11020138.outbound.protection.outlook.com [52.101.193.138])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jc9k3v6x4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 10:34:59 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MWUTi/BXrgU3sc1PNo3yFIB56+lxjQv3SL0aggDAmGnI0MqZafRZxYjIa4/MB22/pxM2wPbAZAigkorpG2715/shP29JGAhBR5qBHv/qCPq+3JlfmUo4KhBcO0uSn9pgJP2QZtx1Zar/0Lud3Yrghklyt9utzFu+H7dDqqMXjwBTwM9VZvqXqhFqvdnaZxbwbc2RKVS6ml/86Voo7r3hlyqZ1KLFoMuKlT2wkR4ntYF4lWLbbcBh+tamQTNRNKAqgeUInVVou+taGMEwJAwTrww0Drhduu5++1Qp787XYH5BC92w/3fudzHEPRV5G8PijgU8Wt4NCWK2gJzUKYFq7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HN0po9lo/7cKeL0WRUAEpTCLs9C7DR2muS83SFWxpMM=;
 b=LlyBXS9Q5NkAe3vntXLlRF4dtu8HIuAPGMsu8hVleUWZJvA3cPZMD4gq8sMMsLLQgEU9tB5hj4zRhjLqN0LUTP2WerhIYSY3frawWcL2fsRv5LHU8AnC6TmE7GTtxcFdVKm2UZfv/FjMsv/nUrrDpumhbEgBs87/7goWQbwM8bMSC5qJm3mNsk0Egmg3z0Nn0FQrhxgXwS36jZfB7kMHnV3PHXGKFjY6SKcGz7K3VGiwoZloamPCLrtHNGLfyBues+DjRYgKOwD78Ca1H2MYPo8Qo6UOnBRIERrTZqmzg6cY+M2/fJFCZXfFlYwNBZhplRleMPvSkDt0DePa5ifoxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14) by MN7PR11MB215295.namprd11.prod.outlook.com
 (2603:10b6:208:5ee::24) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 10:34:58 +0000
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080]) by SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 10:34:57 +0000
From: Harish.Sadineni@windriver.com
To: openembedded-devel@lists.openembedded.org
Cc: SunilKumar.Dora@windriver.com, Sundeep.Kokkonda@windriver.com
Subject: [meta-oe][PATCH 2/8] bcc: Fix python ptests failing to start with CMake 4.x
Date: Tue,  8 Dec 2026 02:34:12 -0800
Message-ID: <20261208103418.1551126-2-Harish.Sadineni@windriver.com>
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
X-MS-Office365-Filtering-Correlation-Id: ae8b0b59-50c6-4729-6a27-08df5516e7e3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|52116014|23010399003|376014|1800799024|11063799006|6133799003|261009223027099003|261021121427099003|3023799007|22082099003|18002099003|261102123227099003|56012099006|261026121527099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: U+uVQAfW8mbiTikpFmpF4ueN4U1MIIx0QnmGRFOk3kGYnrKRwDf/4M7MOpMWo7x/y6T6iLGgcU/C4OmdsnC8edov9HRkbFupN4RhwKSGiq74eRkkApZ9bXnAyvVKhVlf4bhdTH2QssRbUd2icGnUAfKbtGFmMh5AL7ShHoJaNtkb12wvRyn46VbkvYf2D/70xPOwtiTT8RQycqI2jk8oJlCzEVuAbUo4JMs3ojdLX6J0BHOaxJd6dSbOjcoD1dzIuX3UqRAolQ9EzakNW5U03b3BTa39vrP53c/xQn0uAuxbrLvDFqvD0ETbKWgPN+QLjnXA0Q1kr1BSP7NCc5jsGISKHLVyZc4Eh+ICPThKj/QCzR6IQDikCzAwQGPTjqoWNXIzxU0M50n+wQDCFlkscaN2YabCOl1c8KvBF4vtlhO3tfMQ8bUFzkvlWU2Fc4VZMYqx830BCtpUXhJII0tFxvGBixmOKqglbzC2SdhF6kYafS00BYYW4we0NO2U6jqOaK/fYpKXcPcVflRtuoA4tkeNpPapGFcwWX1XFPYCgvGDVjdGkyfd1WJ+lJkabhCa57WIhcZuGBWFYz/KPJ16GIUR+Di14zipnPdjZVDFL9i08TXybSHQgHMjjP8gzdWH2yO5xTKwXN7q8O6ahnnMXQXXcamOA4ONr57Yq5OP4ff+M3MB/1IInFAo+wbBIHVQ/FrY5OZdNIzVnLpVHxiJqwWLjmykTXQZQvTk7ZAlDHg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB346485.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(52116014)(23010399003)(376014)(1800799024)(11063799006)(6133799003)(261009223027099003)(261021121427099003)(3023799007)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026121527099003)(38350700014)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?V0IbFJk4OBY/FYUCdb3C1FF4eQiOFvDa368JAYxerit1Qa6uJEZxKOOhDazE?=
 =?us-ascii?Q?ZoNPZLUR8a0YhJ2wtl6AP9HeiK4A/An+cvfP/9Hbg+f3V/jZQTf6kRvGgupD?=
 =?us-ascii?Q?RD9MkdF9D6UliAJSn0+XAL+Xi/cqaL6H2SiZKEi8x/FVjJnRNtH1f/fTkeOW?=
 =?us-ascii?Q?vguoyi8bLJ7/xNEK5e/OnTWgxij05lVX1y36DBhBKUw+MCVGq/F7L8ke9JRQ?=
 =?us-ascii?Q?l1079m/RcD3PPdTi2uGZvBY5eFR2aARPYmTAysfuETUY+mYoLbFrdDwIDG18?=
 =?us-ascii?Q?2i0EadfYlT76lpwWUXY/stMp5xxssOzDmuX+MWfhlqyJox/gSTNobLqRJTW9?=
 =?us-ascii?Q?MG2m6+m0M31279FP9LBdx2LI6g65gqPcYgO99vnzQADtpljciWMOuPrkJ+zu?=
 =?us-ascii?Q?mb0DqARqrqeKQIs2653L15AIePv+Yp3jbljoY4C9u+2Q70aQnKUao/uDWFEG?=
 =?us-ascii?Q?qkNfPxpSCRKuOUlvfhBgw3C2RUCKHrl984Bl77+RmDSIYK+tB/bTalSejEqJ?=
 =?us-ascii?Q?04GJEgxN9BbHaIiuPFmS1v438u6MChnyQ+3X6CvJn/LjjsLnKo5cT5d4xbsj?=
 =?us-ascii?Q?/dzWgicpSEyjX2zVCZn6RijbDQ81imIuB3H/sbAnww5mmKUGHM+wpUfk0Sib?=
 =?us-ascii?Q?QyO4psI2y9Surlr4WoXER38M3s4x834DRYGV0Y3KRc4qfHIRQ6TY1P4Ve1kV?=
 =?us-ascii?Q?19/leSCS9x9fTiCiSX4w1aZaGtnSm4RMsUQhlvjYaiIZLaaHGfHhO3fJXNoL?=
 =?us-ascii?Q?g7Sziecd2ywR3QIOuaU7lNE1BuKIwAZU2FLAeFB0NiTzemgWbaQ6NwJJVHka?=
 =?us-ascii?Q?qoC5U4jZ6Pp0NQSjGQC4skgrOd2giWxbFbBez9uOlATX9kEKUNUfP4PsaLa8?=
 =?us-ascii?Q?kHqnVO3YmUfVF1DBEGOYF4I4RiGj7PmPr61M+JN3r0X2/MnxZZCOC7zGtCDr?=
 =?us-ascii?Q?P/C7Y6+X+xk9j4zJwdxX0FGN4aqwioRROmNE+jMvRgkeNTAfoOHbH5ntwVs0?=
 =?us-ascii?Q?6JEefszLUwFw5WHdv0+pWnrR82q9nVpo3fQxIBZq7qg7H8ebL1h6M+EN69qC?=
 =?us-ascii?Q?1SwnJEiw4vTfb7tSVOl07Zc6C9DD7D61fMBW481XOw9G4zNkjW1L9U/TkeNO?=
 =?us-ascii?Q?Ba4Ywess+2KXB/N/7EPxYckB8UnzzQrSxTuH6o+/gn83zUyC2a5Au6PavtQh?=
 =?us-ascii?Q?WIUPjA0zsk9HTHSMYnv8vd3jTPtcY9srV0derCE60feZpxBA1bHuePm6RyfP?=
 =?us-ascii?Q?PqxGWOT6UmJk8lmXjPT9F4cABJESO08lFWwtmiQxMgJoy7r1nwaYe+gaypV1?=
 =?us-ascii?Q?MJyOgNZcbWE+Hq3Zx+Mi4txnUCuDn+vFf8caodGMIhOYvFvi01jpbZBIbt27?=
 =?us-ascii?Q?5cB54EQ2E6bRa5zNN/q3xN3QhwacSbRIDBGWhp0/eBYn2dX4JbLYwmtYmSzg?=
 =?us-ascii?Q?Q3akvkmC0HZVjb8Lg0lR24R6lNj6us/ayRFM6K7vTkUQtUv3pi3u2Zh05JD3?=
 =?us-ascii?Q?qYitHxQIe0vDifodR8Y15aYye21qZqrzx9RW8p4wYduaHL0WM2B1c6LolQxr?=
 =?us-ascii?Q?Y+qlgFVdCkT7baCD6gVNgZtCH9rdJw5xPft5wHb5necpvleU2gLZg3LSLa5m?=
 =?us-ascii?Q?mDJcvjXLp3SeO+CRXDwIX4gyfcDXHL/XIM0WzmKvxDX9Oj+wP1qvVy0sRCIP?=
 =?us-ascii?Q?sVzGknjDmEHM3vrkKWkydrfyHB/97zNGjL70VKZgVXwrBHWuNYPj72FC5P0I?=
 =?us-ascii?Q?aWB1G8KBSSGZ75obOgZM0WTtmLoR+Kg=3D?=
X-Exchange-RoutingPolicyChecked: NpbF9WuuXchTce6eGStcnAGme0mljsYU6PFkuHE3O65GthAj8jJe0/jE3gLB9PbHDcIrYfsfdmO7aiUwOSvudeVIZ+QPf+hIvonnACvsgwenqZX65pNnyt7N3OW55O2990bIY5oVURF9d7bsVkddBPjBLSvSrk+/GqPJ1K9kMuDhbRxaFIIgeb2/RLZW2vL4qhaRP0XQ0KnMlwfhHATAlM9LF8c9wn6E+fSuVb991KTUX2pZ+QYqiWIvQRvncVMp4vX2gWCXL48wk+sqlUOUGRspd/OVtYDQC3fcjnUHhG21WHWaVlVF63ja2nYgHAX9IlS9CpT5AwRIMmY43aAGMQ==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ae8b0b59-50c6-4729-6a27-08df5516e7e3
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB346485.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:34:57.8722
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: S7hTyK6LvJwM4YBcECdRDplkWqZ3qWH7e9trHIr6zOejzoJIhY4wDXDnM18Pinm+kpTGw8IaBRpuQOCB2hi+NqgAFHBzutgMzgiyBx98Dxk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN7PR11MB215295
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfXxyXEUwRweOmO
 yx/nG9V+x+PaFOdgO3D3CHymuKYLrAO7Br7iUd+Jh1YVIVpQUjYbcBveivhlPG2qFL8s5TwTdeB
 CXjnnR2O3A76HmVT9m1DwFLZu5Te0/kOIk2RcOnX2BQNOmk2ePu9wiJhrlKzpuOAiTIwrh+cm9S
 rrgoViqju2nDgl8bxkHxo2U4S0J6CSuBpUtxFwD3zXFm0SdDv+cGpDXfKNEsodkbuvBuFVtfBwq
 6jncwlm8oHZytc8eUq6jLBKk3wEdNkoFyJQkUlZEsSu1n/OSbTlmdtGVePqcn4O7qx8mQZci9fS
 d5dOLzelLh1j3qubVPGS6omJy1imHUTviEAFvLxrbcHiXYdGOleYTSEqddgV8D8RPskR0THboCP
 tXC79yrp5iBpyMG5y7NbeVKT6dtlNq5u+bIVFozfXXJuvwgc7A9+Jxl4bWicUn2D1V89yv/64zw
 Cr25He2lcQK0+KfC57g==
X-Proofpoint-GUID: Arz2_xJSK6SJX26NB0Z9rDEKt72Ihu5M
X-Authority-Analysis: v=2.4 cv=ROUmjIi+ c=1 sm=1 tr=0 ts=6b17dd53 cx=c_pps
 a=wpg3e3TFAlO0qOiIlNsFBg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=fTW__CHxibyLmBMfj2wP:22 a=t7CeM3EgAAAA:8
 a=B6aj4vaDEX3EumxNV9wA:9 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfXx5em8Gfnognp
 tiL420m+B6kF6CHKHwcrn8WoMJ7QFr6+2eG+Q3wv1ZxXa1Wp9UhjNTlzhq9fdd5vuOxObtNMezK
 UTziGMBUScwyyJGcrGmHwyklIzdvcf/SZ+atOU25lh0O1nbH6khd
X-Proofpoint-ORIG-GUID: Arz2_xJSK6SJX26NB0Z9rDEKt72Ihu5M
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 lowpriorityscore=0 impostorscore=0
 adultscore=0 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080034
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 10:35:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134225
Content-Type: text/plain; charset="utf-8"

From: Harish Sadineni <Harish.Sadineni@windriver.com>

run-ptest generates the python test list by running cmake directly on
tests/python, treating it as a top-level project. Upstream only uses
that CMakeLists.txt as a subdirectory, so it has no
cmake_minimum_required(), which CMake 4.x rejects:

  CMake Error in CMakeLists.txt:
    No cmake_minimum_required command is present.

run-ptest hides the output and reports "cmake error, couldn't start
python tests", so none of the python tests run.

Insert cmake_minimum_required(VERSION 3.5) into the installed
tests/python/CMakeLists.txt.

Assisted-by: kiro-cli
Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
---
 .../meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb         | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb b/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb
index 11ce8b6de2..72dcec8f83 100644
--- a/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb
+++ b/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb
@@ -74,6 +74,10 @@ do_install_ptest() {
     install -d ${D}/opt
     install ${B}/tests/cc/test_libbcc_no_libbpf ${B}/tests/cc/libusdt_test_lib.so ${D}${PTEST_PATH}/tests/cc
     cp -rf ${S}/tests/python ${D}${PTEST_PATH}/tests/python
+    # run-ptest configures tests/python as a top-level CMake project, but upstream
+    # only uses it as a subdirectory so it has no cmake_minimum_required(), which
+    # CMake 4.x rejects.
+    sed -i '1i cmake_minimum_required(VERSION 3.5)' ${D}${PTEST_PATH}/tests/python/CMakeLists.txt
     install ${UNPACKDIR}/ptest_wrapper.sh ${D}${PTEST_PATH}/tests
     install ${S}/examples/networking/simulation.py ${D}${PTEST_PATH}/tests/python
     find ${S}/tools/ -type f -name "*.py" -exec \
-- 
2.49.0

