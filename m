Received: from relay-p31-hz12.hornetsecurity.com (relay-p31-hz12.hornetsecurity.com [94.100.139.231])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.201.1797524572453207019
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 08:22:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@witekio.com header.s=selector1 header.b=i2Vq7BCj;
 spf=permerror, err=parse error for token &{10 18 spf.hornetsecurity.com}: limit exceeded (domain: witekio.com, ip: 94.100.139.231, mailfrom: egaspar@witekio.com)
ARC-Authentication-Results: i=2; mx-gate153-hz12.hornetsecurity.com 1;
 spf=pass reason=mailfrom (ip=52.101.65.143, headerfrom=witekio.com)
 smtp.mailfrom=witekio.com
 smtp.helo=du2pr03cu002.outbound.protection.outlook.com; dkim=pass
 header.d=witekio.com header.s=selector1 header.a=rsa-sha256; dmarc=pass
 header.from=witekio.com orig.disposition=pass
ARC-Message-Signature: a=rsa-sha256;
 bh=GmX5VTLaKwwkYBhnrbpfxLWCgLdOLDlGk5LQwUd+pUw=; c=relaxed/relaxed;
 d=hornetsecurity.com; h=from:to:date:subject:mime-version; i=2; s=hse1;
 t=1797524570;
 b=ZJtnCIWjaEyFBA7Xe3K4PEvtonyCDoWZwwaJWLIFvEp1KWrUHjOU2D9z309CM4Y07GppTUKy
 YyaQUZifWajRuDbs7Yw/gDp/K/ZjYEzt0enasSE8HhbBs26Fht+2UB29pNFlkh+eWAqFkAokuth
 k6ATu1KiH5+KuyskS0gujbU/Do26Q0PPAddoRrQjyDSqz1ETi7yxPkcqC8N9nUpwIMPOXvUSdqH
 DLiVGrM6Pi2DexOcYbSZ7OU8MW1nbeSRPQF4ouiH0lVX86fbaEFKcqX6tcS9+f/ozyeELQWg0BK
 zeVCqPMhDgmE2nMdKb4BwrKddidb8jug7MUIq2qWtJkTg==
ARC-Seal: a=rsa-sha256; cv=pass; d=hornetsecurity.com; i=2; s=hse1;
 t=1797524570;
 b=WaZBPpKv4cxCcOyFAL2YsAEKMfEq3inbpeiW7Xw/Ote9XTLJAeHlEyIStmvx4T93RLMR6iAc
 +0W5kdAJxuF9SzFuE6jgWgMmVXu05CPLjeomo/lb7kDTaA2XK8TCuVD6zbpRkIREbeiRq+qZY6k
 XXKMdAfZuPXMEbixQMpOUApLYoq3nMaZx3fs09Hz7KZ7T5LkUohol9t/8uyJIPHML24p8bZ292/
 R0xGMglI6gdTmWaar1W9KS7Z5tnNrDTDKF34vrnKbkYxljvVq4KoZVTi5tioENesqcrp+wzAcNy
 RoLaJZmQ74XphSGv2lzj/2gVuNRrS+Gcbz7xx6he6pTQQ==
