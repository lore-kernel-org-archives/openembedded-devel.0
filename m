Received: from relay-p36-hz1.hornetsecurity.com (relay-p36-hz1.hornetsecurity.com [94.100.128.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.305.1797524873235340240
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 08:27:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@witekio.com header.s=selector1 header.b=MFm9QB4e;
 spf=permerror, err=parse error for token &{10 18 spf.hornetsecurity.com}: limit exceeded (domain: witekio.com, ip: 94.100.128.47, mailfrom: egaspar@witekio.com)
ARC-Authentication-Results: i=2; mx-gate180-hz1.hornetsecurity.com 1;
 spf=pass reason=mailfrom (ip=40.107.159.108, headerfrom=witekio.com)
 smtp.mailfrom=witekio.com
 smtp.helo=osppr02cu001.outbound.protection.outlook.com; dkim=pass
 header.d=witekio.com header.s=selector1 header.a=rsa-sha256; dmarc=pass
 header.from=witekio.com orig.disposition=pass
ARC-Message-Signature: a=rsa-sha256;
 bh=GmX5VTLaKwwkYBhnrbpfxLWCgLdOLDlGk5LQwUd+pUw=; c=relaxed/relaxed;
 d=hornetsecurity.com; h=from:to:date:subject:mime-version; i=2; s=hse1;
 t=1797524871;
 b=G+xjr6z8TP2jN6xazu/mzD/QH8zRcdX8YOp3Fej+8quWsc/R3jUAd+0r/rzC0egAoQgZKDBG
 PdwPO0rB7DnnkuwwbJMU925I2YFpj/Azkj50PTBOm2OACnI9854carLEGRdIpn+Z8B32m7O/b2b
 +N4q/Ike8zqw4C9fS6/Gaf0it/qdpyD4CQypIYFlOfZNynvjfpLFtN/1gd5jd2ANCFZLGgZTfhA
 65sGPhvOhrz+5E/jS9gxgIVeJAHLOU61s+b75g2vLCQqFVSsUUvF15t7rZhqAitPQrtgUDZai8m
 cbPjr1WUN1JFHQ6EDpZmIjiv++l1jR4ZqFOrDquFf2PqQ==
ARC-Seal: a=rsa-sha256; cv=pass; d=hornetsecurity.com; i=2; s=hse1;
 t=1797524871;
 b=Z5Sfwml+Q+ELeaFb160/vAiIqlkiyx9u7UL8faFeNMqaxffGBXMvPVK3j8V91oy300EFAgjx
 bwmG/7mHce20rxe8Y80pmDqszWejs+QbfjdNe4JEmY2K98uNqfkieuSKFXjDmYcH7rzJn22IR6X
 KNnROxd3CBlmBcTJHLSNf+d0El1a9hEtkdOqBDz2Rrw+g3Xd+7SvYhrFmk5q7xRrZoTNhwuGkhu
 HzfNgI1/QysEn1Ov480XsAvjNf+aOAr9k7E6VAUWhmwuZkM+vYJ1j9bDssaUprNg3d2k1w21uWv
 eUi8dPs8nJrl9dg7PciQnPoQ6uHQBmAS+NpTOnnQHmoew==
Return-Path: <egaspar@witekio.com>
Received: from mail-norwayeastazon11023108.outbound.protection.outlook.com ([40.107.159.108]) by mx-gate180-hz1;
 Thu, 17 Dec 2026 17:27:51 +0100
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qGHQyIaBHKBfgZ9gcVN4qDdN1/vY7lDWVw4wyH0z276z5Xedh8shmXVUsqCB1UxKBMVAP4DsC3oToEwXCF/TB/GunMKMr2qydORjgwJQMwGEbWfhF0GoBgc43Q3n4rI43cdKsEMvd2IOO+D6eYWLWkVRSQj0MfyHZhLDD/4kS1FzfE5BQmDpdYEKBFrg6rNODyvj5T1BP1QqRsCFgTIAtkpZDQiSzevZx82g4C2YVzsPppd9uHMVE1LTFJxwSHfZub+jO+R/gBbkMoPAwiR1nSaSn5IiuAV+8EUbLV8zjpP4SPTvrPDFnFUv5oxrxt0D4gocD7KF4IY8AwL1zLjw8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GmX5VTLaKwwkYBhnrbpfxLWCgLdOLDlGk5LQwUd+pUw=;
 b=rHsweT12rAHYeBS49/NX26ul1sqGWZD6m/ojJvQSGUeGrwJdQND3/9ngaUj3jhTXsjamtHpc4x8egUkdI21fXHxIfixIw6O8zb/VroruQWXPt1MDXLTsxzlLozz0bTYqw7QAMg0qorH3rzZbyRbiitqyibAxoMbqENRyfVYOSR80dplV2CRm91/epE+0H+gRors9MwBtDXmwOrQvBpRiDbjhn+8KZR5z/nd6Hmct4sQrzihg1M9fdMveZOIou2oD7a3LzM9zFIvQVWCCV5lsJITqds4t7SFOqgMzLCq2hf0vUKeV9OHkyfq0dTt6G13w1M1UVzeWpPay5k4mJw228g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=witekio.com; dmarc=pass action=none header.from=witekio.com;
 dkim=pass header.d=witekio.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=witekio.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GmX5VTLaKwwkYBhnrbpfxLWCgLdOLDlGk5LQwUd+pUw=;
 b=MFm9QB4ewukIaSiePXX/cWu4p9GzTPLSidNBnF1IUZBY7WfRI4qnvmiR+65rDMXe7MI65xBCOZOqOwnfRsIWDbuqhLCtiB5Pu4PMwJdxFQaGdDAsmMNHkt3ImQlurnYLy+s8cO632NnD1uZQU2JK8MRmVwbcEnX2nGexRB8cFsVnE3ENMEpX4rJCTCaz6CNw1QYOVwo4k8BfGSosMQPJl07Z4xBkIswveQ7njZimn1v1AnNAlqYoHSmDk+2TzVi8ssC9nN+mQlwQ3NUu0C4ZGmNYkR/sUkQt4BYtWxenvUbzE4dbvfR1CUSIvsujWeBBjIGhlLoERxIvF/FzN8xIKQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=witekio.com;
Received: from AM9P192MB1170.EURP192.PROD.OUTLOOK.COM (2603:10a6:20b:388::7)
 by DU0P192MB1613.EURP192.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 17 Dec 2026
 16:27:45 +0000
Received: from AM9P192MB1170.EURP192.PROD.OUTLOOK.COM
 ([fe80::72d6:1c45:927d:c41c]) by AM9P192MB1170.EURP192.PROD.OUTLOOK.COM
 ([fe80::72d6:1c45:927d:c41c%6]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 16:27:44 +0000
From: egaspar.opensource@witekio.com
To: openembedded-devel@lists.openembedded.org
Cc: Emilie GASPAR <egaspar.opensource@witekio.com>
Subject: =?UTF-8?q?=5B=E2=80=9Cmeta-oe=5D=5Bwrynose=5D=5BPATCH=E2=80=9D=202/2=5D=20lvgl=3A=20lv-conf=2Einc=3A=20adapt=20wayland=20packageconfig=20for=20LVGL=20version=20=3C=209=2E6?=
Date: Thu, 17 Dec 2026 17:27:30 +0100
Message-ID: <20261217162733.1083057-2-egaspar.opensource@witekio.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217162733.1083057-1-egaspar.opensource@witekio.com>
References: <20261217162733.1083057-1-egaspar.opensource@witekio.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: ZR2P278CA0081.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:65::17) To AM9P192MB1170.EURP192.PROD.OUTLOOK.COM
 (2603:10a6:20b:388::7)
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9P192MB1170:EE_|DU0P192MB1613:EE_
X-MS-PublicTrafficType: Email
client-request-id: d1d03ac1-c321-4628-8d6f-4413bc95a456
request-id: 4a6a30a7-ef5a-4a64-920c-08df5c5aae24
X-MS-Office365-Filtering-Correlation-Id: 4a6a30a7-ef5a-4a64-920c-08df5c5aae24
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|261021123027099003|261021121427099003|261026121527099003|261026140227099003|3023799007|261022105027099003|22082099003|18002099003|56012099006|261009223027099003|261028144727099003|261102123227099003|261102130727099003|10067099003;
X-Microsoft-Antispam-Message-Info: s524G8sUyaYiLazPBJG3PQHoVD+zHYsOvzifqtWbcKPUP6X8h43OGvOXffai61MdODqZ05Tqt+EeP1O1GhjH5VG2vUkrOGVf0mqJ6PYvbynRAlRbSuq6fDKT5nzjJDbr6YzZt6X0517NSAsY54oHlxSbeBQ5mHHUa0DNXTdvenvyQ/8hxCaSLHrA1b60zdmAry8LfTVdur+MZhztAhPrfZFAIsavnRYSo5lpRPHinYQu+VeiTHzX9dYyHjkEjx6e398eeOcdVS49f034S3zwjwPQ2VUeYfJ5TucZuo7Cgy66guIYSKJKHE6yV1SBX+XVTJBujt/YccBi1IAdLqKDHw0PZT55aSi0DHVfPvAS48DF/LZCHeGnHvArHT8oai+KUaONT9L4PsIUw26MERCFVRJs+clnzTqUI8q7s9d4kxlu2578EFOLIYvznLHId10v8KAwfJtFLodJCjmNEIgBSlbDCx/b56tZrEJdaej4S6KKwXpWCPV3Sz6wFBaWV6YC3gUPetCl9XPyAmfnF5t4Z4HVZkWWKJ6NOKJFf4dDonenGG2BA+eDrtQS5BaRL2I3flAp6t+ecE/VdyeB5V0jhX9mx0g5xT9Nqq1B12pipLIobdph1S1exWkM4jlImLtdZcN2mwilipLc2ZnTuHY/3H9Jy5TjcXrhuZkr9lZoiQY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(3023799007)(261022105027099003)(22082099003)(18002099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(261102130727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?T3JCOEFZRzRiWDdnR1poc3lXUHV0VDJTUG15NWI3UjltNS84UFRUSzdubVhU?=
 =?utf-8?B?bjNiMS9ibWFqU0E4cnQ5MS9vVXBrZFZjU3FEeDdtdHJsbFl4Z0tvYUZBODA4?=
 =?utf-8?B?L3dPMG14V2ZHNlZOQlNJZWRTRDFOVG1JK0VITE91QkQzNVdybHY0WU81aWxq?=
 =?utf-8?B?emZMeGJac2hpNExmVVRRN3RmcGdocEtRQ1lTSzlBREY0Rjh4TGdOSUloeldI?=
 =?utf-8?B?Ly8yMFU5bk1VNFlLWjA0QnBrTmVkN0lQcGpXbVpLVGFYbWJaWWFoWW41TlVD?=
 =?utf-8?B?V1RuNWtBdE1QSU5obkF5SGZPUG50OTk3WjduUkJ0Skg2RGlBMGZDbGJLVHBB?=
 =?utf-8?B?SVFHR1hvUjJwbUdPSGd5RCsvL1JBYm1qNzBXc0ZoZDV2SW1BZ0hJODYwUmVX?=
 =?utf-8?B?LzNkWDJoTTQ0a0hOUENzc0YxalRDYkdSeXdDVWtZN2ppT2JKYnBXRWhCSk8v?=
 =?utf-8?B?WVg2RTZxOWo3ZzJEb2pGbkRsVlFLY0U0QklRbUhlckpaQ1lwcjVxWVFmTEh4?=
 =?utf-8?B?TXd3Wm9pMHpyYWRRNFFnSXhVdU1IS1RBbVFVVWgyWkpuTkJiNzlybStNZGx2?=
 =?utf-8?B?bVJVWTF4Ri9QK1BPc2x2aXBmTTFIZnhBcUJUZ1lIU3pHZWE2VGZRWHA3YmF2?=
 =?utf-8?B?RW9MSzRlbURnSEI5N1haN2huK1FvZlgyNGZ1RlJ0ODRWY0ZjSDdqN0FsQ3Zh?=
 =?utf-8?B?NFMzb0JycUloWHB6a09WTURPQkJ6ZFNnQlRscGYrSll5VEJCSE03QVNTNHdE?=
 =?utf-8?B?WnlVQklxdzNsaGdhTlRMWWdNOHZCY3hGR2daY3NwN28yUXlvUTNFM2swV2hK?=
 =?utf-8?B?RzFLZmxsNllwU0xyQ0szSGFSb2RXMms4eGhvUzIrMXdsandrRUloRlMwZnFk?=
 =?utf-8?B?RHdUd1VlSDRhdkJVSFFrWVlHU1Y4NUNDOGdwaEczeS9VWFYxZm1leVlxdnZH?=
 =?utf-8?B?ZHB2OUFCSURQaitxUWNHSUZWUjY5YzRIeHVHNmJTTittWFFUS3doYTd5TGtn?=
 =?utf-8?B?ZjVPSEoydC9wSG1XbEczYVlSVmN5aFpXTThwYi85Yy9xcUJKRm92VEVDU3ZK?=
 =?utf-8?B?azRjb2Zmc0pXb0ZxWVIwTC9ad24wRC9XZENKNmU2TjR0d1A1TGdOMTk4TVNN?=
 =?utf-8?B?RmZrRGpocUtoMjIzM3FDVjBzbVJpOU02Ti9ySVJtYTd3ekVjc1JRWUtiKzBF?=
 =?utf-8?B?SE5NTWV4ZjNJMlgvdFBma3dTeWxTTXZaRDk2ZVVGMXMva1puc1RmYk8zN2pS?=
 =?utf-8?B?TWhKK2dHV2ZlTm5heVJZbVJIYTZaUkFMUzRpaFNNWHNXQ3lGMmpDUWVDSmdX?=
 =?utf-8?B?d3pnb2o2YjNYZHJraU9zYkNZRFBMcXQyaFpWS2lMMENMdmYvWGRoRFE5Z2gy?=
 =?utf-8?B?KzY5MGxEYW5OM0p5dEJqTm9WVW1POXlmY0ZMRS9pblhaRjhuUU9URmlMNW43?=
 =?utf-8?B?cmlOb3dTSTdxTWxiRm85VytESkdkamF3c0RKTDA4STUzRE1raFhGZHVLcVl2?=
 =?utf-8?B?Q1ZVN2VTMTNoTzhLbHBiMlQyZXQ2VGtPakpIdDdubFp0YW94MHYvaUdDdCtE?=
 =?utf-8?B?cFh1MytldzdWWmVzbEJ4WWVtWkxZMlJ6cW5pZnArTWRhbDFzZlEwcWJUY2U4?=
 =?utf-8?B?K3ljWEhzNFU2UGY2ZEUwa2F6aEV6aXpMK2VJTWhDZmVoczdGa0xWYk9VWGRw?=
 =?utf-8?B?RlJxL0xUb1lKVFhCYkMvclorYVFxY2tjU1BFQ25vSEVJNnhwS3I1b00rYzhV?=
 =?utf-8?B?bXQzaXlKRnprWVhvQ0hwYUI3UEhsRGRuYkhVV0VMaWtHV1MrMmliWEtqWEE2?=
 =?utf-8?B?UWVLVXNQSXFzRVk1ZFpYZlM0MnZTcjhrbmwxcm4raDdmYXJDdlMvMGFQNWNC?=
 =?utf-8?B?UU8rNWhUd0toRFBWMGdkYVVpbTNGOUdlRERsbUtVVHlxYmJtNHpMRENRVENB?=
 =?utf-8?B?UWsvSktKb0llczVOZHF2a2JYQ1FKWThkMGlBem1GNjVtQzFZVWFFUy8rOG9I?=
 =?utf-8?B?bHBLTWo5T1NiV0dsUGpKYnMxOTJrN28rKzB3N3I4aHdCbXlZQml4UTNpTXda?=
 =?utf-8?B?NlpJQWF4Wk9BYjJKRTM2UFZvTmU0RVBJNVdXcG1DVm9YZWswSjFVaVFZeDdE?=
 =?utf-8?B?UUo2TlYvanVWZ2FpRFZSZ25KMUxsYW8yZ2JEbzJRejRtQjNPN1Mvc0pZb3Rr?=
 =?utf-8?B?anMwa051WVBYZTRpODArdjdLbUZOZ3luQlNWNXJlRWtsTWFaWFl4bkhpdWs2?=
 =?utf-8?B?NWNBZXBEZWNJMEtNRkhSSWlsNExBRjRsWkVzSXV5ZmR2RGlZTkQ3MzhIa29i?=
 =?utf-8?B?NUJ1ZjFUa0NUenVNa2k5RDRTcG03a2pmcWRJcDIxQ0pLbnUrcS9qUT09?=
X-Exchange-RoutingPolicyChecked: Lp8SdZ4VsNq2/qnbbISK62dfeUeaDi4pDQg+T0LuLFpB6RIbBpWoOtYGcXw1y5C3y7fAzTvflFH/gOGqh9CawX5ujjh9Pfy+bFh9dWWv3LydaY1SjADbwo9oRqveQXID5u//jq2j5xoKy76uR7ZMQg7Be5Zy6PeLI0rRIbCJyHM1gc3S2iPZLqOWW9GFbnNT+g54vKXZq8Oybkmwpwpbvp551V3Kn4CN2h5DHhZZnrFE0SP6S4lMjvZTH7iOFYV5MRP6rZoCgVzy5coOaN7ARAtU1SODJUho5kjFjo2mdcgWWBftMUIYnTswNG8JiSHeMKS58BD/VESNtqMyE3RlYA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 0zGyZOBUlA9SDbrNRUjz3xXIzMwt7K87eQqCJG9plxzA6TrOxHwUV0InrDluTXnTgP4l/6EW5HCklo2dq/l0xw4ImemBqBM0UeF/mDwvo9vSY6Ek8RWFliqnLC/g4A0vUVWPZz5QGQgRq0KjgrMEE39cDk5qZzehHLpTQaPFrlqTkX55+RmRWCDYKdg5x1KeUBaghVyk2/gzeiPfYlM+8f1Qh8+FwgHSxOoeNtfmpYVNErDDcAHkTs4DY5+8I64ZLYbNNLY6kWVhoIT5HdEK0BB0ND1UgZ8d1ZJ/fqJQbAvpjN/3eCoe+fCHvV/VlbxZhK6l99DtBRDvhBd/671CxgooJYc0EDvLBgAIgkxYxhh+2F2dYGrm4QGbB4R4BuRP2voSlPGoKRASLrfzzA5ei/sR5Exm9CZSALdDJ3o/D+nXQKWWjBiorj0wiYaO2rxn/lJR9w8frpw69O9aa6+8K/XjOdWm2H5uhe2SZk8ViB5D8zDGwOAeUqqkYABkBBgYaZDF2qnX1t8SqeYyU0nHcOP9ifP8NccujFhegCDlFrcU+3UR6E4cTBrg0m5NNgk7kuog3G7QRtfB4XBCEFBHgMEHbWR7qUy3knG1ypCJBP9+FyarDvtuDhDqUyAww4E6
X-OriginatorOrg: witekio.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4a6a30a7-ef5a-4a64-920c-08df5c5aae24
X-MS-Exchange-CrossTenant-AuthSource: AM9P192MB1170.EURP192.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:27:44.9061
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 317e086a-301a-49af-9ea4-48a1c458b903
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fe0zl8zIqaCfmoYvmwJdPJrS5t7gGqP3DNBsjFWn7QuVJNXB56QQ3qjwV5hkKyhFpXvBgsmR6W3ZugESi0x3BQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0P192MB1613
X-cloud-security-sender: egaspar@witekio.com
X-cloud-security-recipient: openembedded-devel@lists.openembedded.org
X-cloud-security-crypt: load encryption module
X-cloud-security-Mailarchiv: E-Mail archived for: egaspar.opensource@witekio.com
X-cloud-security-Mailarchivtype: outbound
X-cloud-security-Virusscan: CLEAN
X-cloud-security-disclaimer: This E-Mail was scanned by E-Mailservice on mx-gate180-hz1 with 4jqx5w1GMhz2SfBS
X-cloud-security-connect: mail-norwayeastazon11023108.outbound.protection.outlook.com[40.107.159.108], TLS=1, IP=40.107.159.108
X-cloud-security: scantime:1.189
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 16:28:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134618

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

