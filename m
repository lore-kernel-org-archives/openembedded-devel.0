Received: from rcdn-iport-3.cisco.com (rcdn-iport-3.cisco.com [173.37.86.74])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6817.1798016417651860160
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 01:00:17 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=Gq7SnATz;
 spf=pass (domain: cisco.com, ip: 173.37.86.74, mailfrom: cvirendr@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=12784; q=dns/txt;
  s=iport01; t=1798016417; x=1799226017;
  h=from:to:subject:date:message-id:references:in-reply-to:
   mime-version;
  bh=yv+xHm9i5m8nC7YJfVYf6BxjLBlmgnRcc0WSM96coB0=;
  b=Gq7SnATzJa6nAZQhFBRA/CH8wQluEOF1JrHIIm/ommzf1CfCCbTGG9K9
   rZ2fxVTVdSsbRtgdzp5m/fkKR+nfHHuUBS0QC4fcmn/qGzYW24lxL3HxR
   RgQx19xdWzMkJpXjjljhmjeZt57LVv36waF84C5tmBgdDrwUAM2gkdv4Q
   Pc6zVp1dYwJyMsL/DQrXQuMbwdetTg0DpaxQ1MY2JZZsKnzoAeOAo42xY
   WBLzfVzYbT0XcanOFiC8iUOli69WmnHRMM4/ytN79ODNH+r+r77csVNyj
   +e4fy+ZeYNLKM8TJVrH4cGz5A+yZOPIQHpbJaF3nkNN3G7Y5hmFP2zdEe
   A==;
X-CSE-ConnectionGUID: YMqMTntNScOrfTC9h3TPkw==
X-CSE-MsgGUID: RviH+shNR4+yyLXjLBupYA==
X-IPAS-Result: =?us-ascii?q?A0D8AgAnjStr/4z/Ja1agS6BK4E9ATBTFnMCgRESGi+IJ?=
 =?us-ascii?q?QOFK4ZZgiEDnimBdAoLAQEBDQIhARUNBAEBhQUCjigCJjQJDgECBgUBAQEBA?=
 =?us-ascii?q?QoBAQUBAQECAQcFgQ4Thk8NkBIBAQEBAwERFSQBPQIBCBEDAQEBLycKHQgCB?=
 =?us-ascii?q?BMIGoJhgh0WQQMBAg6xK3MCih14gQEzgQGDKQE/AkPcBAELFAGBOIVCgyEBA?=
 =?us-ascii?q?SuBNoJfgSQYAYUAJxsbgXKBV4JqPoEFgVwCAhiBSB6DdoIwBIIiehIbgTmBA?=
 =?us-ascii?q?YwJAQGBRYosUnIiAyYzLAFVExcLBwWBJUMDKi8tI0sFLR2BIzsXER5YGwYFE?=
 =?us-ascii?q?iAqQENbgRKBA1uBKyZeAh9ELRWBdQKCUIEjXQIBRkEOB0VTCRYPPgUSRyQiC?=
 =?us-ascii?q?BIJARMaLAqBGjU8CSY/FQxbDAsaBRlHCAILAgxxKBEQEx0cJC8FFyY8GweBD?=
 =?us-ascii?q?CccGhYOAiUGEx8LgQIYBQdmBxUnFhJ3PRQjFRkDBIE1BZRlB16DIj1RARMXA?=
 =?us-ascii?q?QQsgTsokyqPfKN5CiiDe4wmjUCIMheEBJQaklULmH0jjWiWBYUPAgQCBAUCE?=
 =?us-ascii?q?QEBBoFoPIFZcBWDIglKGQ+OLxUcg0SFE8JEegIJMgEBBwIHDgMLgWiSAAEB?=
IronPort-PHdr: A9a23:YFmhlxMgNvFOaja9j0sl6nc2WUAX0o4cdiYP4ZYhzrVWfbvmpNLpP
 VfU4rNmi1qaFYnY6vcRk+PNqOigQm0P55+drWoPOIJBTR4LiMga3kQgDceJBFe9LavCZC0hF
 8MEX1hgl0w=
IronPort-Data: A9a23:bqYnIK7+XLpsH6duviznxwxRtGLGchMFZxGqfqrLsTDasY5as4F+v
 mQaUD/QPaqIY2f8KthyO4iy9k8F7cDSmtZhSQs+pX8yZn8b8sCt6fZ1gavT04J+CuWZESqLO
 u1HMoGowPgcFyGa+1H1dOi78BGQ7InQLpLkEunIJyttcgFtTSYlmHpLlvUw6mJSqYDR7zil5
 5Wo8qUzBHf/g2QqazhOsPrawP9SlK2aVA0w7wRWic9j5Dcyp1FNZLoDKKe4KWfPQ4U8NoaSW
 +bZwbilyXjS9hErB8nNuu6TnpoiG+O60aCm0xK6aoD66vRwjnVaPpUTaJLwXXxqZwChxLid/
 jniWauYEm/FNoWU8AgUvoIx/ytWZcWq85efSZSzXFD6I0DuKxPRL/tS4E4eDKgB39pxHUd1/
 tsCJgwmPxDYu9q13+fuIgVsrpxLwMjDJogTvDRkiDreF/tjGcuFSKTR7tge1zA17ixMNa+BP
 IxCNnw1MUmGOkEXUrsUIMpWcOOAjWf+aTBepEi9rqss6G+Vxwt0uFToGIeIK4fWFZUNxi50o
 Er84WXZQQoaEubDiiuU1kKuosXShRLSDdd6+LqQs6QCbEeo7msLBRsbUFG2rfW0hguyVsxSL
 2QQ+zEytu417EGtQ9z3UhG0rXLCuQQTM+e8CMUg4w2Lj66R6AGDCy1cFXhKaccts4k9QjlCO
 kK1ou4FzAdH6dW9YXmc7byT6zi1PEAowaUqPEfokSNtDwHfnbwO
IronPort-HdrOrdr: A9a23:nT0ZQq/FA7kkARFNndRuk+HRdr1zdoMgy1knxilNoENuA6+lfp
 GV/MjziyWUtN9IYgBepTnhAsW9qADnhOBICOgqTPuftWbdyRCVxe1ZnO/fKnjbalHDH41mpO
 hdmspFeafN5DFB5K6QjnjbYrMdKZu8gd2VbIzlvhFQpHRRGtldBnBCe3+m+yNNNW57LKt8Pq
 CxouBAoD2tc2kWaMOUOlkpNtKom/T70LjdTVojHRAI1Cmi5AnE1JfKVzSI1BYXVD1ChYwl7X
 XElALB4KCiueGQyxPX1WPfhq4m1ucJzOEtOOW8zuwubhn8gAehY4psH5eYuioune2p4FE21P
 HRvhYJJa1ImjPsV1DwhSGo9xjr0T4o5XOn40Sfm2HfrcvwQy9/I9ZdhLhebgDS5yMbzZJBOe
 NwriCkXqhsfFf9dRfGlp/1vtZR5wyJSE8Z4KsuZrpkINIjgfFq3NQiFQhuYeY99WrBmfAa+a
 9VfYDhzccTV0+GZHbEuWQq6tmtUnMvWiqieCE5y5eoO/w8pgEl86Per/ZvxEvp+P8GOup5zv
 WBPaJymL5USMgKKap7GecaWMOyTnfAWBTWLQupUB/a/Yw8SjvwQqTMkf0IzfDvfIZNwIo5mZ
 zHXl8dvWkue1j2AcnL2JFQ6BjCTGi0QDyok6hlltVEk6y5QKCuPTyISVgoncflq/IDAtfDU/
 L2PJ5NGffsIWbnBI4M1QzjXJtZL2UYTaQuy5wGckPLptiOJpzht+TdfvqWLL3xESw8Ume6GX
 cHVCibHrQ30qlqYA6OvPH8YQKYRqWkx+MDLEHzxZln9LQw
X-Talos-CUID: =?us-ascii?q?9a23=3AnOT9w2mXDEmptqpnE2uxiuBqLX3XOUz41VLsJVO?=
 =?us-ascii?q?eMm1OUrOpYg6Qo59ckNU7zg=3D=3D?=
X-Talos-MUID: 9a23:4TwINgXASLCYLP/q/AXyhREhL8dO2fjtGVEpoZcikdScBAUlbg==
X-IronPort-Anti-Spam-Filtered: true
Received: from rcdn-l-core-03.cisco.com ([173.37.255.140])
  by rcdn-iport-3.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 23 Dec 2026 09:00:16 +0000
Received: from rcdn-opgw-3.cisco.com (rcdn-opgw-3.cisco.com [72.163.7.164])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-03.cisco.com (Postfix) with ESMTPS id A89D5180001E3
	for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 09:00:16 +0000 (GMT)
X-CSE-ConnectionGUID: 32OCHQgZQOmxiC/f797QsA==
X-CSE-MsgGUID: x+QOtA3dRHWG4aIr4qql0w==
Authentication-Results: rcdn-opgw-3.cisco.com; dkim=pass (signature verified) header.i=@cisco.com
X-IronPort-AV: E=Sophos;i="6.29,122,1794873600"; 
   d="scan'208,217";a="88384433"
Received: from mail-westus2azon11010025.outbound.protection.outlook.com (HELO CO1PR03CU002.outbound.protection.outlook.com) ([52.101.46.25])
  by rcdn-opgw-3.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 23 Dec 2026 09:00:16 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pLdcVMrOAI1Cit5YAk5hEby1UwMNM4nJrOvJUeuUFfwRRMTe1S1Pw7JE7knL5dCiFdXboqEP4GIg6pkgZoNOpIKG2rRnqbe6uVTHTqIiyOgmRwg27EDbfv/fCem91Aute3ahbtOSYPC5lAoTssKI2yB6e3wV0dl/sbs+kdrLQBpAM8ukzj+rB7Llvaa2Xa9EX861z184BKOOuVrZykM8Ig00a6bB6gFV3I+gDdTLkt8CVVyA9c5jlMazmeby1TUGzd3HsKnOipGcoGEPs9rI3MOCLOew8Lv8d8ZGCPeMpcm4MxoD5qhbmhmUoxCmQsIElh0DB5TPNFld7wcyTy/WAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yv+xHm9i5m8nC7YJfVYf6BxjLBlmgnRcc0WSM96coB0=;
 b=bjEilKTnCnNS4PMs+0OtGzPmwz6Om7wL7+Oz3KrEjnjD1WPBtI6o/TL9cKS+mnl/4A4lr57hGrdwXDffExDt+FxbTnD4uogtOUvyZyHdIu2NDii3ZpedB0v6x4SABLjcKiRWgilr28o62q2jtD7+py/41IjUvXwdFSW0TK4Px+TMlPU22mL+t2eyIhCzs/bCZOBGh4qq8+1dgKsVE5Lra0O5xYozCqPXTIRgvBoNqhl+f8dkHLgZ5HI/eHg6vL4TNy/1ttVsTDlvbnAwsOoRQQ6IwISaD/+lNvSKFeO9PdVNQhB8miMH5VPLPnH6NtKFbM+fo/siNgZW1+aVzdwIqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cisco.com; dmarc=pass action=none header.from=cisco.com;
 dkim=pass header.d=cisco.com; arc=none
Received: from BL1PR11MB5511.namprd11.prod.outlook.com (2603:10b6:208:317::7)
 by CO1PR11MB4834.namprd11.prod.outlook.com (2603:10b6:303:90::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 09:00:14 +0000
Received: from BL1PR11MB5511.namprd11.prod.outlook.com
 ([fe80::a993:90c:1eeb:cbd]) by BL1PR11MB5511.namprd11.prod.outlook.com
 ([fe80::a993:90c:1eeb:cbd%4]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 09:00:14 +0000
From: "Chauhan Virendrasinh -X (cvirendr - E INFOCHIPS PRIVATE LIMITED at
 Cisco)" <cvirendr@cisco.com>
To: "openembedded-devel@lists.openembedded.org"
	<openembedded-devel@lists.openembedded.org>, "Chauhan Virendrasinh -X
 (cvirendr - E INFOCHIPS PRIVATE LIMITED at Cisco)" <cvirendr@cisco.com>
Subject: Re: [oe] [Internal Review][meta-oe][wrynose][PATCH 2/7] nginx: fix
 CVE-2026-137663
Thread-Topic: [oe] [Internal Review][meta-oe][wrynose][PATCH 2/7] nginx: fix
 CVE-2026-137663
Thread-Index: AQHdkrJpjwPa2KWEFUOyzumPTtSwELdqUpz0
Date: Wed, 23 Dec 2026 09:00:14 +0000
Message-ID: <BL1PR11MB5511B6BB9764EFBD2659391AD327A@BL1PR11MB5511.namprd11.prod.outlook.com>
References: <20261223075108.1415446-1-cvirendr@cisco.com>
 <18F3D2A262A490C2.1521651@lists.openembedded.org>
In-Reply-To: <18F3D2A262A490C2.1521651@lists.openembedded.org>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1PR11MB5511:EE_|CO1PR11MB4834:EE_
x-ms-office365-filtering-correlation-id: 610cd5be-fd67-49ae-d2c7-08df60d3286a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|56012099006|4143699003|11063799006|8096899003|13003099007|38070700021|22082099003|18002099003|261021123027099003|261021121427099003|260925021311599003|261022105027099003|260925022911599003|260925021911599003|261022075727099003|261026140227099003|261102123227099003|261028144727099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info: 27z0wIl8hPeLfXlJGRaSDE/gbGl4t3NZN7THZ2x8dT6GWFFgMBDTLUHKp/5kUW/0/+CPW5NkGbhXzH0xOYPoVLeMA7bl1V5qsg+N9Pn/q2Y61d2tC5A1s1Cu17PlW4Sx1qrsISFgJl0/jgI2pJDkMcn0u4yQi/jIKPwVKsGu8cFs8XCDcI2tyxiM+XqWergXqw0Y1lFmmCtozfsTuWnEfVI86/R9T8nTURXWnZpj3Hp/5le/HiJkXJlcCvgGGppBkjmHtjLF65+T6m2jV7KaRriThv83E7KIBt1kir3XX0RFwe3ELuPnRE5VvfpNCNdf0Pshpp6MB4w9QRfKBatXQ93uZbIKO8sPN48yOHSIAU9/wWcrxaBvz3LUxbq0BLy2uu4yYyjhQ6xc5r0iQ0Sd2aQXLLcHck2bBdjf8s9682ujhXH39/U2jgd2X9VzHtm5ddOcYKU74MtUYubOBzu1eQeMxyW85+YtD67hQU/svIlSMwCTUS2JVnddKhnB03qdm1o9P+FS0cb8CCzIQwgPDsq6BBvpIO7p0T83eCy5pYnXYNc0xBrePmOAWrKNNBd33FtieFzHEpW/gD1ITmWg373XarOxBzMlzpadhpi3qL6hCvqMxC83YIz+fr2CGpEh7jLxn2d9DGAdYG6Jeqv9o1/xzD9dwGf7+6y0/oK50G8Pj5Ih6AirwJIFtJnCZVPj
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR11MB5511.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(56012099006)(4143699003)(11063799006)(8096899003)(13003099007)(38070700021)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(260925021311599003)(261022105027099003)(260925022911599003)(260925021911599003)(261022075727099003)(261026140227099003)(261102123227099003)(261028144727099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?mnE09mJ4vPwIhI7CAm6+gezTv89kx3UYDcj6u3OnzVRAIhT3MBYtCLDcRjdE?=
 =?us-ascii?Q?XatFiAPcbzfdD0XTMlGbBJnCkO/Bq/BqFQpuVduenilrQnD6/uto3vT7wbvB?=
 =?us-ascii?Q?AdIQacHRWNhYCWDHe2DHCrzbVvlophvv7QuN8K78DS3ghkcHipbGWLz85mMz?=
 =?us-ascii?Q?kMVw0OQGuXnXzDrJZneoDgaDe81s5YGhJrRKDoUEc/BphyoXVNxL3Q+Bl+LR?=
 =?us-ascii?Q?9RdOTI+8DQkOYb42rE/Jgh1Hk9PAQ3zfAPHPDnDJKeRvvUHLbn6qk17LTTYh?=
 =?us-ascii?Q?P/xyHrmiNWu9QhhF93Upn3aZGGZ6Hm9jSo0z/Egqc8g9jngjhyD33TqciKfy?=
 =?us-ascii?Q?sLGA2cM75MGllPvl25OWWilPNvQFEPnExBgGD9Qe1ytuENOW0xCSYMHnjKY4?=
 =?us-ascii?Q?WtOrk3UJJGLXPos9UrwkgZ/7/TLzhgNbaMLvkPxiU/iiHi70H3SQgeDdP6wa?=
 =?us-ascii?Q?gUN+TaKIYK7H1WcqpwrRIPJTy/m7MNuA90IoGXxxMogEd1e684r5gLlyw/sB?=
 =?us-ascii?Q?0s3s22kf4bekdBqXrSllTEIx5ycC3m/bQG6FqbmTXk7ghPV4SmHQOVnP/cCk?=
 =?us-ascii?Q?+PXNvt3ibsvzEjOB0lGXjIM0ofK9SvGhIuuQLZwqsfZUiuJemgsqtz19bT8L?=
 =?us-ascii?Q?8dWALEUWFJ2FqIqgPEiLmoca+w5mHhUb2tQYqRG01xhe9Kare3EtEV3qUwK/?=
 =?us-ascii?Q?+QkSbYalYN39Y+HDlfSKtXUNMqoWasaLUiF/+2IG9CUp2aG3Mull22jBA6Hz?=
 =?us-ascii?Q?BHv4Ppe8Krr5rzZcLo1fnFyj74eiNaIgskS7Bb9r/1C0/+L4YsGnIDPatwIX?=
 =?us-ascii?Q?cS1+TlZH8RlOZIbavvDeRkb/xEK9yjcYSAnzf+T5TGLvwDRcLu6ll1eeMH+g?=
 =?us-ascii?Q?yhnT4jQpd2hEqIM5iO4I/FLCnXgv5aQJPrdYRUqLbJWyGTGaqqIBNmiUPcBo?=
 =?us-ascii?Q?YCay4Vi2xav5zHjMB0uqWlfIZXayNQVfuovfCZjZ2GDROhMo+x6eXg3DxTdX?=
 =?us-ascii?Q?w9CVH2dXzuHnFGJfwkDgj/tT8sdK/bkaTPD97gPh6krY3jnQGyrviuVd6/16?=
 =?us-ascii?Q?7S4G/v2gmNQJnYs948lOuif2YxLI22+J7xToO0YSsDugmMvvro6tYVHfLqiz?=
 =?us-ascii?Q?op87eK4vXh5HO9D3A6uNbakcu4CMKv3KXIuT4/XJqr2++nI/uHLuycPLbaH3?=
 =?us-ascii?Q?+u7Zfqg/IJvxom9GPu0BxWoZffBFFgKX3zw1rs4eM6lACOYIrcRNMcOJ+/Tb?=
 =?us-ascii?Q?Z+jXRHn/JCuMWVgjer8kmVVLHFeV6CfGrGJ4mvNtZpiNdDpu+8J7XCde0H+C?=
 =?us-ascii?Q?PIlQxzoYRi+ndm894Dslz+IxDgw6M8gSc08mGcn7KrLLINEpwlSI2oMfDXp1?=
 =?us-ascii?Q?gJAS3il6HPfPWCooLvRmAA8ZWdCRcftV4HFQmfzCzadVQwFzRWGTOPhYP5cC?=
 =?us-ascii?Q?4ReRRT4nI/LDmXiTLObMtuyUivLzroG++VqrMSjFmBGJthnQ/j3JE5e1FrSg?=
 =?us-ascii?Q?JsjtEq5szNOdmncFaZUe5DuQqoosQ3+PifHzvCrMqlQ1OwEfTfxaJqwB1vtb?=
 =?us-ascii?Q?E13VUgM1gEmO8x3Cv9O/sMWnKDrDFHtLylPALxU80m2H4ssRu9lAfbyGwCt2?=
 =?us-ascii?Q?za7KoncwKx2VY9K5qMcOH0Zn+NdxsbHeqfa6h4YBqu/WSZRgmxKC8LOQtlWy?=
 =?us-ascii?Q?ABZolRaDrgt9igLr246lZ+6yX/bDLCLV4E1yLfv46etZ69MFyXmOuElryGkp?=
 =?us-ascii?Q?KmQjML+9Eg=3D=3D?=
Content-Type: multipart/alternative;
	boundary="_000_BL1PR11MB5511B6BB9764EFBD2659391AD327ABL1PR11MB5511namp_"
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: mjtwVHQgJ0WB5aUv9Q4dKvBz85CASsE6du2B1E9OQjXtFy9/5b8D1hwaSJB2fcWaPm4j2QQReItIzzViKVSoJucdiPkj4JlXwHGr2bGDVzqB7sSl3WoAQAr6QVAzcsssSSo1gwsmUIQg7qHEJPnfy4eFMFp8/zoBjU/PBsvCoBTitDWyJPvmCdKdvt7OVXOggLFgoQ24OcWbC16YUH7ODFeTJfDkdVI/XUrHp7nrNAhkJ3RXuDJGRADQIfteAtosm7PhbrKQCrZ91MTlBfhhHsssooqtsDQu2QwM1YtEMtBcryr7t/1EfLxQkDDIE+sygdr3K3eKzOgjE93fd7hNAw==
X-OriginatorOrg: cisco.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1PR11MB5511.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 610cd5be-fd67-49ae-d2c7-08df60d3286a
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 09:00:14.2165
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5ae1af62-9505-4097-a69a-c1553ef7840e
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Pu1RCOCnHB9puSmuTCI59ETxn771uWbAditA4HJiHzuBZvpv23PBpDJH0EKO3u/LFZG4YKR2p9eGla81U3+xzQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4834
X-Outbound-Client-TLS: ANONYMOUS;rcdn-opgw-3.cisco.com [72.163.7.164];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 72.163.7.164, rcdn-opgw-3.cisco.com
X-Outbound-Node: rcdn-l-core-03.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 09:00:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134970

--_000_BL1PR11MB5511B6BB9764EFBD2659391AD327ABL1PR11MB5511namp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Kindly ignore this series
________________________________
From: Virendrasinh Chauhan via openembedded-devel <cvirendr=3Dcisco.com@lis=
ts.openembedded.org>
Sent: 23 December 2026 13:20
To: openembedded-devel@lists.openembedded.org <openembedded-devel@lists.ope=
nembedded.org>
Subject: [oe] [Internal Review][meta-oe][wrynose][PATCH 2/7] nginx: fix CVE=
-2026-137663

Avoid discarding the main request body from a subrequest.

[1] https://github.com/nginx/nginx/commit/0cc54fb8c92fb1498e35d8f34a94211a1=
bb5e733
[2] https://www.cve.org/CVERecord?id=3DCVE-2026-137663

Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
---
 .../nginx/files/CVE-2026-137663.patch         | 51 +++++++++++++++++++
 .../recipes-httpd/nginx/nginx_1.28.3.bb       |  1 +
 .../recipes-httpd/nginx/nginx_1.29.7.bb       |  1 +
 3 files changed, 53 insertions(+)
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-13766=
3.patch

diff --git a/meta-webserver/recipes-httpd/nginx/files/CVE-2026-137663.patch=
 b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-137663.patch
new file mode 100644
index 0000000000..cc65dbab26
--- /dev/null
+++ b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-137663.patch
@@ -0,0 +1,51 @@
+From 0cc54fb8c92fb1498e35d8f34a94211a1bb5e733 Mon Sep 17 00:00:00 2001
+From: Roman Arutyunyan <arut@nginx.com>
+Date: Fri, 13 Nov 2026 17:54:55 +0400
+Subject: [PATCH] Avoid discarding body in subrequests
+
+If a subrequest is created while the request body is being discarded,
+the subrequest inherits "r->discard_body =3D 1".  It retains this flag
+even after the body is fully discarded by the main request.  For a
+subrequest, this flag is not a reliable indication of a body being
+discarded, rather it's a snapshot of the body discard state at the
+moment of the subrequest creation.  However, previously, this flag was
+used to install ngx_http_discarded_request_body_handler() on the
+subrequest finalization.  This could result in duplicate body discard,
+followed by a duplicate request count decrement, eventually leading
+to use-after-free.
+
+Fix is to ignore r->discard_body for subrequests.  Subrequests are not
+supposed to read or discard request body.
+
+CVE: CVE-2026-137663
+Upstream-Status: Backport [https://github.com/nginx/nginx/commit/0cc54fb8c=
92fb1498e35d8f34a94211a1bb5e733]
+
+(cherry picked from commit 0cc54fb8c92fb1498e35d8f34a94211a1bb5e733)
+Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
+---
+ src/http/ngx_http_request.c | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/src/http/ngx_http_request.c b/src/http/ngx_http_request.c
+index c8ada1cec5..4177c4de8a 100644
+--- a/src/http/ngx_http_request.c
++++ b/src/http/ngx_http_request.c
+@@ -3018,7 +3018,7 @@ ngx_http_finalize_connection(ngx_http_request_t *r)
+
+     if (r->main->count !=3D 1) {
+
+-        if (r->discard_body) {
++        if (r =3D=3D r->main && r->discard_body) {
+             r->read_event_handler =3D ngx_http_discarded_request_body_han=
dler;
+             ngx_add_timer(r->connection->read, clcf->lingering_timeout);
+
+@@ -3083,7 +3083,7 @@ ngx_http_set_write_handler(ngx_http_request_t *r)
+
+     r->http_state =3D NGX_HTTP_WRITING_REQUEST_STATE;
+
+-    r->read_event_handler =3D r->discard_body ?
++    r->read_event_handler =3D (r =3D=3D r->main && r->discard_body) ?
+                                 ngx_http_discarded_request_body_handler:
+                                 ngx_http_test_reading;
+     r->write_event_handler =3D ngx_http_writer;
+--
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb b/meta-webs=
erver/recipes-httpd/nginx/nginx_1.28.3.bb
index b0041d978d..7a0626846e 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb
@@ -37,6 +37,7 @@ SRC_URI:append =3D " \
     file://CVE-2026-125283.patch \
     file://CVE-2026-132779_p1.patch \
     file://CVE-2026-132779_p2.patch \
+    file://CVE-2026-137663.patch \
 "

 LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D3dc49537b08b14c8b66ad247bb4c459=
3"
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb b/meta-webs=
erver/recipes-httpd/nginx/nginx_1.29.7.bb
index e161d2bb75..1c85747f57 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb
@@ -37,6 +37,7 @@ SRC_URI:append =3D " \
     file://CVE-2026-125283.patch \
     file://CVE-2026-132779_p1.patch \
     file://CVE-2026-132779_p2.patch \
+    file://CVE-2026-137663.patch \
 "

 # 1.28.x branch is the current stable branch, the recommended default
--
2.44.1


--_000_BL1PR11MB5511B6BB9764EFBD2659391AD327ABL1PR11MB5511namp_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Kindly ignore this series</div>
<div id=3D"appendonsend"></div>
<hr style=3D"display:inline-block;width:98%" tabindex=3D"-1">
<div id=3D"divRplyFwdMsg" dir=3D"ltr"><font face=3D"Calibri, sans-serif" st=
yle=3D"font-size:11pt" color=3D"#000000"><b>From:</b> Virendrasinh Chauhan =
via openembedded-devel &lt;cvirendr=3Dcisco.com@lists.openembedded.org&gt;<=
br>
<b>Sent:</b> 23 December 2026 13:20<br>
<b>To:</b> openembedded-devel@lists.openembedded.org &lt;openembedded-devel=
@lists.openembedded.org&gt;<br>
<b>Subject:</b> [oe] [Internal Review][meta-oe][wrynose][PATCH 2/7] nginx: =
fix CVE-2026-137663</font>
<div>&nbsp;</div>
</div>
<div class=3D"BodyFragment"><font size=3D"2"><span style=3D"font-size:11pt;=
">
<div class=3D"PlainText">Avoid discarding the main request body from a subr=
equest.<br>
<br>
[1] <a href=3D"https://github.com/nginx/nginx/commit/0cc54fb8c92fb1498e35d8=
f34a94211a1bb5e733">
https://github.com/nginx/nginx/commit/0cc54fb8c92fb1498e35d8f34a94211a1bb5e=
733</a><br>
[2] <a href=3D"https://www.cve.org/CVERecord?id=3DCVE-2026-137663">https://=
www.cve.org/CVERecord?id=3DCVE-2026-137663</a><br>
<br>
Signed-off-by: Virendrasinh Chauhan &lt;cvirendr@cisco.com&gt;<br>
---<br>
&nbsp;.../nginx/files/CVE-2026-137663.patch&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp; | 51 +++++++++++++++++++<br>
&nbsp;.../recipes-httpd/nginx/nginx_1.28.3.bb&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp; |&nbsp; 1 +<br>
&nbsp;.../recipes-httpd/nginx/nginx_1.29.7.bb&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp; |&nbsp; 1 +<br>
&nbsp;3 files changed, 53 insertions(+)<br>
&nbsp;create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-=
137663.patch<br>
<br>
diff --git a/meta-webserver/recipes-httpd/nginx/files/CVE-2026-137663.patch=
 b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-137663.patch<br>
new file mode 100644<br>
index 0000000000..cc65dbab26<br>
--- /dev/null<br>
+++ b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-137663.patch<br>
@@ -0,0 +1,51 @@<br>
+From 0cc54fb8c92fb1498e35d8f34a94211a1bb5e733 Mon Sep 17 00:00:00 2001<br>
+From: Roman Arutyunyan &lt;arut@nginx.com&gt;<br>
+Date: Fri, 13 Nov 2026 17:54:55 +0400<br>
+Subject: [PATCH] Avoid discarding body in subrequests<br>
+<br>
+If a subrequest is created while the request body is being discarded,<br>
+the subrequest inherits &quot;r-&gt;discard_body =3D 1&quot;.&nbsp; It ret=
ains this flag<br>
+even after the body is fully discarded by the main request.&nbsp; For a<br=
>
+subrequest, this flag is not a reliable indication of a body being<br>
+discarded, rather it's a snapshot of the body discard state at the<br>
+moment of the subrequest creation.&nbsp; However, previously, this flag wa=
s<br>
+used to install ngx_http_discarded_request_body_handler() on the<br>
+subrequest finalization.&nbsp; This could result in duplicate body discard=
,<br>
+followed by a duplicate request count decrement, eventually leading<br>
+to use-after-free.<br>
+<br>
+Fix is to ignore r-&gt;discard_body for subrequests.&nbsp; Subrequests are=
 not<br>
+supposed to read or discard request body.<br>
+<br>
+CVE: CVE-2026-137663<br>
+Upstream-Status: Backport [<a href=3D"https://github.com/nginx/nginx/commi=
t/0cc54fb8c92fb1498e35d8f34a94211a1bb5e733">https://github.com/nginx/nginx/=
commit/0cc54fb8c92fb1498e35d8f34a94211a1bb5e733</a>]<br>
+<br>
+(cherry picked from commit 0cc54fb8c92fb1498e35d8f34a94211a1bb5e733)<br>
+Signed-off-by: Virendrasinh Chauhan &lt;cvirendr@cisco.com&gt;<br>
+---<br>
+ src/http/ngx_http_request.c | 4 ++--<br>
+ 1 file changed, 2 insertions(+), 2 deletions(-)<br>
+<br>
+diff --git a/src/http/ngx_http_request.c b/src/http/ngx_http_request.c<br>
+index c8ada1cec5..4177c4de8a 100644<br>
+--- a/src/http/ngx_http_request.c<br>
++++ b/src/http/ngx_http_request.c<br>
+@@ -3018,7 +3018,7 @@ ngx_http_finalize_connection(ngx_http_request_t *r)<=
br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp; if (r-&gt;main-&gt;count !=3D 1) {<br>
+<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (r-&gt;discard_body) {<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (r =3D=3D r-&gt;main &amp;&=
amp; r-&gt;discard_body) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; r=
-&gt;read_event_handler =3D ngx_http_discarded_request_body_handler;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; n=
gx_add_timer(r-&gt;connection-&gt;read, clcf-&gt;lingering_timeout);<br>
+<br>
+@@ -3083,7 +3083,7 @@ ngx_http_set_write_handler(ngx_http_request_t *r)<br=
>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp; r-&gt;http_state =3D NGX_HTTP_WRITING_REQUEST_STA=
TE;<br>
+<br>
+-&nbsp;&nbsp;&nbsp; r-&gt;read_event_handler =3D r-&gt;discard_body ?<br>
++&nbsp;&nbsp;&nbsp; r-&gt;read_event_handler =3D (r =3D=3D r-&gt;main &amp=
;&amp; r-&gt;discard_body) ?<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ngx_http_discarded_request_body=
_handler:<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ngx_http_test_reading;<br>
+&nbsp;&nbsp;&nbsp;&nbsp; r-&gt;write_event_handler =3D ngx_http_writer;<br=
>
+--<br>
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb b/meta-webs=
erver/recipes-httpd/nginx/nginx_1.28.3.bb<br>
index b0041d978d..7a0626846e 100644<br>
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb<br>
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb<br>
@@ -37,6 +37,7 @@ SRC_URI:append =3D &quot; \<br>
&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-125283.patch">file://CV=
E-2026-125283.patch</a> \<br>
&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-132779_p1.patch">file:/=
/CVE-2026-132779_p1.patch</a> \<br>
&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-132779_p2.patch">file:/=
/CVE-2026-132779_p2.patch</a> \<br>
+&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-137663.patch">file://CVE-202=
6-137663.patch</a> \<br>
&nbsp;&quot;<br>
&nbsp;<br>
&nbsp;LIC_FILES_CHKSUM =3D &quot;<a href=3D"file://LICENSE;md5=3D3dc49537b0=
8b14c8b66ad247bb4c4593">file://LICENSE;md5=3D3dc49537b08b14c8b66ad247bb4c45=
93</a>&quot;<br>
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb b/meta-webs=
erver/recipes-httpd/nginx/nginx_1.29.7.bb<br>
index e161d2bb75..1c85747f57 100644<br>
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb<br>
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb<br>
@@ -37,6 +37,7 @@ SRC_URI:append =3D &quot; \<br>
&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-125283.patch">file://CV=
E-2026-125283.patch</a> \<br>
&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-132779_p1.patch">file:/=
/CVE-2026-132779_p1.patch</a> \<br>
&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-132779_p2.patch">file:/=
/CVE-2026-132779_p2.patch</a> \<br>
+&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-137663.patch">file://CVE-202=
6-137663.patch</a> \<br>
&nbsp;&quot;<br>
&nbsp;<br>
&nbsp;# 1.28.x branch is the current stable branch, the recommended default=
<br>
-- <br>
2.44.1<br>
<br>
</div>
</span></font></div>
</body>
</html>

--_000_BL1PR11MB5511B6BB9764EFBD2659391AD327ABL1PR11MB5511namp_--
