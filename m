Received: from rcdn-iport-9.cisco.com (rcdn-iport-9.cisco.com [173.37.86.80])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6820.1798016409095959830
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 01:00:09 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=O7VbEBeY;
 spf=pass (domain: cisco.com, ip: 173.37.86.80, mailfrom: cvirendr@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=31685; q=dns/txt;
  s=iport01; t=1798016409; x=1799226009;
  h=from:to:subject:date:message-id:references:in-reply-to:
   mime-version;
  bh=iXer6ei4+fOW6elN8E4yYDnLuBN9MOgvavrMNJnu9XM=;
  b=O7VbEBeYA2XGsn5xW0Wf7uGCPR4ZYFp6M1CY/f/IvtWksDdUbtNJRbOG
   yCjB796PP1gDfJU0RJEhMmH6P7Jwr27CtMB2y9k9TME645IAQe8C5VzZd
   gLKbawxOFp0BalLEdBEsprO8tiy7SfhHu8176aHWpYo8gX9qb1zmKrHXr
   T6RgAl2tjl/mA2NVgtYjf7yFICs+7EsvW2LpIe7ePjis5pi8xuSfT0Uan
   rO7JjWZX8tZrTdkm5xnhAnmX+8+rB5ESG5xyLITGPwFPRg6sgfGcZllZy
   GW49X36dAQZAJCIFLl/sGLUnNucR51zahJJrQwPL+ilSLGgdCrBfuSpfk
   w==;
X-CSE-ConnectionGUID: 1thi6OfrSd2m9wRtb/8POA==
X-CSE-MsgGUID: HtRI+CSoRfi2fxYYiriT7Q==
X-IPAS-Result: =?us-ascii?q?A0D+AgAnjStr/47/Ja1agS6BK4E9ATBTFnMCgRESGi+IJ?=
 =?us-ascii?q?QOFK4ZZgiEDnimBeAYLAQEBDQIhARUNBAEBhQUCjigCJjQJDgECBgUBAQEBA?=
 =?us-ascii?q?QoBAQUBAQECAQcFgQ4Thk8NkBIBAQEBAwERCA0kAT0CAQgRAwEBASEOJwodC?=
 =?us-ascii?q?AIEEwgagmGCHRZBAwECDrErcwKKHXiBATOBAYMpATEGCAJD3AQBCxQBgTiFQ?=
 =?us-ascii?q?oMhAQErgTaCX4EkGAGFACcbG4FygRVCgmo+gQWBXAICGIFIHoN2gjAEgiJ6E?=
 =?us-ascii?q?huBOR5jjAkBAYFFiixSciIDJjMsAVUTFwsHBYElQwMqLy0jSwUtHYEjOxcRH?=
 =?us-ascii?q?lgbBgUSICpAQ1uBEoEDW4ErJl4CH0QtFYF1AoJQgSNdAgFGQQ4HRVMJFg8+B?=
 =?us-ascii?q?RJHJCIIEgkBExosCoEaNTwJJj8VDFsMCxoFGUcIAgsCDHEoERATHRwkLwUXJ?=
 =?us-ascii?q?jwbB4EMJxwaFg4CJQYTHwuBAhgFB2YHFScWEnc9FCMVGQMEgTUFlGUHXoMiL?=
 =?us-ascii?q?RBRASoBBCyBFSYoO5JvJwePTqN5CiiDe4wmjUCIMheqcwuYfSONaJYFhQ8CB?=
 =?us-ascii?q?AIEBQIRAQEGgWg8gVlwFYMiCUoZD44tAQEVHINEhRPCRHoCCTIBAQcCBw4DC?=
 =?us-ascii?q?4FokgABAQ?=
IronPort-PHdr: A9a23:u2cMth+m9QnKif9uWBDoyV9kXcBvk6//MghQ7YIolPcXNK+i5J/le
 kfY4KYlgFzIWNDD4ulfw6rNsq/mUHAd+5vJrn0YcZJNWhNEwcUblgAtGoiEXGXwLeXhaGoxG
 8EqaQ==
IronPort-Data: A9a23:XGOHuqx5KbB91AmXDah6t+dtxyrEfRIJ4+MujC+fZmUNrF6WrkVUn
 2JNXTiAafeLZmWgc4slYI6x90wH75LQyIRgTwdv+1hgHilAwSbn6Xt1DatR0we6dJCroJdPt
 p1GAjX4BJlqCCKa/lH9aOWJQUBUjcmgXqD7BPPPJhd/TAplTDZJoR94kobVuKYw6TSCK13L4
 4KaT/H3Ygf/hWcuaDlMsspvlTs21BjMkGJA1rABTagjUG/2zxE9EJ8ZLKetGHr0KqE8NvK6X
 evK0Iai9Wrf+Ro3Yvv9+losWhRXKlJ6FVHmZkt+A8BOsDAbzsAB+vpT2M4nVKtio27hc+adZ
 zl6ncfYpQ8BZsUgkQmGOvVSO3kW0aZuoNcrLZUj2CCe5xWuTpfi/xlhJBgqPYxG3ehtOm0U8
 K0HEiwHKUC7oMvjldpXSsE07igiBNPgMIVavjRryivUSK57B5vCWK7No9Rf2V/chOgXQq2YP
 JVfM2cyKk2cOXWjOX9PYH46tOy2h2PydTFCgFmUvqEwpWPUyWSd1ZCwbYqNIoDbFZ89ckCwh
 n783ifSORYgOt3Fxyq0w3O2h9OQpHauMG4VPPjinhJwu3WU3mEVBRgcWFe3rPX8hkOgVtZ3L
 00P5jFoqrA/8kGuRNTxUxC05nmesXYht8F4CeY27kSJj6HT+QvcXjVCRT9aY9tgv8gzLdA36
 mK0cxrSLWUHmJWeSGmW8fGfqjbaBMTfBTVqifMsJefd3+TenQ==
IronPort-HdrOrdr: A9a23:kN9uQ6HR8aupon5hpLqF4ZLXdLJyesId70hD6qkvc203TiXIra
 CTdaogtCMc0AxhJ03I+ertBEDyewKjyXcV2/hcAV7MZnichILFFvAH0WKm+UydJ8SczJ8T6U
 4DSdkFNDSYNzET5qiKgnjcLz9j+qj7zEnCv5a5854Zd3ATV0gW1XYBNu/0KDwQeCB2QbACON
 634M1BqzC8eXIRQPiaKxA+NdTrlpngrr6jRQQJKSIGxWC14A+A2frXAhKY1hARX3d1x6s+8W
 /Kqgr95q+ymfC2wB3R2gbontprcd3apedrNYipsIw4Oz/sggGnaMBKQLuZpg04p+mp9RIDjM
 TMiw1IBbUy11rhOkWO5Tf90Qjp1zgjr1X4z0WDvHflqcvlABonFst6g55DeBex0TtigDg86t
 MI44uqjesSMfryplW72zEObWAtqqOAmwtmrQfUtQ0HbWJRUs4IkWVVxjIlLH5JJlOL1GlgKp
 guMOjsoNBLbFidc3fV+kNrwNCqQzAPOy3ueDlYhiRQuAImwUyQCCAjtZYidntszuNPd7BUo+
 vDKahmj7dIU4sfar98Hv4IRY+tBnXKWg+kChPYHb3LLtBPB5v2ke++3JwloOWxPJAYxpo7n5
 rMFFteqG4pYkrrTcmDxodC/BzBSHi0GW2F8LAS27Fp/rnnALb7OyyKT14j18OmvvUEG8XeH/
 K+IohfDfPvJXbnXYxJwwr9UZ9PLmR2arxehv8rH1aV5s7bIIzjseLWNP7VObr2CD4hHnjyB3
 MSNQKDUvmoLnrbLUMQrCKhL08FIHaPj66YOJKqitQu9A==
X-Talos-CUID: 9a23:X1RakG0kySkwL9WrHnCHv7xfQ9wlcyP6wm3rLxW9WHlTVLfSGWe30fYx
X-Talos-MUID: =?us-ascii?q?9a23=3A81OKvg8x7LX4Tk9005zT1+6Qf+d02YXtI3sKq5s?=
 =?us-ascii?q?H4ceUBB1xITah0w3iFw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
Received: from rcdn-l-core-05.cisco.com ([173.37.255.142])
  by rcdn-iport-9.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 23 Dec 2026 08:59:49 +0000
Received: from rcdn-opgw-1.cisco.com (rcdn-opgw-1.cisco.com [72.163.7.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-05.cisco.com (Postfix) with ESMTPS id 7E88118000225
	for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 08:59:49 +0000 (GMT)
X-CSE-ConnectionGUID: gn7dHwecQUuIKv8BQNLqOg==
X-CSE-MsgGUID: xFSmicPURk+qT28I5YEp1Q==
Authentication-Results: rcdn-opgw-1.cisco.com; dkim=pass (signature verified) header.i=@cisco.com
X-IronPort-AV: E=Sophos;i="6.29,122,1794873600"; 
   d="scan'208,217";a="79449155"
Received: from mail-westus2azon11010066.outbound.protection.outlook.com (HELO CO1PR03CU002.outbound.protection.outlook.com) ([52.101.46.66])
  by rcdn-opgw-1.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 23 Dec 2026 08:59:49 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DJ0JkfPV3ZQJsEZ0aYukJvgbjNiWn+q+aJf2AHtScvx4gxCkuy8VgugWeTBbgllyVPVIIIo4K2ugei+K3KIvyTB9G46WiTqhE6/f2RREsxwj6Ac427AifvGSMj5JpigYDdhMpkcMcOY8EAmsNuQQwVA8SVgzU6KpVjFg6tRSlS13lIMjImTzhU27irbBlyo/na2j7+qzWYoH9WQuwDi8rPH3N1RO+hgJTyjc1E9gm3Z4kkqMI9F4Bc5V6k3gpilgw/jftN6UQgOl0hsIX9/uK2oFlzoDVjumhTXLDvvXEu9aRbcWAnKQtvQWo0cbE8NOs2wzwNKeZO6p5qYg3ECO+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iXer6ei4+fOW6elN8E4yYDnLuBN9MOgvavrMNJnu9XM=;
 b=vZ+IKWZWRmy4AFGul4Om8SzFaU1+3VFD4Ck0Pdo+JYxmNAeLQhAE3WdxGY3hrXN+tNezF6+bdhONltNUPrHZbsW0XJ7XiwJ40rBwcTTZlZGk21s6hR2R8jkYcOlqj3Rx8sefsYJIknhxujRFGrbVAndZhaOnlQ57gasCLjxEUAW7EPENOBtt7Aih5OXADtlOpVvnQiBD0T3LshAjGwW7i+9h8dIPKjK3ifXs9UzLX+U+ykahBCEAh0i/N1AenTj4accVjC7GFHYFE/zeAtpxTetPUqgA+HMEUlTdMUNSra+mDXlJ+30AepzEOLmvg5odGiByrLdOnebN9derjYJrwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cisco.com; dmarc=pass action=none header.from=cisco.com;
 dkim=pass header.d=cisco.com; arc=none
Received: from BL1PR11MB5511.namprd11.prod.outlook.com (2603:10b6:208:317::7)
 by CO1PR11MB4834.namprd11.prod.outlook.com (2603:10b6:303:90::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 08:59:47 +0000
Received: from BL1PR11MB5511.namprd11.prod.outlook.com
 ([fe80::a993:90c:1eeb:cbd]) by BL1PR11MB5511.namprd11.prod.outlook.com
 ([fe80::a993:90c:1eeb:cbd%4]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 08:59:47 +0000
From: "Chauhan Virendrasinh -X (cvirendr - E INFOCHIPS PRIVATE LIMITED at
 Cisco)" <cvirendr@cisco.com>
To: "openembedded-devel@lists.openembedded.org"
	<openembedded-devel@lists.openembedded.org>, "Chauhan Virendrasinh -X
 (cvirendr - E INFOCHIPS PRIVATE LIMITED at Cisco)" <cvirendr@cisco.com>
Subject: Re: [oe] [Internal Review][meta-oe][wrynose][PATCH 4/7] nginx: fix
 CVE-2026-141132
Thread-Topic: [oe] [Internal Review][meta-oe][wrynose][PATCH 4/7] nginx: fix
 CVE-2026-141132
Thread-Index: AQHdkrJpDwwSc77rD0qQOPBZqSkAN7dqUngG
Date: Wed, 23 Dec 2026 08:59:47 +0000
Message-ID: <BL1PR11MB5511E9D806F5DF515BE09C80D327A@BL1PR11MB5511.namprd11.prod.outlook.com>
References: <20261223075108.1415446-1-cvirendr@cisco.com>
 <18F3D2A44FCDF53F.1521651@lists.openembedded.org>
In-Reply-To: <18F3D2A44FCDF53F.1521651@lists.openembedded.org>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1PR11MB5511:EE_|CO1PR11MB4834:EE_
x-ms-office365-filtering-correlation-id: 439d1ffd-69ae-48df-09e6-08df60d3183c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|56012099006|4143699003|11063799006|6133799003|8096899003|13003099007|38070700021|22082099003|18002099003|261021123027099003|261021121427099003|260925021311599003|261022105027099003|260925022911599003|260925021911599003|261022075727099003|261026140227099003|261102123227099003|261028144727099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info: 0M73UPJ2wC65axiMFCX8Vkwfm4hdH5DBWyk9e6lZNg7Ef3i9ayAWP+gGK7xSxqdomTuzKCy304GmAfgJ+8d+oD70DN4r7h0OVrktqYQgGxtltcW/LM1Nw0KfSJsuhJJhMMRH7ieVXKmGB6ITUSiY6b1xnGld6+lwR9PhD+K2iZSXtDH3PQ0WNO3VphoQYBG7bIG15oc9DnJ6dWjwmqxC6uaKxYIR6U8TH7JogkNSQwHlmuDd87EONxKD0IfomrcJiwLZbMfJYrIf6//Tf7SDAZ2gNoqF0UPx15MPNQ+kyJsgwFBe04QhjhabXeEz5kTBQsYVuWxW2KDkPYdZJIeYY0Ko/1ip07DEwHPkRqgArnNLl/E2Xpp100l1FR/s7lQC1Fmf6GSkXvVnH0ilJgG4lGAo53o8P3Rd1zAdDgVaSNwa1/3KQn+ieexTMDJQw9A90cO+Pn7NZEE4BTE/EHRAk9vEELZtfwiNw7/Nx1FKQwXBdgP61PwYpascRDKmveHlIh50rOxI2X8M7H2Cvi5w+rFJVw9p5rWxABeG0PlU+zeJd3lfyGmcdiRbTtRatSwvxmZ/IGf7YkEkdPGrNEtMkk9yIweFQ9lSkcCCK+HnEpmFMTV+0L415WgrCbcgwkglk4cHZoUbB422Ie1JKpRsTmNZBQRmvNWh1QNaRrU9cKEb6HyZRLaFTVdmBb0ULukV
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR11MB5511.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(56012099006)(4143699003)(11063799006)(6133799003)(8096899003)(13003099007)(38070700021)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(260925021311599003)(261022105027099003)(260925022911599003)(260925021911599003)(261022075727099003)(261026140227099003)(261102123227099003)(261028144727099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?baDVg3jx1GlXB0FyDPbGAf4XiZJccOKFlEEZVz8Bkc+JJ3pzMKFILZrKv+UO?=
 =?us-ascii?Q?8SU7/D4+CrC266Zap6+5DBGFaR/gdFs83iWdYw/zmalxpATw30PKOYwX/MX/?=
 =?us-ascii?Q?rTB8rVwoSUL4xa9d6NmSibbI1bDLyO4r89hd3m3xCYz3fxf15egO7NmENUbM?=
 =?us-ascii?Q?IMfNsIFwkfgz2k2zD7UWRJ4bI+77kJZ4WySSqXYtPNmAHFCj/K4XM+NZvy/E?=
 =?us-ascii?Q?xZBOnaEPmRb3uT2Y7p91o6PDk5exr1X1SmcjzlEyfAD5XVREDkFa7DHsOX9E?=
 =?us-ascii?Q?r4I31qONmjUmXFWxSAorZJLsfIRRVkeZn/t6x6gQuqKa8GVegKhoRUhnpmGa?=
 =?us-ascii?Q?/iyEvRgsrWRI6Hrvwtd71AaoYW8HsQri+JLADtkB6JQN9HoqtsgZjK+j0xPe?=
 =?us-ascii?Q?8QpOjYzfvURhGdPVOVk50tdaU3GmiI8YYqJ5calKAEPRhjuVhOoRWywutt9o?=
 =?us-ascii?Q?97mLrP1Fy2I+IPG7tb4Qg1dxcnzeymk92cwFajqDsTxgIWiRKCKXWWcu1fEZ?=
 =?us-ascii?Q?duP54P5FE0h/ltDzONjYxe5UhaJpNqu+x08BWVFVSfJFo8GCna7V5dSvpXNI?=
 =?us-ascii?Q?BPbyBSPn0HvFIbpGh7EESbuq6beQANBVC9K86nDGTrdRU5ymNfnM3WtxeyUA?=
 =?us-ascii?Q?LIv77gRNVTecMvYxebBvzaGCzQGuWMhTj7nJhlfym77/+8rJ/W+9XtxDm9E7?=
 =?us-ascii?Q?3SBiJWNPwPJWRBhT9Add0rkjWevQwMT/nQRD9DK+DdAVQbKMVmkv5sghaObb?=
 =?us-ascii?Q?5JStxA6Is+VrMtyi7203yitjazZWJGg3lPQgTPep83AF1iYcoCTClX323Ytq?=
 =?us-ascii?Q?/gVRBqDUr2Y/k/rCg/UR3IT1tlqfoVYLuasA0QpLmOzQ//QNQwbRtPP7GVxD?=
 =?us-ascii?Q?eu0+KrpzIb8Dfi1yKKAj7r12XssM/wZlNcGYSl3RDQ9kLreAXwkQeitnPy+X?=
 =?us-ascii?Q?KrBZ0CnwGE2yFI5VKp6rEJ2BhpCghmleaqdAR4Ilzg06uVAI9xYfsiWPWUeC?=
 =?us-ascii?Q?gvTrVxoLv+Nu5tXN6JEvy5ZtnoTXldTPIY3DrrJ9nTTbo6SyTd5sI8onvJp6?=
 =?us-ascii?Q?GDRcUlIwHwIidcfRFuBwo7zO5xdtPuN5Ip23XDxf6Tzx/2CXbBpjjWb7WJ7o?=
 =?us-ascii?Q?prxam+k745qRCSOEZcnRsn+p92boaYtwJtYPFSbtWcxaQbemkBXqikB6nYY6?=
 =?us-ascii?Q?dS5/OJxSTB56PJ18OxYUYBPw5VtWvvWik48aGYHrn8jzL0yS3uUta+wi1yT7?=
 =?us-ascii?Q?u4HelhV3vyZVb7mGRhVMu6Osi0X8iUXDk2Qr+3a4BvCOfV2yl6jj9WasPnz/?=
 =?us-ascii?Q?hLqwaL/OtI3E3ZRQ4sA2LDHAFTPfcvTdCgx7sZTUZ/NzLDcKx8opPV7m/H6K?=
 =?us-ascii?Q?cR3UjcjzR2nuPtM6BvnVFOtjIRYO/pBTW5xu3c1uJ/Nu4dEsVbQEaYTmDtFB?=
 =?us-ascii?Q?2Ep8dGrYcYjoAfJUtIACoJaZ4+CUfSvmOAA7jDqdavBA2MB6wuWdhWJAilyo?=
 =?us-ascii?Q?BlMGm1TYYG1kygDMn98kCdqrC3LYbuYX8nTxj2ZBH+wTt2mtn7+mwYzhwQDe?=
 =?us-ascii?Q?XehafDwXoiViEnnagJV15l9m6p8aFYCCtQe69NmN3JqhF3TzcCsccu30T5zK?=
 =?us-ascii?Q?eTVC9wlj3dzz8Xpq2WPkZ1O0mDrRmVWNSat/Cm6H95mOmgKCRnCim2s3N3WO?=
 =?us-ascii?Q?PxXrSzkOBglK8pTuujQmjRx1dqu66DZ4vNqlz3XR2shVhx0eRD9u/hQMDFmS?=
 =?us-ascii?Q?hkhcVNvsaQ=3D=3D?=
Content-Type: multipart/alternative;
	boundary="_000_BL1PR11MB5511E9D806F5DF515BE09C80D327ABL1PR11MB5511namp_"
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Y28c/hGyvDzwkbfsdluyUaUZ+7kL1Dh3uqAMC6uxZanfBlmF1SyABzEG1sPHybkADvJWaNj6myC9yt6A1hw88eX4qRkpP1Cue/iSVrc4QYEwGtjNWE8eQDl23eA6c2wszpobVlrbDXutGpyU8CB0EMf1u9XZmzSSCWbk9LMyfVhndiD2KcP1+6+oWKv/K06Cul0vGRxeNFyBVwSXOKLErZRztO7XXVdkjKVL7eyi+7fRuQd5zzF13t/3F18niu+WHBP2BUSCxueTmF3eBrCo8O08Zr3zHUA7FcINSz0oG1x6naYFulLHODzkTxzeqf70CsaiIO2+9Adfvg9Qcm3S8g==
X-OriginatorOrg: cisco.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1PR11MB5511.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 439d1ffd-69ae-48df-09e6-08df60d3183c
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 08:59:47.0328
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5ae1af62-9505-4097-a69a-c1553ef7840e
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: MANhesXLzdgHcqEuOj7D916VZXvkBELEPM5Zuf9YmCSNtLmnXEXfz3bDFJXZAjAXSl/gMC9mfgayZpOMkJ3kXQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4834
X-Outbound-Client-TLS: ANONYMOUS;rcdn-opgw-1.cisco.com [72.163.7.162];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 72.163.7.162, rcdn-opgw-1.cisco.com
X-Outbound-Node: rcdn-l-core-05.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 09:00:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134969

--_000_BL1PR11MB5511E9D806F5DF515BE09C80D327ABL1PR11MB5511namp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Kindly ignore this series
________________________________
From: Virendrasinh Chauhan via openembedded-devel <cvirendr=3Dcisco.com@lis=
ts.openembedded.org>
Sent: 23 December 2026 13:21
To: openembedded-devel@lists.openembedded.org <openembedded-devel@lists.ope=
nembedded.org>
Subject: [oe] [Internal Review][meta-oe][wrynose][PATCH 4/7] nginx: fix CVE=
-2026-141132

Avoid relinking request headers during variable lookup. Apply
the matching-helper and length-initialization prerequisites first.

[1] https://github.com/nginx/nginx/commit/f6f56c269c8777f612aa67a10159ba1ee=
12570b4
[2] https://www.cve.org/CVERecord?id=3DCVE-2026-141132

Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
---
 .../files/CVE-2026-141132-dependent_p1.patch  | 113 ++++++++++++++++++
 .../files/CVE-2026-141132-dependent_p2.patch  |  29 +++++
 .../nginx/files/CVE-2026-141132.patch         | 111 +++++++++++++++++
 .../recipes-httpd/nginx/nginx_1.28.3.bb       |   3 +
 .../recipes-httpd/nginx/nginx_1.29.7.bb       |   3 +
 5 files changed, 259 insertions(+)
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-14113=
2-dependent_p1.patch
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-14113=
2-dependent_p2.patch
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-14113=
2.patch

diff --git a/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141132-depen=
dent_p1.patch b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141132-de=
pendent_p1.patch
new file mode 100644
index 0000000000..a720843438
--- /dev/null
+++ b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141132-dependent_p1=
.patch
@@ -0,0 +1,113 @@
+From c3fbdcbbc680b3e620070655827f10b6f87d6d8e Mon Sep 17 00:00:00 2001
+From: Sergey Kandaurov <pluknet@nginx.com>
+Date: Fri, 20 Nov 2026 16:40:56 +0000
+Subject: [PATCH] Variables: factored out matching of unknown headers
+
+CVE: CVE-2026-141132
+Upstream-Status: Backport [https://github.com/nginx/nginx/commit/c3fbdcbbc=
680b3e620070655827f10b6f87d6d8e]
+
+(cherry picked from commit c3fbdcbbc680b3e620070655827f10b6f87d6d8e)
+Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
+---
+ src/http/ngx_http_variables.c | 65 +++++++++++++++++++++--------------
+ 1 file changed, 39 insertions(+), 26 deletions(-)
+
+diff --git a/src/http/ngx_http_variables.c b/src/http/ngx_http_variables.c
+index b929cf18c6..7e60707e55 100644
+--- a/src/http/ngx_http_variables.c
++++ b/src/http/ngx_http_variables.c
+@@ -36,6 +36,8 @@ static ngx_int_t ngx_http_variable_unknown_header_out(ng=
x_http_request_t *r,
+     ngx_http_variable_value_t *v, uintptr_t data);
+ static ngx_int_t ngx_http_variable_unknown_trailer_out(ngx_http_request_t=
 *r,
+     ngx_http_variable_value_t *v, uintptr_t data);
++static ngx_int_t ngx_http_unknown_header_match(ngx_table_elt_t *header,
++    ngx_str_t *var, size_t prefix);
+ static ngx_int_t ngx_http_variable_request_line(ngx_http_request_t *r,
+     ngx_http_variable_value_t *v, uintptr_t data);
+ static ngx_int_t ngx_http_variable_cookie(ngx_http_request_t *r,
+@@ -936,9 +938,9 @@ ngx_http_variable_unknown_header(ngx_http_request_t *r=
,
+     ngx_http_variable_value_t *v, ngx_str_t *var,
+     ngx_list_part_t *part, size_t prefix)
+ {
+-    u_char           *p, ch;
++    u_char           *p;
+     size_t            len;
+-    ngx_uint_t        i, n;
++    ngx_uint_t        i;
+     ngx_table_elt_t  *header, *h, **ph;
+
+     ph =3D &h;
+@@ -958,30 +960,7 @@ ngx_http_variable_unknown_header(ngx_http_request_t *=
r,
+             i =3D 0;
+         }
+
+-        if (header[i].hash =3D=3D 0) {
+-            continue;
+-        }
+-
+-        if (header[i].key.len !=3D var->len - prefix) {
+-            continue;
+-        }
+-
+-        for (n =3D 0; n < var->len - prefix; n++) {
+-            ch =3D header[i].key.data[n];
+-
+-            if (ch >=3D 'A' && ch <=3D 'Z') {
+-                ch |=3D 0x20;
+-
+-            } else if (ch =3D=3D '-') {
+-                ch =3D '_';
+-            }
+-
+-            if (var->data[n + prefix] !=3D ch) {
+-                break;
+-            }
+-        }
+-
+-        if (n !=3D var->len - prefix) {
++        if (ngx_http_unknown_header_match(&header[i], var, prefix) !=3D N=
GX_OK) {
+             continue;
+         }
+
+@@ -1039,6 +1018,40 @@ ngx_http_variable_unknown_header(ngx_http_request_t=
 *r,
+ }
+
+
++static ngx_int_t
++ngx_http_unknown_header_match(ngx_table_elt_t *header, ngx_str_t *var,
++    size_t prefix)
++{
++    u_char      ch;
++    ngx_uint_t  n;
++
++    if (header->hash =3D=3D 0) {
++        return NGX_DECLINED;
++    }
++
++    if (header->key.len !=3D var->len - prefix) {
++        return NGX_DECLINED;
++    }
++
++    for (n =3D 0; n < var->len - prefix; n++) {
++        ch =3D header->key.data[n];
++
++        if (ch >=3D 'A' && ch <=3D 'Z') {
++            ch |=3D 0x20;
++
++        } else if (ch =3D=3D '-') {
++            ch =3D '_';
++        }
++
++        if (var->data[n + prefix] !=3D ch) {
++            return NGX_DECLINED;
++        }
++    }
++
++    return NGX_OK;
++}
++
++
+ static ngx_int_t
+ ngx_http_variable_request_line(ngx_http_request_t *r,
+     ngx_http_variable_value_t *v, uintptr_t data)
+--
diff --git a/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141132-depen=
dent_p2.patch b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141132-de=
pendent_p2.patch
new file mode 100644
index 0000000000..6ad1fb3f6a
--- /dev/null
+++ b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141132-dependent_p2=
.patch
@@ -0,0 +1,29 @@
+From 54dd5c27d1bc442527ef3994c0216acf9763f2c6 Mon Sep 17 00:00:00 2001
+From: Sergey Kandaurov <pluknet@nginx.com>
+Date: Wed, 25 Nov 2026 18:38:14 +0400
+Subject: [PATCH] Variables: fixed NGX_SUPPRESS_WARN misuse
+
+CVE: CVE-2026-141132
+Upstream-Status: Backport [https://github.com/nginx/nginx/commit/54dd5c27d=
1bc442527ef3994c0216acf9763f2c6]
+
+(cherry picked from commit 54dd5c27d1bc442527ef3994c0216acf9763f2c6)
+Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
+---
+ src/http/ngx_http_variables.c | 2 --
+ 1 file changed, 2 deletions(-)
+
+diff --git a/src/http/ngx_http_variables.c b/src/http/ngx_http_variables.c
+index ab234b9749..b929cf18c6 100644
+--- a/src/http/ngx_http_variables.c
++++ b/src/http/ngx_http_variables.c
+@@ -942,9 +942,7 @@ ngx_http_variable_unknown_header(ngx_http_request_t *r=
,
+     ngx_table_elt_t  *header, *h, **ph;
+
+     ph =3D &h;
+-#if (NGX_SUPPRESS_WARN)
+     len =3D 0;
+-#endif
+
+     header =3D part->elts;
+
+--
diff --git a/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141132.patch=
 b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141132.patch
new file mode 100644
index 0000000000..29e2e46357
--- /dev/null
+++ b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141132.patch
@@ -0,0 +1,111 @@
+From f6f56c269c8777f612aa67a10159ba1ee12570b4 Mon Sep 17 00:00:00 2001
+From: Sergey Kandaurov <pluknet@nginx.com>
+Date: Fri, 20 Nov 2026 17:28:25 +0000
+Subject: [PATCH] Variables: avoid relinking when looking up unknown header=
s
+
+Linking headers through the "next" field during $http_* lookup
+conflicts with combining headers with identical names in FastCGI,
+SCGI, and uwsgi (d8a7c653e, 54ce38187, 321ff71a6), notably with
+underscores_in_headers switched on (inherently unsecure) and two
+headers supplied, such as "X-Foo" and "X_Foo", which are distinct
+for combining, but both match $http_x_foo.  If the lookup happened
+after the request length was calculated, such as when evaluating a
+non-cacheable variable, the request buffer could overflow.
+
+The problem appeared in 7dc6f4e25 (1.23.0).
+
+CVE: CVE-2026-141132
+Upstream-Status: Backport [https://github.com/nginx/nginx/commit/f6f56c269=
c8777f612aa67a10159ba1ee12570b4]
+
+(cherry picked from commit f6f56c269c8777f612aa67a10159ba1ee12570b4)
+Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
+---
+ src/http/ngx_http_variables.c | 42 ++++++++++++++++++++++++-----------
+ 1 file changed, 29 insertions(+), 13 deletions(-)
+
+diff --git a/src/http/ngx_http_variables.c b/src/http/ngx_http_variables.c
+index f31f0dbc49..ed39cd3c0e 100644
+--- a/src/http/ngx_http_variables.c
++++ b/src/http/ngx_http_variables.c
+@@ -938,12 +938,14 @@ ngx_http_variable_unknown_header(ngx_http_request_t =
*r,
+     ngx_http_variable_value_t *v, ngx_str_t *var,
+     ngx_list_part_t *part, size_t prefix)
+ {
+-    u_char           *p;
++    u_char           *p, *end;
+     size_t            len;
+     ngx_uint_t        i;
+-    ngx_table_elt_t  *header, *h, **ph;
++    ngx_list_part_t  *start;
++    ngx_table_elt_t  *header, *h;
+
+-    ph =3D &h;
++    h =3D NULL;
++    start =3D part;
+     len =3D 0;
+
+     header =3D part->elts;
+@@ -966,12 +968,9 @@ ngx_http_variable_unknown_header(ngx_http_request_t *=
r,
+
+         len +=3D header[i].value.len + 2;
+
+-        *ph =3D &header[i];
+-        ph =3D &header[i].next;
++        h =3D &header[i];
+     }
+
+-    *ph =3D NULL;
+-
+     if (h =3D=3D NULL) {
+         v->not_found =3D 1;
+         return NGX_OK;
+@@ -979,7 +978,7 @@ ngx_http_variable_unknown_header(ngx_http_request_t *r=
,
+
+     len -=3D 2;
+
+-    if (h->next =3D=3D NULL) {
++    if (len =3D=3D h->value.len) {
+
+         v->len =3D h->value.len;
+         v->valid =3D 1;
+@@ -1001,17 +1000,34 @@ ngx_http_variable_unknown_header(ngx_http_request_=
t *r,
+     v->not_found =3D 0;
+     v->data =3D p;
+
+-    for ( ;; ) {
++    end =3D p + len;
++
++    part =3D start;
++    header =3D part->elts;
++
++    for (i =3D 0; /* void */ ; i++) {
++
++        if (i >=3D part->nelts) {
++            if (part->next =3D=3D NULL) {
++                break;
++            }
++
++            part =3D part->next;
++            header =3D part->elts;
++            i =3D 0;
++        }
++
++        if (ngx_http_unknown_header_match(&header[i], var, prefix) !=3D N=
GX_OK) {
++            continue;
++        }
+
+-        p =3D ngx_copy(p, h->value.data, h->value.len);
++        p =3D ngx_copy(p, header[i].value.data, header[i].value.len);
+
+-        if (h->next =3D=3D NULL) {
++        if (p =3D=3D end) {
+             break;
+         }
+
+         *p++ =3D ','; *p++ =3D ' ';
+-
+-        h =3D h->next;
+     }
+
+     return NGX_OK;
+--
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb b/meta-webs=
erver/recipes-httpd/nginx/nginx_1.28.3.bb
index 900865210e..92070981e5 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb
@@ -39,6 +39,9 @@ SRC_URI:append =3D " \
     file://CVE-2026-132779_p2.patch \
     file://CVE-2026-137663.patch \
     file://CVE-2026-141128.patch \
+    file://CVE-2026-141132-dependent_p1.patch \
+    file://CVE-2026-141132-dependent_p2.patch \
+    file://CVE-2026-141132.patch \
 "

 LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D3dc49537b08b14c8b66ad247bb4c459=
3"
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb b/meta-webs=
erver/recipes-httpd/nginx/nginx_1.29.7.bb
index 49b41be087..6fd7546226 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb
@@ -39,6 +39,9 @@ SRC_URI:append =3D " \
     file://CVE-2026-132779_p2.patch \
     file://CVE-2026-137663.patch \
     file://CVE-2026-141128.patch \
+    file://CVE-2026-141132-dependent_p1.patch \
+    file://CVE-2026-141132-dependent_p2.patch \
+    file://CVE-2026-141132.patch \
 "

 # 1.28.x branch is the current stable branch, the recommended default
--
2.44.1


--_000_BL1PR11MB5511E9D806F5DF515BE09C80D327ABL1PR11MB5511namp_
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
<b>Subject:</b> [oe] [Internal Review][meta-oe][wrynose][PATCH 4/7] nginx: =
fix CVE-2026-141132</font>
<div>&nbsp;</div>
</div>
<div class=3D"BodyFragment"><font size=3D"2"><span style=3D"font-size:11pt;=
">
<div class=3D"PlainText">Avoid relinking request headers during variable lo=
okup. Apply<br>
the matching-helper and length-initialization prerequisites first.<br>
<br>
[1] <a href=3D"https://github.com/nginx/nginx/commit/f6f56c269c8777f612aa67=
a10159ba1ee12570b4">
https://github.com/nginx/nginx/commit/f6f56c269c8777f612aa67a10159ba1ee1257=
0b4</a><br>
[2] <a href=3D"https://www.cve.org/CVERecord?id=3DCVE-2026-141132">https://=
www.cve.org/CVERecord?id=3DCVE-2026-141132</a><br>
<br>
Signed-off-by: Virendrasinh Chauhan &lt;cvirendr@cisco.com&gt;<br>
---<br>
&nbsp;.../files/CVE-2026-141132-dependent_p1.patch&nbsp; | 113 ++++++++++++=
++++++<br>
&nbsp;.../files/CVE-2026-141132-dependent_p2.patch&nbsp; |&nbsp; 29 +++++<b=
r>
&nbsp;.../nginx/files/CVE-2026-141132.patch&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp; | 111 +++++++++++++++++<br>
&nbsp;.../recipes-httpd/nginx/nginx_1.28.3.bb&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp; |&nbsp;&nbsp; 3 +<br>
&nbsp;.../recipes-httpd/nginx/nginx_1.29.7.bb&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp; |&nbsp;&nbsp; 3 +<br>
&nbsp;5 files changed, 259 insertions(+)<br>
&nbsp;create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-=
141132-dependent_p1.patch<br>
&nbsp;create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-=
141132-dependent_p2.patch<br>
&nbsp;create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-=
141132.patch<br>
<br>
diff --git a/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141132-depen=
dent_p1.patch b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141132-de=
pendent_p1.patch<br>
new file mode 100644<br>
index 0000000000..a720843438<br>
--- /dev/null<br>
+++ b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141132-dependent_p1=
.patch<br>
@@ -0,0 +1,113 @@<br>
+From c3fbdcbbc680b3e620070655827f10b6f87d6d8e Mon Sep 17 00:00:00 2001<br>
+From: Sergey Kandaurov &lt;pluknet@nginx.com&gt;<br>
+Date: Fri, 20 Nov 2026 16:40:56 +0000<br>
+Subject: [PATCH] Variables: factored out matching of unknown headers<br>
+<br>
+CVE: CVE-2026-141132<br>
+Upstream-Status: Backport [<a href=3D"https://github.com/nginx/nginx/commi=
t/c3fbdcbbc680b3e620070655827f10b6f87d6d8e">https://github.com/nginx/nginx/=
commit/c3fbdcbbc680b3e620070655827f10b6f87d6d8e</a>]<br>
+<br>
+(cherry picked from commit c3fbdcbbc680b3e620070655827f10b6f87d6d8e)<br>
+Signed-off-by: Virendrasinh Chauhan &lt;cvirendr@cisco.com&gt;<br>
+---<br>
+ src/http/ngx_http_variables.c | 65 +++++++++++++++++++++--------------<br=
>
+ 1 file changed, 39 insertions(+), 26 deletions(-)<br>
+<br>
+diff --git a/src/http/ngx_http_variables.c b/src/http/ngx_http_variables.c=
<br>
+index b929cf18c6..7e60707e55 100644<br>
+--- a/src/http/ngx_http_variables.c<br>
++++ b/src/http/ngx_http_variables.c<br>
+@@ -36,6 +36,8 @@ static ngx_int_t ngx_http_variable_unknown_header_out(ng=
x_http_request_t *r,<br>
+&nbsp;&nbsp;&nbsp;&nbsp; ngx_http_variable_value_t *v, uintptr_t data);<br=
>
+ static ngx_int_t ngx_http_variable_unknown_trailer_out(ngx_http_request_t=
 *r,<br>
+&nbsp;&nbsp;&nbsp;&nbsp; ngx_http_variable_value_t *v, uintptr_t data);<br=
>
++static ngx_int_t ngx_http_unknown_header_match(ngx_table_elt_t *header,<b=
r>
++&nbsp;&nbsp;&nbsp; ngx_str_t *var, size_t prefix);<br>
+ static ngx_int_t ngx_http_variable_request_line(ngx_http_request_t *r,<br=
>
+&nbsp;&nbsp;&nbsp;&nbsp; ngx_http_variable_value_t *v, uintptr_t data);<br=
>
+ static ngx_int_t ngx_http_variable_cookie(ngx_http_request_t *r,<br>
+@@ -936,9 +938,9 @@ ngx_http_variable_unknown_header(ngx_http_request_t *r=
,<br>
+&nbsp;&nbsp;&nbsp;&nbsp; ngx_http_variable_value_t *v, ngx_str_t *var,<br>
+&nbsp;&nbsp;&nbsp;&nbsp; ngx_list_part_t *part, size_t prefix)<br>
+ {<br>
+-&nbsp;&nbsp;&nbsp; u_char&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp; *p, ch;<br>
++&nbsp;&nbsp;&nbsp; u_char&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp; *p;<br>
+&nbsp;&nbsp;&nbsp;&nbsp; size_t&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp; len;<br>
+-&nbsp;&nbsp;&nbsp; ngx_uint_t&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; i=
, n;<br>
++&nbsp;&nbsp;&nbsp; ngx_uint_t&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; i=
;<br>
+&nbsp;&nbsp;&nbsp;&nbsp; ngx_table_elt_t&nbsp; *header, *h, **ph;<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp; ph =3D &amp;h;<br>
+@@ -958,30 +960,7 @@ ngx_http_variable_unknown_header(ngx_http_request_t *=
r,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; i=
 =3D 0;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (header[i].hash =3D=3D 0) {=
<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; contin=
ue;<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+-<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (header[i].key.len !=3D var=
-&gt;len - prefix) {<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; contin=
ue;<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+-<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; for (n =3D 0; n &lt; var-&gt;l=
en - prefix; n++) {<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ch =3D=
 header[i].key.data[n];<br>
+-<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (ch=
 &gt;=3D 'A' &amp;&amp; ch &lt;=3D 'Z') {<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp; ch |=3D 0x20;<br>
+-<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; } else=
 if (ch =3D=3D '-') {<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp; ch =3D '_';<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+-<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (va=
r-&gt;data[n + prefix] !=3D ch) {<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp; break;<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+-<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (n !=3D var-&gt;len - prefi=
x) {<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (ngx_http_unknown_header_ma=
tch(&amp;header[i], var, prefix) !=3D NGX_OK) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; c=
ontinue;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+<br>
+@@ -1039,6 +1018,40 @@ ngx_http_variable_unknown_header(ngx_http_request_t=
 *r,<br>
+ }<br>
+<br>
+<br>
++static ngx_int_t<br>
++ngx_http_unknown_header_match(ngx_table_elt_t *header, ngx_str_t *var,<br=
>
++&nbsp;&nbsp;&nbsp; size_t prefix)<br>
++{<br>
++&nbsp;&nbsp;&nbsp; u_char&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ch;<br>
++&nbsp;&nbsp;&nbsp; ngx_uint_t&nbsp; n;<br>
++<br>
++&nbsp;&nbsp;&nbsp; if (header-&gt;hash =3D=3D 0) {<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return NGX_DECLINED;<br>
++&nbsp;&nbsp;&nbsp; }<br>
++<br>
++&nbsp;&nbsp;&nbsp; if (header-&gt;key.len !=3D var-&gt;len - prefix) {<br=
>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return NGX_DECLINED;<br>
++&nbsp;&nbsp;&nbsp; }<br>
++<br>
++&nbsp;&nbsp;&nbsp; for (n =3D 0; n &lt; var-&gt;len - prefix; n++) {<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ch =3D header-&gt;key.data[n];=
<br>
++<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (ch &gt;=3D 'A' &amp;&amp; =
ch &lt;=3D 'Z') {<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ch |=
=3D 0x20;<br>
++<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; } else if (ch =3D=3D '-') {<br=
>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ch =3D=
 '_';<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
++<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (var-&gt;data[n + prefix] !=
=3D ch) {<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return=
 NGX_DECLINED;<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
++&nbsp;&nbsp;&nbsp; }<br>
++<br>
++&nbsp;&nbsp;&nbsp; return NGX_OK;<br>
++}<br>
++<br>
++<br>
+ static ngx_int_t<br>
+ ngx_http_variable_request_line(ngx_http_request_t *r,<br>
+&nbsp;&nbsp;&nbsp;&nbsp; ngx_http_variable_value_t *v, uintptr_t data)<br>
+--<br>
diff --git a/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141132-depen=
dent_p2.patch b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141132-de=
pendent_p2.patch<br>
new file mode 100644<br>
index 0000000000..6ad1fb3f6a<br>
--- /dev/null<br>
+++ b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141132-dependent_p2=
.patch<br>
@@ -0,0 +1,29 @@<br>
+From 54dd5c27d1bc442527ef3994c0216acf9763f2c6 Mon Sep 17 00:00:00 2001<br>
+From: Sergey Kandaurov &lt;pluknet@nginx.com&gt;<br>
+Date: Wed, 25 Nov 2026 18:38:14 +0400<br>
+Subject: [PATCH] Variables: fixed NGX_SUPPRESS_WARN misuse<br>
+<br>
+CVE: CVE-2026-141132<br>
+Upstream-Status: Backport [<a href=3D"https://github.com/nginx/nginx/commi=
t/54dd5c27d1bc442527ef3994c0216acf9763f2c6">https://github.com/nginx/nginx/=
commit/54dd5c27d1bc442527ef3994c0216acf9763f2c6</a>]<br>
+<br>
+(cherry picked from commit 54dd5c27d1bc442527ef3994c0216acf9763f2c6)<br>
+Signed-off-by: Virendrasinh Chauhan &lt;cvirendr@cisco.com&gt;<br>
+---<br>
+ src/http/ngx_http_variables.c | 2 --<br>
+ 1 file changed, 2 deletions(-)<br>
+<br>
+diff --git a/src/http/ngx_http_variables.c b/src/http/ngx_http_variables.c=
<br>
+index ab234b9749..b929cf18c6 100644<br>
+--- a/src/http/ngx_http_variables.c<br>
++++ b/src/http/ngx_http_variables.c<br>
+@@ -942,9 +942,7 @@ ngx_http_variable_unknown_header(ngx_http_request_t *r=
,<br>
+&nbsp;&nbsp;&nbsp;&nbsp; ngx_table_elt_t&nbsp; *header, *h, **ph;<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp; ph =3D &amp;h;<br>
+-#if (NGX_SUPPRESS_WARN)<br>
+&nbsp;&nbsp;&nbsp;&nbsp; len =3D 0;<br>
+-#endif<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp; header =3D part-&gt;elts;<br>
+<br>
+--<br>
diff --git a/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141132.patch=
 b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141132.patch<br>
new file mode 100644<br>
index 0000000000..29e2e46357<br>
--- /dev/null<br>
+++ b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141132.patch<br>
@@ -0,0 +1,111 @@<br>
+From f6f56c269c8777f612aa67a10159ba1ee12570b4 Mon Sep 17 00:00:00 2001<br>
+From: Sergey Kandaurov &lt;pluknet@nginx.com&gt;<br>
+Date: Fri, 20 Nov 2026 17:28:25 +0000<br>
+Subject: [PATCH] Variables: avoid relinking when looking up unknown header=
s<br>
+<br>
+Linking headers through the &quot;next&quot; field during $http_* lookup<b=
r>
+conflicts with combining headers with identical names in FastCGI,<br>
+SCGI, and uwsgi (d8a7c653e, 54ce38187, 321ff71a6), notably with<br>
+underscores_in_headers switched on (inherently unsecure) and two<br>
+headers supplied, such as &quot;X-Foo&quot; and &quot;X_Foo&quot;, which a=
re distinct<br>
+for combining, but both match $http_x_foo.&nbsp; If the lookup happened<br=
>
+after the request length was calculated, such as when evaluating a<br>
+non-cacheable variable, the request buffer could overflow.<br>
+<br>
+The problem appeared in 7dc6f4e25 (1.23.0).<br>
+<br>
+CVE: CVE-2026-141132<br>
+Upstream-Status: Backport [<a href=3D"https://github.com/nginx/nginx/commi=
t/f6f56c269c8777f612aa67a10159ba1ee12570b4">https://github.com/nginx/nginx/=
commit/f6f56c269c8777f612aa67a10159ba1ee12570b4</a>]<br>
+<br>
+(cherry picked from commit f6f56c269c8777f612aa67a10159ba1ee12570b4)<br>
+Signed-off-by: Virendrasinh Chauhan &lt;cvirendr@cisco.com&gt;<br>
+---<br>
+ src/http/ngx_http_variables.c | 42 ++++++++++++++++++++++++-----------<br=
>
+ 1 file changed, 29 insertions(+), 13 deletions(-)<br>
+<br>
+diff --git a/src/http/ngx_http_variables.c b/src/http/ngx_http_variables.c=
<br>
+index f31f0dbc49..ed39cd3c0e 100644<br>
+--- a/src/http/ngx_http_variables.c<br>
++++ b/src/http/ngx_http_variables.c<br>
+@@ -938,12 +938,14 @@ ngx_http_variable_unknown_header(ngx_http_request_t =
*r,<br>
+&nbsp;&nbsp;&nbsp;&nbsp; ngx_http_variable_value_t *v, ngx_str_t *var,<br>
+&nbsp;&nbsp;&nbsp;&nbsp; ngx_list_part_t *part, size_t prefix)<br>
+ {<br>
+-&nbsp;&nbsp;&nbsp; u_char&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp; *p;<br>
++&nbsp;&nbsp;&nbsp; u_char&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp; *p, *end;<br>
+&nbsp;&nbsp;&nbsp;&nbsp; size_t&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp; len;<br>
+&nbsp;&nbsp;&nbsp;&nbsp; ngx_uint_t&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; i;<br>
+-&nbsp;&nbsp;&nbsp; ngx_table_elt_t&nbsp; *header, *h, **ph;<br>
++&nbsp;&nbsp;&nbsp; ngx_list_part_t&nbsp; *start;<br>
++&nbsp;&nbsp;&nbsp; ngx_table_elt_t&nbsp; *header, *h;<br>
+<br>
+-&nbsp;&nbsp;&nbsp; ph =3D &amp;h;<br>
++&nbsp;&nbsp;&nbsp; h =3D NULL;<br>
++&nbsp;&nbsp;&nbsp; start =3D part;<br>
+&nbsp;&nbsp;&nbsp;&nbsp; len =3D 0;<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp; header =3D part-&gt;elts;<br>
+@@ -966,12 +968,9 @@ ngx_http_variable_unknown_header(ngx_http_request_t *=
r,<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; len +=3D header[i].value.=
len + 2;<br>
+<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *ph =3D &amp;header[i];<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ph =3D &amp;header[i].next;<br=
>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; h =3D &amp;header[i];<br>
+&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+<br>
+-&nbsp;&nbsp;&nbsp; *ph =3D NULL;<br>
+-<br>
+&nbsp;&nbsp;&nbsp;&nbsp; if (h =3D=3D NULL) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; v-&gt;not_found =3D 1;<br=
>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return NGX_OK;<br>
+@@ -979,7 +978,7 @@ ngx_http_variable_unknown_header(ngx_http_request_t *r=
,<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp; len -=3D 2;<br>
+<br>
+-&nbsp;&nbsp;&nbsp; if (h-&gt;next =3D=3D NULL) {<br>
++&nbsp;&nbsp;&nbsp; if (len =3D=3D h-&gt;value.len) {<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; v-&gt;len =3D h-&gt;value=
.len;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; v-&gt;valid =3D 1;<br>
+@@ -1001,17 +1000,34 @@ ngx_http_variable_unknown_header(ngx_http_request_=
t *r,<br>
+&nbsp;&nbsp;&nbsp;&nbsp; v-&gt;not_found =3D 0;<br>
+&nbsp;&nbsp;&nbsp;&nbsp; v-&gt;data =3D p;<br>
+<br>
+-&nbsp;&nbsp;&nbsp; for ( ;; ) {<br>
++&nbsp;&nbsp;&nbsp; end =3D p + len;<br>
++<br>
++&nbsp;&nbsp;&nbsp; part =3D start;<br>
++&nbsp;&nbsp;&nbsp; header =3D part-&gt;elts;<br>
++<br>
++&nbsp;&nbsp;&nbsp; for (i =3D 0; /* void */ ; i++) {<br>
++<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (i &gt;=3D part-&gt;nelts) =
{<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (pa=
rt-&gt;next =3D=3D NULL) {<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp; break;<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
++<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; part =
=3D part-&gt;next;<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; header=
 =3D part-&gt;elts;<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; i =3D =
0;<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
++<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (ngx_http_unknown_header_ma=
tch(&amp;header[i], var, prefix) !=3D NGX_OK) {<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; contin=
ue;<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; p =3D ngx_copy(p, h-&gt;value.=
data, h-&gt;value.len);<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; p =3D ngx_copy(p, header[i].va=
lue.data, header[i].value.len);<br>
+<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (h-&gt;next =3D=3D NULL) {<=
br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (p =3D=3D end) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; b=
reak;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *p++ =3D ','; *p++ =3D ' =
';<br>
+-<br>
+-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; h =3D h-&gt;next;<br>
+&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp; return NGX_OK;<br>
+--<br>
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb b/meta-webs=
erver/recipes-httpd/nginx/nginx_1.28.3.bb<br>
index 900865210e..92070981e5 100644<br>
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb<br>
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb<br>
@@ -39,6 +39,9 @@ SRC_URI:append =3D &quot; \<br>
&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-132779_p2.patch">file:/=
/CVE-2026-132779_p2.patch</a> \<br>
&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-137663.patch">file://CV=
E-2026-137663.patch</a> \<br>
&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-141128.patch">file://CV=
E-2026-141128.patch</a> \<br>
+&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-141132-dependent_p1.patch">f=
ile://CVE-2026-141132-dependent_p1.patch</a> \<br>
+&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-141132-dependent_p2.patch">f=
ile://CVE-2026-141132-dependent_p2.patch</a> \<br>
+&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-141132.patch">file://CVE-202=
6-141132.patch</a> \<br>
&nbsp;&quot;<br>
&nbsp;<br>
&nbsp;LIC_FILES_CHKSUM =3D &quot;<a href=3D"file://LICENSE;md5=3D3dc49537b0=
8b14c8b66ad247bb4c4593">file://LICENSE;md5=3D3dc49537b08b14c8b66ad247bb4c45=
93</a>&quot;<br>
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb b/meta-webs=
erver/recipes-httpd/nginx/nginx_1.29.7.bb<br>
index 49b41be087..6fd7546226 100644<br>
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb<br>
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb<br>
@@ -39,6 +39,9 @@ SRC_URI:append =3D &quot; \<br>
&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-132779_p2.patch">file:/=
/CVE-2026-132779_p2.patch</a> \<br>
&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-137663.patch">file://CV=
E-2026-137663.patch</a> \<br>
&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-141128.patch">file://CV=
E-2026-141128.patch</a> \<br>
+&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-141132-dependent_p1.patch">f=
ile://CVE-2026-141132-dependent_p1.patch</a> \<br>
+&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-141132-dependent_p2.patch">f=
ile://CVE-2026-141132-dependent_p2.patch</a> \<br>
+&nbsp;&nbsp;&nbsp; <a href=3D"file://CVE-2026-141132.patch">file://CVE-202=
6-141132.patch</a> \<br>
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

--_000_BL1PR11MB5511E9D806F5DF515BE09C80D327ABL1PR11MB5511namp_--
