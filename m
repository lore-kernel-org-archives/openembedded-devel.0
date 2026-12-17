Received: from relay-p15-hz1.hornetsecurity.com (relay-p15-hz1.hornetsecurity.com [94.100.128.26])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.188.1797524562453670618
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 08:22:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@witekio.com header.s=selector1 header.b=BwYsF9Uk;
 spf=permerror, err=parse error for token &{10 18 spf.hornetsecurity.com}: limit exceeded (domain: witekio.com, ip: 94.100.128.26, mailfrom: egaspar@witekio.com)
ARC-Authentication-Results: i=2; mx-gate71-hz1.hornetsecurity.com 1; spf=pass
 reason=mailfrom (ip=52.101.69.126, headerfrom=witekio.com)
 smtp.mailfrom=witekio.com
 smtp.helo=am0pr83cu005.outbound.protection.outlook.com; dkim=pass
 header.d=witekio.com header.s=selector1 header.a=rsa-sha256; dmarc=pass
 header.from=witekio.com orig.disposition=pass
ARC-Message-Signature: a=rsa-sha256;
 bh=VmrhuF3iDLqPbnP8/poyFZfC5hvsx0JeyzIbu/SYkHc=; c=relaxed/relaxed;
 d=hornetsecurity.com; h=from:to:date:subject:mime-version; i=2; s=hse1;
 t=1797524558;
 b=LnmU7HD4hCLsSN8431xBA0NljU7+a1aqY8tM6KXd72+07wh+s5FcJBEl/0P++D1z3lGp/7bD
 V41iH3v7qOWiGfeRsK1bom6zNCSO4QqtvnBBJEpqrOKuArMF/14uD6LSB7UOYpykR7fa/LOYB2H
 hsFmYmDU16nUVVrjKCeBUFfknkh3Be6F0/PIB8Y5JM9uUayu0Yot+rtHwjtqmgn+YnEe66gFHtQ
 yQFEcFuDBVTAWjTlUWb13Kiw1wdZ35PGMiPxGBfNot8zNWylQavzjGs1Iir6+PuqXpUiGUhsB8A
 gGrXUQ/Twsgv2p2OIM+zlveeKIwT12s0D4Gu0/2+HnPEg==
ARC-Seal: a=rsa-sha256; cv=pass; d=hornetsecurity.com; i=2; s=hse1;
 t=1797524558;
 b=siwvnRvHigBAr5oN9YXuC1R+kpq3RRtbV2OteaEAfMsg+3Yb6bJQZDBbLNpp6uzRCHEFJIka
 6kZe5iDpDBsO6Qdrec1FBHmNwIu+BHt4k5dxdFHrbkSy4FfZ9zH7fYiAIEPF+CVUXNGb7XjYxZZ
 IrwWKgdKV2sNet0N1Eooc+A+PLBCdY/RibILX+WNykZeWC6OF9uy7NhlgVgfNeF/z4AZcwrFU7+
 E5ePn1Oilxvr1dJThuY99hEHKn4y2zbf5R5JA5sfBSwk0PAVx9wLCMTF7KLL7pM2g92ZFIPLrso
 smxYOJxtAPWtmxvPLPZ7bajgn8Mmh20Ng5M9yGFSQqq9Q==
