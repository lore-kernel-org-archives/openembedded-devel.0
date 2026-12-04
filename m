Received: from mx0b-000eb902.pphosted.com (mx0b-000eb902.pphosted.com [205.220.177.212])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2925.1796406666010887181
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 09:51:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@garmin.com header.s=pps1 header.b=sHDqh3x7;
 dkim=pass header.i=@garmin.com header.s=selector2 header.b=nADD3JiA;
 spf=pass (domain: garmin.com, ip: 205.220.177.212, mailfrom: prvs=7798d92f63=colin.mcallister@garmin.com)
Received: from pps.filterd (m0220299.ppops.net [127.0.0.1])
	by mx0a-000eb902.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4Ei1ee3230433;
	Fri, 4 Dec 2026 11:51:04 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garmin.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pps1; bh=KWMlG
	4VQBnOP9IoCoatamFtnMOQ1XqpQW+uoJ5X65Kg=; b=sHDqh3x7En7QY7at1/W5e
	ZRyeiPrxiIEXn66OEUntXuzTHKNEX59dvng3Kxy3rzhPWOT+o+l7cQZJjCdNiVi0
	eqcb33lBvG6gUeiMNPbMLREgs0PpyY+Tvh9C9Lt/BRtudgJHwZacRAuMFhIAhRlF
	9TP8lw+nmKDd7Z1R5+h3OFkmz5wkFRv80FQ2L2ZeytSRDcHGa1lLRbYj50NTAlG1
	MyOV3HZbJ/86r3W9NjnAePnR0RcxRAw8IvaXb+S1AnSdDhwZaULB7l2pvYzKA/EJ
	QoiwmyWlREBT6JNwnGl5ApBNxSi+TsPfg9AV5MhKyOvElndZIwdNtQoELm/djcAI
	Q==
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11022109.outbound.protection.outlook.com [52.101.43.109])
	by mx0a-000eb902.pphosted.com (PPS) with ESMTPS id 4jbq94sfty-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 11:51:04 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Up94N88p93tKoGeNpO6p4ncbvNHzP9qEE7Z4nPR/1MMoJZu3cVYKP/ENJtsqmJlMaxpPyY3SSUyrcWPeYovA5h+aro1c196u10XFWqhHgEUYytyFh2XIR3gzLCujIIqWgqJv8n6KhTjjaDIgpyUz8D0olfHeKMkGihlw7XywOb8rRWon5QOk3Fhb7YuARUqHnudTpkuX4LI67tSzCOomAkOPHkmOR3FWB+UsMJlAFeMio3bwAh0XSlt1G+ePry++cvSK6BNN8+VCuS6Z2HlZ1DyQk5tC2h+n3jJGTjFxuRMehy4sSkO4WNyRvr/p/tn+FZl6NTlL5P2doSCHJXJ7Tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KWMlG4VQBnOP9IoCoatamFtnMOQ1XqpQW+uoJ5X65Kg=;
 b=yFUwkSDTt4jtmnQT8d1nN3o6p+SipKRac6xabDaww0jhNL4nt5E8NiWqMtkWMeBbcfXLfsQLCnlfyxv6N8gpQpqwG80Ke1lm0sHlpeltkRItVz1gxW5oIPwevr/Qyz6cR2vJx6qmiRqfEG447Xh7W89RFmimK18Ti8vIrrlcjpFdzEL/Fro40kmSTRfQdtjLouIJ3KrDvA/7bnVKi1xIqHmkNBV8/fDzgZ/URol3jQpOpw8OnJts6lqlwD7murBKt0KCdTvQBGtsVx7xiER+VyppQJQ9r+zNoJI6ocSQMImxxX+Q81z5hPnet7pHep1mPxequGmdoUTrWlNg4+RVTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garmin.com; dmarc=pass action=none header.from=garmin.com;
 dkim=pass header.d=garmin.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garmin.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KWMlG4VQBnOP9IoCoatamFtnMOQ1XqpQW+uoJ5X65Kg=;
 b=nADD3JiAmET4ZcDB4JYc6jU6OE9dVTRtFfB1roITDH1jpN5BbHPQda89t5lra+lDFCGzyZoNBpJvWh6PypFv4bYRr9ZkFtx+1ECndnERdS1IAontMJLC9rKhv+SOzG1pHsoXtSP+YxU+UMsAw7hP6TVaaHKX9Fhb6eHo8l5Nw6KnI6PvV3hYRCFacFKbjC9Fs3DuN7j4raPA2UYG2CX910GPFzgumV6Lks/pwsy8Cwwq2LkNLLxJMaoJsIchhBjStkDIf4ZEc1Ey3KrBDee+KOmx3oPqmyoaGjfCVc4ef8mZqum2GAEc1Y293SBZELXy8ASZRDC1VvwGSmkMRZDFRQ==
