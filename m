Received: from alln-iport-5.cisco.com (alln-iport-5.cisco.com [173.37.142.92])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6827.1798016443100611316
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 01:00:43 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=iAgbKZaE;
 spf=pass (domain: cisco.com, ip: 173.37.142.92, mailfrom: cvirendr@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=22132; q=dns/txt;
  s=iport01; t=1798016443; x=1799226043;
  h=from:to:subject:date:message-id:references:in-reply-to:
   mime-version;
  bh=/vJb4JX/N6tL1AKKc8NgGBMU8dF4aVH83xsN1Hs3v5w=;
  b=iAgbKZaECpMTWMSeYh6Vmv0vIhRuGcD/N8o/zSnyZGDzUszkPrY3dp6o
   fm3CUXGtl1JE2sZXA5Nefsm6aZHsxFnL3xpPZ66Xb4CR0GN7Q/sQlAjq2
   aFSDGe+XImQTWKRPjvBBpRn1iNDBY3BHJoLMY8DGVTEfLIWK5BRJXVOix
   5l+a+wbVB05kPA9r0iLu1mEC/ABE5SgFbpUJ5ygh6U95tutaoQzJooeDW
   TcCcKxb7KIToczLMJ0NUMLclImtBO2a+j/RFGYJ629MnCcGpm5n3atpXz
   QgESp9R+1LAXXrTN6/nrssJ1IMGA026KLV9z13qV7Ahnqql7//p4V9MT3
   Q==;
X-CSE-ConnectionGUID: lFdU25z1Twmk7aXy4P/kAA==
X-CSE-MsgGUID: ZNeewmn3Tpmi84t9aIQtgw==
X-IPAS-Result: =?us-ascii?q?A0D8AgAojCtr/48QJK1agS6BK4E9ATAqKRZzAoEREhovi?=
 =?us-ascii?q?CUDhSuGWYIhA54pgX4LAQEBDQIhARUNBAEBhQUCjigCJjQJDgECBgUBAQEBA?=
 =?us-ascii?q?QoBAQUBAQECAQcFgQ4Thk8NkBIBAQEBAwERFSQBPQIBCBEDAQEBLycKHQgCB?=
 =?us-ascii?q?BMIGoIIWYIdFkEDAQIOsStzAoodeIEBM4EBgykBPwJD3AQBCxQBgTiFQoMhA?=
 =?us-ascii?q?QErgTaCX4EkGAGFACcbG4FygVd5gXE+gQWBXAICGIEeKh6DdoIwBIIiehIbg?=
 =?us-ascii?q?TmBAYwJAQGBRYosUnIiAyYzLAFVExcLBwWBJUMDKi8tI0sFLR2BIzsXER5YG?=
 =?us-ascii?q?wYFEiAqQENbgRKBA1uBKyZeAh9ELRWBdQKCUIEjXQIBRkEOB0VTCRYPPgUSR?=
 =?us-ascii?q?yQiCBIJARMaLAqBGjU8CSY/FQxbDAsaBRlHCAILAgxxKBEQEx0cJC8FFyY8G?=
 =?us-ascii?q?weBDCccGhYOAiUGEx8LgQIYBQdmBxUnFhJ3PRQjFRkDBIE1BZRlB16DIgEsE?=
 =?us-ascii?q?FEBKgEELIEEMAcbDR8BR5JDj3yjeQoog3uMJo1AiDIXqnMLmH0jjWibFAIEA?=
 =?us-ascii?q?gQFAhEBAQaBaDyBWXAVgyIJShkPji4BFRyDRIUTwkR6AgkyAQEHAgcOAwuBa?=
 =?us-ascii?q?JABgX8BAQ?=
IronPort-PHdr: A9a23:VLHG+RU+h+ODsiCho7LSYs6t2BvV8K3PAWYlg6HPw5pHdqClupP6M
 1OaubNmjUTCWsPQ7PcXw+bVsqW1QWUb+t7Bq3ENdpVQSgUIwdsbhQ0uAcOJSAX7IffmYjZ8H
 ZFqX15+9Hb9Ok9QcPs=
IronPort-Data: A9a23:L9kC36nQPQiwR0pDmBmLatfo5gzaJ0RdPkR7XQ2eYbSJt1+Wr1Gzt
 xIYXmvUPKqPMWryLtBwbN6woEtXsJPTxoJiTVY//yg9FltH+JHPbTi7wugcHM8zwunrFh8PA
 xA2M4GYRCwMZiaC4Errav6x9yQUOZigHtLUEPTDNj16WThqQSIgjQMLs+Mii+aEu/Dha++2k
 Y20+Zy31GONgWYubDtOsfnb8XuDgdyr0N8mlg1mDRx0lAe2e0k9VPo3Oay3Jn3kdYhYdsbSb
 /rD1ryw4lTC9B4rDN6/+p6jGqHdauePVeQmoiM+t5mK2nCulARrukoIHKZ0hXNsttm8t4sZJ
 OOhGnCHYVxB0qXkwIzxWvTDes10FfUuFLTveRBTvSEPpqHLWyOE/hlgMK05FYk29tstXHMXy
 eMdK28EXgHfv6W16ZvuH4GAhux7RCXqFIobvnclyXTSCuwrBMidBa7L/tRfmjw3g6iiH96HO
 JFfMmQpNUqGOkEUUrsUIMpWcOOAjWf+aTBepEi9rqss6G+Vxwt0uFToGIuOJILbFJUEwy50o
 Er02Wn0HRQcb+CHzDvVrm79j872gSzkDdd6+LqQs6QCbEeo7msLBRsbUFG2rfW0hguyVsxSL
 2QQ+zEytu417EGtQ9z3UhG0rXLCuQQTM+e8CMUz7AWLj66R6AGDCy1cEHhKaccts4k9QjlCO
 kK1ou4FzAdH6dW9YXmc7byT6zi1PEAowaUqP0fokSNtDwHfnbwO
IronPort-HdrOrdr: A9a23:Vdmr4KoyHRfG1iVG08KZB0gaV5siLNV00zEX/kB9WHVpm5Oj5q
 OTdaUgtSMc1gxxZJh5o6H+BEDhex/hHO1OkPcs1NaZLUXbUQSTXfpfBOfZslnd8mjFh5JgPM
 RbAudD4b/LfCJHZK/BiWHSfadDsby6GeKT9JrjJhxWPGdXgtRbnn9E43GgYzRLrWd9dP0EPa
 vZzPBq4xCnfnMaZNm6AH4qY8jvzuegqLvWJTQ9K1oC8gehsROEgYSWLzGomjsOWTJGxrkvtV
 PCjxH44aubtfS6wA/31mPY7Zha8eGRhOerAvbituElbhHXziq4boVoXLOP+Bovpvu01VosmN
 7Q5z89IsVa8RrqDyGIiCqo/zOl/Ccl6nfkx1Pdq2Dku9bFSDUzDNcErZ5FcyHe91ErsLhHoe
 F2NiOixthq5CH77WDADuvzJlZXf42P0DwfeNso/jliuE0lGeZsRMIkjRto+dw7bVPHAcgcYZ
 lT5YfnlbdrWGLfSWzFtW9yx9HpdHEyEhCaBnUmgKWuomNrdLQT9TpE+CTZ9U1wrq7UR/R/lp
 f5G7Utm7dUQsAMa6VhQO8HXMusE2TIBQnBKWSIPD3cZeo60l/22tfKCY8OlamXUY1NyIF3lI
 XKUVteu2J3c0XyCdeW1JkO9hzWWm2yUTnk18kbvvFCy/DBbauuNTfGREElksOmrflaCsrHW+
 yrMJYTB/P4N2PhFYtAwgW7UZhPLnsVVtETp78AKhizi9OOLpevuv3Qcf7VKraoGTE4WnnnCn
 9GRzT3LNUo1DHcZpY5ummnZ5rAQD2KwXsrKtmpwwE68vl5CrFx
X-Talos-CUID: 9a23:lG0Cl22Eejp2Qf12L8BydbxfHu4pTyeA3i7sPEq7Vm9ZWeGtDly50fYx
X-Talos-MUID: =?us-ascii?q?9a23=3AWWev5gzSUH9XgTiKvgVzuZDCrdyaqJaIBU0SlJN?=
 =?us-ascii?q?dh9GBNHwsJ2aUrQ2rTZByfw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
Received: from alln-l-core-06.cisco.com ([173.36.16.143])
  by alln-iport-5.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 23 Dec 2026 09:00:42 +0000
Received: from alln-opgw-4.cisco.com (alln-opgw-4.cisco.com [173.37.147.252])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by alln-l-core-06.cisco.com (Postfix) with ESMTPS id 03937180005BF
	for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 09:00:42 +0000 (GMT)
X-CSE-ConnectionGUID: JD5G/fXfT6S25cU4EckFTA==
X-CSE-MsgGUID: KIAKn31wSyalOf5AUM78eQ==
Authentication-Results: alln-opgw-4.cisco.com; dkim=pass (signature verified) header.i=@cisco.com
X-IronPort-AV: E=Sophos;i="6.29,122,1794873600"; 
   d="scan'208,217";a="96422833"
Received: from mail-northcentralusazon11012038.outbound.protection.outlook.com (HELO CH5PR02CU005.outbound.protection.outlook.com) ([40.107.200.38])
  by alln-opgw-4.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 23 Dec 2026 09:00:41 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eQUhBOflr/ChYbP0HHqk8ext8rhirt/bI/vf+vFfCk/Irp+Nnh+L5FCOwohv0LsF8HHd0svqdTrYp3eIae29whOr9updSDLy9htsSEFWRDFDPESa2AqDuTX9zfW6Mty2pxDkofFChPnro3/9p+SkVV6c9tvHD/7wgIyeOO8yYU2BDal7aO5cQGMo9vsbO5r4PNtbNAbHjs0YT+uGpMWUKjBjLkcvOJ1qwomLTA3wIimnqriqqQcp+QEd6KMbv61Z+vagyQ87FMmDqLoOOWyObtkP2zce5yjtZ/DPgdTr06vGKlYocOG7827+C2QddeYA6BGs4wZzLEwhU/FUwtJQDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/vJb4JX/N6tL1AKKc8NgGBMU8dF4aVH83xsN1Hs3v5w=;
 b=DnagI7f0R6lvHqWVay6kVmlAbEXQjBB2i9K+aYV+go/WDrUNAs+VSHLDz2I7f95IL/hC60/CwPPQPBtfEdRAije/C5x1UM7uwtOcrgAYE/Mps16oEEfFBdK3qg/JDK0ojEap3wGE67XTl5DyVvTy+IW/3rxGMTdo+TN4uXj7BXwV2c+YAxJM4H9HCTTIZofiY735Tc3YIrmI3h0zx32/yXNc5zWwq7dBY7jvLlsD6tNP4JHz1fvt8Vdw4lnXIL+yB7LiVzkhVNzxh5KC3VRbvtdgXTPXYokySjzyg3Mgr7UlF4Eqc9h6fwSHnqZ9niNEGPNkz3+ZVpFM4hIK7Y5V4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cisco.com; dmarc=pass action=none header.from=cisco.com;
 dkim=pass header.d=cisco.com; arc=none
Received: from BL1PR11MB5511.namprd11.prod.outlook.com (2603:10b6:208:317::7)
 by CO1PR11MB4834.namprd11.prod.outlook.com (2603:10b6:303:90::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 09:00:39 +0000
Received: from BL1PR11MB5511.namprd11.prod.outlook.com
 ([fe80::a993:90c:1eeb:cbd]) by BL1PR11MB5511.namprd11.prod.outlook.com
 ([fe80::a993:90c:1eeb:cbd%4]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 09:00:33 +0000
From: "Chauhan Virendrasinh -X (cvirendr - E INFOCHIPS PRIVATE LIMITED at
 Cisco)" <cvirendr@cisco.com>
To: "openembedded-devel@lists.openembedded.org"
	<openembedded-devel@lists.openembedded.org>, "Chauhan Virendrasinh -X
 (cvirendr - E INFOCHIPS PRIVATE LIMITED at Cisco)" <cvirendr@cisco.com>
Subject: Re: [oe] [Internal Review][meta-oe][wrynose][PATCH 1/7] nginx: fix
 CVE-2026-132779
Thread-Topic: [oe] [Internal Review][meta-oe][wrynose][PATCH 1/7] nginx: fix
 CVE-2026-132779
Thread-Index: AQHdkrJpuHeNCPvT/ke9BWJl5lvQaLdqUrJH
Date: Wed, 23 Dec 2026 09:00:32 +0000
Message-ID: <BL1PR11MB5511DFEF080BEE3E44A92B2CD327A@BL1PR11MB5511.namprd11.prod.outlook.com>
References: <18F3D2A26BF71A42.1469984@lists.openembedded.org>
In-Reply-To: <18F3D2A26BF71A42.1469984@lists.openembedded.org>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1PR11MB5511:EE_|CO1PR11MB4834:EE_
x-ms-office365-filtering-correlation-id: fc10ea2c-b2a6-4c14-4768-08df60d3339a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|56012099006|11063799006|5023799004|8096899003|3023799007|13003099007|38070700021|22082099003|18002099003|261021123027099003|261021121427099003|260925021311599003|261022105027099003|260925022911599003|260925021911599003|261022075727099003|261026140227099003|261102123227099003|261028144727099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info: Hnjgg1osjY9oCLmwN6ZUHX7zEm3nTMfOALGfMwWtfFryiYddzQiDNOwY7Ycsgvm5urF+Bk+DS3c5ELUizak5C98hXMBF36R1jlEWUylboNJ4iR/QsvkPFVvoxNx8xz2hmKkTZ72Zat9y/TubMebqXYxPi38K6mlYha0WZYeFVGmNjwu2K/LUDd0xmsmRZubaqYYaIcJeVZzF+LKA+/GMCanAuSDvA5bFnOTutd9wHXSof8IYmfB+AAZzUmzycCyqXqwNweztWkyZjjot1utzOAZM4SnSPRejnQ02zzjNVZCrZRxoimr/grLFLpgtV2ig8RK34rENAE/KFhCw5cELDSH4gNA1d+yaVCj5Y/SY6PaTBfD9GW5AP0Vxsx4iVoB9Q20Ow5JJ8Pm+NYxcGOpalovK3JE1CxfyFHSDmqco1YBJQHHky8OfHQqwNEWfYgjxTC5CX6W1hVxHIsiyzJNXZKmqrAQmbmor++RU+SViT8BmKjvLZbeZ0eVqhqbKxmIFgyxrmpLBKRxU9tBK8TCOsWJE1IKzIdyOoBW+WjHCB3cGdKUHL8jkLztM/rjz2M/hq/yCgCeiykvjc7xymGXlilJdQND1Tsr8niMoUI7M7RpPAJM8+gpfEqaQ15WepbGuM5e+5uOOPk3YDcS2cer+rggGT1PPIswvUjNPG8W/a5c=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR11MB5511.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(5023799004)(8096899003)(3023799007)(13003099007)(38070700021)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(260925021311599003)(261022105027099003)(260925022911599003)(260925021911599003)(261022075727099003)(261026140227099003)(261102123227099003)(261028144727099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?CglpzAvdANIjJ8jdFQFib1ZZ7NPWz0DuxuUm4jF2mPpUAHIO+ayBy6IZcBR6?=
 =?us-ascii?Q?PsNnsU2qiof/hEXAGOHkeVNDmSmkRVwxjIcravfkL5UgWF+lI5Cf06beDV6c?=
 =?us-ascii?Q?rvdl/YJWRQfHr4eFeHqSnwhqXig4ues4FeA2LSVYH0wtDxRMSnAcBgShvMoP?=
 =?us-ascii?Q?JBDiEwEnwPIdJtDj7RQo8cbulM8Xk0JXh09CH0eQXtfOapD7Vv2Uk7VwkBQx?=
 =?us-ascii?Q?GHnTOGCuFz50JPO+RrpUG3p9E8btvqcuNCFVgmhwXeVV4/ssAq1aQbZ2Ws0R?=
 =?us-ascii?Q?94g/Z9z7b1MZcI7ZS14FSc3wOCTpK+k3/lJxqNJ3NPsrZ+9tjwr2ev1qBUGK?=
 =?us-ascii?Q?BWFFaX+euM6cUtnFMoklrFm4DJwwNp8bA5uQhHWLy0RWR6NUsLrFo4X2xGrO?=
 =?us-ascii?Q?gvcM7v6YLvgVn8ql/T2e3qlFArZ06BvzIp8Plvmqh+kdquxFsRIIwIdCc9g2?=
 =?us-ascii?Q?zH5Q6K3/gIkwWTbUFU2J3QWq84ES0moi/nm1A027xptTJJoBXxI2vxGcYNGZ?=
 =?us-ascii?Q?TBuTdNbSux3lchjCb2TGWVtsGANyR9HK5p61xKDINoScwMoL5DU2zEs7L0F2?=
 =?us-ascii?Q?8r38y3LT8qfs2nO7VfkJrHF6CXmtToW31vuz23VKnNNwAt6oO+k66ippX9nW?=
 =?us-ascii?Q?iLUw8Z15iGmoWxThXeX4fYQZxDSv0Wd/l2hPx0zDrxGM/7pWK19WknRIs87N?=
 =?us-ascii?Q?5/4/WZovWa+xm4rYAphnDUO3ZmTkqInSMjKbpWTM67cQbswfeO/WfovMSOHU?=
 =?us-ascii?Q?51OmW9mH6RLZ8oevZGLo6/jN4enGj93znIksBrQ1Pj2vhQra3prq9rfAtQmV?=
 =?us-ascii?Q?pFZCzC1AodTvktZLR/v7IFjYOoK4e0I50b7l42U7seXTKkiRZJFRJNpgQSue?=
 =?us-ascii?Q?mnzNL4JCZq2zaOya+q8Oe+aHt8Mzg/qO7xEB6CY5VeTH0NDRU9sZliUTpZIM?=
 =?us-ascii?Q?4bA1ZuGijUrHnxv38GHdPlB8BJo8CTJTGfbl44QljLZJj9841ys0EfCzSCWX?=
 =?us-ascii?Q?oYINPf0RnJ5KskLuYzhg8t5cSPBNliEi9dCavF2jwbiG6CA3SUVmX4Aa47tR?=
 =?us-ascii?Q?C6WT3DyfGod+8beoL8K+51O2CQmq7KyJ7AowDcNnxkUvAebN/XewSgMu6GNA?=
 =?us-ascii?Q?3TEADsG2wbCOUYbEqr34kb6z+jt8YUYuZYAhGqkX7S9Wmdfd4R0Qz9WkDpUf?=
 =?us-ascii?Q?im1C/R3au6VHfCC7AmuLxPmQtYWMqr73Br5TsssYB9kwVvesq6Un+ArxLR1K?=
 =?us-ascii?Q?U7R8wCnQw2yPr8dL6ZEKVrTbL6nZNChF0MKTc5p8H/czUqOJmTLa6vAfuv/B?=
 =?us-ascii?Q?ef3nmCtoNx6QNoedg+YMeF6LwnKbuif6McHakjqyz9LoPkAVWnsMRe6Otghm?=
 =?us-ascii?Q?X8ETkKv9f9qXOHDGh9Gw39gbIs2+WL1N3EwVH+zvfv0mYKt5U4y96LM2R49Z?=
 =?us-ascii?Q?woXwAXuzXxmQibXHmjphMm8fzolTdDJF6m2Eik/utKPDT3UlH0QQfGVJE3NY?=
 =?us-ascii?Q?ISFkW+3y8mqyiF79rNcu7djFRkNBjLlDiP5bb2nJ5XxiQTgdBE44unkq8K7H?=
 =?us-ascii?Q?a0Tpsy/VWNvxBS34n0mctjv6Fbdhm6La9/7g6I2g/3R8QRxnX0uhkZbzps3X?=
 =?us-ascii?Q?nf8cjMkRaIQYg4xxRo0JwJ2OyrSA5PJFOhlkSJs7GgJVaCGS3ASjjipE6jBR?=
 =?us-ascii?Q?Ze2qWe3FXGOBStzo6fCjlGSjd4YF3apMl7v03GGpHwlXDGy2Z+f01h/GlC7N?=
 =?us-ascii?Q?9n/6copxTw=3D=3D?=
Content-Type: multipart/alternative;
	boundary="_000_BL1PR11MB5511DFEF080BEE3E44A92B2CD327ABL1PR11MB5511namp_"
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: js5HDbGfFOfS3Ss+o8/sNGX6gx9t6gLjFvnYZaofWiCc8jZo7SDiBNTBUWX4BDk0xSqEt64bSxVAP47XOVqlVjUofkgikFKv3a45IFnd+Abq0XiwOHMzvIuAFEdgzDCd7uguA0/6Fk3xAqiakEWRD7KbammZJJMyPIfOnXmIGmeWDQIsmxhQUKsru4OSHDfy+0Nn2fUltGFsDjoY4cJaMabdalcnBnJxIddev7C0uscGbZ3ZzneDH/TJej1/Lv5ZA5zoQ0M2zfGcB1SdFS8+3la7AgFZrTCwnduos7IRtqzvQrX/BM1GZ4W5Az6VRvI1ZR2NX5OM3ZKumLCJQ8nWUA==
X-OriginatorOrg: cisco.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1PR11MB5511.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fc10ea2c-b2a6-4c14-4768-08df60d3339a
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 09:00:32.9843
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5ae1af62-9505-4097-a69a-c1553ef7840e
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Kg6rwoZzYsSbyAKYkxs+fDQk4zC4rqWKj5rFMteNgbLxofEy58eQRkGKrpXhpP74vnIDx5xQVcqJ0wVHqL4l1A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4834
X-Outbound-Client-TLS: ANONYMOUS;alln-opgw-4.cisco.com [173.37.147.252];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 173.37.147.252, alln-opgw-4.cisco.com
X-Outbound-Node: alln-l-core-06.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 09:00:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134971

--_000_BL1PR11MB5511DFEF080BEE3E44A92B2CD327ABL1PR11MB5511namp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Kindly ignore this series

________________________________
From: Virendrasinh Chauhan via openembedded-devel <cvirendr=3Dcisco.com@lis=
ts.openembedded.org>
Sent: 23 December 2026 13:20
To: openembedded-devel@lists.openembedded.org <openembedded-devel@lists.ope=
nembedded.org>
Subject: [oe] [Internal Review][meta-oe][wrynose][PATCH 1/7] nginx: fix CVE=
-2026-132779

Backport the HTTP and core output-chain fixes for excessive CPU
use with TLS 1.3 early data. The corresponding core patch follows
the HTTP write-filter patch in both recipes.

[1] https://github.com/nginx/nginx/commit/32c3957216a69e7d047f9bfb790ef5b00=
b6d4984
[2] https://www.cve.org/CVERecord?id=3DCVE-2026-132779

Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
---
 .../nginx/files/CVE-2026-132779_p1.patch      | 77 +++++++++++++++++++
 .../nginx/files/CVE-2026-132779_p2.patch      | 58 ++++++++++++++
 .../recipes-httpd/nginx/nginx_1.28.3.bb       |  2 +
 .../recipes-httpd/nginx/nginx_1.29.7.bb       |  2 +
 4 files changed, 139 insertions(+)
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-13277=
9_p1.patch
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-13277=
9_p2.patch

diff --git a/meta-webserver/recipes-httpd/nginx/files/CVE-2026-132779_p1.pa=
tch b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-132779_p1.patch
new file mode 100644
index 0000000000..c769d87c5c
--- /dev/null
+++ b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-132779_p1.patch
@@ -0,0 +1,77 @@
+From 98cf776e3c035b1819744861fda97841e285960c Mon Sep 17 00:00:00 2001
+From: Roman Arutyunyan <arut@nginx.com>
+Date: Tue, 17 Nov 2026 23:02:36 +0400
+Subject: [PATCH] Avoid repeating send_chain() when it sent nothing
+
+Previously, ngx_http_write_filter() re-posted the write event to
+continue a capped send whenever output data remained and
+c->write->ready was still set.  This was wrong when c->send_chain()
+returned without sending anything while the write event still looked
+ready, notably when SSL_write() returned SSL_ERROR_WANT_READ.  The
+event was then re-posted on every event loop iteration, busy-looping
+the worker at 100% CPU.
+
+The implicit progress check was lost in 00f4be1ce (1.21.4).  It is
+now restored by requiring that c->send_chain() advanced c->sent.
+
+Reported by yxd05.
+
+CVE: CVE-2026-132779
+Upstream-Status: Backport [https://github.com/nginx/nginx/commit/98cf776e3=
c035b1819744861fda97841e285960c]
+
+(cherry picked from commit 98cf776e3c035b1819744861fda97841e285960c)
+Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
+---
+ src/http/ngx_http_write_filter_module.c | 13 +++++++------
+ 1 file changed, 7 insertions(+), 6 deletions(-)
+
+diff --git a/src/http/ngx_http_write_filter_module.c b/src/http/ngx_http_w=
rite_filter_module.c
+index 9188ee948d..a16c04a55c 100644
+--- a/src/http/ngx_http_write_filter_module.c
++++ b/src/http/ngx_http_write_filter_module.c
+@@ -47,7 +47,7 @@ ngx_module_t  ngx_http_write_filter_module =3D {
+ ngx_int_t
+ ngx_http_write_filter(ngx_http_request_t *r, ngx_chain_t *in)
+ {
+-    off_t                      size, sent, nsent, limit;
++    off_t                      size, sent, psent, nsent, limit;
+     ngx_uint_t                 last, flush, sync;
+     ngx_msec_t                 delay;
+     ngx_chain_t               *cl, *ln, **ll, *chain;
+@@ -308,13 +308,14 @@ ngx_http_write_filter(ngx_http_request_t *r, ngx_cha=
in_t *in)
+
+     if (r->limit_rate) {
+
++        psent =3D sent;
+         nsent =3D c->sent;
+
+         if (r->limit_rate_after) {
+
+-            sent -=3D r->limit_rate_after;
+-            if (sent < 0) {
+-                sent =3D 0;
++            psent -=3D r->limit_rate_after;
++            if (psent < 0) {
++                psent =3D 0;
+             }
+
+             nsent -=3D r->limit_rate_after;
+@@ -323,7 +324,7 @@ ngx_http_write_filter(ngx_http_request_t *r, ngx_chain=
_t *in)
+             }
+         }
+
+-        delay =3D (ngx_msec_t) ((nsent - sent) * 1000 / r->limit_rate);
++        delay =3D (ngx_msec_t) ((nsent - psent) * 1000 / r->limit_rate);
+
+         if (delay > 0) {
+             c->write->delayed =3D 1;
+@@ -331,7 +332,7 @@ ngx_http_write_filter(ngx_http_request_t *r, ngx_chain=
_t *in)
+         }
+     }
+
+-    if (chain && c->write->ready && !c->write->delayed) {
++    if (chain && c->write->ready && !c->write->delayed && sent !=3D c->se=
nt) {
+         ngx_post_event(c->write, &ngx_posted_next_events);
+     }
+
+--
diff --git a/meta-webserver/recipes-httpd/nginx/files/CVE-2026-132779_p2.pa=
tch b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-132779_p2.patch
new file mode 100644
index 0000000000..609d030ed5
--- /dev/null
+++ b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-132779_p2.patch
@@ -0,0 +1,58 @@
+From 32c3957216a69e7d047f9bfb790ef5b00b6d4984 Mon Sep 17 00:00:00 2001
+From: Roman Arutyunyan <arut@nginx.com>
+Date: Tue, 17 Nov 2026 23:44:39 +0400
+Subject: [PATCH] Core: avoid repeating send_chain() when it sent nothing
+
+Previously, ngx_chain_writer() re-posted the write event to continue
+a capped send whenever output data remained and c->write->ready was
+still set.  This was wrong when c->send_chain() returned without
+sending anything while the write event still looked ready, notably
+when SSL_write() returned SSL_ERROR_WANT_READ.  The event was then
+re-posted on every event loop iteration, busy-looping the worker at
+100% CPU.
+
+The re-post was introduced without a progress check in b3b368184
+(1.21.4).  A check is now added by requiring that c->send_chain()
+advanced c->sent.
+
+CVE: CVE-2026-132779
+Upstream-Status: Backport [https://github.com/nginx/nginx/commit/32c395721=
6a69e7d047f9bfb790ef5b00b6d4984]
+
+(cherry picked from commit 32c3957216a69e7d047f9bfb790ef5b00b6d4984)
+Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
+---
+ src/core/ngx_output_chain.c | 6 ++++--
+ 1 file changed, 4 insertions(+), 2 deletions(-)
+
+diff --git a/src/core/ngx_output_chain.c b/src/core/ngx_output_chain.c
+index eb467e06a8..b3a623e1c0 100644
+--- a/src/core/ngx_output_chain.c
++++ b/src/core/ngx_output_chain.c
+@@ -670,7 +670,7 @@ ngx_chain_writer(void *data, ngx_chain_t *in)
+ {
+     ngx_chain_writer_ctx_t *ctx =3D data;
+
+-    off_t              size;
++    off_t              size, sent;
+     ngx_chain_t       *cl, *ln, *chain;
+     ngx_connection_t  *c;
+
+@@ -787,6 +787,8 @@ ngx_chain_writer(void *data, ngx_chain_t *in)
+         return NGX_OK;
+     }
+
++    sent =3D c->sent;
++
+     chain =3D c->send_chain(c, ctx->out, ctx->limit);
+
+     ngx_log_debug1(NGX_LOG_DEBUG_CORE, c->log, 0,
+@@ -796,7 +798,7 @@ ngx_chain_writer(void *data, ngx_chain_t *in)
+         return NGX_ERROR;
+     }
+
+-    if (chain && c->write->ready) {
++    if (chain && c->write->ready && c->sent !=3D sent) {
+         ngx_post_event(c->write, &ngx_posted_next_events);
+     }
+
+--
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb b/meta-webs=
erver/recipes-httpd/nginx/nginx_1.28.3.bb
index 055b2aba3e..b0041d978d 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb
@@ -35,6 +35,8 @@ SRC_URI:append =3D " \
     file://CVE-2026-113425_p4.patch \
     file://CVE-2026-121810.patch \
     file://CVE-2026-125283.patch \
+    file://CVE-2026-132779_p1.patch \
+    file://CVE-2026-132779_p2.patch \
 "

 LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D3dc49537b08b14c8b66ad247bb4c459=
3"
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb b/meta-webs=
erver/recipes-httpd/nginx/nginx_1.29.7.bb
index fb2172fc66..e161d2bb75 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb
@@ -35,6 +35,8 @@ SRC_URI:append =3D " \
     file://CVE-2026-113425_p4.patch \
     file://CVE-2026-121810.patch \
     file://CVE-2026-125283.patch \
+    file://CVE-2026-132779_p1.patch \
+    file://CVE-2026-132779_p2.patch \
 "

 # 1.28.x branch is the current stable branch, the recommended default
--
2.44.1


--_000_BL1PR11MB5511DFEF080BEE3E44A92B2CD327ABL1PR11MB5511namp_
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
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div id=3D"appendonsend"></div>
<hr style=3D"display:inline-block;width:98%" tabindex=3D"-1">
<div id=3D"divRplyFwdMsg" dir=3D"ltr"><font face=3D"Calibri, sans-serif" st=
yle=3D"font-size:11pt" color=3D"#000000"><b>From:</b> Virendrasinh Chauhan =
via openembedded-devel &lt;cvirendr=3Dcisco.com@lists.openembedded.org&gt;<=
br>
<b>Sent:</b> 23 December 2026 13:20<br>
<b>To:</b> openembedded-devel@lists.openembedded.org &lt;openembedded-devel=
@lists.openembedded.org&gt;<br>
<b>Subject:</b> [oe] [Internal Review][meta-oe][wrynose][PATCH 1/7] nginx: =
fix CVE-2026-132779</font>
<div>&nbsp;</div>
</div>
<div class=3D"BodyFragment"><font size=3D"2"><span style=3D"font-size:11pt;=
">
<div class=3D"PlainText">Backport the HTTP and core output-chain fixes for =
excessive CPU<br>
use with TLS 1.3 early data. The corresponding core patch follows<br>
the HTTP write-filter patch in both recipes.<br>
<br>
[1] <a href=3D"https://github.com/nginx/nginx/commit/32c3957216a69e7d047f9b=
fb790ef5b00b6d4984">
https://github.com/nginx/nginx/commit/32c3957216a69e7d047f9bfb790ef5b00b6d4=
984</a><br>
[2] <a href=3D"https://www.cve.org/CVERecord?id=3DCVE-2026-132779">https://=
www.cve.org/CVERecord?id=3DCVE-2026-132779</a><br>
<br>
Signed-off-by: Virendrasinh Chauhan &lt;cvirendr@cisco.com&gt;<br>
---<br>
&nbsp;.../nginx/files/CVE-2026-132779_p1.patch&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
; | 77 +++++++++++++++++++<br>
&nbsp;.../nginx/files/CVE-2026-132779_p2.patch&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
; | 58 ++++++++++++++<br>
&nbsp;.../recipes-httpd/nginx/nginx_1.28.3.bb&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp; |&nbsp; 2 +<br>
&nbsp;.../recipes-httpd/nginx/nginx_1.29.7.bb&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp; |&nbsp; 2 +<br>
&nbsp;4 files changed, 139 insertions(+)<br>
&nbsp;create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-=
132779_p1.patch<br>
&nbsp;create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-=
132779_p2.patch<br>
<br>
diff --git a/meta-webserver/recipes-httpd/nginx/files/CVE-2026-132779_p1.pa=
tch b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-132779_p1.patch<br>
new file mode 100644<br>
index 0000000000..c769d87c5c<br>
--- /dev/null<br>
+++ b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-132779_p1.patch<br>
@@ -0,0 +1,77 @@<br>
+From 98cf776e3c035b1819744861fda97841e285960c Mon Sep 17 00:00:00 2001<br>
+From: Roman Arutyunyan &lt;arut@nginx.com&gt;<br>
+Date: Tue, 17 Nov 2026 23:02:36 +0400<br>
+Subject: [PATCH] Avoid repeating send_chain() when it sent nothing<br>
+<br>
+Previously, ngx_http_write_filter() re-posted the write event to<br>
+continue a capped send whenever output data remained and<br>
+c-&gt;write-&gt;ready was still set.&nbsp; This was wrong when c-&gt;send_=
chain()<br>
+returned without sending anything while the write event still looked<br>
+ready, notably when SSL_write() returned SSL_ERROR_WANT_READ.&nbsp; The<br=
>
+event was then re-posted on every event loop iteration, busy-looping<br>
+the worker at 100% CPU.<br>
+<br>
+The implicit progress check was lost in 00f4be1ce (1.21.4).&nbsp; It is<br=
>
+now restored by requiring that c-&gt;send_chain() advanced c-&gt;sent.<br>
+<br>
+Reported by yxd05.<br>
+<br>
+CVE: CVE-2026-132779<br>
+Upstream-Status: Backport [<a href=3D"https://github.com/nginx/nginx/commi=
t/98cf776e3c035b1819744861fda97841e285960c">https://github.com/nginx/nginx/=
commit/98cf776e3c035b1819744861fda97841e285960c</a>]<br>
+<br>
+(cherry picked from commit 98cf776e3c035b1819744861fda97841e285960c)<br>
+Signed-off-by: Virendrasinh Chauhan &lt;cvirendr@cisco.com&gt;<br>
+---<br>
+ src/http/ngx_http_write_filter_module.c | 13 +++++++------<br>
+ 1 file changed, 7 insertions(+), 6 deletions(-)<br>
+<br>
+diff --git a/src/http/ngx_http_write_filter_module.c b/src/http/ngx_http_w=
rite_filter_module.c<br>
+index 9188ee948d..a16c04a55c 100644<br>
+--- a/src/http/ngx_http_write_filter_module.c<br>
++++ b/src/http/ngx_http_write_filter_module.c<br>
+@@ -47,7 +47,7 @@ ngx_module_t&nbsp; ngx_http_write_filter_module =3D {<br=
>
+ ngx_int_t<br>
+ ngx_http_write_filter(ngx_http_request_t *r, ngx_chain_t *in)<br>
+ {<br>
+-&nbsp;&nbsp;&nbsp; off_t&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p; size, sent, nsent, limit;<br>
++&nbsp;&nbsp;&nbsp; off_t&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p; size, sent, psent, nsent, limit;<br>
+&nbsp;&nbsp;&nbsp;&nbsp; ngx_uint_t&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; last, flush, sync=
;<br>
+&nbsp;&nbsp;&nbsp;&nbsp; ngx_msec_t&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; delay;<br>
+&nbsp;&nbsp;&nbsp;&nbsp; ngx_chain_t&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *cl, *ln, **ll, *chain;<br>
+@@ -308,13 +308,14 @@ ngx_http_write_filter(ngx_http_request_t *r, ngx_cha=
in_t *in)<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp; if (r-&gt;limit_rate) {<br>
+<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; psent =3D sent;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; nsent =3D c-&gt;sent;<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (r-&gt;limit_rate_afte=
r) {<br>
+<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; sent -=
=3D r-&gt;limit_rate_after;<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (se=
nt &lt; 0) {<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp; sent =3D 0;<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; psent =
-=3D r-&gt;limit_rate_after;<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (ps=
ent &lt; 0) {<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp; psent =3D 0;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }=
<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; n=
sent -=3D r-&gt;limit_rate_after;<br>
+@@ -323,7 +324,7 @@ ngx_http_write_filter(ngx_http_request_t *r, ngx_chain=
_t *in)<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }=
<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; delay =3D (ngx_msec_t) ((nsent=
 - sent) * 1000 / r-&gt;limit_rate);<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; delay =3D (ngx_msec_t) ((nsent=
 - psent) * 1000 / r-&gt;limit_rate);<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (delay &gt; 0) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; c=
-&gt;write-&gt;delayed =3D 1;<br>
+@@ -331,7 +332,7 @@ ngx_http_write_filter(ngx_http_request_t *r, ngx_chain=
_t *in)<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+<br>
+-&nbsp;&nbsp;&nbsp; if (chain &amp;&amp; c-&gt;write-&gt;ready &amp;&amp; =
!c-&gt;write-&gt;delayed) {<br>
++&nbsp;&nbsp;&nbsp; if (chain &amp;&amp; c-&gt;write-&gt;ready &amp;&amp; =
!c-&gt;write-&gt;delayed &amp;&amp; sent !=3D c-&gt;sent) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ngx_post_event(c-&gt;writ=
e, &amp;ngx_posted_next_events);<br>
+&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+<br>
+--<br>
diff --git a/meta-webserver/recipes-httpd/nginx/files/CVE-2026-132779_p2.pa=
tch b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-132779_p2.patch<br>
new file mode 100644<br>
index 0000000000..609d030ed5<br>
--- /dev/null<br>
+++ b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-132779_p2.patch<br>
@@ -0,0 +1,58 @@<br>
+From 32c3957216a69e7d047f9bfb790ef5b00b6d4984 Mon Sep 17 00:00:00 2001<br>
+From: Roman Arutyunyan &lt;arut@nginx.com&gt;<br>
+Date: Tue, 17 Nov 2026 23:44:39 +0400<br>
+Subject: [PATCH] Core: avoid repeating send_chain() when it sent nothing<b=
r>
+<br>
+Previously, ngx_chain_writer() re-posted the write event to continue<br>
+a capped send whenever output data remained and c-&gt;write-&gt;ready was<=
br>
+still set.&nbsp; This was wrong when c-&gt;send_chain() returned without<b=
r>
+sending anything while the write event still looked ready, notably<br>
+when SSL_write() returned SSL_ERROR_WANT_READ.&nbsp; The event was then<br=
>
+re-posted on every event loop iteration, busy-looping the worker at<br>
+100% CPU.<br>
+<br>
+The re-post was introduced without a progress check in b3b368184<br>
+(1.21.4).&nbsp; A check is now added by requiring that c-&gt;send_chain()<=
br>
+advanced c-&gt;sent.<br>
+<br>
+CVE: CVE-2026-132779<br>
+Upstream-Status: Backport [<a href=3D"https://github.com/nginx/nginx/commi=
t/32c3957216a69e7d047f9bfb790ef5b00b6d4984">https://github.com/nginx/nginx/=
commit/32c3957216a69e7d047f9bfb790ef5b00b6d4984</a>]<br>
+<br>
+(cherry picked from commit 32c3957216a69e7d047f9bfb790ef5b00b6d4984)<br>
+Signed-off-by: Virendrasinh Chauhan &lt;cvirendr@cisco.com&gt;<br>
+---<br>
+ src/core/ngx_output_chain.c | 6 ++++--<br>
+ 1 file changed, 4 insertions(+), 2 deletions(-)<br>
+<br>
+diff --git a/src/core/ngx_output_chain.c b/src/core/ngx_output_chain.c<br>
+index eb467e06a8..b3a623e1c0 100644<br>
+--- a/src/core/ngx_output_chain.c<br>
++++ b/src/core/ngx_output_chain.c<br>
+@@ -670,7 +670,7 @@ ngx_chain_writer(void *data, ngx_chain_t *in)<br>
+ {<br>
+&nbsp;&nbsp;&nbsp;&nbsp; ngx_chain_writer_ctx_t *ctx =3D data;<br>
+<br>
+-&nbsp;&nbsp;&nbsp; off_t&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp; size;<br>
++&nbsp;&nbsp;&nbsp; off_t&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp; size, sent;<br>
+&nbsp;&nbsp;&nbsp;&nbsp; ngx_chain_t&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *=
cl, *ln, *chain;<br>
+&nbsp;&nbsp;&nbsp;&nbsp; ngx_connection_t&nbsp; *c;<br>
+<br>
+@@ -787,6 +787,8 @@ ngx_chain_writer(void *data, ngx_chain_t *in)<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return NGX_OK;<br>
+&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+<br>
++&nbsp;&nbsp;&nbsp; sent =3D c-&gt;sent;<br>
++<br>
+&nbsp;&nbsp;&nbsp;&nbsp; chain =3D c-&gt;send_chain(c, ctx-&gt;out, ctx-&g=
t;limit);<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp; ngx_log_debug1(NGX_LOG_DEBUG_CORE, c-&gt;log, 0,<=
br>
+@@ -796,7 +798,7 @@ ngx_chain_writer(void *data, ngx_chain_t *in)<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return NGX_ERROR;<br>
+&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+<br>
+-&nbsp;&nbsp;&nbsp; if (chain &amp;&amp; c-&gt;write-&gt;ready) {<br>
++&nbsp;&nbsp;&nbsp; if (chain &amp;&amp; c-&gt;write-&gt;ready &amp;&amp; =
c-&gt;sent !=3D sent) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ngx_post_event(c-&gt;writ=
e, &amp;ngx_posted_next_events);<br>
+&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+<br>
+--<br>
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb b/meta-webs=
erver/recipes-httpd/nginx/nginx_1.28.3.bb<br>
index 055b2aba3e..b0041d978d 100644<br>
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb<br>
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb<br>
@@ -35,6 +35,8 @@ SRC_URI:append =3D &quot; \<br>
&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-113425_p4.patch">file:/=
/CVE-2026-113425_p4.patch</a> \<br>
&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-121810.patch">file://CV=
E-2026-121810.patch</a> \<br>
&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-125283.patch">file://CV=
E-2026-125283.patch</a> \<br>
+&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-132779_p1.patch">file://CVE-=
2026-132779_p1.patch</a> \<br>
+&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-132779_p2.patch">file://CVE-=
2026-132779_p2.patch</a> \<br>
&nbsp;&quot;<br>
&nbsp;<br>
&nbsp;LIC_FILES_CHKSUM =3D &quot;<a href=3D"file://LICENSE;md5=3D3dc49537b0=
8b14c8b66ad247bb4c4593">file://LICENSE;md5=3D3dc49537b08b14c8b66ad247bb4c45=
93</a>&quot;<br>
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb b/meta-webs=
erver/recipes-httpd/nginx/nginx_1.29.7.bb<br>
index fb2172fc66..e161d2bb75 100644<br>
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb<br>
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb<br>
@@ -35,6 +35,8 @@ SRC_URI:append =3D &quot; \<br>
&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-113425_p4.patch">file:/=
/CVE-2026-113425_p4.patch</a> \<br>
&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-121810.patch">file://CV=
E-2026-121810.patch</a> \<br>
&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-125283.patch">file://CV=
E-2026-125283.patch</a> \<br>
+&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-132779_p1.patch">file://CVE-=
2026-132779_p1.patch</a> \<br>
+&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-132779_p2.patch">file://CVE-=
2026-132779_p2.patch</a> \<br>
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

--_000_BL1PR11MB5511DFEF080BEE3E44A92B2CD327ABL1PR11MB5511namp_--