Return-Path: <egaspar@witekio.com>
Received: from mail-northeuropeazon11021143.outbound.protection.outlook.com ([52.101.65.143]) by mx-gate153-hz12;
 Thu, 17 Dec 2026 17:22:50 +0100
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JRtnOhBlRHXcYxiVJ8EGvLXCLGdipaT/w6mdgKatcAyeGeHxA8TC/kXrg4ujGKK3vnDgJQVzEabpba7rbN6fdrNZ4UyR04whRgjDIG/EhpGK6y5G45D+2F0iJB6zxcqAGm8Pe1I9jUzzqAzsoJQGSMwfjSyGcD+cL4djI6uhQEYRL8Fjqbv0ZNg0NR2PzaRAM8mYQkmWSVRgErT5rMuIUztCywl3KDcZIX/PidpyAfJb5NuQfgPL06qZ5Rzl+ev/F155td5lzzzewVk0Wrk+XAcYxjP66eUFcR15Q8gR1p9Vx4Y6ke68Fj7OMnQVH+XlRxIcpqsXD2YxJVscvdINqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GmX5VTLaKwwkYBhnrbpfxLWCgLdOLDlGk5LQwUd+pUw=;
 b=LNFskLJWv+y8tB/BUH0CT6gV0OgKqcwVYTQLN94SN2Br974AfKBHtmAOfhXNZBCCnhiCoGYsk8U1wZGB2Nmge7TFEknBxJqd5SRckWIT03InZq3HxKj1ytccWqmuIZt3Ajy9DtNAeDeGZHpxeI7R3jW613ou+mVds5kHwEG3TrUgjBXeOQvY7R2HqnN5EizBlyhLCUIHhDVApvNJndAZNPzLdWVygDZNGGqRN0TUUGIO7+xg0hhA9ultPeSZP1H2DLf954seFAbToXs5DWQVbC2Rn2xDEtdsc6xol9yMsDtPBcleQ13w2F/diGAfwSN6MGy1slr3kiWV4ThEL+q70Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=witekio.com; dmarc=pass action=none header.from=witekio.com;
 dkim=pass header.d=witekio.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=witekio.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GmX5VTLaKwwkYBhnrbpfxLWCgLdOLDlGk5LQwUd+pUw=;
 b=i2Vq7BCjdXcsdITJ5baoJFajUYkahBuWOAN8Cwp7hChne5yyVZWKvgSOxPpfRpf3ViIq3luF7tWAiIL8qUa1QYlOCkqRg4YYnvFClSQfa+hF7Izztpn+oL9nt6vYMrU0/9oV9z0NW1ZVLR2PkkcnQrkSAU6d9tsoSkzLD03b55cj9OqwC9gVcB+4f8SZQZEPxIELM3GsBaZJRzqtdpfUTuByLkGopTsJW+ctej7L8qWvStNTJxU24jhtnjNQXvqMwznfYDxuKc1f4id5Kym9Id9bgOa1ZKYpFRGbeeywH57cPj+ninNoNptm46g3jIijC+w4sIri8y5RIbMDtBwnHw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=witekio.com;
Received: from AM9P192MB1170.EURP192.PROD.OUTLOOK.COM (2603:10a6:20b:388::7)
 by PAWP192MB2511.EURP192.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 17 Dec 2026
 16:22:44 +0000