Return-Path: <egaspar@witekio.com>
Received: from mail-westeuropeazon11020126.outbound.protection.outlook.com ([52.101.69.126]) by mx-gate71-hz1;
 Thu, 17 Dec 2026 17:22:38 +0100
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IJNPxcWv4+qILTYHqzxIURzTwzOBIgwMxq109ucLqKSY/wgFJt4SbRSS25gqXwalyBskYaO6WpgylY6mLDEaJWDcyKREmwgkBiRHlxt/egDAPkhdt7IZz9gNin7OITDc0jsOTXbCpxUI5bG1tHRuKphyHHs0mmxOLOUh1x2YOvS7CCL5asgVqwrlo/VECaOCB2+V5JyI9mQ+RDYEvM/wiRuTTaW63q0Z8hF1c0V7hfqBBRlidvlCNdLOEYR7Cccgn5cA3bhlRpwuF3w/z7pEK96KL5WgzMCbh7fjlMUkJjMV8LJiBhL9bJUCwixcbVycce7l9NsM9cXtD+CKARQnYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VmrhuF3iDLqPbnP8/poyFZfC5hvsx0JeyzIbu/SYkHc=;
 b=sS+gcl13oF0mSNmX7pSmlr8r0L2NhqINexsCibt0fSRnr6oCQvVlDaLWOGmlZR+tVAMusQVfU32gh2LhTjmVgPzL9v3SUQlfmcsNi8913v5z6BlSayLA4z3d8Tq4ov1DIwev1JttF3WaLlNrHtZeCkzByv4wYGHwl5A+0/dutPVbkdUjpYma8lRmkd50I+uMet6lm9x67OQj6wc4RxQwxjNM4PGmJvNPygGef7o8lVduJD91HYgbqH3i1wFoprlh56JKgM94Vd28MeCfWK9eQMFIr+/DkXOJtgDa6b7Xj5BiQAZ7iiwbNh8fKEkvEg3A+Eq7+EFJcI0cE34jag54rQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=witekio.com; dmarc=pass action=none header.from=witekio.com;
 dkim=pass header.d=witekio.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=witekio.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VmrhuF3iDLqPbnP8/poyFZfC5hvsx0JeyzIbu/SYkHc=;
 b=BwYsF9Uk6Ucmys5gHaousK6Hd8SWpCHijOdFdxq0iGQN3lKjHm4FQOin7CVqt2epG9Dc4bHQ9Buib/Yv7NLM+OMDPe5ebwn1xXoUdP3YkWFEiAsOWVyAht0+XZ6SLYiL4/ZdrbgScXr9MGCNhlhjoMkdzYFY7KyehKW4khDEgbuqj6QDnkpzCuKFs8Q6uoXWUUj0YahHL4Op0Xts02BPzM5OzYSam5aOznmJTLLPU0G/4lDHEMUae+nN6AJDrlEZ+F7y5cSqbHiuKd1b4D5U7y9rjBerY7Kc84hqpYFPUENgwBQ8F4A9VMp+iB40/76JLDT+3mzRGCC2UY8jtGo+Ew==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=witekio.com;
Received: from AM9P192MB1170.EURP192.PROD.OUTLOOK.COM (2603:10a6:20b:388::7)
 by DB9P192MB3181.EURP192.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 17 Dec 2026
 16:22:30 +0000
