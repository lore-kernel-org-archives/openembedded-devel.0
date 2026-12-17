Received: from relay-p24-hz12.hornetsecurity.com (relay-p24-hz12.hornetsecurity.com [94.100.139.224])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.329.1797524871256648218
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 08:27:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@witekio.com header.s=selector1 header.b=Zh9yIgV4;
 spf=permerror, err=parse error for token &{10 18 spf.hornetsecurity.com}: limit exceeded (domain: witekio.com, ip: 94.100.139.224, mailfrom: egaspar@witekio.com)
ARC-Authentication-Results: i=2; mx-gate118-hz12.hornetsecurity.com 1;
 spf=pass reason=mailfrom (ip=52.101.69.115, headerfrom=witekio.com)
 smtp.mailfrom=witekio.com
 smtp.helo=am0pr83cu005.outbound.protection.outlook.com; dkim=pass
 header.d=witekio.com header.s=selector1 header.a=rsa-sha256; dmarc=pass
 header.from=witekio.com orig.disposition=pass
ARC-Message-Signature: a=rsa-sha256;
 bh=PLQJKoPpzJpuSuohIdzpR8AuV+n2jpDn0cVHhKndjJI=; c=relaxed/relaxed;
 d=hornetsecurity.com; h=from:to:date:subject:mime-version; i=2; s=hse1;
 t=1797524867;
 b=OxILUoC4SUizM2rVUC7cKHpefRgLNV+GTpSGeGyJqijR3kI5u8SZbHjseqOJyS4JqeSfDw+4
 T+YKsldw1k9inU46xjgrnZX0vYa6uCxBLTB/c7P8OeV5iZbTRS7in3kUCX4W+COE5ONyasHA26W
 kvWMocaFPxjeFiMNfjToBKH+9MoxmfuF66ke/8ELPyq3x3YhpkXLbd6P7IbfKK/7rk3hJj6XD8l
 s0h+9UYOVk5xsZZsDktbkRfU8TrFp7IiPBv+CJmbQKE9Qvvz3yaouWXF1B/vr10/srL2Bcl3lzV
 hyPi1EelkvDGjEt2kAfr2cdEyGZ7minFlde5ennxSaEzg==
ARC-Seal: a=rsa-sha256; cv=pass; d=hornetsecurity.com; i=2; s=hse1;
 t=1797524867;
 b=ZPTSX7Ar4PpYiKtILI4d0q0lT+JntECcpHQ0MaJS5fDA/6DNwDet6z+PQXnLNZjFkAo96DVJ
 /xguumrc7sJH1hH/phNvodkVKd+LGldqZlSGIVGxT8SJsL7CyYNgHuMNG7o/OTBsOnYmGZOOpXF
 dfFzbNL0X1t8XG7OszvyEFDp2rJ9KCE0l9GtehJxxg2vom3I4z4TpFeHXvdmnveWFM8MGY7Gqvc
 n0MQH87KbsxPSItBI8B5vGuWPmCuWrcCZRDYQje9fQX6Lo3MNwSYT3T7ikhqad+w5dg9fJakLPT
 cKVY1I1egfhJ/e6Zyb2rXhkx0FiNpFCjzsPd+12QHa2TA==