Received: from AM9P192MB1170.EURP192.PROD.OUTLOOK.COM
 ([fe80::72d6:1c45:927d:c41c]) by AM9P192MB1170.EURP192.PROD.OUTLOOK.COM
 ([fe80::72d6:1c45:927d:c41c%6]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 16:22:44 +0000
From: egaspar.opensource@witekio.com
To: openembedded-devel@lists.openembedded.org
Cc: Emilie GASPAR <egaspar.opensource@witekio.com>
Subject: =?UTF-8?q?=5B=E2=80=9Cmeta-oe=5D=5Bblacksail=5D=5BPATCH=E2=80=9D=202/2=5D=20lvgl=3A=20lv-conf=2Einc=3A=20adapt=20wayland=20packageconfig=20for=20LVGL=20version=20=3C=209=2E6?=
Date: Thu, 17 Dec 2026 17:22:08 +0100
Message-ID: <20261217162216.1072363-2-egaspar.opensource@witekio.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217162216.1072363-1-egaspar.opensource@witekio.com>
References: <20261217162216.1072363-1-egaspar.opensource@witekio.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: ZR1PEPF000077FE.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:918::452) To AM9P192MB1170.EURP192.PROD.OUTLOOK.COM
 (2603:10a6:20b:388::7)
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9P192MB1170:EE_|PAWP192MB2511:EE_
X-MS-PublicTrafficType: Email
client-request-id: a0ed5387-469a-4085-8cb8-33c0b32fa559
request-id: 737b084e-32da-450e-ee02-08df5c59fb43
X-MS-Office365-Filtering-Correlation-Id: 737b084e-32da-450e-ee02-08df5c59fb43
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|261022105027099003|10067099003|261028144727099003|261026140227099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261102130727099003|261009223027099003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: iWPwV2dV4sQ2o/gUZ/QT/6bRXS34OKN8FtOpnGhnQAUIqFwIcfkKU3n55N9S8aocNe3t9fazd0RD6XAH+IACGq82LioABPoN9vazP1PC0hrMQRmxha/ZJjYzJZjgJ7/8XFtl46uwKwjB+G9i1H/E1qDDL2JlsDrXFDG/MVet/W96VdBlkmowNMc5d+q/zEiLwUItNzoQXW4jBtf37SdmY93QjppV91MLi1s2KUtdupxc28F6NOwJRD2/IC4brz86W+78l1IvVY731sdf2PXIdp5UTrt8ki+o9HTOk7CVza7+SGJIunkmr4KHFKbVMSyBaRGyApOebMr/gVpQozDV9K841P1Bq5lh1s3MQJXAAMM02/5ur/AShxF54ZG/RN+pVj3gFZHJQ0JalwyU6pxLIkH+oF7Dzfi2fu9bOBduOvvjEuDnP2O8ph9P4KW1yQsyH1NPhdB9VBlCjUYhQ5p9CeZCtrBBIdItzBfGu9dCqUcNebYD1YolZnZxeV+bQplWNNWeuDEDV/F9d5cPK6/XKettFN9V0t+/pAZyRfuYxZLnP1CVfKCt7aVxWHMEYdiGxQzYrjj53WA9TZ8UTHPz/sRz5hGALzHwvw6LGW74jAIbIltT+P0xd8ang3bpLWcAZeMNLTK2Qe5sIvyNulwchmz2foDRjM82JnMGI9/V5LU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(261022105027099003)(10067099003)(261028144727099003)(261026140227099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102130727099003)(261009223027099003)(56012099006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U09iZGZqa2VvQXVOb3pJWGk0UU10WElId0I3Y0l3bWUwSGxZd0RTNmMwWjkv?=
 =?utf-8?B?KzNTTk9vQThKSXFOZkZLRHdpZ1VSWDcxTnhOYXBNM01FWWdiK2VHbE5HN0E1?=
 =?utf-8?B?VWEzQWlxT29QeTY0NlZwcXEwMWZEdXNjMTV3cVBjY2tNdlV6VGdGRFc5VkFz?=
 =?utf-8?B?OGROQXdPWnVCMFQxZWp6RGlvV3c3R3BZZStvcjhXWHNKSzRtQkpFdGQvcSs5?=
 =?utf-8?B?azZZYTN1akQ1d0hLNmczejBIRFpEelEveEZrdVNkTklqWkVHNWtpZm91VVgr?=
 =?utf-8?B?T29xb2RaTlJHeUxvQnRkK2k1WmNDcXMrVHYzUHlDRlY1WHRvTUxkVWVXMWZC?=
 =?utf-8?B?VUlHUDVab0dQRFF4ZWhid0dCODF3QURtbmJvMlNsSGQvNWxYNVVEU0pmZEJV?=
 =?utf-8?B?Vnp0U1poVmVFSnA1YTY5QThDZXJJTVgvR3dJWUVjelVFSXN3MlZxU2FEZUxW?=
 =?utf-8?B?Sm1pNVpyNy9Vb2Q3L3RJRlFyYkxLKytPdEFnbzZERzNoMFMrVXJuUXRRU0JN?=
 =?utf-8?B?SXg1b0FLWDcrQ0h2VmZlNVNJQzNTNkxhOHBrd3ozdkx5SytDQXBBcjFsTjV3?=
 =?utf-8?B?Z3Y2TEVEZVZUTXpuM0YvYnExc3JWR0djRGR3QVJxc1BTTy90ZUg0WlRMSmw1?=
 =?utf-8?B?TlRtZ3lmd1B0cGxKbWQ0OERFaGxKU2lCK2hxdEVvbHBnRmdIUWw3RkxNL0dD?=
 =?utf-8?B?VEFzam9obVFPdkhYSFgvNTJJVm1paUVNS0J1L2t1ZVdFcWV3RFVtR1FRcDJj?=
 =?utf-8?B?bW1EMms1ZW5CbTRIRDNtZGgwcDBtN1JxYlZZek5peUwxQkZiQ2IvVzhhbi81?=
 =?utf-8?B?cWlIUEkyRTBDbnpSTFFyVm5tL2twaHlQWUZ5WXJEa1dxOFNYRlZtVmFHKzJX?=
 =?utf-8?B?SlpybFRMME9iNWxRc0dEQS96Ti9mdmNWalI5cnJZK05NNU52WFFuRmN2d3Ja?=
 =?utf-8?B?OEtpNUxzdkYxWlVsWGs1TnMwVXZSR2dDdTZ6bDErUGlxQmNncENiT2E3WXlk?=
 =?utf-8?B?MStack1ac1ExL215Z1g5dzVlY0htcDZ1alZjU25MYU9RUEhtTXdNS2YwYVVr?=
 =?utf-8?B?K0F2ZEtTdGUyMzBDL0piWmdtWXA2M1BrTTNKK3BmK2Q2c0xIUnZUdWJpYURK?=
 =?utf-8?B?ZmUvdWFYLysrbkhhemU4SnZwNmRYT0k2Uis0VDBQTkd6WTl0UmJHWk5QaEFm?=
 =?utf-8?B?MTF6aDF0Z0wwSU05QkVQMTlGbFRCNUZURGdnK2p5c3NWTCtUc3IyR1ZLWklR?=
 =?utf-8?B?Wkk2SnorSUh4Z0l0Q0plcjFacHNFb3FaU1FKLzdXemVucEorTW9sWWljZ3Bm?=
 =?utf-8?B?QjNDYTdWT2JLdHQrR2Vla05kNVFKRVRySEcxcHc5U241aG5lSm5raFZlaWl2?=
 =?utf-8?B?aFYreDR4OVhnZnNvMkI0SWFvL3liSDdBanIrNGQxc3NXMENMWGNtRVBKczcy?=
 =?utf-8?B?c1NCS1M5UDMwRjlIVEo1THNLdUxuQ3lNVlpvZnl1cHc0d0NMV3BPUDJmc2Ny?=
 =?utf-8?B?UGxDcDd5NkVXR2xiZERHTThUUERNY3pCSDJFVWNOelVCYkFDK25NZUFmOXVW?=
 =?utf-8?B?anVobWRROU51elF1alg5K0R5U2x3U3dVcUhzQ3J0ZXhOOUlXUGNrUXZWTnNz?=
 =?utf-8?B?YWFmdk9CaDlxQlVzNUxrOUlOdmpmK0MyZzAzc0x3Qmk4YythQU1EL0dHRlJp?=
 =?utf-8?B?YktQRUlkblFYZEJqVjlJaytLczIvQjVYbXNMemFVN0F5K1BxUkxCdnlBME9O?=
 =?utf-8?B?eGpabXBBRlA3UTBmdWs4eHRQWjdta1hZWmRmV2VhekVlbUN1UEh2Mmg0N2FY?=
 =?utf-8?B?Z0hhcXZQR0VmdUlRYjVGT3VQdlpoTVdmZTMvRVJsNk1qQlYwUW9aRmIrVUtF?=
 =?utf-8?B?QjFMRjFMTHRkbWYvbkhnaGVpMUlxU1hhaTNYdEhHdjNVcUtQWkpBYlFicDh0?=
 =?utf-8?B?Zk00dHJ6Rkt0aU5jRHB4bllaRXZTK2c1ZnNPQnhuZHlyZ0hsTkRITnQvSjgy?=
 =?utf-8?B?QzM5T1JMemkvdHVnRjJMaTlXdjQyUFZJTnU1N1V2NEcvYmpKcFY2UU43MVJh?=
 =?utf-8?B?NkxEUkFKZlRwNVgrbVdRSDVocjNNZzFWWEkramlJK05XaWFOb0swbUdkVkty?=
 =?utf-8?B?cmt2VlFZRkhna1h3TGE4K1J6cnA4bU1lVHlNQWJMc2RuMjNjcldWMEl5YTZE?=
 =?utf-8?B?bHA3Rmg4bUwrdG9NMmNMU3hYR2hTN094d2RVZS8xazg0ckhCKzRQbWNiK2tZ?=
 =?utf-8?B?MktyYkI4Sm4xbVNPZmlheW5WaVFQRkhKdXBNWHlLT0grYWdaREpxSTJsNTU1?=
 =?utf-8?B?MHp5VkNYL1lZdEJWclEwMmM0TC84TGR3TFllQ0JuZDQ4YUx3UkFRZz09?=
X-Exchange-RoutingPolicyChecked: UFmt76VGYE/r+nUFZslmsVAI5kudRV2RYqGxYBWNz8WGd8QhsfYNZ035S4ylWCJGUWRfD5EsXtafGMniQ6WSdgGfu3IaC9yFKH6H+aprcTPBIftNspS5TsMA14lY9ZqqbER88azZiE5G/wzkcPOY65XfamQTtMpBIr7SGVekXQpb6g2t/Nhh5S5q2JfBlqJDxejXDMg34jPE+Jmh3KUBD79NYT7UBEfBhh+GuMxf2oBBHEE4YyAuC2jm0NVRG1Dmbt+wzT//HyLa82S9zCpqkSnk/WiKh8yf599v+sxW1SyqcaE32Q1mipN0nQyoDXdN+vXjnWf1ynbNExHiYtPZQg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: sucgm/jiQXbyAGUdCOKiOOY4N5F0YY0I1VeOA/nckL0MeiIT2/H/i26jI95ZS8T4Z2kXih26JcIEBPC9h8H6gR98vxGxKaC4R5N6xR9GSoBKKjbsyz7IlUjluPkeLEAmJU+ejRs8nmY/Fw3Ast3z706z+UXOFasByDmBLP2ciFg+5qzkqVZ65WFubU5ImWw2O8YbSEciQ1tyDlfQp2mAnqYx75v9NhSD/FA8emPTIpUTRb20L/KvMfl7/nnkZY3B/trJDnWXBRGT0dk0XM5qdc9nQTtn84C12HpdOAXF9uZTrbyoIcZYeii2sfPDA16PxFdLvOCNrxzgbfF/kwnhZF3dVUguiBbWQu/UJ7aSKW31zI0VzPAN7YAL0fHDTM1KdmdqTWMq9c3otLC+Ah5v3UONuQneNp5C+Txu4enxGzF1J3bWfQQ5EX9BA7EXfDxdYXo7elu5+aIxXrpSqwdfDF/n9DgjSmf5Smj5z8JhP3BI4e+9IeQb4cEgDAp510N9SIgob97M0loRGtlu3TZuaqJv4cSM+/H1ncufbgUR4CGWySaYFI4tpe/30pC8VvkhwUMcT6zbduPuLNIIHCFzHcOdiLidf3doeb2t88Qx6WEieyoBXSnX4a1DTzT7WujF
X-OriginatorOrg: witekio.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 737b084e-32da-450e-ee02-08df5c59fb43
X-MS-Exchange-CrossTenant-AuthSource: AM9P192MB1170.EURP192.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:22:44.8042
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 317e086a-301a-49af-9ea4-48a1c458b903
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: czEq0PnCL7VM+ZBfZ7nSA7DmBMd2naBr6/r7GIwwO1z6dzFCx00aqWZ+sTtrMQT6IyfK/s8D9Z5lpy5OTEj+aQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWP192MB2511
X-cloud-security-sender: egaspar@witekio.com
X-cloud-security-recipient: openembedded-devel@lists.openembedded.org
X-cloud-security-crypt: load encryption module
X-cloud-security-Mailarchiv: E-Mail archived for: egaspar.opensource@witekio.com
X-cloud-security-Mailarchivtype: outbound
X-cloud-security-Virusscan: CLEAN
X-cloud-security-disclaimer: This E-Mail was scanned by E-Mailservice on mx-gate153-hz12 with 4jqx072PBjz5YcP6
X-cloud-security-connect: mail-northeuropeazon11021143.outbound.protection.outlook.com[52.101.65.143], TLS=1, IP=52.101.65.143
X-cloud-security-Digest: b17c3eff4083acdab150822291534cef
X-cloud-security: scantime:1.056
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 16:23:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134612

From: Emilie GASPAR <egaspar.opensource@witekio.com>

When LVGL version is < 9.6, the xdg-shell protocols are not generated by LVGL,
so it is necessary to generate them: https://github.com/lvgl/lvgl/blob/release/v9.5/docs/src/integration/embedded_linux/drivers/wayland.rst#building-the-wayland-driver
---
 meta-oe/recipes-graphics/lvgl/lv-conf.inc | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/meta-oe/recipes-graphics/lvgl/lv-conf.inc b/meta-oe/recipes-graphics/lvgl/lv-conf.inc
index 89a716b380..618611cbb6 100644
--- a/meta-oe/recipes-graphics/lvgl/lv-conf.inc
+++ b/meta-oe/recipes-graphics/lvgl/lv-conf.inc
@@ -36,16 +36,19 @@ LVGL_FLAGS += " \
 CFLAGS += "${LVGL_FLAGS}"
 CXXFLAGS += "${LVGL_FLAGS}"
 
-# needed for finding wayland protocols
-export SYSROOT
-SYSROOT = "${RECIPE_SYSROOT}"
-
 KCONFIG_CONFIG_ROOTDIR ?= "${S}"
 KCONFIG_FILE ?= "${KCONFIG_CONFIG_ROOTDIR}/Kconfig"
 export KCONFIG_CONFIG ?= "${KCONFIG_CONFIG_ROOTDIR}/.config"
 KCONFIG_CONFIG_COMMAND ?= "menuconfig ${KCONFIG_FILE}"
 
 do_configure() {
+    # Generate the xdg-shell protocol needed by the Wayland driver
+    if ${@bb.utils.contains('PACKAGECONFIG','wayland','true','false',d)}; then
+        xdg_shell_xml="${STAGING_DATADIR}/wayland-protocols/stable/xdg-shell/xdg-shell.xml"
+        wayland-scanner client-header "$xdg_shell_xml" ${S}/wayland_xdg_shell.h
+        wayland-scanner private-code  "$xdg_shell_xml" ${S}/src/drivers/wayland/wayland_xdg_shell.c
+    fi
+
     cat ${UNPACKDIR}/defconfig ${@" ".join(find_cfgs(d))} > ${B}/defconfig
     defconfig --kconfig ${KCONFIG_FILE} ${B}/defconfig
 
-- 
2.56.1