Received: from AM9P192MB1170.EURP192.PROD.OUTLOOK.COM
 ([fe80::72d6:1c45:927d:c41c]) by AM9P192MB1170.EURP192.PROD.OUTLOOK.COM
 ([fe80::72d6:1c45:927d:c41c%6]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 16:22:30 +0000
From: egaspar.opensource@witekio.com
To: openembedded-devel@lists.openembedded.org
Cc: Thorsten Schmelzer <t.schmelzer@phytec.de>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Emilie GASPAR <egaspar.opensource@witekio.com>
Subject: =?UTF-8?q?=5B=E2=80=9Cmeta-oe=5D=5Bblacksail=5D=5BPATCH=E2=80=9D=201/2=5D=20lvgl=3A=20lv-conf=2Einc=3A=20add=20wayland=20packageconfig?=
Date: Thu, 17 Dec 2026 17:22:07 +0100
Message-ID: <20261217162216.1072363-1-egaspar.opensource@witekio.com>
X-Mailer: git-send-email 2.56.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: ZR1PEPF000077FE.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:918::452) To AM9P192MB1170.EURP192.PROD.OUTLOOK.COM
 (2603:10a6:20b:388::7)
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9P192MB1170:EE_|DB9P192MB3181:EE_
X-MS-PublicTrafficType: Email
client-request-id: 49cec1bf-61be-4c67-b14f-476e0e26d314
request-id: 4191c247-e7b7-412c-80af-08df5c59f294
X-MS-Office365-Filtering-Correlation-Id: 4191c247-e7b7-412c-80af-08df5c59f294
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|3023799007|18002099003|261028144727099003|260925021311599003|260925022911599003|260925021911599003|261102130727099003|261102123227099003|261026121527099003|261022075727099003|261022105027099003|261022115727099003|261009223027099003|261026140227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: HgGB1upP1wPjiz19//sOfVbdFRkYbYcuyG5QZNw8XbBkQmrH/h//xEgDZG488gfVoxF/sKfQSv6vO6m88nRhy4N6+2CKti3xUHU44QPbbkoQUeFllsLtyRxUSNeEuCxENkiC2RhOt1FHomKcLVPKGqsWlwnR/J5QPEt7y6SdD9uzhY2FNPDWnnn3KTOAQvThcIHBuveRXnWrfHr2iXhQSI9bqRX87e8PN6cB7U07wceSZe6KFOj7zctWLFpGGrdOdbkFoy4fUJp5yRCWhW7FpwfYhdf5Mxqkc2xmHwwviHZqjbJeTLiyy7AYjdF7PJHVvM1rceM5OC1PsuqXbTaxkBPVCi1wj6Xccjg4V8fwW7nLJkY7UTLvs5ZkAcn07Gib6XB9c2/nbOgUcj1x/8v8qUKkRc48pTE53/5iv5GiUpRzE+1KtmNZMJjpxQI7IGYhfuQM62Q2vwK/Ck66l6PoF08kRR3UbWfOAmqLQhH6BwCCnnv00tfHkhC4BNlLezAE55t/1F/o++0DsqxVLm8LAt+njt65KhRK29bbWJMzCycAf2X6mlHmvBpV82p5lJmjjd5a2aEIPlUuBhDq/iHs0BjlExS0CJv/BqsWyhA+K4DsknJI7leH0LMI4Ssen7uXY/pw/YLyc69o8UDevI9sHJ3+9ifJA8DfAlSStVQgPkQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(3023799007)(18002099003)(261028144727099003)(260925021311599003)(260925022911599003)(260925021911599003)(261102130727099003)(261102123227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261022115727099003)(261009223027099003)(261026140227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RXkxQUpSTWdycU5lVUNRQ29EejJ4S3pSNmRoK2tOb1EvZHVZeFJ3VXFjVWlz?=
 =?utf-8?B?MnhNSlpMZXNYQllud3A1ZVk4Q3dVNTNSbXE0dEVJQ0oxdjdtL2Z0bVdNdXh2?=
 =?utf-8?B?djU5MXQyNDEvc2Y1TlBjbXJOalpzaUZILzhwdjFrSXpnd1o0TWl1a0sycXdX?=
 =?utf-8?B?OHZRaWxvU0NHNHFPMHowV1o4MXgvOGd3OWN2NDdsRWQxWUppU2h2eGxhY3JS?=
 =?utf-8?B?eE53bmRqNzl3dk9ZOHVwUFF6aXRYWnRscTFQckkwZGlKWS9Oam1mK00vOGt1?=
 =?utf-8?B?OHRiRG1rWk1mQldoZ2k2aGxaT3FqVS9wS2VrM1VJVU5UTlloSnZFdm14dUZn?=
 =?utf-8?B?WDZGSlErNmxxRERPMG91MkFQdEZpeFdndjRjSUJ3WHJkYVprd2JueGdid0lF?=
 =?utf-8?B?NXpCb3kwVzhwZW1yRjYwTXlIb3JKTnR1eHY0a01KcjJEUlJuZW9iQVVUUDM2?=
 =?utf-8?B?T2JlS2pRYTNPUGRFcHc4Nk5rQnVoL3czRGxaaHZLRVhWMEtSZ2VzZFRVMHV2?=
 =?utf-8?B?SDFkaXVwSUZ6aDZOWU53MG1pRzMwMHBSVU8wcmxER2VWZWRkR3pNQ21ORGF0?=
 =?utf-8?B?UVRYdU5LREc1VGY1YmdoZURhMU5YS09iS3pCVEhnT1hHckhsU0lNbGJQNWlQ?=
 =?utf-8?B?S21aYVphT20wRXcrY3NNTjdIV1J6REdMUWxiZkt0MDdMT1hFU3pHRmlWVDhj?=
 =?utf-8?B?TnZkZHVlUXNqNGMycFJQc0tzMFpOb1VZQm9yVDh0VldIZnh5YmtJbzFVdHFU?=
 =?utf-8?B?M2pJSkFmUU1KcGthVjdqckhLSGcwWnBhczlub3RBaGtaR0RhbW1lLzk0Znk2?=
 =?utf-8?B?Uyt1anN0dGZLeFNhS0RGWmZtd0ozdE5TZ0tVQnQxSG1tR1MvSG0yWUJVU1hP?=
 =?utf-8?B?ZFM3OXpZMURoc3J6b2x1Q21rc2l2QklmOFNaSy9wbWZpdDBOMmYxa0hTdjlu?=
 =?utf-8?B?YlZDSU9rWml3N2ZyT1U4SjczQTZPTTJGUmpSei9jdHFGRXpSMDArZm0zWkxq?=
 =?utf-8?B?MVVLRzJXT0dnNFM5TkNpWU8yVzNDWklGbmtSWVg0aXhWc2dFbW8veFhob1Bl?=
 =?utf-8?B?UmFKMVN6bXdTYVRoNXMzcWQ5bmF2WTlhWUwyYlJLR1NDK2loSTVyaTVXTXNZ?=
 =?utf-8?B?U04rME9lZGdSdGhJaGpmazh4Y093azVBMTg2ZjZCTFYvRTlJVFBUak9Qc0h3?=
 =?utf-8?B?bU1qOHNSL2ZudDBpNHFDTjZMbmZzYmxQbm5kcWpMaUZQQzlPb1lwcUVVTjFH?=
 =?utf-8?B?RHA4bXpBV0hjMUJ0Um5HUjY1OTMxVXNzSnUwMVVpYTZpOWNJVnpHV0hUWFpi?=
 =?utf-8?B?YmVsZHFpdjdxTjZwTWZ2cFNIRStmdUs1M0M1LzNhbmphemorT2hJRFhvaGJ5?=
 =?utf-8?B?NG1OL01qT3hPZ0d4cVJEaGphazRVWUVOY1MxVC9UMGs1Z25mcElpRTJZN2ZM?=
 =?utf-8?B?WmYySFVwTlZpRllpbWlXckY2NWh2Z3BwcWtQOGt4empOZnR3eG94WjBGeUta?=
 =?utf-8?B?YTBQY2Rkbll2c0J4OGgrUlJuMWtnWCtwbTJvNUYxNCtJdTF6YitubXFTMDQ2?=
 =?utf-8?B?SVMwMkQ4RjhmQTE4Y0hJMkdkQ2Y2YUpBWEIwMnJPVGxmTzFya2JNUUVTWERm?=
 =?utf-8?B?cFdMd2NvaVdFK3JNSkhGRER1Wk1XR0lzOGZqWENzUTJuY2d3Mk5aVEZDSGJj?=
 =?utf-8?B?UllTbWhHTFF3Snh1b2wwRGpXTlRpakhIWlYvdE82M2tBSmN5QjFXTVprK29l?=
 =?utf-8?B?MXcxWjBYMGdxNTJoM2EzN29qK2Rwd1RUQlk3TytBdUNodkVqWEdoWU9wV1dM?=
 =?utf-8?B?c2NYNEtLOURhS0ZtZHphRFF4V2FGQVpjNlM1bkd2c1d0OEpTVHdsVWVKN0tS?=
 =?utf-8?B?L1pqVFBlbmx1VVNSdlBzLzRTVDcweE1ib1ZXcVc2Uld5ODNDY0RrZ0RpS0Ji?=
 =?utf-8?B?RzhVdVI1MVRER21kcWYyaW14L2JNWHZrRkFUWGNPMXVSakJnTnY4NHZnMnZU?=
 =?utf-8?B?aGs5UitwUkJtSlhhRnlPdFh5OExoa2hTamZvTHZYcjg5ZGI1Z1libmNTTmhK?=
 =?utf-8?B?S1FwY2liRUVkU2VKc1Q1cFVFNlc1ZEc4NUxzTkNPU0lDT2V2aTROM2lMUkJn?=
 =?utf-8?B?YmNPdWI0UTVjbEc5SDNzdGFTVWFmUEVYOUg5TFBadWwxM1BNOUxOeHpLL0Zr?=
 =?utf-8?B?THV6SGk1RitMQTlMQzZhZUltY1duUWZBcWRyam1qNUlxeUtYdDlnT0VXbDEx?=
 =?utf-8?B?TW52M3o5M2ZyZGVZUy95M1JBcXp5aUVJUjRCWVpkSTR6UzV1STdJc1FPQVhy?=
 =?utf-8?B?U3JiMkFONFByYWNFUWdMRXBpbWdWd2dLTkFUelFUTjl2cGhCVURZUT09?=