Received: from CH8PR04MB994480.namprd04.prod.outlook.com
 (2603:10b6:610:332::17) by DSVPR04MB993671.namprd04.prod.outlook.com
 (2603:10b6:8:420::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 17:51:02 +0000
Received: from CH8PR04MB994480.namprd04.prod.outlook.com
 ([fe80::7677:c728:3bd7:c3cd]) by CH8PR04MB994480.namprd04.prod.outlook.com
 ([fe80::7677:c728:3bd7:c3cd%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 17:51:01 +0000
From: "Colin McAllister" <colin.mcallister@garmin.com>
To: "openembedded-devel@lists.openembedded.org"
	<openembedded-devel@lists.openembedded.org>
CC: Khem Raj <raj.khem@gmail.com>
Subject: Re: [meta-webserver][kirkstone][PATCH] nginx: set CVE_PRODUCT
Thread-Topic: [meta-webserver][kirkstone][PATCH] nginx: set CVE_PRODUCT
Thread-Index: AQHdhBciNK0bk3Qt+0+Ek1/f4dSoOLdNJwD+
Date: Fri, 4 Dec 2026 17:51:01 +0000
Message-ID: <CH8PR04MB99448055AF399BBECAAA9C6AC2F44A2@CH8PR04MB994480.namprd04.prod.outlook.com>
References: <20261204174432.905976-1-colin.mcallister@garmin.com>
In-Reply-To: <20261204174432.905976-1-colin.mcallister@garmin.com>
Accept-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_f3ff6d80-3782-4df6-bf6c-659f84558040_Enabled=True;MSIP_Label_f3ff6d80-3782-4df6-bf6c-659f84558040_SiteId=38d0d425-ba52-4c0a-a03e-2a65c8e82e2d;MSIP_Label_f3ff6d80-3782-4df6-bf6c-659f84558040_SetDate=2026-12-04T17:50:47.803Z;MSIP_Label_f3ff6d80-3782-4df6-bf6c-659f84558040_Name=Confidential;MSIP_Label_f3ff6d80-3782-4df6-bf6c-659f84558040_ContentBits=1;MSIP_Label_f3ff6d80-3782-4df6-bf6c-659f84558040_Method=Standard;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garmin.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH8PR04MB994480:EE_|DSVPR04MB993671:EE_
x-ms-office365-filtering-correlation-id: cdd0fddf-9c8b-4606-7d36-08df522f2932
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|38070700021|56012099006|261026140227099003|261102123227099003|261028144727099003|261022105027099003|261026121527099003|261022075727099003|261021121427099003|10067099003|261009223027099003;
x-microsoft-antispam-message-info: Pk9a+tY+nnZBYUjr/V6zhdB18lMxAW33bYnRpIs7zuQgZaiE8ZLpFiHHmRSjCb6d5+De7F96FnBQhGf0S+xFKd+iB6oqhOC/8/3TFlutl3Y5s2tJPfr532s9aVbReEUPiPnz0nhFIOCpvE/d2Tl14FxyYK30VoXiYOr9YR1AmrvhVf1Q+zNzicILjOe7lXPZBLmFHNYvHWmtwnWHbN8xqn2xHaKsuR63QiJDiRsaqBq2ZGN0Hnp5o+rvGv/qdGUMjWDqtgw95RLc9GgE0T6P3S3kgKaeOw+kObVzQcD2h1YvdWcYZ7rddoR0AwoaVK+9D2/jJtosUkOeodSevRrRf1KpDgr59OePDIIRfCJFU9d+ct3IMZtw31ENqUZU7pr8UTUt2whfKP4Qwvn4sYcz1Zo1+mCGqovF/fWQWdJnMsNn9++cn9mAj5554arzRzEmB0D8lk7N8rYwMeSX4dI2DBn5doMI1SCn7wBbUJHBjW74TNstskOBlz+U/KIlyK1Fn9Iq7AJPSDDgckJzxxcylzjZD3tWFNpVt0HFksWB8pEWiOWaWHgZHbQHvLp7udC3+8mjThgXum4FJrQRBm/393NWSAb3nfXxM2wmprBxmKviA0APsZsJQZeRgvghvOoU292tSwnMojHjAotNQPALiHLrUu2IrIENCbPel4++ZK2bgtBacEEGlxHtPyeyUqp6qkREH+SNRRxbZmhkmTLrvw==
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR04MB994480.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(56012099006)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026121527099003)(261022075727099003)(261021121427099003)(10067099003)(261009223027099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?JxgAH6MilT03YIkoGD4zqylvXDXG76SMYnbdQg3zcz6bs6KC2dWBDz0IMf?=
 =?iso-8859-1?Q?XHxKVSDdkSftS2AK4iejmX61g26QtNJIEGhAL7uDFKVjncovSJqMeVv1C4?=
 =?iso-8859-1?Q?LULs572Mlph00jKvw3SscVjjZCB/WycCla05pXrFloGmJph1ixTt9zGBYV?=
 =?iso-8859-1?Q?dc44VwdViNUfTxTrGDHsGePGvC7BG4zR/qk2bKL3S0oAdPMpneZ1yvqsJv?=
 =?iso-8859-1?Q?6+5Az3Sc+wyzJZt7CRj1VG5DJHgCd6GVWDkGTBnAk8EbcC/hi1UF0idb6C?=
 =?iso-8859-1?Q?LJrmuV3VNaF10BXK/aW4COoQlplLx2KJvBOm0AnE9oq1+jMxdJ2lRsI1WT?=
 =?iso-8859-1?Q?7TAjPAODPS5QPbrrTX/W+/j9GQ/Y6TUdRY6WzcbBECUZLiOWiPIr/+4ClN?=
 =?iso-8859-1?Q?Dx+rDa6hNcfXoeNlbdXpjOSkRjEUL4kn3mPJ7UxNOsbFdkc9gOcpdVnMrC?=
 =?iso-8859-1?Q?i4bPDco4fQRcDLOaqr14+bU8iTiUihRlxbMXHMHXnCCcW7AVoHd+ZIFqyk?=
 =?iso-8859-1?Q?Q6JjDyr8qz2Jm0FSxFxD/cRpf2uCUPn9VUvK9YbVmEEm7CasUSh9bC/WPx?=
 =?iso-8859-1?Q?ZVZIA8TEFpTTKE0C3dE++fpsyugPHjq/+SdplHHeT9Xl8cQfw0gWEdDirh?=
 =?iso-8859-1?Q?hrHFnAo4NVAvB0YUd1rQ7xEbn9t/nr7j/DwsgiOQTaAWNQOO42i+VnZqxA?=
 =?iso-8859-1?Q?o9nMZX1xIc04VtRKa+KR8O9dM5F+1yx38xjmFYnciTw/ADYzETMY55m2Dr?=
 =?iso-8859-1?Q?fSYkWLRoHUsgKh8AeDFaas1l3jvsuD1qLeCiFuJsrkIXOHxhfZmtGoqmzR?=
 =?iso-8859-1?Q?SYxn48Yij4OhoRFLgwkIK+46xq2Xm4pq3QQRMlAt7ecXQCMynbniZf+B6m?=
 =?iso-8859-1?Q?Vs44IG+wbpj/+QerDJROnFanekc6bxD4j97TeN4pCi20GIo33O9HyWNPpo?=
 =?iso-8859-1?Q?BKGqxT0JCGrh4LRseZ6FZemKRvV+kLmMTfV3Qg7Ywec61ZM/MBm81zH0tI?=
 =?iso-8859-1?Q?+nlmKRNSgrn+OQLTfFwrmFu76ljDMwZHidNnno9/uRS0OZPXo/ojPFQNuV?=
 =?iso-8859-1?Q?fptL9S+ijRRXxzuNk927TDNnmbwYjtQz1ZxiCcz9IRSfKw4Sq2ACNzUxL2?=
 =?iso-8859-1?Q?hd/rt6yMNtdEMx4YzlBC6Lo34BlTTbyAf3VtR77Piz26/XW4KDuVQYC2lB?=
 =?iso-8859-1?Q?IXsDPOHHLWhf8Q0/wyBwXD8OT0JeoTZTBNntFBhA4KKs3hn97OLGZUMl1S?=
 =?iso-8859-1?Q?hNO0vtoYUeU6vvvckeSekdsXEV2YB4cGDDBM6c8BteWZEO+yvN48VyADDl?=
 =?iso-8859-1?Q?fSoGQw2KLgJgJDrPTNBXSHoOmW3fD3si/+5bcuOBSqLdPvUut+Ucm3d34d?=
 =?iso-8859-1?Q?iGt5NYP1k09LejjYJ9Le+qtscue/JzlxJGJw2vaKTdIYCrM5XjAu0WqDi3?=
 =?iso-8859-1?Q?hKBWB1ecyY6QxuO28gDBzC7CqJyuHyeG8uJNjmcnIEdEvmIaNPXo/DYdFo?=
 =?iso-8859-1?Q?iz9TKHNCm5Ndo4wGTuBoJ8jS+vp+bCfXx/y4/iURb1TItFmFE3PCg19QfD?=
 =?iso-8859-1?Q?9fNUO7rNaSbKgI/gbElnbny0S4uCkzMbuzZG3str6luoHWL3vxZX5EQzwI?=
 =?iso-8859-1?Q?bFp2kY3sp0K8UtP5sRSGY7rGdNG0oyy4S0Dn22Udi1TY0PBlkrUdREGAil?=
 =?iso-8859-1?Q?EEGmO5wiK3YnRscHYf0Qu6kgrZL1cLzU3JEVP2xr9qfbKE7Avx1MVg/S+Q?=
 =?iso-8859-1?Q?qaA7iVvp7SJdsOCvb6xgm1Pc+O4d+z7do1WTUPanKEOuCBYdkjHfzsiCbf?=
 =?iso-8859-1?Q?AIAMj1E23Re2J/S1B4ad5d8WygIas0I=3D?=
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: IRdMLnR0fAMR1QMPr3y7wiGXKOSI4humL9xWBqtcRFOsWixk+ZAr9R78rB+YJPVHkFVGi8LLHqkmxIM9D2YntOzd8LsZB610oqtL2TmqSY3qc4F6DVKhI3/TXI7A+PQPio7cnNCw8acKYgArtV3XUy5NzjlRunoxESPrggVKux82DaK8euhXfHk+WV6Vy63hX2uFyx4K4U2shT+xPLtQfazRCXXG9+/fWC7Hy55tr4lcMzP2bfRcRVdeg9ruafR3Gt6OKtE0G5Jcs43EQ/9fxYrx6WWMyh/Qi9llzSLOdW5pbpqPXxk3rUzWl33R9qc+wRQMy9na3rZs1uN3AisdsA==
X-OriginatorOrg: garmin.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH8PR04MB994480.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cdd0fddf-9c8b-4606-7d36-08df522f2932
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 17:51:01.7412
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38d0d425-ba52-4c0a-a03e-2a65c8e82e2d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: VKVILXW40pj62DC5LrIe2Yf4ZAXCmvZHUrge0K5JMjgHc3P8SPGEeL6pa4O9ZM78TfOW+8UP+jxjNrKVk2tYJltXYQz/qjr7FxppRo6Sf6I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR04MB993671
X-Proofpoint-GUID: nyr5gc9fr3fOrNBQjvrAZqbpBgc4L0Ym
X-Proofpoint-ORIG-GUID: nyr5gc9fr3fOrNBQjvrAZqbpBgc4L0Ym
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3MCBTYWx0ZWRfX6paBykoKO4vr
 j9RaTvIPPL+aG9FAb4hjRbagaDznri0SA1E6ub33T+HaFQKrcLJEcjqYPj/+5KXNMUcWgCegwe7
 JNE0aJZ5vCVn1nJsYzsbIvho4Mm940o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3MCBTYWx0ZWRfX1L4SMK1lH+37
 8npf4e0KZRqJ4+aiyqHdHRhh9YAI0+FCBMajhmcahPzr7S+Kg6CNCYjFbb9M8BKTGPAvTyfQiKs
 3wbLeJc2XyDGiP9wgVjLvOdrxeDI6+jnuZlKRWVhCpGdmrpEpI1JCE1yMJFft7/N58Zv50KObou
 IhbXgMDVBH2fFM2oYYQW/zi9s8N9qgdve3zulOrMcUTnORQgg2noI29qZ/dx5UDuwH0FjuKqexM
 GLfTQ8yIkJ2YbxQr9vhzfdThf2u8CqyyTqRvZBybQs2BQBXcNiz5FSlGrwOoP1+eM0pDXQN+Pu9
 TKyi0U/hedbwuuFUFB0IeHGo6qaCMisUAR/IojSi/2eT0clmH/cZoK2m60R+oYpD9UTUtFsGp07
 oS10uh5dLgwgpJhWtNfUBC5TD5YjmHL41VJVh3N3LO5Tv5VTHdPplCBzH/4v9YRF+vp+aRg3WGS
 0Sa647uwK0Cj5YJr+4w==
X-Authority-Analysis: v=2.4 cv=cNl1IVeN c=1 sm=1 tr=0 ts=6b12fd88 cx=c_pps
 a=lEAIQdlJR7AYAfTETB4wFQ==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10
 a=pUM-KoujPXoA:10 a=qm69fr9Wx_0A:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mT958ORwFhrKhj1UMJhN:22 a=YfTmIFYy1-V6Nr2o1wUd:22 a=NbHB2C0EAAAA:8
 a=Q4-j1AaZAAAA:8 a=pGLkceISAAAA:8 a=vv5atAUE--bN44ZxKSMA:9 a=wPNLvfGTeEIA:10
 a=9H3Qd4_ONW2Ztcrla5EB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040070
Content-Language: en-US
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 20:09:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134087

This is an old patch that I mistakenly resubmitted. I wasn't paying attenti=
on. Please disregard and ignore, my apologies for the noise.=0A=
=0A=
Colin=0A=
________________________________________=0A=
From: Colin Pinnell McAllister <colin.mcallister@garmin.com>=0A=
Sent: Friday, December 04, 2026 11:44=0A=
To: openembedded-devel@lists.openembedded.org <openembedded-devel@lists.ope=
nembedded.org>=0A=
Cc: Gyorgy Sarvari <skandigraun@gmail.com>; Khem Raj <raj.khem@gmail.com>; =
Pinnell McAllister, Colin <Colin.McAllister@garmin.com>=0A=
Subject: [meta-webserver][kirkstone][PATCH] nginx: set CVE_PRODUCT=0A=
=0A=
=0A=
From: Gyorgy Sarvari <skandigraun@gmail.com>=0A=
=0A=
=0A=
=0A=
nginx has a long history, and has used multiple CPEs=0A=
=0A=
over time. Set CVE_PRODUCT to reflect current and historic=0A=
=0A=
vendor:product pairs.=0A=
=0A=
=0A=
=0A=
Signed-off-by: Gyorgy Sarvari <skandigraun@gmail.com>=0A=
=0A=
Signed-off-by: Khem Raj <raj.khem@gmail.com>=0A=
=0A=
(cherry picked from commit d25aadbbb53d54382b4b82b1f78a69d4d117fd28)=0A=
=0A=
Signed-off-by: Colin Pinnell McAllister <colin.mcallister@garmin.com>=0A=
=0A=
---=0A=
=0A=
=A0meta-webserver/recipes-httpd/nginx/nginx.inc | 2 ++=0A=
=0A=
=A01 file changed, 2 insertions(+)=0A=
=0A=
=0A=
=0A=
diff --git a/meta-webserver/recipes-httpd/nginx/nginx.inc b/meta-webserver/=
recipes-httpd/nginx/nginx.inc=0A=
=0A=
index 6a53a50505..ec64f80cab 100644=0A=
=0A=
--- a/meta-webserver/recipes-httpd/nginx/nginx.inc=0A=
=0A=
+++ b/meta-webserver/recipes-httpd/nginx/nginx.inc=0A=
=0A=
@@ -190,3 +190,5 @@ USERADD_PARAM:${PN} =3D " \=0A=
=0A=
=A0=A0=A0=A0 --home ${NGINX_WWWDIR} \=0A=
=0A=
=A0=A0=A0=A0 --groups www-data \=0A=
=0A=
=A0=A0=A0=A0 --user-group ${NGINX_USER}"=0A=
=0A=
+=0A=
=0A=
+CVE_PRODUCT =3D "nginx:nginx f5:nginx_open_source f5:nginx"=0A=
=0A=
--=0A=
=0A=
2.53.0=0A=
=0A=
=0A=
=0A=