Return-Path: <egaspar@witekio.com>
Received: from mail-westeuropeazon11020115.outbound.protection.outlook.com ([52.101.69.115]) by mx-gate118-hz12;
 Thu, 17 Dec 2026 17:27:47 +0100
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lO/6Etju5S3J0WHwIvq1HGjUWdq5viyh5HF5odO+XUf4EedcKfpJU2ajbKE2YhO84tZnHirjgswJPgQkMsk35wZebV4xpYjujjZ2kXXbbr9jvI08IreAXRs7wDr3SCyzZP5M4/I58/hpdVMTfzj1S1vFGtNX0PhuEuUK90NxxStRXUvPbdD8f/m0TBTcmnsJxCrvuIAznBadc1tQ3DOYPWaXY2rg3ad3fOz1VrYFTaxpiXoaCcWX6XW2Aq+er3lgKHODrFZm3g1p5N8nUVh29+uJwojcg4qXvMxkuMKKQG2rfAxmvf1nC8QW0Syrk16K+5DT5jrPKtUXSb+m62XjpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PLQJKoPpzJpuSuohIdzpR8AuV+n2jpDn0cVHhKndjJI=;
 b=h2ePiyba0reqh299AG0ulC4Mg2lr1CLzciuKsnHk6Dfew4y9rt6MAWdmY8Dsna8VSvyYD5Zyko1ChoUNjL0JYfd7rs9xX6le2BJxBeSoZSH+KsOhad24MwyCyugDSUVerSXVc6TZAaq1BhLfmzGQlnGil0YtkdsmdCyVtBsLIhBuT/GnPcikNbF6yTSIkpNrECVPTqAjB3js1rgJ0ffcxDYN36BiQQn0zBsidVfCb5zf7O5ao7Q4Xn/K3WCJzKTubOl6WhGvCOgHWhChPcU12DKuFm0WMjf7vTqLK7GEOv98ZyhfqFtEe4eV9NQh6oV/jifw0HZh3gvK27mxENe2eg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=witekio.com; dmarc=pass action=none header.from=witekio.com;
 dkim=pass header.d=witekio.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=witekio.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PLQJKoPpzJpuSuohIdzpR8AuV+n2jpDn0cVHhKndjJI=;
 b=Zh9yIgV4GMK9fC+yCAXkXgN/Dpi8gF9BLvjFwaQ3jVRKszHtE3XPhYsffHlwqTkMCP6uwSwMuYFpGDHWbFmQ12AYudI1zaDmh1aj9DxG4Y4CsWt1WPFG4NNxlEIEzGVoLpcF+3lQYa3AWNJDOmCin/S3vHdRQXZOxdOJho6Tam12EiTPvXqoHTAZ3MOqV3qFO8ROcEUySy/XCRRGzfS3nnpO0H+Na/ax7EDS1Bbxy7jFurmI6slJvzV1uN/bDaAETvcEX/xBJmUrIqctRDzLjrkVAM92Sm9PVzM8X2lvHJA8m0gciyILIEAneCzFrBrKx76WontxGrUTC+0yenR/WQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=witekio.com;
Received: from AM9P192MB1170.EURP192.PROD.OUTLOOK.COM (2603:10a6:20b:388::7)
 by AS4P192MB1622.EURP192.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 17 Dec 2026
 16:27:42 +0000
