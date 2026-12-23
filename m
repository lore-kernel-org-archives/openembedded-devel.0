Received: from alln-iport-6.cisco.com (alln-iport-6.cisco.com [173.37.142.93])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6811.1798016355317327619
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 00:59:15 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=KOwwBCeE;
 spf=pass (domain: cisco.com, ip: 173.37.142.93, mailfrom: cvirendr@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=16781; q=dns/txt;
  s=iport01; t=1798016355; x=1799225955;
  h=from:to:subject:date:message-id:references:in-reply-to:
   mime-version;
  bh=YCI03IocXlUTRg7RtQMq3QuhknK72wpOhmUpqk3aX2s=;
  b=KOwwBCeEIBMlpo1b0CeFkgPFUDkwn7R7Q8OfkMWJzdpxzyzm2G0/5wWV
   dQr/D92fE1byk5mZ1glSGhAf3yvP5jT1XwSSd7ODhPZ4Jr4nWnetAsagh
   17yBxR1oxtpxN4/WDyJsklkOYP1p4xpgdwcNxekBhjYeHrdLTo71gqJ7O
   nTaAFLMdt+i+eM9Wd1kZliMht+ahqQxW3wIopJPiQ9lYGPRMduEZCBPXX
   iy/kQDjJdWquqGPCKDbN+BI2V4smbvPqhs6Bz/qD1ApzcgbnWJ2Yjg9+Q
   BXKs9eAYRCagf5oKVk1oAQenUAdvuX6s+5VkLfWyJBVvkaXtjdYEqPN0A
   w==;
X-CSE-ConnectionGUID: 97PJQaO1QTiY3okeJCj/0g==
X-CSE-MsgGUID: fsUSzWcwSPqJpvGvwgo+Xg==
X-IPAS-Result: =?us-ascii?q?A0D8AgCujCtr/4sQJK1aHgEBCxIMZYEgC4E9ATAqKRZzA?=
 =?us-ascii?q?oEREhoviCUDhSuGWYIhA54pgX4LAQEBDQIhARUNBAEBhQUCjigCJjQJDgECB?=
 =?us-ascii?q?gUBAQEBAQoBAQUBAQECAQcFgQ4Thk8NkBIBAQEBAwERFSQBPQIBCBEDAQEBL?=
 =?us-ascii?q?ycKHQgCBBMIGoIIWYIdFkEDAQIOsStzAoodeIEBM4EBgykBMQYIAkPcBAELF?=
 =?us-ascii?q?AGBOIVCgyEBASuBNoJfgSQYAYUAJxsbgXKBV4JqPoEFgVwCAhiBLhoeg3aCM?=
 =?us-ascii?q?ASCDRV6EhuBOR5jgiCJaQEBgUWKLFJyIgMmMywBVRMXCwcFgSVDAyovLSNLB?=
 =?us-ascii?q?S0dgSM7FxEeWBsGBRIgKkBDW4ESgQNbgSsmXgIfRC0VgXUCglCBI10CAUZBD?=
 =?us-ascii?q?gdFUwkWDz4FEkckIggSCQETGiwKgRo1PAkmPxUMWwwLGgUZRwgCCwIMcSgRE?=
 =?us-ascii?q?BMdHCQvBRcmPBsHgQwnHBoWDgIlBhMfC4ECGAUHZgcVJxYSdz0UIxUZAwSBN?=
 =?us-ascii?q?QWUZQdegyABATEMJhgTASoBBCxoUw0boyZHoXSBPgoog3uMJo1AiDIXqnMLm?=
 =?us-ascii?q?H0jjWiWBYUPAgQCBAUCEQEBBoFoPIFZcBWDIglKGQ+OLgEVHINEhRPCRHoCC?=
 =?us-ascii?q?TIBAQcCBw4DC4FokgABAQ?=
IronPort-PHdr: A9a23:s78oABI791UFodouldmcuVQyDhhOgF28FgcR7pxijKpBbeH6uZ/jJ
 0fYo/5qiQyBUYba7qdcgvHN++D7WGMG6Iqcqn1KbpFWVhEEhMlX1wwtCcKIEwv6edbhbjcxG
 4JJU1oNwg==
IronPort-Data: A9a23:w8TXIqnyoMCfeP9gStTLMUzo5gzaJ0RdPkR7XQ2eYbSJt1+Wr1Gzt
 xIYDTyFaPzeYGCjf48kOtm1px9S6pLTz9BnQVBq/nsyQltH+JHPbTi7wugcHM8zwunrFh8PA
 xA2M4GYRCwMZiaC4Errav6x9yQUOZigHtLUEPTDNj16WThqQSIgjQMLs+Mii+aEu/Dha++2k
 Y20+Zy31GONgWYubDtOsfnb8XuDgdyr0N8mlg1mDRx0lAe2e0k9VPo3Oay3Jn3kdYhYdsbSb
 /rD1ryw4lTC9B4rDN6/+p6jGqHdauePVeQmoiM+t5mK2nCulARrukoIHKZ0hXNsttm8t4sZJ
 OOhGnCHYVxB0qXkwIzxWvTDes10FfUuFLTveRBTvSEPpqHLWyOE/hlgMK05FdxHwsROCEYXz
 MAZGWsKbR2hrODxmL3uH4GAhux7RCXqFIobvnclyXTSCuwrBMiZBa7L/tRfmjw3g6iiH96HO
 JFfMmQpNUqGOkYeUrsUIMpWcOOAjWf+aTBepEi9rqss6G+Vxwt0uFToGIuOJofWGpwLxy50o
 ErI5FnCEC4RK+en0Bid7F2ymeDI3hP0Ddd6+LqQs6QCbEeo7msLBRsbUFG2rfW0hguyVsxSL
 2QQ+zEytu417EGtQ9z3UhG0rXLCuQQTM+e8CMUz7AWLj66R6AGDCy1cFHhKaccts4k9QjlCO
 kK1ou4FzAdH6dW9YXmc7byT6zi1PEAowaUqPEfokSNtDwHfnbwO
IronPort-HdrOrdr: A9a23:dX+9RalJNkgSuNf5kOYZC++hW0bpDfMliWdD5ihNYBxZY6Wkfp
 +V7ZcmPE7P6Ar5BktApTnZAtj+fZq9z/JICPoqTMmftWjdySeVxe5ZnPDfKlHbaknDH6tmpN
 tdmstFeZLN5DpB/LzHCWCDer5KrqjkgcWVbKXlvgpQpGpRGsddBnJCe36m+zpNNXB77PQCZf
 2hz/sCjQCNPV4QacO2DGQEWe/sm/3n/aiNXTc2QzQcxE2rlz2H1J7WeiL04j4uFx9fy7Yr9m
 bI1zf++riitP+DzBrd3X/47phdmtfto+EzSvBkjPJ7FhzcziKTIKhxUbyLuz445Mu17kwxrd
 XKqxA8e+xu9nL4ZAiO0FvQ8jil9Axrx27pyFeej3emi9f+XigGB81Igp8cWgfF6nAnoMp33M
 twriGkXttsfFH9dRbGlpz1viJR5w2JSL0Z4KguZklkIM4jgXlq3NUiFQ1uYc899WnBmfEa+a
 FVfbHhDbBtABKnRkGcmHVzy9qxWXl2NBKHTk8e/vGx6VFt7StEJ49y/r1Dop/Gn6hNEaWt64
 n/Q9dVvaALQckMYa1nAuAdBcOxF2zWWBrJdHmfOFL9Ccg8SjnwQrPMkfwIDduRCdQ15Yp3nI
 6EXEJTtGY0dU6rAcqS3IdT+hSIRGmmRzzixsxX+pA849THNffWGDzGTEprn9qrov0ZDMGeU/
 GvOIhOC/umKWf1A45G0wD3RpEXI3gDV88evMo9Rju104j2A5yvsvaefOfYJbLrHzphUmTjAm
 EbVDy2P8lE5lDDYA6PvPEQYQKbRqXSx+MFLEGBxZlg9GEkDPw4jjQo
X-Talos-CUID: 9a23:w5DfQG7CE6M8wuPMOdsspREsOPksVSTk8HbheEi7BERCSvrNRgrF
X-Talos-MUID: 9a23:4ChOOwi3sLy5zfTfWcq+MsMpOtxV2LaRA182qYwko9erKzN/PHStg2Hi
X-IronPort-Anti-Spam-Filtered: true
Received: from alln-l-core-02.cisco.com ([173.36.16.139])
  by alln-iport-6.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 23 Dec 2026 08:59:14 +0000
Received: from alln-opgw-1.cisco.com (alln-opgw-1.cisco.com [173.37.147.229])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by alln-l-core-02.cisco.com (Postfix) with ESMTPS id 4335D1800021A
	for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 08:59:14 +0000 (GMT)
X-CSE-ConnectionGUID: tsS5k8C5Rh+uGNtHGdwsaA==
X-CSE-MsgGUID: bP9tUy3cR8Wc/yRev+UP3g==
Authentication-Results: alln-opgw-1.cisco.com; dkim=pass (signature verified) header.i=@cisco.com
X-IronPort-AV: E=Sophos;i="6.29,122,1794873600"; 
   d="scan'208,217";a="96359023"
Received: from mail-southcentralusazon11013010.outbound.protection.outlook.com (HELO SA9PR02CU001.outbound.protection.outlook.com) ([40.93.196.10])
  by alln-opgw-1.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 23 Dec 2026 08:59:13 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sze2oYQy5cgkq6Dinsfu+wEA3t5zJTbqy+1ZXEOZxu+RVEYv1r8zgmMW33W4/QUcZbjKoUZX9lZVqsoId2beyUQJgWEkLDXusnUljUNzvrvezAYdFmv6fG2XwDbWO8WZcE9WsE2dmMrJclQQFf0LHmWhIhSrqRDxvz8bAjxztVY9ou3rfWmOyb7yM7ATA1krblogRHk6WrplAAyVsr5YCepYbzIO5XtuP11wCQ5Cp5kp77+V0WHYNmKgVXtOrPM4WoQv+e/usYiSgNi3mgYSccdtf/ShqM39JimEaO3PHZiHluMdwSrzZ1sVowAxFXL5o+sd5e48QTmFPDOWWZdPYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YCI03IocXlUTRg7RtQMq3QuhknK72wpOhmUpqk3aX2s=;
 b=hnn0ftvwazfAjGdj6nCFvgzpECxFrswzGIilof+woLM74uYYd1Jw0E3+ABF7obwpx4KanYWcbdv2/v1RvNay9lUGr36G6HzXANYlLRbtcoU/oieMt1Dz1uf3BRkG25CtCLlJOeIEE1CoS89VjdtgFDeKI4Xx8qoVGDl+dBKmKVzBlcodZocO9mmSzVg8P/MdC8YqOj5E/8c0W/eiUg44ujm1IcsydP590s7ZgvT5wdiZoMby1qTlooCZT85xDoPq6DBtXZfsRrPFxLkrFqvPZUHn4GWGgarLaFb5R0MttyU4y/5TuspjypTta8jibufanaBF/YyQMgPCPPb09hkf8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cisco.com; dmarc=pass action=none header.from=cisco.com;
 dkim=pass header.d=cisco.com; arc=none
Received: from BL1PR11MB5511.namprd11.prod.outlook.com (2603:10b6:208:317::7)
 by CO1PR11MB4834.namprd11.prod.outlook.com (2603:10b6:303:90::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 08:59:12 +0000
Received: from BL1PR11MB5511.namprd11.prod.outlook.com
 ([fe80::a993:90c:1eeb:cbd]) by BL1PR11MB5511.namprd11.prod.outlook.com
 ([fe80::a993:90c:1eeb:cbd%4]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 08:59:12 +0000
From: "Chauhan Virendrasinh -X (cvirendr - E INFOCHIPS PRIVATE LIMITED at
 Cisco)" <cvirendr@cisco.com>
To: "openembedded-devel@lists.openembedded.org"
	<openembedded-devel@lists.openembedded.org>, "Chauhan Virendrasinh -X
 (cvirendr - E INFOCHIPS PRIVATE LIMITED at Cisco)" <cvirendr@cisco.com>
Subject: Re: [oe] [Internal Review][meta-oe][wrynose][PATCH 5/7] nginx: fix
 CVE-2026-141133
Thread-Topic: [oe] [Internal Review][meta-oe][wrynose][PATCH 5/7] nginx: fix
 CVE-2026-141133
Thread-Index: AQHdkrJveKDo9D5R0kCME91JlOTELLdqUk1v
Date: Wed, 23 Dec 2026 08:59:12 +0000
Message-ID: <BL1PR11MB5511505EE5EA84D4A330C469D327A@BL1PR11MB5511.namprd11.prod.outlook.com>
References: <20261223075108.1415446-1-cvirendr@cisco.com>
 <18F3D2A269C81CD7.1469984@lists.openembedded.org>
In-Reply-To: <18F3D2A269C81CD7.1469984@lists.openembedded.org>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1PR11MB5511:EE_|CO1PR11MB4834:EE_
x-ms-office365-filtering-correlation-id: 6ad7aa03-af49-4723-d95e-08df60d30357
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|56012099006|4143699003|11063799006|6133799003|8096899003|3023799007|13003099007|38070700021|22082099003|18002099003|261021133027099003|261021135927099003|261021123027099003|261021130227099003|261021121427099003|260925021311599003|261022105027099003|260925022911599003|260925021911599003|261022075727099003|261026140227099003|261102123227099003|261028144727099003|261009223027099003|261022115727099003|261026135527099003|261022113327099003|261026121527099003|261026130827099003|10067099003;
x-microsoft-antispam-message-info: 3phPZpk6vyfWLg4N11F6vr5bNiSttS/tIqvNH75UOfvf10PXWz0fa77TjJ5otLa8bN2i8q6CmVjzMzIv0X9/FTGVGFGSZiz02O2+KlArsEOLLthoRLZmKkvmkAGG2qfLygBLA/u9aJgy0x1OVEbvmIbb6/l6Gq9WnS7K1gOmXN0EvyiShVCNE/v/e6AKrPYmw3YdmW0OzpCHOFJirgr6fr4OsoMJbPXD8DKKb5dcP+qeiXn6tKCkEdBG9MLWcSrISf87081R25pvnBrNHZGLlhX3kBwV2AD0JhasL7q84FU1T9xjTvje8DiacR5s1hqnbO3CR1pQ2D+2rqj4KpQw1VNpo7xqmILgl5L9jD0l9IiCeYdqQjkKxU2Fu0PlvHdx+ffctpX//99m4mKGvcShMn+8tsDnGWxGhqkptLnF8/P29eeCjmUbQAniSierKx6hto49LW/Neq7+s8lCsZ6QAblX3+6lKTUEIWQbqflK7/lb6MiNpPsmQ4acNXd/2c7UWSVCCqgkzzxTZnDE47ieFoQcqmUuSRJqWx8aD20spd0lRodzdIwXg2ifa/dXngtC3eMSnsOkWIMy+jqPQWVfXkWKLQyfj26o1183jfb6J9i3VzuC9kSyexnpXFiTW1PSkAzvQ7ycnrrdxRSZf00oQz1h1pbA0QMXuRyMRB7+kXwMF2ytmbLpcZErJ7ymVmVB
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR11MB5511.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(56012099006)(4143699003)(11063799006)(6133799003)(8096899003)(3023799007)(13003099007)(38070700021)(22082099003)(18002099003)(261021133027099003)(261021135927099003)(261021123027099003)(261021130227099003)(261021121427099003)(260925021311599003)(261022105027099003)(260925022911599003)(260925021911599003)(261022075727099003)(261026140227099003)(261102123227099003)(261028144727099003)(261009223027099003)(261022115727099003)(261026135527099003)(261022113327099003)(261026121527099003)(261026130827099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?yEehSht83M5TgJQ70jyekHvK+Y3p0kBc5aDJHG8qYpRPXmnuO5Oz/Xkt8RTK?=
 =?us-ascii?Q?xVpmnvCABMEaMTHGmRzcllzYgB3YZqqyL6ypd+3vmUR5iuOJEeYlMpZaXwlu?=
 =?us-ascii?Q?md+eeT8zGcfZeDGv/yKQLv0JZ8JFc6RSu0hzOudqagJxNXmt6TcmBemtOm3R?=
 =?us-ascii?Q?PwC7PbbRaLm8R7aKkRD5VRdE9bOtM0+Y3iyE4yDDB73xyyJonnsq1pQtbvHD?=
 =?us-ascii?Q?v5hvxS1GKtkiAk0wGdvdEmVSi8Ng3EH2wIXB8wUv9TQCY5iI56gh4BanqsOf?=
 =?us-ascii?Q?NMVPToqByDgESaetx+URj69tUE6aFVwvSdz6gUM8QpczUoN2IiyTB29ECMKD?=
 =?us-ascii?Q?zi1+nWHAzBY1AVcjHksghOaLsCO2qVicShgAiML1jjdt9f8ceu6SVBNAQQCJ?=
 =?us-ascii?Q?8q0V50EuxwI7X2ZbU5hvD9OEQ9KpgPeQhKwYCwf4aALR9UOjg0NoppaiupC7?=
 =?us-ascii?Q?Wsyntmv3m4SZFgN42hgAKbXcgt80OZySxlFVe8pL0XwWtzmEvoaDGk6V2JsR?=
 =?us-ascii?Q?UM6hMpbYdI92446vjD4ujAqaRQOWfnZV99AciK4ebQVzqQxi3D6Nx98Wcu+7?=
 =?us-ascii?Q?C+iXYnTsnOI3/CH13THKM7Xe9oe5OaBwoNoaXPmBoBHm3hBDk7nQO5F9Xzfd?=
 =?us-ascii?Q?TQ1Jrs8Egy3FdOjf2V1xG6tFFNx3aDRzMdAlI5STxpqGs8D9Xqk7swq11Egn?=
 =?us-ascii?Q?8hInnthUS/i4ZtbQTSjRG6WFuBh3IPCzn64i9WFrv0wKM012mrO0PW1e9AqH?=
 =?us-ascii?Q?fAywlH0cBBH0sIA2c/MzTwubpdyt0ry8d2xJTRmyZYmldokcAWi2tU1LavBu?=
 =?us-ascii?Q?x+kF0R3zcfDU9XJrpjIlX8VntOWpQCpC5RREG5SpL+jT1VZQMNyXfLg0iMDo?=
 =?us-ascii?Q?7f03ikRKvGTIm0vhkr8/Ml+pk8ULOPge87u4czxStaoLgJbKKWK1fgk2QekE?=
 =?us-ascii?Q?TGLD72MoxTCTjO038L4ntj9Ssybi70pofepVTllKnt4elaj+EhRo7rM+TtYw?=
 =?us-ascii?Q?IH5MkQSXAGz2gyHOXeiL9M0fB69zn9+aZX6SoGsFDc9visrpJcJJu7JzU9ba?=
 =?us-ascii?Q?6hwfPLi/RDMyaySJSdp3CFjjNSxZVjawyzOxrkXEKcC+hIwZ9KKjcmtb2qAi?=
 =?us-ascii?Q?vvQ1OGAOU9eY9qoDBcAkeTIxh1PJ+2sWUWJiIJeavmQOndWElT0pt+UReXR8?=
 =?us-ascii?Q?WYkPD7GS+8oZHvVZJJXbnr7ajjCPj7NkcsSqGW1oD2uke4e/y0PpSTMRj072?=
 =?us-ascii?Q?5T26uo9xl+FPRfqKpX4igey8HFaggEfDASu343yJphdU3pb9NsSnw+cS2et+?=
 =?us-ascii?Q?USd6vfWlZjWiiHzsztUTyOdFO3rUZbDjGma7c7bP2P8upET8pEx8XLgcUiHf?=
 =?us-ascii?Q?1K4LrwBZFbQHL1mETigkav6D86dFDhfirCtCdIwlcaZpLt/7vET+Ii5JnzJS?=
 =?us-ascii?Q?w5eIiEmmP0z4oEcYc4xFLfWmQImGMk2gDfG8dUjSG+NdOxrAEPXxnjEuaOm4?=
 =?us-ascii?Q?/+v7w7P3gV+H236QCAvDUvVeaZ6vB+JQgMU2Co5pq+BQ5ogr6Bg0AoybKE+y?=
 =?us-ascii?Q?wgriZvGIV4eUu7qAOYkCEJ0Ekq9JpyAWAzbRnnudapaBs/qKIrDOX79INs1C?=
 =?us-ascii?Q?I7c4glxxmDY+K3koGafac1Zh+A+02FKiqV1YWt1WV0AFBUrFfN2nTUHMvPGQ?=
 =?us-ascii?Q?qvB5cMVCbErpkOW3Hy1wMgiDRu9zRpDb+PETW7OYWY8rnG1ClS7C4VX1SiOG?=
 =?us-ascii?Q?nErukXms9Q=3D=3D?=
Content-Type: multipart/alternative;
	boundary="_000_BL1PR11MB5511505EE5EA84D4A330C469D327ABL1PR11MB5511namp_"
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: V4EhNhmoatdYReTezslAB3jWMsc0A6HerTC9hMMsXi5nL+uUeTQCc05kOUnReJ6bmRotPWIPk8Vru/IRfEfBvoItrZNzb3yyf7W6VTguMzyW6VgxAAhCrde3RsnSlHWXRvcGxlvVraJ7sIz3lRqjQCCmJJXfp9jHr6O8A9XO73mYWnxgppMCYlIB9F5CXC2DFLCsgXZKKEf/uRmkHTm8MfTpGAeybuOJq1fdTZj0997wis9hcR9ylltgfQm6nMtj9lLwkeZM77t8CobtWa3+UqcaPfuVbOhQNoXmqhgxAWY3uZBUU9ZVpzCEa3wPkdw+KpG3TZx9xUyCMJ9e/L5Q5Q==
X-OriginatorOrg: cisco.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1PR11MB5511.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6ad7aa03-af49-4723-d95e-08df60d30357
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 08:59:12.0187
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5ae1af62-9505-4097-a69a-c1553ef7840e
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: agkOcUGcMdera6AyBIgL8fQCHindxa53kcncUPKi24FsHMoPjvnWjYTa6R6KX7csOj1hRNUYP7JoMxAcGo08Mw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4834
X-Outbound-Client-TLS: ANONYMOUS;alln-opgw-1.cisco.com [173.37.147.229];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 173.37.147.229, alln-opgw-1.cisco.com
X-Outbound-Node: alln-l-core-02.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 08:59:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134968

--_000_BL1PR11MB5511505EE5EA84D4A330C469D327ABL1PR11MB5511namp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Kindly ignore this series
________________________________
From: Virendrasinh Chauhan via openembedded-devel <cvirendr=3Dcisco.com@lis=
ts.openembedded.org>
Sent: 23 December 2026 13:21
To: openembedded-devel@lists.openembedded.org <openembedded-devel@lists.ope=
nembedded.org>
Subject: [oe] [Internal Review][meta-oe][wrynose][PATCH 5/7] nginx: fix CVE=
-2026-141133

Copy full length-delimited names before appending a terminator,
including when deriving the document root.

[1] https://github.com/nginx/nginx/commit/6e3fa7d03c6340964e756c69332676e1c=
cd2ab64
[2] https://www.cve.org/CVERecord?id=3DCVE-2026-141133

Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
---
 .../nginx/files/CVE-2026-141133.patch         | 105 ++++++++++++++++++
 .../recipes-httpd/nginx/nginx_1.28.3.bb       |   1 +
 .../recipes-httpd/nginx/nginx_1.29.7.bb       |   1 +
 3 files changed, 107 insertions(+)
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-14113=
3.patch

diff --git a/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141133.patch=
 b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141133.patch
new file mode 100644
index 0000000000..114f281640
--- /dev/null
+++ b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141133.patch
@@ -0,0 +1,105 @@
+From 6e3fa7d03c6340964e756c69332676e1ccd2ab64 Mon Sep 17 00:00:00 2001
+From: Roman Arutyunyan <arut@nginx.com>
+Date: Fri, 20 Nov 2026 17:21:12 +0400
+Subject: [PATCH] Fixed copying names with null characters
+
+Previously, a name was copied with ngx_cpystrn(), which stops at the
+first null character, while the original name length was preserved.
+As a result, the rest of the copy was left uninitialized, but was
+still considered part of the name.
+
+Such names are possible if a null character is specified in the
+configuration, or with variables containing client data, for example
+the request body.  Affected are relative paths, SSL certificate and
+key cache keys, as well as the upstream SSL server name.
+
+Notably, if the "root" or "alias" directive is set using such
+variables, uninitialized memory could be disclosed to the client via
+$document_root.  Also, uninitialized memory could appear in the error
+log if the upstream SSL certificate verification fails.
+
+Names are now copied as is, using their length.  This is similar to
+the change made for URIs in a5895eb50 (1.17.7).
+
+The $document_root disclosure was reported by memN0ps (Palo Alto
+Networks Unit 42).
+
+CVE: CVE-2026-141133
+Upstream-Status: Backport [https://github.com/nginx/nginx/commit/6e3fa7d03=
c6340964e756c69332676e1ccd2ab64]
+
+(cherry picked from commit 6e3fa7d03c6340964e756c69332676e1ccd2ab64)
+Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
+---
+ src/core/ngx_file.c                  | 3 ++-
+ src/event/ngx_event_openssl_cache.c  | 6 ++++--
+ src/http/ngx_http_upstream.c         | 3 ++-
+ src/stream/ngx_stream_proxy_module.c | 3 ++-
+ 4 files changed, 10 insertions(+), 5 deletions(-)
+
+diff --git a/src/core/ngx_file.c b/src/core/ngx_file.c
+index 8e0d1cb21e..4bb3c7af00 100644
+--- a/src/core/ngx_file.c
++++ b/src/core/ngx_file.c
+@@ -46,7 +46,8 @@ ngx_get_full_name(ngx_pool_t *pool, ngx_str_t *prefix, n=
gx_str_t *name)
+     }
+
+     p =3D ngx_cpymem(n, prefix->data, len);
+-    ngx_cpystrn(p, name->data, name->len + 1);
++    p =3D ngx_cpymem(p, name->data, name->len);
++    *p =3D '\0';
+
+     name->len +=3D len;
+     name->data =3D n;
+diff --git a/src/event/ngx_event_openssl_cache.c b/src/event/ngx_event_ope=
nssl_cache.c
+index 61fceed7b8..45dbf986aa 100644
+--- a/src/event/ngx_event_openssl_cache.c
++++ b/src/event/ngx_event_openssl_cache.c
+@@ -293,7 +293,8 @@ ngx_ssl_cache_fetch(ngx_conf_t *cf, ngx_uint_t index, =
char **err,
+     cn->mtime =3D mtime;
+     cn->uniq =3D uniq;
+
+-    ngx_cpystrn(cn->id.data, id.data, id.len + 1);
++    ngx_memcpy(cn->id.data, id.data, id.len);
++    cn->id.data[id.len] =3D '\0';
+
+     ngx_queue_init(&cn->queue);
+
+@@ -417,7 +418,8 @@ ngx_ssl_cache_connection_fetch(ngx_ssl_cache_t *cache,=
 ngx_pool_t *pool,
+     cn->value =3D value;
+     cn->created =3D now;
+
+-    ngx_cpystrn(cn->id.data, id.data, id.len + 1);
++    ngx_memcpy(cn->id.data, id.data, id.len);
++    cn->id.data[id.len] =3D '\0';
+
+     if (id.type =3D=3D NGX_SSL_CACHE_PATH) {
+
+diff --git a/src/http/ngx_http_upstream.c b/src/http/ngx_http_upstream.c
+index c54ef3949b..2ea54cc518 100644
+--- a/src/http/ngx_http_upstream.c
++++ b/src/http/ngx_http_upstream.c
+@@ -2011,7 +2011,8 @@ ngx_http_upstream_ssl_name(ngx_http_request_t *r, ng=
x_http_upstream_t *u,
+         return NGX_ERROR;
+     }
+
+-    (void) ngx_cpystrn(p, name.data, name.len + 1);
++    ngx_memcpy(p, name.data, name.len);
++    p[name.len] =3D '\0';
+
+     name.data =3D p;
+
+diff --git a/src/stream/ngx_stream_proxy_module.c b/src/stream/ngx_stream_=
proxy_module.c
+index e8c71b7b21..19f87216fc 100644
+--- a/src/stream/ngx_stream_proxy_module.c
++++ b/src/stream/ngx_stream_proxy_module.c
+@@ -1495,7 +1495,8 @@ ngx_stream_proxy_ssl_name(ngx_stream_session_t *s)
+         return NGX_ERROR;
+     }
+
+-    (void) ngx_cpystrn(p, name.data, name.len + 1);
++    ngx_memcpy(p, name.data, name.len);
++    p[name.len] =3D '\0';
+
+     name.data =3D p;
+
+--
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb b/meta-webs=
erver/recipes-httpd/nginx/nginx_1.28.3.bb
index 92070981e5..d45e88116c 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb
@@ -42,6 +42,7 @@ SRC_URI:append =3D " \
     file://CVE-2026-141132-dependent_p1.patch \
     file://CVE-2026-141132-dependent_p2.patch \
     file://CVE-2026-141132.patch \
+    file://CVE-2026-141133.patch \
 "

 LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D3dc49537b08b14c8b66ad247bb4c459=
3"
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb b/meta-webs=
erver/recipes-httpd/nginx/nginx_1.29.7.bb
index 6fd7546226..2a82b51eb3 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb
@@ -42,6 +42,7 @@ SRC_URI:append =3D " \
     file://CVE-2026-141132-dependent_p1.patch \
     file://CVE-2026-141132-dependent_p2.patch \
     file://CVE-2026-141132.patch \
+    file://CVE-2026-141133.patch \
 "

 # 1.28.x branch is the current stable branch, the recommended default
--
2.44.1


--_000_BL1PR11MB5511505EE5EA84D4A330C469D327ABL1PR11MB5511namp_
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
<b>Sent:</b> 23 December 2026 13:21<br>
<b>To:</b> openembedded-devel@lists.openembedded.org &lt;openembedded-devel=
@lists.openembedded.org&gt;<br>
<b>Subject:</b> [oe] [Internal Review][meta-oe][wrynose][PATCH 5/7] nginx: =
fix CVE-2026-141133</font>
<div>&nbsp;</div>
</div>
<div class=3D"BodyFragment"><font size=3D"2"><span style=3D"font-size:11pt;=
">
<div class=3D"PlainText">Copy full length-delimited names before appending =
a terminator,<br>
including when deriving the document root.<br>
<br>
[1] <a href=3D"https://github.com/nginx/nginx/commit/6e3fa7d03c6340964e756c=
69332676e1ccd2ab64">
https://github.com/nginx/nginx/commit/6e3fa7d03c6340964e756c69332676e1ccd2a=
b64</a><br>
[2] <a href=3D"https://www.cve.org/CVERecord?id=3DCVE-2026-141133">https://=
www.cve.org/CVERecord?id=3DCVE-2026-141133</a><br>
<br>
Signed-off-by: Virendrasinh Chauhan &lt;cvirendr@cisco.com&gt;<br>
---<br>
&nbsp;.../nginx/files/CVE-2026-141133.patch&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp; | 105 ++++++++++++++++++<br>
&nbsp;.../recipes-httpd/nginx/nginx_1.28.3.bb&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp; |&nbsp;&nbsp; 1 +<br>
&nbsp;.../recipes-httpd/nginx/nginx_1.29.7.bb&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp; |&nbsp;&nbsp; 1 +<br>
&nbsp;3 files changed, 107 insertions(+)<br>
&nbsp;create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-=
141133.patch<br>
<br>
diff --git a/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141133.patch=
 b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141133.patch<br>
new file mode 100644<br>
index 0000000000..114f281640<br>
--- /dev/null<br>
+++ b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141133.patch<br>
@@ -0,0 +1,105 @@<br>
+From 6e3fa7d03c6340964e756c69332676e1ccd2ab64 Mon Sep 17 00:00:00 2001<br>
+From: Roman Arutyunyan &lt;arut@nginx.com&gt;<br>
+Date: Fri, 20 Nov 2026 17:21:12 +0400<br>
+Subject: [PATCH] Fixed copying names with null characters<br>
+<br>
+Previously, a name was copied with ngx_cpystrn(), which stops at the<br>
+first null character, while the original name length was preserved.<br>
+As a result, the rest of the copy was left uninitialized, but was<br>
+still considered part of the name.<br>
+<br>
+Such names are possible if a null character is specified in the<br>
+configuration, or with variables containing client data, for example<br>
+the request body.&nbsp; Affected are relative paths, SSL certificate and<b=
r>
+key cache keys, as well as the upstream SSL server name.<br>
+<br>
+Notably, if the &quot;root&quot; or &quot;alias&quot; directive is set usi=
ng such<br>
+variables, uninitialized memory could be disclosed to the client via<br>
+$document_root.&nbsp; Also, uninitialized memory could appear in the error=
<br>
+log if the upstream SSL certificate verification fails.<br>
+<br>
+Names are now copied as is, using their length.&nbsp; This is similar to<b=
r>
+the change made for URIs in a5895eb50 (1.17.7).<br>
+<br>
+The $document_root disclosure was reported by memN0ps (Palo Alto<br>
+Networks Unit 42).<br>
+<br>
+CVE: CVE-2026-141133<br>
+Upstream-Status: Backport [<a href=3D"https://github.com/nginx/nginx/commi=
t/6e3fa7d03c6340964e756c69332676e1ccd2ab64">https://github.com/nginx/nginx/=
commit/6e3fa7d03c6340964e756c69332676e1ccd2ab64</a>]<br>
+<br>
+(cherry picked from commit 6e3fa7d03c6340964e756c69332676e1ccd2ab64)<br>
+Signed-off-by: Virendrasinh Chauhan &lt;cvirendr@cisco.com&gt;<br>
+---<br>
+ src/core/ngx_file.c&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; | 3 ++-<br>
+ src/event/ngx_event_openssl_cache.c&nbsp; | 6 ++++--<br>
+ src/http/ngx_http_upstream.c&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; | 3 ++-<br>
+ src/stream/ngx_stream_proxy_module.c | 3 ++-<br>
+ 4 files changed, 10 insertions(+), 5 deletions(-)<br>
+<br>
+diff --git a/src/core/ngx_file.c b/src/core/ngx_file.c<br>
+index 8e0d1cb21e..4bb3c7af00 100644<br>
+--- a/src/core/ngx_file.c<br>
++++ b/src/core/ngx_file.c<br>
+@@ -46,7 +46,8 @@ ngx_get_full_name(ngx_pool_t *pool, ngx_str_t *prefix, n=
gx_str_t *name)<br>
+&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp; p =3D ngx_cpymem(n, prefix-&gt;data, len);<br>
+-&nbsp;&nbsp;&nbsp; ngx_cpystrn(p, name-&gt;data, name-&gt;len + 1);<br>
++&nbsp;&nbsp;&nbsp; p =3D ngx_cpymem(p, name-&gt;data, name-&gt;len);<br>
++&nbsp;&nbsp;&nbsp; *p =3D '\0';<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp; name-&gt;len +=3D len;<br>
+&nbsp;&nbsp;&nbsp;&nbsp; name-&gt;data =3D n;<br>
+diff --git a/src/event/ngx_event_openssl_cache.c b/src/event/ngx_event_ope=
nssl_cache.c<br>
+index 61fceed7b8..45dbf986aa 100644<br>
+--- a/src/event/ngx_event_openssl_cache.c<br>
++++ b/src/event/ngx_event_openssl_cache.c<br>
+@@ -293,7 +293,8 @@ ngx_ssl_cache_fetch(ngx_conf_t *cf, ngx_uint_t index, =
char **err,<br>
+&nbsp;&nbsp;&nbsp;&nbsp; cn-&gt;mtime =3D mtime;<br>
+&nbsp;&nbsp;&nbsp;&nbsp; cn-&gt;uniq =3D uniq;<br>
+<br>
+-&nbsp;&nbsp;&nbsp; ngx_cpystrn(cn-&gt;id.data, id.data, id.len + 1);<br>
++&nbsp;&nbsp;&nbsp; ngx_memcpy(cn-&gt;id.data, id.data, id.len);<br>
++&nbsp;&nbsp;&nbsp; cn-&gt;id.data[id.len] =3D '\0';<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp; ngx_queue_init(&amp;cn-&gt;queue);<br>
+<br>
+@@ -417,7 +418,8 @@ ngx_ssl_cache_connection_fetch(ngx_ssl_cache_t *cache,=
 ngx_pool_t *pool,<br>
+&nbsp;&nbsp;&nbsp;&nbsp; cn-&gt;value =3D value;<br>
+&nbsp;&nbsp;&nbsp;&nbsp; cn-&gt;created =3D now;<br>
+<br>
+-&nbsp;&nbsp;&nbsp; ngx_cpystrn(cn-&gt;id.data, id.data, id.len + 1);<br>
++&nbsp;&nbsp;&nbsp; ngx_memcpy(cn-&gt;id.data, id.data, id.len);<br>
++&nbsp;&nbsp;&nbsp; cn-&gt;id.data[id.len] =3D '\0';<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp; if (id.type =3D=3D NGX_SSL_CACHE_PATH) {<br>
+<br>
+diff --git a/src/http/ngx_http_upstream.c b/src/http/ngx_http_upstream.c<b=
r>
+index c54ef3949b..2ea54cc518 100644<br>
+--- a/src/http/ngx_http_upstream.c<br>
++++ b/src/http/ngx_http_upstream.c<br>
+@@ -2011,7 +2011,8 @@ ngx_http_upstream_ssl_name(ngx_http_request_t *r, ng=
x_http_upstream_t *u,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return NGX_ERROR;<br>
+&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+<br>
+-&nbsp;&nbsp;&nbsp; (void) ngx_cpystrn(p, name.data, name.len + 1);<br>
++&nbsp;&nbsp;&nbsp; ngx_memcpy(p, name.data, name.len);<br>
++&nbsp;&nbsp;&nbsp; p[name.len] =3D '\0';<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp; name.data =3D p;<br>
+<br>
+diff --git a/src/stream/ngx_stream_proxy_module.c b/src/stream/ngx_stream_=
proxy_module.c<br>
+index e8c71b7b21..19f87216fc 100644<br>
+--- a/src/stream/ngx_stream_proxy_module.c<br>
++++ b/src/stream/ngx_stream_proxy_module.c<br>
+@@ -1495,7 +1495,8 @@ ngx_stream_proxy_ssl_name(ngx_stream_session_t *s)<b=
r>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return NGX_ERROR;<br>
+&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+<br>
+-&nbsp;&nbsp;&nbsp; (void) ngx_cpystrn(p, name.data, name.len + 1);<br>
++&nbsp;&nbsp;&nbsp; ngx_memcpy(p, name.data, name.len);<br>
++&nbsp;&nbsp;&nbsp; p[name.len] =3D '\0';<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp; name.data =3D p;<br>
+<br>
+--<br>
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb b/meta-webs=
erver/recipes-httpd/nginx/nginx_1.28.3.bb<br>
index 92070981e5..d45e88116c 100644<br>
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb<br>
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb<br>
@@ -42,6 +42,7 @@ SRC_URI:append =3D &quot; \<br>
&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-141132-dependent_p1.pat=
ch">file://CVE-2026-141132-dependent_p1.patch</a> \<br>
&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-141132-dependent_p2.pat=
ch">file://CVE-2026-141132-dependent_p2.patch</a> \<br>
&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-141132.patch">file://CV=
E-2026-141132.patch</a> \<br>
+&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-141133.patch">file://CVE-202=
6-141133.patch</a> \<br>
&nbsp;&quot;<br>
&nbsp;<br>
&nbsp;LIC_FILES_CHKSUM =3D &quot;<a href=3D"file://LICENSE;md5=3D3dc49537b0=
8b14c8b66ad247bb4c4593">file://LICENSE;md5=3D3dc49537b08b14c8b66ad247bb4c45=
93</a>&quot;<br>
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb b/meta-webs=
erver/recipes-httpd/nginx/nginx_1.29.7.bb<br>
index 6fd7546226..2a82b51eb3 100644<br>
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb<br>
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb<br>
@@ -42,6 +42,7 @@ SRC_URI:append =3D &quot; \<br>
&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-141132-dependent_p1.pat=
ch">file://CVE-2026-141132-dependent_p1.patch</a> \<br>
&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-141132-dependent_p2.pat=
ch">file://CVE-2026-141132-dependent_p2.patch</a> \<br>
&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-141132.patch">file://CV=
E-2026-141132.patch</a> \<br>
+&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-141133.patch">file://CVE-202=
6-141133.patch</a> \<br>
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

--_000_BL1PR11MB5511505EE5EA84D4A330C469D327ABL1PR11MB5511namp_--
