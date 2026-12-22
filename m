Received: from BL0PR03CU003.outbound.protection.outlook.com (BL0PR03CU003.outbound.protection.outlook.com [52.101.53.124])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7178.1797979241707039586
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 14:40:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@novatechautomation.com header.s=selector1 header.b=ZkkWC4wA;
 spf=pass (domain: novatechautomation.com, ip: 52.101.53.124, mailfrom: eric.schikschneit@novatechautomation.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KgStzUYMOmd/jtBtDzRRBmJ0w48fkCCavXowCnKmfHtvjL9C2mQUG3PjYo+49CW9DQQd6lwZmIXi1apZ/smvFMLgvk3TuwOSbu15/0QyBeNUKHQnQLypZDCIMevRRGGuLDkHCHI4X6rBHYTtS782AnXH92UWFv3SXvXzftWHxPVlonSLIOW9KLAbumZnAd5OrsjuWOxBpwHRspxaAsidaSr2HoF5pOxH5bZmKyfCYb37DkpDCwnQmmA3atxVwlnmrjRjntHIRpmgXBBDMcTGCAotFD3GiyeV2S4UdO5sacderwmfPK5PvBNXMCiXkbqcozAEAZD+wjN1P1I0eXnGnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=om4aHYELArdWPRSBudNMlKZy7zoYlTgvTkucOuPItz4=;
 b=k+blm4cQesJ5D9t1p27a+KeH8IU+Ng/ce2X50KW1sKj4kJ6texhl2mAV33k5I5XtYr2toab0G7eC+gIJHnM2zdMgTptnBev1IZ2TFg3dPd5uM+R5UUajJeH2YNUqzh+8khRSzRFZU8gAsD6wxyG+LySk0mY0JjUPAN+Acp/EozYbllHGfUNAmlTLQp4/cbJsHLV9IlZ1+JC1wnF1RIDG2hcT0rIRU9GMxftyO4Wxs4h9PGCwR5MTW4v5Xkq9TpRsYRHKQ22kCj0PNf7YRqkn3KHo7ID5QkF0Sr87fwhyOw22kmslW9bcB38HSk8kbGLmNv58UiPAUF6lXpL3hyzqcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=novatechautomation.com; dmarc=pass action=none
 header.from=novatechautomation.com; dkim=pass
 header.d=novatechautomation.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=novatechautomation.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=om4aHYELArdWPRSBudNMlKZy7zoYlTgvTkucOuPItz4=;
 b=ZkkWC4wArXydewa05WqQHdl9/fh3SF7EyZqlhdxxq7OJsR4FHS989zo+i3vLMwa13O7C4N633KQurrZCM3SVsj0eg9vyAFIkSgsT3hBrndqIVugGVzV59kZqL1/PbY+CPknBO0Bqvy5chXyydxmTtPEMdTwIl7GFVVEzNjMtJd9YQit0o1qnHNS+jwF/7Guh4M5FkIGe61+0NOtuWcE0tocTAj0ZsFHybiH4hFxkIMXHVdRwvi8VsYTw1TNThm11/3ubtQLSpVT79B2uhSpDunDgLtBDbUV7736cXpTYmQaaX15J7JZS2OBmEx28nc21lh8nRdoGXlMNost4g819ow==
Received: from EA3PR07MB231813.namprd07.prod.outlook.com
 (2603:10b6:303:30a::13) by SA3PR07MB890711.namprd07.prod.outlook.com
 (2603:10b6:806:53b::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 22:26:22 +0000
Received: from EA3PR07MB231813.namprd07.prod.outlook.com
 ([fe80::cc49:bfe7:d7b1:366a]) by EA3PR07MB231813.namprd07.prod.outlook.com
 ([fe80::cc49:bfe7:d7b1:366a%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 22:26:22 +0000
From: Eric Schikschneit <eric.schikschneit@novatechautomation.com>
To: "openembedded-devel@lists.openembedded.org"
	<openembedded-devel@lists.openembedded.org>
Subject: [meta-xfce][wrynose] Please backport 175d2fca (xfce4-panel build race fix)
Thread-Topic: [meta-xfce][wrynose] Please backport 175d2fca (xfce4-panel build
 race fix)
Thread-Index: AQHdkmNKt0xQeOPSxkWWRBJ7R5JW0w==
Date: Tue, 22 Dec 2026 22:26:22 +0000
Message-ID: <EA3PR07MB23181319575071969DA93C0C058158A@EA3PR07MB231813.namprd07.prod.outlook.com>
Accept-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=novatechautomation.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: EA3PR07MB231813:EE_|SA3PR07MB890711:EE_
x-ms-office365-filtering-correlation-id: 91fb1c3c-c7cd-45cc-8309-08df607a9bb1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|18002099003|260925022911599003|10067099003|38070700021|260925021911599003|260925021311599003|261022105027099003|261021121427099003|261022075727099003|261022115727099003|261102123227099003|261009223027099003|261028144727099003|261026140227099003|56012099006|11063799006;
x-microsoft-antispam-message-info: wxumzL/KoHnFh7m1QOz+6gPWSbIXon8TGTKSO8Dm8hmwzn9ncp0wCW+PthPG3SnmAZcdysOQE0oFBqWickC0gVtqmVgCIN1e1k2uDtM999+q/32fGbwhUCz0fBzapiHY8XXjTqyE7v7fFiywMCeK2LYiez2nmZry78/FJrl5waRFL1FWR7Ok5OitJWK8kE+32InN8Jslyat+8V8GURb4Lnhl9yW5VmFNq4FySSh7mPPns33PEJkjrwYKnyshnmxgxO2aOQZsMtHNF3/P2FbGxAe5Lyo/ZbM+35AgpuA06UegO/aCFe9rQFGCNKP52me4CcQ1u7qEpzSsF4CbQJ+fX4DZse/DTiV773x0Y1N3gunAd99pJ4kD7NQPp8QOPUduKCh8TW9exz/RhNaRa7ITrmrX8Uf9y2i9yC/8JCO60AGg9mcSE+mo5Quua6mPyE5Hlhig0ehVt3VEGn9Jp8RlCLKWpuCzZJOhiJ2Ngkr7ibP0NYT5cgVwJ9T/djYsqhZ8BZKEt2UDVFw7IawvXGnxbNCfnYGvt9RGaSddlY1nOH/nQwANGiDTySiup+yoGaMPYoHdPoMr312YpA1ka855afk41viThCc1kHJjlnQ9LXWDtzyzpTdFY78z06gfxnxHe01/Eql5a+vQpacyX9mrsPcDVGEYFvJpcAspH1I2mX7Q07FYRV8+ds+KjZof2o4hdlcoXMC4IirjkyymxUWR1/r5LpCywJc9huHTFKjj6A4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:EA3PR07MB231813.namprd07.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(260925022911599003)(10067099003)(38070700021)(260925021911599003)(260925021311599003)(261022105027099003)(261021121427099003)(261022075727099003)(261022115727099003)(261102123227099003)(261009223027099003)(261028144727099003)(261026140227099003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cG9obVZVeUk1VVpKRTI4b0FHem56QVoySVVXL0F0cytwU3Y0T2xJWnNxRG9F?=
 =?utf-8?B?KzlST0FNaXdwKzdhcUZzN2x3RlA3OGI2STNULzJyTHpiVlhWdG9ZS2VER0Fm?=
 =?utf-8?B?d2ZIQUlzSGw1SUhJSjF1N0RZUVpyd2FFS2VjdHhHK1hVMVJhbm8xbUpjTlVF?=
 =?utf-8?B?TWNGUGxmZXFmTHFPMXM1cDBaeDVkREp5Qmc4WkZhK213ZnRmZjA1cFNFcWV4?=
 =?utf-8?B?VmN2ci83bTFkZ0RzNUhhVllMTk0vWlFLb1R1eHpiRXQwcUk0aEx0VFRtRTRj?=
 =?utf-8?B?OFlyRkJuekFLbW12YTVtN0hlK1hSaDcwY1VzckV4UThtdFpVSXR6M2NCdUN5?=
 =?utf-8?B?UThjWStnSlpMWjZIMmNJVm5Nbi9FVnQ5U1FkOUZCNXFTWHpzZVVnWk0xWXlE?=
 =?utf-8?B?TUp4US9JYjR3RzJGa2J2UllwdzFwcGVoaFF2aFB5NXQ2UkVDcCtoL3I5dGNw?=
 =?utf-8?B?bStPNVoxNDFuMzBta0d1U1UvVGtIYXNjeXBrVXMrS3I0WjVmT2d5ZFpUYTF5?=
 =?utf-8?B?ZEhhM0pWSXNMVWZvbzJNTS95UERpUE9tUUhic2huSS9mWlF1cnMrcUZpOXFR?=
 =?utf-8?B?cW5jdnc0WlM5S1prbjZzT0VheGNoUDAvOFlWVG5YYzZrU2FUdDZRbFpOTVlw?=
 =?utf-8?B?c05LUUUzMWNJMytseTVCSm5uWnd4NVBVcjI2RXNQeWFTTXFIa0VsbjRCRnRO?=
 =?utf-8?B?aDlJLzNZMzJLL0psV1pBRFlvZDlkUW5Gb01hNkMxdVZNc1ZYWXVLRUsrR2Fa?=
 =?utf-8?B?OG9TWFZlRlNwWVFadTFWK1lWQzlDY2w0VnB5eFByWDFoM0p2QXk3NmxUOHFH?=
 =?utf-8?B?WDN3bHpiS21yUGg5dTloeEljd3RSQ3pmRTZYb2hCSnh3VU5mdHczRXpsRS9v?=
 =?utf-8?B?Vk9xTVlHTHlqdi9MaTl3TDZJWXhCZkt3U2U4MXFEMU0vRy9rMHlvc0VzN1V1?=
 =?utf-8?B?ZHdHa20zQUl5NnM5Y1FHYjdFT1lmN0w1K3NHN3h4ZHVQK3hrZ1JrQ0pmRGdG?=
 =?utf-8?B?VUMvZUZKelY3NWVzUVFianF0WjlMcGlRNmwycFZRY3NibkQ1MDlXamJLU0NV?=
 =?utf-8?B?cnN4NlhvMWJrSCs5WXQrcmdzaitFTUljUkdXeVFmSER4UTBiS1g5OFhLRWQr?=
 =?utf-8?B?TTNyVkcvNTAxOTdjSCszYWtWTytRb2NVaW9pTFNGcHBUSVpXbnFOemZGd1BK?=
 =?utf-8?B?cHJya1lIY3FwYnBPSW5MSlpwN2xsckl3QWpPT2tUMzJYRnZ6MlFSenRSNDJv?=
 =?utf-8?B?Uzc1MjQ4cVlIWkFqQnE0R0EvOFNQZXlJdG11U0c3QXRNdCsrRXBhc2Z4WGV4?=
 =?utf-8?B?T1RGbTJXQW5HazBiTEt0YmdDWUgzNDhObXRRMXZNZHFQR0FUNFNtekx4YVg1?=
 =?utf-8?B?U20yZVkycDFZdmlDR3Y4R1FBS2JSbDhPM3FvQVlMdkcxejhvU0RwMG1OV29s?=
 =?utf-8?B?dFlZek0rTCtEbWU0V015NGFNQzlpK3UvNHFCUDFpdXZUS1U5UFNOL2xMSHlV?=
 =?utf-8?B?eXUyTkpCMWJNVzc0ZjkrS1FTTGRMU0JVSzFwdlduVE5WdkxaRkpVMkxZdW5S?=
 =?utf-8?B?UHZKYmgvMVdyWW5pV3lQNU8rTlJSSXpaTTVPOHdQcjU1cFdyYWduWWc0ZHNJ?=
 =?utf-8?B?a3B1OVlmZWNkK0ozMVNlK28vVnI5MEpUUUJKekpiWnJwQkFhc3V0ZTJDaDFl?=
 =?utf-8?B?TUpwMEl2T2k5dXFFMEwrb3BSQTJLVVhNbTVxMmNxUi92NDlPZE1TSFBzRWhv?=
 =?utf-8?B?aTgxNDJMQnFXVTFaK1I1VWlOSDEwdHdVamU3bnM0RTI5MG9VRldIclBFeWVj?=
 =?utf-8?B?RFI3SlhjSFBCZkdUQkw4ZENHc2VrUi9nc2MzN3hwVjN1R0JHcGx6c3JYWTZs?=
 =?utf-8?B?anF6dHlRQ005aForaXYyUkNGMFVBb01UMGY2allOSUtXVG5rZGViaXgrTERv?=
 =?utf-8?B?eXdXb3RsM2NBYTFhZU82RXJwTUdEWjZTdFJMNHBQMFZVN2grWUs4Nm5xRVpM?=
 =?utf-8?B?K3VwS2ovWE5wSWNBM3k1M2J2Wm93L1R5aGdWVXRCaXNvejFpOEpuZU83RSt4?=
 =?utf-8?B?Ym9oYjdOQmVDQ2FLZHp3Wk9MSEhUZ1k1eUdSUW9yNzJHYWg3WENJTXdmQ05r?=
 =?utf-8?B?bjFVUjFMcGhGdWZSQUxVTEgybENWQWFpc2w0eitPOCt2RFhXbEpSZ2lGQXZV?=
 =?utf-8?B?MUtySCtwVTJYMWVDTE9UanFBc2p1TUJ2VldkT2dMTWw3V0xEamVLNkNFekN3?=
 =?utf-8?B?eDd5dG9nS2NjcVY2MTV4ak05bVFRR0lvTTQ4VUh0SVdoV2xKQ2paWnM2aUkr?=
 =?utf-8?B?emJLWjlMcXR6TjZwS3RhRUhsR0lxOERxL2NMQnpmekFSZ3hUYlVTNi8vQ3NP?=
 =?utf-8?Q?bzRTDHlyVbwaqqjd4ZcLe9Q9xucQkQHdptqMw?=
MIME-Version: 1.0
X-OriginatorOrg: novatechautomation.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: EA3PR07MB231813.namprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 91fb1c3c-c7cd-45cc-8309-08df607a9bb1
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 22:26:22.3957
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eb0f6598-d3e5-4ff3-a8b8-fe893d304059
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: yAYEiBpASuZ3+QySsdEf8rfoggMg49pQFmoHPwpBDLTixd3sFHCnQ57S4JCO+nsSN+ORT9TyKsG3RFF6wGQiDdxt1iDCJezLRNpzIR3XDhyGZ7Fc2TtGv+HZoryZ94Ll9Rj8Q7CngdmBAzDFQtf6Qw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR07MB890711
Content-Language: en-US
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 23:20:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134893

SGksCgpDb3VsZCAxNzVkMmZjYTVlICJ4ZmNlNC1wYW5lbDogYmFja3BvcnQgcGF0Y2hlcyB0byBm
aXggYnVpbGQgZmFpbHVyZSIgYmUKY2hlcnJ5LXBpY2tlZCBmcm9tIG1hc3RlciB0byB3cnlub3Nl
PwoKd3J5bm9zZSBpcyBzdGlsbCBvbiB4ZmNlNC1wYW5lbCA0LjIxLjEsIHdoZXJlIHBhcmFsbGVs
IGJ1aWxkcyBjYW4gZmFpbAppbnRlcm1pdHRlbnRseSB3aXRoOgoKICBsaWJ4ZmNlNHBhbmVsL2xp
YnhmY2U0cGFuZWwtZW51bS10eXBlcy5oOiBObyBzdWNoIGZpbGUgb3IgZGlyZWN0b3J5CgpUaGlz
IGlzIHhmY2U0LXBhbmVsIGlzc3VlICM5NjkuIG1hc3RlciBnb3QgdGhlIGZpeCBpbiAxNzVkMmZj
YTVlIGFuZApsYXRlciBtb3ZlZCB0byA0LjIxLjIsIHdoaWNoIGluY2x1ZGVzIGl0LiB3cnlub3Nl
IGhhcyBuZWl0aGVyLgoKV2UgaGl0IHRoZSBmYWlsdXJlIGNvbXBpbGluZyBjb21tb24vcGFuZWwt
eGZjb25mLmMgYXQgLWogMjAuIFdlIHdlcmUKY2FycnlpbmcgYSBsb2NhbCBwYXRjaCBhdCB0aGUg
dGltZSB0aGF0IG9yZGVyZWQgdGhlIGhlYWRlciBmb3Igc29tZQp0YXJnZXRzIGJ1dCBub3QgZm9y
IGxpYnBhbmVsX2NvbW1vbi4gVGhlIHVwc3RyZWFtIGZpeCBjb3ZlcnMgdGhhdAp0YXJnZXQgdG9v
LCBzbyB3ZSBoYXZlIHJlcGxhY2VkIG91ciBwYXRjaCB3aXRoIGl0LgoKVGhlIGNvbW1pdCBjaGVy
cnktcGlja3MgY2xlYW5seSBvbnRvIHdyeW5vc2UuIEl0IGFkZHMgdHdvIHVwc3RyZWFtCmJhY2tw
b3J0cyAoYzI1OWRmYmIgYW5kIDE1MWZlYzVmKSwgd2hpY2ggY2hhbmdlIG1lc29uLmJ1aWxkIGZp
bGVzIGFuZAp0dXJuIGxpYnhmY2U0cGFuZWwuaCBpbnRvIGEgZ2VuZXJhdGVkIGhlYWRlci4KCldp
dGggdGhlIHNhbWUgdHdvIHBhdGNoZXMgYXBwbGllZCBvbiB3cnlub3NlLCBmaXZlIGNsZWFuIHhm
Y2U0LXBhbmVsCnJlYnVpbGRzIGFuZCBhIGZ1bGwgWEZDRSBpbWFnZSBidWlsZCBwYXNzZWQgYXQg
LWogMjAgKGFhcmNoNjQpLiBUaGUgcmFjZQppcyBpbnRlcm1pdHRlbnQsIHNvIHRoYXQgaXMgbm90
IHByb29mLCBidXQgd2UgaGF2ZSBub3Qgc2VlbiBpdCBzaW5jZS4KCkkgY2FuIHNlbmQgdGhlIGNo
ZXJyeS1waWNrIGFzIGEgcGF0Y2ggaWYgdGhhdCBpcyBlYXNpZXIuCgpUaGFua3MsCgpFcmljIFNj
aGlrc2NobmVpdApTZW5pb3IgRW1iZWRkZWQgTGludXggRW5naW5lZXIgSUlJwqAg4oCLCsKgCk5v
dmFUZWNoLCBMTEMKMTM1NTUgVy4gMTA3dGjCoFN0cmVldCB8IExlbmV4YSwgS1MgNjYyMTXigIsK
TzogOTEzLjQ1MS4xODgw4oCLCsKgIOKAiwpub3ZhdGVjaGF1dG9tYXRpb24uY29twqB8IE5vdmFU
ZWNoTGlua2VkSW7CoA==