Received: from AM9P192MB1170.EURP192.PROD.OUTLOOK.COM
 ([fe80::72d6:1c45:927d:c41c]) by AM9P192MB1170.EURP192.PROD.OUTLOOK.COM
 ([fe80::72d6:1c45:927d:c41c%6]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 16:27:42 +0000
From: egaspar.opensource@witekio.com
To: openembedded-devel@lists.openembedded.org
Cc: Thorsten Schmelzer <t.schmelzer@phytec.de>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Emilie GASPAR <egaspar.opensource@witekio.com>
Subject: =?UTF-8?q?=5B=E2=80=9Cmeta-oe=5D=5Bwrynose=5D=5BPATCH=E2=80=9D=201/2=5D=20lvgl=3A=20lv-conf=2Einc=3A=20add=20wayland=20packageconfig?=
Date: Thu, 17 Dec 2026 17:27:29 +0100
Message-ID: <20261217162733.1083057-1-egaspar.opensource@witekio.com>
X-Mailer: git-send-email 2.56.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: ZR2P278CA0081.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:65::17) To AM9P192MB1170.EURP192.PROD.OUTLOOK.COM
 (2603:10a6:20b:388::7)
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9P192MB1170:EE_|AS4P192MB1622:EE_
X-MS-PublicTrafficType: Email
client-request-id: ec3ab3cf-f088-40f0-a69e-afe043cd71b6
request-id: f183b86f-b240-4f42-cd5e-08df5c5aac85
X-MS-Office365-Filtering-Correlation-Id: f183b86f-b240-4f42-cd5e-08df5c5aac85
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|261022115727099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|3023799007|261021121427099003|261102123227099003|260925021911599003|260925022911599003|56012099006|260925021311599003|261009223027099003|261102130727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 1XAMbqKY5IX+5P90JaI7PvsVqPhEFhcSU+YYDYSz0j8/iPUo6xgJu4eVCtd7yYFFE052d9DF+XtQIsUOu4HQfeVJDDz63SWCSPkO5WH1OYWYIQg/774gJrsbfzBglNqOUGzjvsQ9XN+VUGuTSpVxAS9SGw0FnW6SUP0n+7EfIaWCgXoirdwQPLVhrrAdEToDOl2fp05Q4/JFlmwiNJssw/KPUXxFYSQppys510IoZESjh8/YWafrxMqF16CmAp9wA6U3jYFhj93Lv/OevpW834n4WdPti1XETUTM8bxpVEni3TwlmoxBIjmsenjQfxUQEliKun7ExuIpVk+YoqkuCn4LR/IzxqrBstkhtIhPZGNs6U5TJzP8JBWSiJrLP9Jel0GK6UMDteW81QiotF8esvgjXkK6f/C4j2CAj7Tzykb3NA63Hxkf+A60f8fOOrt5+aPZDbK2i8nLIbqfAjePM1TwWC2iXJ51Sju36h+gKTm+0XTJ+Bymebj0XelRridyLeikcXcw+p0A15T9AGF7TUVN07QbnGQ20g9iifq/LyllvozUYnzp2IXhM2veQtjUJ7WofFlrTJ9fvQPPytgJnmjVAUatH6kzypj3oaLNPCWdkpgv4hBWvMD5ZA4hyz31z3jorGn55+EUQvVb0VhGTv1CPvHSEvjFxuzYhJJYH10=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(261022115727099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(3023799007)(261021121427099003)(261102123227099003)(260925021911599003)(260925022911599003)(56012099006)(260925021311599003)(261009223027099003)(261102130727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?V2FaakMyR3hvQ2NaZ1hqRHZXczZBUHZ4WElkakpVUFZFN3pEQlk0d3l4Slo1?=
 =?utf-8?B?eXJyYUpsc1NTNWFlYzAySURZU0tPOEV6U1Q3dUY2UjRmQUloNEhtazdyY2dJ?=
 =?utf-8?B?MGlFSS8yYVJaT2RpdEFzYUVDNFNjU050cmxoM0h2RWt3dTNoZ0x2YmYwV00r?=
 =?utf-8?B?cG9ySzM0OVliamJwZ3ZkMHhsMldDVi9MbkpmaWVEWDQva3YvV3A0QXpOaFJO?=
 =?utf-8?B?WWhYK2pUZi84Z3krSmp2M2RPdEwrcGdvam54b1R3T3pzczFDK2lWVmhLUkRN?=
 =?utf-8?B?dWU1TUcyZmhGWnlnc2sxNjhSSE1Pd3F5dmUraXRVYXNRWityOUtVVTVyTjky?=
 =?utf-8?B?bERvTTgzZ1NzWjN5U210NnRlRWpFQ01acjVEbEZRYXZaVzR1bHJacGEzejhL?=
 =?utf-8?B?V0hnOG82STcrSUhhdm1rVW9aeW41OWxVc21LOElPaTJUWGUrS3V4ZUZGT1Fz?=
 =?utf-8?B?MDJnN1VZZkVkZzh5WHlieGdWcnp1VjRqbUFLNWFDVDlheFp6WGVtRGcyV0Rx?=
 =?utf-8?B?T292bW9TYUUvV3JEbmdBYmNCN1htUGVyV2poYU53cm1hZ0Foalc3Y1ZrYjJl?=
 =?utf-8?B?THZ6amVIcmVPSVgzVjR6NWFmUXdQR1BuM1YrUmpTYlRQU3VGcWVrM1R3VVRK?=
 =?utf-8?B?TWdvZFZEMjQySGpNRCtnRUM0eERUTE9nUDE0alJsUGFnOVNLUzQwVnhKUFBS?=
 =?utf-8?B?TU5OVW4raTBNN0Z6dDhTVGt6WGc0VzFUR01sVjM4NTQzYmp0Z25OYW9DMnRF?=
 =?utf-8?B?RDFBKy9VVVZJVE5WUHVta3hxRnNnbytFK3lDcytHR0VaS1pkZlBzSURWVnNh?=
 =?utf-8?B?VDk1OHQ4RWJzdTJKai9oOUF5Y2RaSVVNd3J1cEx0ampVL2NYT2NLVWtUL0xu?=
 =?utf-8?B?aDBQcnJta0U1d1hsY1FBN2NCWkxScFpRdlp6Zmo5NzhUdnZ3QUE4ZFB4Q3U1?=
 =?utf-8?B?eGc5OWUzOXA1b25UeDJ5eTM4NTRUWUZtUko4UFhoY1U0cUJnVmZjRHVXM3Z0?=
 =?utf-8?B?dWZrYkN6STd4RXNrbHc3V3hGQ2RRaFZGaEVCblNUbWVsWk45RUh5SlhDTnVJ?=
 =?utf-8?B?ZG5uN1JyYklHaGNnVnBPUGJSanNnRG9XSXEwS3VWU0ZnVXQvcmNVWW5pcUVF?=
 =?utf-8?B?cXZoMmoyRDRhQXM5RFB2NDFoNndXK29oenA5b1htMzhPOGJhRHduY2o1Ymdo?=
 =?utf-8?B?L2dHYzRGZ2RDWWFuaHA5OThuRWZud3MyNVBTUE5zSUE5N0YzKzFXSGpObWZp?=
 =?utf-8?B?VjdNaDNQUXZPNVZGclAyWUIrVVMxZHkrVFZmbDB1K1NqTTBNZytJMXBHazI2?=
 =?utf-8?B?b0t5YVBsKzg4cHUzY0p3NUJvQ0lma3puNWdmaG1uNGllZGxpQUoxOUlLUVgz?=
 =?utf-8?B?WG0rQVlzY0RnL0szakFBVWdNTnJjby96WDNnRVZRbFVuOXBnL3NIUFoyOGZx?=
 =?utf-8?B?ZTVyaGFXalpaY1FGWGhvemdBdHFmSHoydkhHWmVmUzBzRXB5aWFXWmJGVHNS?=
 =?utf-8?B?bjJxeitlblZXNHNndzB0MkFqNWxlWFozNFk1cjR6NFQ1K3o5ZCtScUZCRHN2?=
 =?utf-8?B?NnVHYWUrcEtNZ3Y5VkdYQ05Za1lFK2NPNEZweGF2ZGkraHBqWGNseCtCNzUr?=
 =?utf-8?B?aStkZjRZRVo4RWhoTXlERitQU2dJSGl2WVpxVU5Xd291Nkx1YktYSFU5WGlL?=
 =?utf-8?B?VnBjdkpYNEh1YnlraVptdSthczJpSnpVUDMzNmVtN2dNa2s0a0twWnIzMUVq?=
 =?utf-8?B?RCtDTGRRWTNIOXFUMm5qTzhidUdhODYwUU5STUUzNmlYb2c5RjIzNjNXS3cz?=
 =?utf-8?B?b3FXQlRUTjhpSEFHSWxrYmgzNnhnRmdJSEpEUFhOQTl0REo3ZUs1dFdkUC9O?=
 =?utf-8?B?dHoxS1V1K1dUWXNOUHU2ZVlGWWRlN0RqQ2dLTkw1d3NPSDNnMjNNOUU4Mlgr?=
 =?utf-8?B?NjRmL3hsRFFxYTNCRkFGNHgyVXhmdlFGa0tlWlp4UkpKWHNIbjA3SC9jSWp1?=
 =?utf-8?B?ek1ZM0xwUU5HaG82LysrUU5XYkFZWm4xZ0UwRk1GeExnVXJJV3NGWWhqbTc0?=
 =?utf-8?B?aTlvYUJjWkpNWkJoTXNqNTNwOU5Bd1kvd2dXSmtuWnA3eFlNNUhFWG5ZK3I1?=
 =?utf-8?B?ZEY3RGNpa2F1NWN3eFNPeUlVVmJscnIzek1CWFQvN2dQaktGTzBHRmh1UDlz?=
 =?utf-8?B?ZDh3VVNIYlVtak45bVlwSUNOZjJnWmthNmdpM2haV2FRMm1zWitpcEtaekJi?=
 =?utf-8?B?Rk81NjBtbnlXL2dobGl4WjBLeFNXb2ZYMHNoOXFHbVY0Rk1mT0ZvSkpIdEtO?=
 =?utf-8?B?SEtOS1RDMTBhRHB6U0g2Mi9VMTA2bkFKQ3N0Z0R6eHNjczN6V1JhZz09?=
X-Exchange-RoutingPolicyChecked: UgkCrUjBMM6sRKFNZNDqzK4KGlBvjpz5rqwRpLe38+SZt0j80sYwhY03PasyHn4VVunrHi26nEZ5GNQmbrn9CMuyh6JPSd6cvZpvdoKh0HYJGwjFyHJUpgJ/cj+gP4NnGj9blbcgkK9uGFS1MpC7F2zLtmBTwQG1IP0vSo1A3PfuOK3MkE3JsdZ4YYHzwt5vNYs09Vvvc3j8niI/Fi2eJ4adnSPA3kZd3ANoi/rEwGwwFDguw28BDE9P/sp+sTynhiW/2gu2F3SwzcKFIycXvad4aJIRg/v6fWLYP0YYQojRWodC0JWwqpafylMp1nKyCmEKnKo7gQB+1Ar07Mbp7w==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: +VhQWWopKQhT508mUx19W2zVIblOssC9hbO2SQ/GIc+qTN3hCsLzpSrnNOvlA0l7EWQBx62V6Ewfin1mrN3gQQlzgjuaQopH69GRUyUqwV7m9mjeAnsf5bdrxywRlU4VWvhbx9VZzjzxNEkv/QzVlcIhGIDuseCertaQOD34VgCkiwibaerByw/8QSVUnKOqer3sOhVQN0x5MqRSIPrYCSfJxtIu5hyKtO2cDtV5SGX94U10DAqVr3wDUndGcij2c8CpNLwn9ArG8Hoyl+riF48piI8lVlpTR+RKu9ZgBr05n4/wmSLMS8EmSXQgDP/EEhujYeyeGK7/AMQfo1fdSReAgKsFAWBkgCMu3UR2j0zfJt+6woHrBn7scokhZiVtej5HtwoA8lghLrPe/mlI7iL4UnaOprhRjiQFJ+P8ubUk06CP32XvdeQcefQZvO4PSrX5AT9Vi+C5wOAsAZZDOVU41iEmuFKcye8+xo9LlbX843WnkAHB3xMGjVVjmwta1rG5CcRYQnhZl7Gm3YqGZ8TbEbfQrlF1LncHZhwapbxX2sU0mG/14Fi3rUdkshO6k/nSUaV6bi/mJv/KGx56irwfa5zzaWBK2La+f1UN4wdgP6/X03Q7usxRltiLGL5U
X-OriginatorOrg: witekio.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f183b86f-b240-4f42-cd5e-08df5c5aac85
X-MS-Exchange-CrossTenant-AuthSource: AM9P192MB1170.EURP192.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:27:42.1883
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 317e086a-301a-49af-9ea4-48a1c458b903
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8LV6h5k3iFT7qJO+bgiX1A9MblXeuX9j2sVLmXSC511XVTUbHD7w+xR5CrABrZHNl0itiXYx6UOuLLpEMQ5jkA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4P192MB1622
X-cloud-security-sender: egaspar@witekio.com
X-cloud-security-recipient: openembedded-devel@lists.openembedded.org
X-cloud-security-crypt: load encryption module
X-cloud-security-Mailarchiv: E-Mail archived for: egaspar.opensource@witekio.com
X-cloud-security-Mailarchivtype: outbound
X-cloud-security-Virusscan: CLEAN
X-cloud-security-disclaimer: This E-Mail was scanned by E-Mailservice on mx-gate118-hz12 with 4jqx5q5THXzsScM
X-cloud-security-connect: mail-westeuropeazon11020115.outbound.protection.outlook.com[52.101.69.115], TLS=1, IP=52.101.69.115
X-cloud-security-Digest: 0727802ec12aaccfd405eb2f4ea1a30c
X-cloud-security: scantime:1.013
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 16:28:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134617

From: Thorsten Schmelzer <t.schmelzer@phytec.de>

Add the possibility to use wayland as lvgl backend. Add a config snippet
to enable wayland and add the necessary dependencies. The lvgl cmake
needs SYSROOT to be set to RECIPE_SYSROOT to find the wayland protocols.

Signed-off-by: Thorsten Schmelzer <t.schmelzer@phytec.de>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 8ae75b7ad68a64840cd516f7b1aba11ec0c266bd)
Note for wrynose: 2bb57b5d81 ("lvgl: Update to 9.6.0") is not in this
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