X-Exchange-RoutingPolicyChecked: o0U8jynBoVc8B1mKGesmuUWqf+8UagLwmoF54HQxkuI9ko07H9TrV7CxtNktVUS83YUiuO1BObFj1riXHCvJaqSS/YIccA0xF9d+Coi9JmwcHFCCT2mnGKYHWYtTP6lTu6kCWZsUvo5Ti0lm46cHBglkH+Gx0STHI7Jk3CFW/DbJb0A0zqH8FTvh4ujmml7ezaulZLnVijk864SJpmAJP+CfC3JprV0mo0ubRoHSnHfFZrwnH4jWMWWI/VI/4RZ4NmJMPJNJ+a+njan4pofvsCs6WopMlOWLPYAd4YBAKnbtLHqpKIRu0Ex1zkzvo3CXEHJnsHEbIqsJaqrw7kZGlg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: xHphMqIWyZn0T4SDZS5+mE/s4+jlg8/gpitu1LKoOirVpiRR+cs8KTQTCVFYyyOn6mfoZ3nuKYLPZ+RTnERvEnrtct8l6AGwR4efBQNeUB5k/AS5u3W8qm5dpH/XOU/k7+hoZomNNsteekBOeutS0jvCmqWgVMofq5oM/eh4pDFAyvFoN7sijvGlsJxM8hGLylIX7EfMogoUNkfkIDa18nfz/y7vunB7yrx2csp7sjdUgE9VKvvkghLCAY7iECBX0coSCT0h0pae4RUvAVEsUK4lG+E8SV5KOOi2SdOyN3mraImTVxvp+3HSFR1rQfeVlygAM8T8dEgX7h5t7Qil2HGRWLXE/ZMFahWXCMpC5q91lBaI/dJRvm60FpUGpi55wkwWCa+EHNPTINpnWICKeXYUeL0nNjCKuG5HEpXu+nK1Wq7lq4tc58Ga+1WUUNGxwAso+odDzh3gbHbdCWx8dVPhDZS6u9f46Krm6y2BGmNHn8UzkEOt6hLhljAjuKDFYbe23TX/9LxULYWF1WWAbQvJ1CLFknWKHUYzsgMIsOaJ7jddeZIdZQ4b3k/lSHrGbVGkbdqOxVzf8oXW41ATJt8E8M/os7rb+H/ah9Om4yFs+Y1lQoYaguQS2cr2iFuA
X-OriginatorOrg: witekio.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4191c247-e7b7-412c-80af-08df5c59f294
X-MS-Exchange-CrossTenant-AuthSource: AM9P192MB1170.EURP192.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:22:30.2487
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 317e086a-301a-49af-9ea4-48a1c458b903
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4OleewlijsL4kDVKjuRPfD5ITDye2LFZwyfZPgt0VRI0TCtaMP3SE1U3r0lmCfsjWAAxhcovZYd7MApPwvoPwA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9P192MB3181
X-cloud-security-sender: egaspar@witekio.com
X-cloud-security-recipient: openembedded-devel@lists.openembedded.org
X-cloud-security-crypt: load encryption module
X-cloud-security-Mailarchiv: E-Mail archived for: egaspar.opensource@witekio.com
X-cloud-security-Mailarchivtype: outbound
X-cloud-security-Virusscan: CLEAN
X-cloud-security-disclaimer: This E-Mail was scanned by E-Mailservice on mx-gate71-hz1 with 4jqwzr2B5Gz3fjsV
X-cloud-security-connect: mail-westeuropeazon11020126.outbound.protection.outlook.com[52.101.69.126], TLS=1, IP=52.101.69.126
X-cloud-security: scantime:2.330
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 16:22:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134611

