Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2928.1796347300824809830
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 17:21:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=j7cybxA6;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=6798450dcb=kris.gavvala@windriver.com)
Received: from pps.filterd (m0250812.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B40lKDi042302
	for <openembedded-devel@lists.openembedded.org>; Fri, 4 Dec 2026 01:21:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PPS06212021; bh=w6zrtqk/FY0RgqO7Swh/wc
	Y67SmumwR9/hJSfu7aoNU=; b=j7cybxA6oxqqTCb1DLhkauvq0OZhRSqUs2KkcY
	dKakbm4CqbX+84DpEPMCuI7cpqCiFTVoni4qHbPtKlEkfks9yuNs13vb8YfAJbWA
	+w89K70yvFvS49ZySf7rAYcmflczURT9sTQQuEfNwiqCk08he3aYIxx6zRAtHFtO
	Z/5bZmEEVMvoRkChGOywb6ePlWc1rRRrLyXC+oOaez9Ay5YBuqViIbupWTbpIOwE
	bxIn6MbykodoyE0qzcso8i171opJAmm6KALbWnPghKdxo+TsEJbzyfH/d8wJqI8x
	c+tgz9J8Xptu8EF88cqpg7yXnd/T93vDT4L/ZWQca6ubTqbA==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11022109.outbound.protection.outlook.com [40.93.195.109])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jbg2687xj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 01:21:39 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AZQTvxJRZ3Yb095O9w9DIFxzQDKgXKS1h2KQorHLBou/LXbaQ55j7ySRzwpl1PS1HPOoUNnOuFErjkUTLWtuUsAO5wIK082UBdXVgQ/+mHaVB3E0kF4+Zl6pIQQxBJPYL0T7toMeXTT4KH2JTf5hgLP9eSe0x4EssTWLTYaOe3HDYJVPqtzaFOtOxehzAR7r4QAvifVRPfT38bEcSlpqKwGzgESxNPhI00Q+RKP5fAOObM7rEZb1tkKDwd1AMZmdNIQccMsfHNkTUrJ0Bui6AGutR+tNESwe+6iNRoJy8QtgHfkiEV9rlSYvqYIotsFgnFMK367M8SjrWldRWLQ7LQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w6zrtqk/FY0RgqO7Swh/wcY67SmumwR9/hJSfu7aoNU=;
 b=Is1KcZmY7GP3FnkRZ77bzjHPZ4F4qIfOcqaY0X8rZVbbJcl4E1o9/X+G1H3g1abRkUTMovpfJb3n+mbNlDrSMbMrWFzYor3zuNUY7+bnwmLKfyWWbNscMj08867PNHuHb7eb0ylwlOWMdurzUyF68xfmg1xugcz62+XavkjZCb3iRhGb3slzOyTmVRqUjnAeUBKyDWodgqa8ZawGkakIgoBUexL7SQqftKTw+kk1wjBCGKXxGabXKMVoD/onYn2FiFEJ/j+od2amLizXu1KKVcdSIku/YINU5YpLT6iPq+jPu/F4OtkrHaBY/mCwpN4Et5UEAwCqnvBfOcRXMOYYLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from DS6PR11MB854799.namprd11.prod.outlook.com (2603:10b6:8:4f4::8)
 by IA4PR11MB9299.namprd11.prod.outlook.com (2603:10b6:208:565::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 01:21:36 +0000
Received: from DS6PR11MB854799.namprd11.prod.outlook.com
 ([fe80::18cd:5694:cf98:cafa]) by DS6PR11MB854799.namprd11.prod.outlook.com
 ([fe80::18cd:5694:cf98:cafa%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 01:21:36 +0000
Content-Type: multipart/alternative;
 boundary="------------Ka4Q8hGq5398G1g4sbHoaO8W"
Message-ID: <8eec18e0-e222-4db9-99c7-bcc0fdcdbed3@windriver.com>
Date: Thu, 3 Dec 2026 19:21:31 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [oe] [OE-core][PATCH] libcap-ng,libcap-ng-python: upgrade 0.9.6
 -> 1.0
To: openembedded-devel@lists.openembedded.org
References: <18EDDA2D322F0D1A.2513000@lists.openembedded.org>
Content-Language: en-US
From: Kris Gavvala <kris.gavvala@windriver.com>
In-Reply-To: <18EDDA2D322F0D1A.2513000@lists.openembedded.org>
X-ClientProxiedBy: PH8PR07CA0014.namprd07.prod.outlook.com
 (2603:10b6:510:2cd::25) To DS6PR11MB854799.namprd11.prod.outlook.com
 (2603:10b6:8:4f4::8)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB854799:EE_|IA4PR11MB9299:EE_
X-MS-Office365-Filtering-Correlation-Id: f528a3fa-596a-4bd4-eb86-08df51a4f059
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|4022899009|52116014|376014|1800799024|366016|23010399003|11063799006|5023799004|6133799003|261009223027099003|3023799007|13003099007|8096899003|18002099003|22082099003|261021121427099003|260925022911599003|260925021311599003|260925021911599003|261022105027099003|56012099006|261021123027099003|261028144727099003|261026140227099003|10067099003|261102123227099003|261022075727099003|261021135927099003|38350700014;
X-Microsoft-Antispam-Message-Info: o6HpFNOkXB8BGzTTBYypfy9PbzRs7uo7OSYJojWjOCAfkDdtEmArD6XWT0zK+OEH1SWe50U8G8BL/qTtUH91hQP296dQgD+poe+hDrmBT/Npcr6zmstRa3i5BgvKj1+1JwmOzDsMf1QVHvZMqvdPxsf8wXr3K61B0kqD13nf81138qetLc12qkV/bLWTHKe0ZDlXSXRtXRRaTKMVnk+8X6458CHPMdYujqWf5S7tV0hWeE7lihHjzqSNdTVHHxp09YUq4qJMLxYpUF6w2sssreaeOgWTO2JWU2nNyq3+XNgVRrFWMWyd8sJo/bvqdodqOQ5V9SHp5MOcuraj8W+nfVH9/Pp+WUZb6eICYpRmfLbGNPJS0jFGKqlORTFDw09V9AHE4QgE3bL5Jbe1xY+P0/ue/ixtL3UzgJbwZh5S6aEYHeeiReYvzOJbH0rmDKNimYuqQ1SMJ348ppXU4nWF7mp3tAacxAocbEQ2qn6eq5x2BkniEsPrQyJ2w9ynm4KKkgJno4Yz8/GO5rvLjEMulI6BXAoaj7jCYjNE1LUzr9orc90G8xkcjRMwi7hAfrWjUeqOe5hc+8aRPZyoZ4Mx7/fT66WkFtKzGJlGGZIo/xnLr1I2CpfzzJ+Wo8DBtQotCCjSJUH++Ze7o1KsANbw1oCnxUU/Y+xnJSXnmF7JZ84=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS6PR11MB854799.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(4022899009)(52116014)(376014)(1800799024)(366016)(23010399003)(11063799006)(5023799004)(6133799003)(261009223027099003)(3023799007)(13003099007)(8096899003)(18002099003)(22082099003)(261021121427099003)(260925022911599003)(260925021311599003)(260925021911599003)(261022105027099003)(56012099006)(261021123027099003)(261028144727099003)(261026140227099003)(10067099003)(261102123227099003)(261022075727099003)(261021135927099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bUhiSlBhcHVmSXF3QkVnUU94R1pSNFEvOWFiWWE4bDBKYTVtbkxPR0hYbG5z?=
 =?utf-8?B?V0JoUVhITzlTcFpTY0MwUVRBNUlWZWNqMFFhWHIraW4vRzcrTE9HcGpDai93?=
 =?utf-8?B?K3l5MEFQR1o2T2FsSVEzWHdQOVNoYXlHWGhWODJrYlVqclZaTGxhMnNHT1JN?=
 =?utf-8?B?QU5ybGJNeEViQ29DRnJnL2xpRDdRWk5iQk0zR3BlKzl2Ump2aDZzN0xvVWhK?=
 =?utf-8?B?UkZONzNRTXZrSjJ2TEFRTlp2dzJ3TlRTUEJUWFJWTmdXdFZoNnlGQlY0RVNC?=
 =?utf-8?B?UWZXVUswcSsyWDJ3TVdzUG9VczZYS3JGaHd0Y3ZuTFl6VHpQMWhjVXdWeENj?=
 =?utf-8?B?ZC9nL0owZHBLRWtLZEx2Zk1wOWxXSnRQVHRLT3UxS2NRRVcrSlE4VmpLWEZm?=
 =?utf-8?B?d2lzMGtxZGt4QlFWdDN1K1d0clRDSDRPaS9CT1ZueW9kVE96a085ZGFEZDNL?=
 =?utf-8?B?NGdPUC8yRTlqZVI3cTljNG9PSXR1MEZoUExzZDdERVNQQ1lLL2RGazdLazdU?=
 =?utf-8?B?dHdZRWpZRmhrUjZwTFMzeC9TRXFkVm8ycDlXOEgrWHNyS2NKUDZDRG8yTnoy?=
 =?utf-8?B?a3VkSGF5c1loMCtMcTduWUVMSnhvUEFJVXpYMUx0OCswZTNqK21PN1pmVW1a?=
 =?utf-8?B?cU9vK0ZzNHN5eWNnZmNZaXdXL0hzTVZpbmQvRm9zcVJNNTFDREpKKzQ2Z3Y3?=
 =?utf-8?B?V1dNK3J6NU9OdUN0K3pUK3NSTGs5L0hwU1pReWpnMnpCOW1HVXM1c1dTVS9v?=
 =?utf-8?B?Szd4VGtTaW9mcGhqc3JmTVVOT2d2NHRzMXk2VXQ0dzhSMWtnY3ZVaXN5M09K?=
 =?utf-8?B?bHJqNlVtL2E4dnVEZTVGQzd3M1VUbk92V2tYa2JmYlhQQ3hJZ28xcnE4aTdo?=
 =?utf-8?B?UDRnQmh4RU9JWVRGQXVlcWRZTHZWdHdiaFJVazhsZXM0bUlPNHFsSWIxeDQ0?=
 =?utf-8?B?RVRjYUZEbHpudEZiYlNwWFRseVlGUWRCcGZ4WEZvL0tUUDhBTlAxYllrSnlW?=
 =?utf-8?B?RU9SWTRpdTc2Zm1xSXViN010TnNIejlMQkFZN3V4ZmZmbENqcWdGRjd3Y3Z0?=
 =?utf-8?B?enhMbWVyMy9Nc3Nmb3BQZHJGQjJCMHJRbnhrMjZFTnpJSlczSGR4WEJNSWhj?=
 =?utf-8?B?S2dBNnlFdkNjbUxUNlNpMi9JaWJsdHMzZTh5UExhRmJ5YVlEVWQySkNIRWxv?=
 =?utf-8?B?dkR4d0JxZFBsTWdJcWJOenVyS1JqWWI1STZpWElPWllhRFVyYWZBSDJXOWFR?=
 =?utf-8?B?RFVmbzdURkh2UnRrVnkxNVk1aGFIRGNURkZMOXBpaE1oZFVkWllBNmJIRUxY?=
 =?utf-8?B?VVJRcE8vRmExMHFyT0FmbGJOWnZxc1pNTXlLVlpnRTVVbUlvQnM5L1Jha2ly?=
 =?utf-8?B?VmZpY1E2Sm1hdDBhbDJPd2VEaUV4ckFjWlZDNlJtQ1h6eFJBdFFoeUovK3Zm?=
 =?utf-8?B?T3FFbXpBalRqcXZUTzhRaEV4cGZ1b2c3bmk1c2JUM0ZNbkJ1ZHlpNjNvYUpw?=
 =?utf-8?B?TnlYSEZlYVpQNTkxS0RxNU9mNUp6SXVUVExYSVlJTmkxMGFaSUN3MGV2by9M?=
 =?utf-8?B?V1FFQ2FSdVlCTGt3N2FWZnJMdlR5bUl3eHh4aHc2c2tCVG5SU2NaQmFWV3h0?=
 =?utf-8?B?SWRXUW50R0YwYWZ4dkhVaFVsV0RYY1hyQUxmdTJXakd1eHNEb0ZQQTFuNHUw?=
 =?utf-8?B?VlVKaFowNkFJRVFyODY3ZFJTaEhRM21EZDFlMHRBaUFYZjl6eU5oL2tqZDht?=
 =?utf-8?B?d1VvTXgvNWkvOG92YTQ4RDd1d1ZCZUJPY25QM3d6Z29ScU1aNDNJLzVqTHBG?=
 =?utf-8?B?L0E0MXQ2dm8vOVlaSUNsUHZVTVJRNDRxNXJ2YWZlK1hLTm5kTGsxYnB1TlVI?=
 =?utf-8?B?a1Q5VmVEUTN1d2V0Nkgva0V3YnVUckNDZ29ENHlHUEY4eGM2dXdQM0dzYlNh?=
 =?utf-8?B?ZVM0UTZ6S1M0RmI5U28xbHp4N0l1blEzV3o2MDNFbXZ5WHJkaUtUTG1VdWp5?=
 =?utf-8?B?bWYvclZiRXdHREFhdlRjNHNHSElwWWpRYjl3MFJFa2tnR2paV2tzM3VaaC9J?=
 =?utf-8?B?dFVEc2NpZ29vaHRObCtDQXRZOGZWM0kwSHNBKzREQlphalFWWGhTdGdHMTVi?=
 =?utf-8?B?dlNaSXQ5T0VTU20rLzQ4a055S0RwTTJOREdoWmV5aXNTQy94Y1VENm1US25M?=
 =?utf-8?B?TnlYRzlzK21qWjFEcVZPVUxkVUxjZHQ0ZnNqbjlyY3pkMDNtVE5oejk0eFdt?=
 =?utf-8?B?K200dnhCbmkxaXRkYktuNG1ialBJWVg2NU53OHhUS0RuWDFWMWxNRjFZSEtG?=
 =?utf-8?B?VTVVWEhlRXd2Z0Q2ZmFxREpGMk5vR1lRWjBORmNXQi9meE03K0FzN2VJZlhG?=
 =?utf-8?Q?RfqVqSDHD3PyXcus=3D?=
X-Exchange-RoutingPolicyChecked: HLT0+r+F4p3O5+wUHlMC6x3PNcRNSSnS8qON4NN4J8AXn5rTezi8/zEQ4UP6jQ4szLLZfZRnY9N3zSqGUhqtnygu4zyImDvEErY0nCS7+6Ha5hMrDAyXMa7KrdhvSvG7Q3Y5u/KOyPGvOVkkAhMiHJyX0y2YWKVuVuKrQvReYQBSk+RXZhZ6Ar6J4t5lAJfb8QiZhYuj4BTMcs7OmLFjym4zRsc/+ZgbITITEcW8TIumdkENdd9YxbG9mv2B/fICkmP9vcrjYQhjoSK6itI9h9lR8W963qens2+HE1oRtaSMRZcCoGw2n85TOn43ewXqtKlE6jMJE/s4UE7dqpZ8IA==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f528a3fa-596a-4bd4-eb86-08df51a4f059
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB854799.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 01:21:35.9806
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PUvFtVBr9zHFcZLreAQpbRqv9CTZMNubbtK3ArDIhTH8vYKPdsyDeRlF9xmtsi97Q60ipgtTZ49tt00O4f2tMdopqO8f86Wp2lXK5VN22J4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9299
X-Proofpoint-GUID: cICY2g2AJiQFkxUyVJFdBX2bX7qLmLeX
X-Authority-Analysis: v=2.4 cv=QN/91QLL c=1 sm=1 tr=0 ts=6b1215a3 cx=c_pps
 a=o74NBiIPioXkFKZqBywf3Q==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=fTW__CHxibyLmBMfj2wP:22 a=P1OIpmoYAAAA:20
 a=NEAV23lmAAAA:8 a=Q4-j1AaZAAAA:8 a=t7CeM3EgAAAA:8 a=MYWhAEJExFQ_WmzudokA:9
 a=QEXdDO2ut3YA:10 a=86H8rnnv_nnqnUuQ0XYA:9 a=4w-iRqhZa_m4T2vL:21
 a=_W_S_7VecoQA:10 a=lqcHg5cX4UMA:10 a=9H3Qd4_ONW2Ztcrla5EB:22
 a=FdTzh2GWekK77mhwV6Dw:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: cICY2g2AJiQFkxUyVJFdBX2bX7qLmLeX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAwNSBTYWx0ZWRfX0Dx4zvc/sAra
 L6BAI4oWBm6It5x4Ig1QpYkZWbv7TWNp+2zuR6eOnd8g17r3tU64Ad8BEZ45a2MX6ie+Qoxpx/P
 dSLMVad4kd4Tx5o1l2qaEDsi+js94rxh4TCvNBozUsu1QvIY21Bd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAwNSBTYWx0ZWRfX6JsQ4WoiJNnI
 DPrO5MytHldPBK1OxzDSJShgkdCdKJR+dVjrbDLiPRlokknxEGr6G8pJaYMHuZJlSRfIPgJETJA
 DiuaQiaJBjGUKtPfdrIkChPD1vVxkECaSC9xK1pw21DMYyAXGnICvfG5+M2MdMTKQy0haOTkXqF
 yInsaeNT8EBOSPE9/Fklze1/ZICKJ6J1hW3KCE/fEswuPyYT/GYTzL7ceugyeWSkvI49OXAa7Ep
 H/laWiPszEQTySGqUOv8CkQ3MTTjUJGeBAwiCkf3gprIP0W/BmSsap3kGIed0IUPWZooMROjP2f
 d7eiuq+sj53ooV8mwTAqsMo+WUHtp4gvdp+u/mx8BEVR+AVf9crIsQX/PFr+klmTRR+Ou147QEd
 fhQzrDB4TYKAmBiQ1gjjWkel1tqnnSwapcZiQFeMP+y/34139lyHJyCfGJtBw/2m6Z7w38oU5LK
 sRMgTb0RXATTISlw2Lg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 bulkscore=0 adultscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612040005
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 01:21:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133997

--------------Ka4Q8hGq5398G1g4sbHoaO8W
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Please ignore. Meant to send this to 
openembedded-core@lists.openembedded.org.

- Kris Gavvala

On 12/3/26 3:01 PM, Gavvala, Kris via openembedded-devel wrote:
> Release notes: [https://github.com/stevegrubb/libcap-ng/releases/tag/v1.0]
>
> 1.0
> - fix IPv6 procfs address decoding in netcap
> - fix UTF8 text wrapping
> - Correct capng_apply_caps_fd behavior
> - Fix cap-audit command lookup when PATH is empty or unset
> - Preserve the effective flag when writing V1 file capabilities
> - Fix capng_get_caps_process reporting success after a bounding-set read failure
> - Report retained permitted capabilities consistently in pscap and netcap
> - Fix netcap skipping processes with short names
> - Fix user namespace detection in cap-audit capability checks
> - Preserve cap-audit tracing when the main thread exits or a worker calls exec
> - Fix cap-audit task cleanup on newer kernels
> - Honor supplementary group DROP precedence in capng_change_id
> - Escape terminal controls in filecap pathnames and utility output
> - Prevent false capset evidence from corrupting cap-audit recommendations
> - Detect compat-ABI capset calls and phase transitions in cap-audit
> - Fix malformed UTF-8 handling and preserve Unicode metadata in netcap JSON
> - Fail if another thread's bounding or ambient capabilities cannot be read
> - Invalidate the previous capability snapshot when capget fails
> - Fix cap-audit JSON output for executable names containing invalid UTF-8
> - Add on-demand tests to verify kernel interaction. tests/privileged/README.md
> - Fix Python capng_updatev calls that fill every optional argument
> - Prevent filecap from writing partial capability sets after a staging error
> - Preserve configured ambient capabilities in cap-audit service recommendations
> - Report incomplete cap-audit traces, return status 2, and withhold advice
> - Separate cap-audit JSON/YAML output from workload and diagnostic messages
> - Add namespace scope and recommendation eligibility to cap-audit JSON/YAML
> - Report unknown privilege state and incomplete inspections in netcap advanced
> - Use effective UID for netcap's non-root status and report both UIDs
> - Fix cap-audit YAML output for executable names with control characters
> - Mark cap-audit traces incomplete for capabilities newer than its build
> - Reject systemd specifiers and ${NAME} in cap-audit --service ExecStart
> - Keep DynamicUser in cap-audit service advice instead of naming nobody
> - Report the actual error when cap-audit aborts a target launch
> - Enforce NoNewPrivileges for DynamicUser services in cap-audit --service
> - Add capng_last_cap to report the running kernel's highest capability
> - Add capng_update_list for counted updates in C and Python
> - Add CAPNG_SET_NO_NEW_PRIVS to capng_change_id
> - Remove temporary staged capabilities when capng_change_id fails
> - Keep staged settings and apply other sets if capng_apply probing fails
> - Add cap-audit --follow-descendants to trace children after parent exit
> - Honor repeated AmbientCapabilities= directives in cap-audit --service
> - Add L2CAP and SCO socket inventory to netcap --advanced
> - Show packet sockets receiving on all interfaces as wildcards in netcap
> - List capabilities newer than the build headers in netcap --advanced
> - Distinguish absent protocols from failed socket reads in netcap --advanced
> - Fix netcap --advanced builds with Linux 3.8 kernel headers
> - Report unsupported ambient sets as empty with older kernel headers
> - Keep filecap reporting after a file with malformed capability data
> - Fix netcap --advanced attributing reuseport to the wrong socket
> - Accept cap_N capability names in capng_name_to_capability and filecap
> - Reject unrecognized flags in capng_change_id
> - Add CAPNG_SUPPORTS_NO_NEW_PRIVS to detect CAPNG_SET_NO_NEW_PRIVS
> - Fix capability names in cap-audit's Python code recommendation
> - Check capng_updatev results in cap-audit's code recommendations
> - Escape backslashes in untrusted text shown by the utilities
>
> License-Update: FSF postal address updated
>
> Signed-off-by: Kris Gavvala<kris.gavvala@windriver.com>
> ---
>   .../{libcap-ng-python_0.9.6.bb => libcap-ng-python_1.0.bb} | 0
>   meta/recipes-support/libcap-ng/libcap-ng.inc               | 7 ++++---
>   .../libcap-ng/{libcap-ng_0.9.6.bb => libcap-ng_1.0.bb}     | 0
>   3 files changed, 4 insertions(+), 3 deletions(-)
>   rename meta/recipes-support/libcap-ng/{libcap-ng-python_0.9.6.bb => libcap-ng-python_1.0.bb} (100%)
>   rename meta/recipes-support/libcap-ng/{libcap-ng_0.9.6.bb => libcap-ng_1.0.bb} (100%)
>
> diff --git a/meta/recipes-support/libcap-ng/libcap-ng-python_0.9.6.bb b/meta/recipes-support/libcap-ng/libcap-ng-python_1.0.bb
> similarity index 100%
> rename from meta/recipes-support/libcap-ng/libcap-ng-python_0.9.6.bb
> rename to meta/recipes-support/libcap-ng/libcap-ng-python_1.0.bb
> diff --git a/meta/recipes-support/libcap-ng/libcap-ng.inc b/meta/recipes-support/libcap-ng/libcap-ng.inc
> index 0f3179f59f..65de06e71c 100644
> --- a/meta/recipes-support/libcap-ng/libcap-ng.inc
> +++ b/meta/recipes-support/libcap-ng/libcap-ng.inc
> @@ -4,11 +4,12 @@ with POSIX capabilities much easier than the traditional libcap library."
>   HOMEPAGE ="https://github.com/stevegrubb/libcap-ng"
>   SECTION = "base"
>   LICENSE = "GPL-2.0-or-later AND LGPL-2.1-or-later"
> -LIC_FILES_CHKSUM ="file://COPYING;md5=94d55d512a9ba36caa9b7df079bae19f \ - 
> file://COPYING.LIB;md5=e3eda01d9815f8d24aae2dbd89b68b06"
> +LIC_FILES_CHKSUM ="file://COPYING;md5=221fe32b39ddfe4181d4ad339c399d05 \ + 
> file://COPYING.LIB;md5=49661bf6d27e417182aec780342f41ef \ + "
>   
>   SRC_URI ="git://github.com/stevegrubb/libcap-ng.git;protocol=https;branch=master;tag=v${PV}"
> -SRCREV = "c382c641ca5730442289c09d3c3d30cc2c8635a9"
> +SRCREV = "442be80d643ba0cb5f8d43b4588621440cc248cd"
>   
>   inherit lib_package autotools pkgconfig bash-completion
>   
> diff --git a/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb b/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb
> similarity index 100%
> rename from meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb
> rename to meta/recipes-support/libcap-ng/libcap-ng_1.0.bb
>
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#133989):https://lists.openembedded.org/g/openembedded-devel/message/133989
> Mute This Topic:https://lists.openembedded.org/mt/122580911/10383205
> Group Owner:openembedded-devel+owner@lists.openembedded.org
> Unsubscribe:https://lists.openembedded.org/g/openembedded-devel/unsub [Kris.Gavvala@windriver.com]
> -=-=-=-=-=-=-=-=-=-=-=-
--------------Ka4Q8hGq5398G1g4sbHoaO8W
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body>
    <p>Please ignore. Meant to send this to
      <a class="moz-txt-link-abbreviated" href="mailto:openembedded-core@lists.openembedded.org">openembedded-core@lists.openembedded.org</a>.</p>
    <p>- Kris Gavvala</p>
    <div class="moz-cite-prefix">On 12/3/26 3:01 PM, Gavvala, Kris via
      openembedded-devel wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:18EDDA2D322F0D1A.2513000@lists.openembedded.org">
      <pre wrap="" class="moz-quote-pre">Release notes: [<a class="moz-txt-link-freetext" href="https://github.com/stevegrubb/libcap-ng/releases/tag/v1.0">https://github.com/stevegrubb/libcap-ng/releases/tag/v1.0</a>]

1.0
- fix IPv6 procfs address decoding in netcap
- fix UTF8 text wrapping
- Correct capng_apply_caps_fd behavior
- Fix cap-audit command lookup when PATH is empty or unset
- Preserve the effective flag when writing V1 file capabilities
- Fix capng_get_caps_process reporting success after a bounding-set read failure
- Report retained permitted capabilities consistently in pscap and netcap
- Fix netcap skipping processes with short names
- Fix user namespace detection in cap-audit capability checks
- Preserve cap-audit tracing when the main thread exits or a worker calls exec
- Fix cap-audit task cleanup on newer kernels
- Honor supplementary group DROP precedence in capng_change_id
- Escape terminal controls in filecap pathnames and utility output
- Prevent false capset evidence from corrupting cap-audit recommendations
- Detect compat-ABI capset calls and phase transitions in cap-audit
- Fix malformed UTF-8 handling and preserve Unicode metadata in netcap JSON
- Fail if another thread's bounding or ambient capabilities cannot be read
- Invalidate the previous capability snapshot when capget fails
- Fix cap-audit JSON output for executable names containing invalid UTF-8
- Add on-demand tests to verify kernel interaction. tests/privileged/README.md
- Fix Python capng_updatev calls that fill every optional argument
- Prevent filecap from writing partial capability sets after a staging error
- Preserve configured ambient capabilities in cap-audit service recommendations
- Report incomplete cap-audit traces, return status 2, and withhold advice
- Separate cap-audit JSON/YAML output from workload and diagnostic messages
- Add namespace scope and recommendation eligibility to cap-audit JSON/YAML
- Report unknown privilege state and incomplete inspections in netcap advanced
- Use effective UID for netcap's non-root status and report both UIDs
- Fix cap-audit YAML output for executable names with control characters
- Mark cap-audit traces incomplete for capabilities newer than its build
- Reject systemd specifiers and ${NAME} in cap-audit --service ExecStart
- Keep DynamicUser in cap-audit service advice instead of naming nobody
- Report the actual error when cap-audit aborts a target launch
- Enforce NoNewPrivileges for DynamicUser services in cap-audit --service
- Add capng_last_cap to report the running kernel's highest capability
- Add capng_update_list for counted updates in C and Python
- Add CAPNG_SET_NO_NEW_PRIVS to capng_change_id
- Remove temporary staged capabilities when capng_change_id fails
- Keep staged settings and apply other sets if capng_apply probing fails
- Add cap-audit --follow-descendants to trace children after parent exit
- Honor repeated AmbientCapabilities= directives in cap-audit --service
- Add L2CAP and SCO socket inventory to netcap --advanced
- Show packet sockets receiving on all interfaces as wildcards in netcap
- List capabilities newer than the build headers in netcap --advanced
- Distinguish absent protocols from failed socket reads in netcap --advanced
- Fix netcap --advanced builds with Linux 3.8 kernel headers
- Report unsupported ambient sets as empty with older kernel headers
- Keep filecap reporting after a file with malformed capability data
- Fix netcap --advanced attributing reuseport to the wrong socket
- Accept cap_N capability names in capng_name_to_capability and filecap
- Reject unrecognized flags in capng_change_id
- Add CAPNG_SUPPORTS_NO_NEW_PRIVS to detect CAPNG_SET_NO_NEW_PRIVS
- Fix capability names in cap-audit's Python code recommendation
- Check capng_updatev results in cap-audit's code recommendations
- Escape backslashes in untrusted text shown by the utilities

License-Update: FSF postal address updated

Signed-off-by: Kris Gavvala <a class="moz-txt-link-rfc2396E" href="mailto:kris.gavvala@windriver.com">&lt;kris.gavvala@windriver.com&gt;</a>
---
 .../{libcap-ng-python_0.9.6.bb =&gt; libcap-ng-python_1.0.bb} | 0
 meta/recipes-support/libcap-ng/libcap-ng.inc               | 7 ++++---
 .../libcap-ng/{libcap-ng_0.9.6.bb =&gt; libcap-ng_1.0.bb}     | 0
 3 files changed, 4 insertions(+), 3 deletions(-)
 rename meta/recipes-support/libcap-ng/{libcap-ng-python_0.9.6.bb =&gt; libcap-ng-python_1.0.bb} (100%)
 rename meta/recipes-support/libcap-ng/{libcap-ng_0.9.6.bb =&gt; libcap-ng_1.0.bb} (100%)

diff --git a/meta/recipes-support/libcap-ng/libcap-ng-python_0.9.6.bb b/meta/recipes-support/libcap-ng/libcap-ng-python_1.0.bb
similarity index 100%
rename from meta/recipes-support/libcap-ng/libcap-ng-python_0.9.6.bb
rename to meta/recipes-support/libcap-ng/libcap-ng-python_1.0.bb
diff --git a/meta/recipes-support/libcap-ng/libcap-ng.inc b/meta/recipes-support/libcap-ng/libcap-ng.inc
index 0f3179f59f..65de06e71c 100644
--- a/meta/recipes-support/libcap-ng/libcap-ng.inc
+++ b/meta/recipes-support/libcap-ng/libcap-ng.inc
@@ -4,11 +4,12 @@ with POSIX capabilities much easier than the traditional libcap library.&quot;
 HOMEPAGE = <a class="moz-txt-link-rfc2396E" href="https://github.com/stevegrubb/libcap-ng">&quot;https://github.com/stevegrubb/libcap-ng&quot;</a>
 SECTION = &quot;base&quot;
 LICENSE = &quot;GPL-2.0-or-later AND LGPL-2.1-or-later&quot;
-LIC_FILES_CHKSUM = <a class="moz-txt-link-rfc2396E" href="file://COPYING;md5=94d55d512a9ba36caa9b7df079bae19f\-file://COPYING.LIB;md5=e3eda01d9815f8d24aae2dbd89b68b06">&quot;file://COPYING;md5=94d55d512a9ba36caa9b7df079bae19f \
-		    file://COPYING.LIB;md5=e3eda01d9815f8d24aae2dbd89b68b06&quot;</a>
+LIC_FILES_CHKSUM = <a class="moz-txt-link-rfc2396E" href="file://COPYING;md5=221fe32b39ddfe4181d4ad339c399d05\+file://COPYING.LIB;md5=49661bf6d27e417182aec780342f41ef\+">&quot;file://COPYING;md5=221fe32b39ddfe4181d4ad339c399d05 \
+                    file://COPYING.LIB;md5=49661bf6d27e417182aec780342f41ef \
+                    &quot;</a>
 
 SRC_URI = <a class="moz-txt-link-rfc2396E" href="git://github.com/stevegrubb/libcap-ng.git;protocol=https;branch=master;tag=v${PV}">&quot;git://github.com/stevegrubb/libcap-ng.git;protocol=https;branch=master;tag=v${PV}&quot;</a>
-SRCREV = &quot;c382c641ca5730442289c09d3c3d30cc2c8635a9&quot;
+SRCREV = &quot;442be80d643ba0cb5f8d43b4588621440cc248cd&quot;
 
 inherit lib_package autotools pkgconfig bash-completion
 
diff --git a/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb b/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb
similarity index 100%
rename from meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb
rename to meta/recipes-support/libcap-ng/libcap-ng_1.0.bb
</pre>
      <br>
      <fieldset class="moz-mime-attachment-header"></fieldset>
      <pre wrap="" class="moz-quote-pre">
-=-=-=-=-=-=-=-=-=-=-=-
Links: You receive all messages sent to this group.
View/Reply Online (#133989): <a class="moz-txt-link-freetext" href="https://lists.openembedded.org/g/openembedded-devel/message/133989">https://lists.openembedded.org/g/openembedded-devel/message/133989</a>
Mute This Topic: <a class="moz-txt-link-freetext" href="https://lists.openembedded.org/mt/122580911/10383205">https://lists.openembedded.org/mt/122580911/10383205</a>
Group Owner: <a class="moz-txt-link-abbreviated" href="mailto:openembedded-devel+owner@lists.openembedded.org">openembedded-devel+owner@lists.openembedded.org</a>
Unsubscribe: <a class="moz-txt-link-freetext" href="https://lists.openembedded.org/g/openembedded-devel/unsub">https://lists.openembedded.org/g/openembedded-devel/unsub</a> [<a class="moz-txt-link-abbreviated" href="mailto:Kris.Gavvala@windriver.com">Kris.Gavvala@windriver.com</a>]
-=-=-=-=-=-=-=-=-=-=-=-
</pre>
    </blockquote>
  </body>
</html>

--------------Ka4Q8hGq5398G1g4sbHoaO8W--