From: Thorsten Schmelzer <t.schmelzer@phytec.de>

Add the possibility to use wayland as lvgl backend. Add a config snippet
to enable wayland and add the necessary dependencies. The lvgl cmake
needs SYSROOT to be set to RECIPE_SYSROOT to find the wayland protocols.

Signed-off-by: Thorsten Schmelzer <t.schmelzer@phytec.de>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 8ae75b7ad68a64840cd516f7b1aba11ec0c266bd)
Note for blacksail: 2bb57b5d81 ("lvgl: Update to 9.6.0") is not in this
branch. The LVGL_FLAGS is still used for this LVGL version.

Signed-off-by: Emilie GASPAR <egaspar.opensource@witekio.com>
---
 meta-oe/recipes-graphics/lvgl/files/wayland.cfg | 1 +
 meta-oe/recipes-graphics/lvgl/lv-conf.inc       | 6 ++++++
 2 files changed, 7 insertions(+)
 create mode 100644 meta-oe/recipes-graphics/lvgl/files/wayland.cfg

diff --git a/meta-oe/recipes-graphics/lvgl/files/wayland.cfg b/meta-oe/recipes-graphics/lvgl/files/wayland.cfg
new file mode 100644
index 0000000000..0d18cd9df6
--- /dev/null
+++ b/meta-oe/recipes-graphics/lvgl/files/wayland.cfg
@@ -0,0 +1 @@
+CONFIG_LV_USE_WAYLAND=y
diff --git a/meta-oe/recipes-graphics/lvgl/lv-conf.inc b/meta-oe/recipes-graphics/lvgl/lv-conf.inc
index 4264f20895..89a716b380 100644
--- a/meta-oe/recipes-graphics/lvgl/lv-conf.inc
+++ b/meta-oe/recipes-graphics/lvgl/lv-conf.inc
@@ -12,6 +12,7 @@ SRC_URI += " \
     ${@bb.utils.contains('PACKAGECONFIG', 'gridnav', 'file://gridnav.cfg', '', d)} \
     ${@bb.utils.contains('PACKAGECONFIG', 'sdl', 'file://sdl.cfg', '', d)} \
     ${@bb.utils.contains('PACKAGECONFIG', 'thorvg', 'file://thorvg.cfg', '', d)} \
+    ${@bb.utils.contains('PACKAGECONFIG', 'wayland', 'file://wayland.cfg', '', d)} \
 "
 
 PACKAGECONFIG ??= "drm"
@@ -22,6 +23,7 @@ PACKAGECONFIG[freetype] = ",,freetype"
 PACKAGECONFIG[gridnav] = ",,"
 PACKAGECONFIG[thorvg] = ",,"
 PACKAGECONFIG[sdl] = ",,virtual/libsdl2 libsdl2-image"
+PACKAGECONFIG[wayland] = ",,wayland wayland-protocols wayland-native libxkbcommon"
 
 inherit cml1 python3native
 
@@ -34,6 +36,10 @@ LVGL_FLAGS += " \
 CFLAGS += "${LVGL_FLAGS}"
 CXXFLAGS += "${LVGL_FLAGS}"
 
+# needed for finding wayland protocols
+export SYSROOT
+SYSROOT = "${RECIPE_SYSROOT}"
+
 KCONFIG_CONFIG_ROOTDIR ?= "${S}"
 KCONFIG_FILE ?= "${KCONFIG_CONFIG_ROOTDIR}/Kconfig"
 export KCONFIG_CONFIG ?= "${KCONFIG_CONFIG_ROOTDIR}/.config"
-- 
2.56.1

