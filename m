Received: from alln-iport-8.cisco.com (alln-iport-8.cisco.com [173.37.142.95])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6807.1798016333547664369
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 00:58:53 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=B6uVRz5r;
 spf=pass (domain: cisco.com, ip: 173.37.142.95, mailfrom: cvirendr@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=5947; q=dns/txt;
  s=iport01; t=1798016333; x=1799225933;
  h=from:to:subject:date:message-id:references:in-reply-to:
   mime-version;
  bh=Q4Exzst2/yeQPO4bo2pkCOOWIGFir2rukeO9Os365ME=;
  b=B6uVRz5rVKU17amYW5slbCdy3eaLXj4N7ldfopNWhaWIHMf+NwBZSOsO
   JHHoLBnzKHEc/YYWyQv/7fe+LKwr/EykR0ECvnJqoqSYhrQYKCRMdENnz
   WT2BiHTny67beT1rgNgX3SDmOhB9nktF9lO3DyrTrg48aA5NAbaS32DE4
   1A02DjQODrtDgcc6ukke2SbRdpWarDbUEgrLhDkr1QjgwqYUMFzOVwj4d
   Jc8F4z7df+AGTEl83l5qj0dpWtOasGP/OpSKKr3Qz2xDkbPWasqdm0tXL
   qhu0QUVa+17fGP9c+Tk7FMWL/LIreJY4MWE+r2pW8uoyTgGcKH7rOvcNy
   A==;
X-CSE-ConnectionGUID: RrjZKl07SgKqIHxpnNk6hQ==
X-CSE-MsgGUID: xlWHLHVTSqGDBipyz1XP/Q==
X-IPAS-Result: =?us-ascii?q?A0D8AgAnjStr/5UQJK1agS6BK4E9ATBTFnMCgRESGi+IJ?=
 =?us-ascii?q?QOFK4ZZgiEDnimBdAoLAQEBDQIhAQ4UBAEBhQUCjigCJjQJDgECBgUBAQEBA?=
 =?us-ascii?q?QoBAQUBAQECAQcFgQ4Thk8NkBIBAQEBAwERFSQBJhcCAQgRBAEBLycKHQgCB?=
 =?us-ascii?q?BMIGoJhgh0WQQMBAg6xK3MCih14gQEzgQGDKQFDQdwEAQsUAYE4hUKDIQEBK?=
 =?us-ascii?q?4E2gl+BJBgBhQAnGxuBcoFXgmo+gmEBA4ElIRqEFIIwBIIiehIbgjqMCQEBg?=
 =?us-ascii?q?UWKLFJyIgMmMywBVRMXCwcFgSVDAyovLSNLBS0dgSM7FxEeWBsGBRIgKkBDW?=
 =?us-ascii?q?4ESgQNbgSsmXgIfRC0VgXUCglCBI10CAUZBDgdFUwkWDz4FEkckIggSCQETG?=
 =?us-ascii?q?iwKgRo1PAkmPxUMWwwLGgUZRwgCCwIMcSgREBMdHCQvBRcmPBsHgQwnHBoWD?=
 =?us-ascii?q?gIlBhMfC4ECGAUHZgcVJxYSdz0UIxUZAwSBNQWUZQdegjFxYS0sBCyBUxCUF?=
 =?us-ascii?q?I8So3kKKIN7jCaNQIgyF6pzmQgjjWiWBYUPAgQCBAUCEQEBBoFoPIFZcBWCb?=
 =?us-ascii?q?gEBMglKGQ+OYINEx1d6AgEBOQEBBwIHDgMLgWiQAIIAAQE?=
IronPort-PHdr: A9a23:+ZfSiBJm0LNt7EEBf9mcuVQyDhhOgF28FgcR7pxijKpBbeH5uZ/jJ
 0fYo/5qiQyBUYba7qdcgvHN++D7WGMG6Iqcqn1KbpFWVhEEhMlX1wwtCcKIEwv6edbhbjcxG
 4JJU1oNwg==
IronPort-Data: A9a23:/Yyls6iAEbJe2h9fQVN+ep7NX161OxEKZh0ujC45NGQN5FlHY01je
 htvWWCDOavZNmL3c4tzaoyy8h8AsZeAnNdkTwJkrSsyEi5jpJueD7x1DKtf0wB+jyHnZBg6h
 ynLQoCYdKjYdleF+FHwdOCn/SMhvU2xbuKUIPbePSxsThNTRi4kiBZy88Y0mYcAbeKRW2thg
 vus5ZeOULOZ82QsaDxNsfjY8EoHUMna4Vv0gHRvPZing3eG/5UlJMp3Db28KXL+Xr5VEoaSL
 87fzKu093/u5BwkDNWoiN7TKiXmlZaLYGBiIlIPM0STqkAqSh4ai87XB9JAAatjsAhlqvgqo
 Dl7WTNcfi9yVkHEsLx1vxC1iEiSN4UekFPMCSDXXcB+UyQqflO0q8iCAn3aMqUi4ORFImUWq
 scXCyksTgCbgcS1nrKCH7wEasQLdKEHPasWvnVmiDWcBvE8TNWaGePB5MRT23E7gcUm8fT2P
 pVCL2ExKk2eJUQTaz/7C7pm9AusrnLhcidVrl6PjaE2+GPUigd21dABNfKEIYLTH5gNzh7wS
 mTu72DGIjU6CuCk0BWp2HO0l/2WrRu8YddHfFG/3rsw6LGJ/UQUEBAQWF6xrPW1h0L7V99BJ
 kg8/is1sbN081SmSNT4VRC0rHOI+BkGVLJt//YS4QWJzO/Qpg2eHGVBF2QHY909v8hwTjsvv
 rOUo+7U6fVUmOT9YVqW96yfqnW5Pi19EIPITXNsodctizU7nLwOsw==
IronPort-HdrOrdr: A9a23:1K/VrKMkFnsFGsBcT8j255DYdb4zR+YMi2TDiHoBKiC9I/b5qy
 nxppUmPEfP+UkssREb9exoS5PwP080lKQFrbX5Uo3SJzUO1FHYSL2KqLGSvwEIeBeOudK1t5
 0QCZSWYeeYZTMV/KSKhTVQUexQveVvm5rY49s2uk0dNT2CHJsQljuRZDzrdXFedU1tP7Z8Pp
 ya4cZMujqnfloqTunTPBM4dtmGjefm0Lb9bzA7JzNP0mSzpALtxK/xEhCe0BtbaDVS3Lck/1
 HClgzy9o+jv/u4xhK07R6c031RorTc4+oGIPbJptkeKz3qhArtTp9mQae+sDc8p/zqwEo2kf
 HXyi1Qf/hb2jf0RCWYsBHt0w7v3HIF8Hn502KVhnPlvIjQWC86McxcnohUGyGpqHbI/esMkp
 6j7Vjp86a/Pimw2xgVIOK4ES2Co3DE5EbKV9Rj1kC3H7FuMIO55rZvjX+9WK1wbB4SrrpXUd
 VGPYX7+Otcd0+cYjTyu2lix8HpY1EIdy32GXTrfqeuomVrdLcT9TpD+CQS801wh64VWt1K4f
 /JPb9vk6wLRsgKbbhlDONEWsevDHfRKCi8e156DG6XXZ3vAUi946Lf8fEw/qWnaZYIxJw9lN
 DIV05Zr3c7fwbrBdeV1JNG/xjRSCHlNA6dh/129tx8oPnxVbDrOSqMRBQnlNahuewWBoneV+
 yoMJxbDvf/JS/lGJpP3Qf5R55OQENuGvE9q5I+QRaDs8jLIorluqjSd+vSPqPkFXI+Vmb2Eh
 I4LU7OzQV7nzeWs1PD8WzssinWCz7CFLpLYd3nw9Q=
X-Talos-CUID: =?us-ascii?q?9a23=3ArUEv9GkMlL7ZnCncQ9uC9BlvuW7XOUfHzkXzJxf?=
 =?us-ascii?q?nMmlKUZy1WUeW3qA6k/M7zg=3D=3D?=
X-Talos-MUID: 9a23:hxjJTwZ7A4LHiuBTpzvTpBVCCvtT+ouCIkEVgIdfi/HDDHkl
X-IronPort-Anti-Spam-Filtered: true
Received: from alln-l-core-12.cisco.com ([173.36.16.149])
  by alln-iport-8.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 23 Dec 2026 08:58:51 +0000
Received: from alln-opgw-2.cisco.com (alln-opgw-2.cisco.com [173.37.147.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by alln-l-core-12.cisco.com (Postfix) with ESMTPS id 2B4C418000849
	for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 08:58:51 +0000 (GMT)
X-CSE-ConnectionGUID: 5CUqT/GfQxanoRqsIy6v2Q==
X-CSE-MsgGUID: IYSnBY8wQvG/aVYPKXOe8Q==
Authentication-Results: alln-opgw-2.cisco.com; dkim=pass (signature verified) header.i=@cisco.com
X-IronPort-AV: E=Sophos;i="6.29,122,1794873600"; 
   d="scan'208,217";a="71330214"
Received: from mail-eastusazon11012062.outbound.protection.outlook.com (HELO BL0PR03CU003.outbound.protection.outlook.com) ([52.101.53.62])
  by alln-opgw-2.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 23 Dec 2026 08:58:50 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V7+/jEABmeVykuAm/YAlbSwWs0nRlMUxY3uqBmYLtGmHy36d9RjXVeBpEuhppnLivsP6XKSRE/+kM6wmO8ajTOlKGrwgy2qQTlWYOwIAFJnNQk0D/V01ICDSH99ote7SZrzOJXVUNKPdQ1JnrzUuRvYSwFd6O0QQmhH8qX85G5vqCyna2fXJ+ajbxlx0UyG2zO7asyXfz46g8t/bjn3FjVEHtLU3yyEaJvllPRLoOr705FIaBdOiiG0xDhRdC8MYwIko9llMNFVZmPlujPT2LO0XrsXyIqOwdkJtZgiYwdBkFwEGl26+JH5XLqhVapUq4X35UMBBAbwBFgnSUITJAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q4Exzst2/yeQPO4bo2pkCOOWIGFir2rukeO9Os365ME=;
 b=uYdwGmxCqdjlEy2leLtEVP+QApR4WEi0Qf3yNV2p3J10evFKm+rEo7AdMjQTpzyM8ZMJ4mK+fVIpLTDWiIavysSVc96caQEJwFpBU53I0Ecni50XIbCbo/o+xaOGgnTmFX3PZdCAMNGgBQi6WM74Np5np8mwe/oYGsU0nOgSoIjRBbr9GMekBuY4RFQRznTfx49OTvWcqF3DtnUsO5xW706CloaDnyIUIhC64je3BU72dsGJ/oWBELxKYUs+ePhn6st3HOKSm9QdTlQNxL4j5XKlBFsh3kiQfuqzBpzNZx2PsL8uwObZjspZCPoIBSFg8ydhkkkedi0fXqOroqqtZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cisco.com; dmarc=pass action=none header.from=cisco.com;
 dkim=pass header.d=cisco.com; arc=none
Received: from BL1PR11MB5511.namprd11.prod.outlook.com (2603:10b6:208:317::7)
 by CO1PR11MB4834.namprd11.prod.outlook.com (2603:10b6:303:90::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 08:58:48 +0000
Received: from BL1PR11MB5511.namprd11.prod.outlook.com
 ([fe80::a993:90c:1eeb:cbd]) by BL1PR11MB5511.namprd11.prod.outlook.com
 ([fe80::a993:90c:1eeb:cbd%4]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 08:58:48 +0000
From: "Chauhan Virendrasinh -X (cvirendr - E INFOCHIPS PRIVATE LIMITED at
 Cisco)" <cvirendr@cisco.com>
To: "openembedded-devel@lists.openembedded.org"
	<openembedded-devel@lists.openembedded.org>, "Chauhan Virendrasinh -X
 (cvirendr - E INFOCHIPS PRIVATE LIMITED at Cisco)" <cvirendr@cisco.com>
Subject: Re: [oe] [Internal Review][meta-oe][wrynose][PATCH 1/2]
 python3-django: upgrade 6.0.10 -> 6.0.11
Thread-Topic: [oe] [Internal Review][meta-oe][wrynose][PATCH 1/2]
 python3-django: upgrade 6.0.10 -> 6.0.11
Thread-Index: AQHdkrLMq5qzmBRnJ0u8GWZkTDxEE7dqUjQT
Date: Wed, 23 Dec 2026 08:58:48 +0000
Message-ID: <BL1PR11MB5511C796F86C5F2958655475D327A@BL1PR11MB5511.namprd11.prod.outlook.com>
References: <18F3D2CA222C81C9.1469984@lists.openembedded.org>
In-Reply-To: <18F3D2CA222C81C9.1469984@lists.openembedded.org>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1PR11MB5511:EE_|CO1PR11MB4834:EE_
x-ms-office365-filtering-correlation-id: a7541171-dd91-4f0e-82e8-08df60d2f57d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|56012099006|11063799006|6133799003|8096899003|13003099007|38070700021|22082099003|18002099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info: TtJ37iZkq1lWpsPgZuDgea1148dKj4F2AyDtxzXHZIFPuiTv1TfvrpoU2FVDhWZnQU8qW05FaTI0VosgXYP4saqX3BAKUThv30DnSFIQbXGkQFIw8hnpodvraSAo8ePqrQPjV8g1R8VfxB0Ur/ftGOV9ZlbLF2R/6R9C89VXsWhcKISZo9jWauYxgRo1Ovn0Xzxx9GDdGePVHL63kE/WuGTCmkfhmo++TQiqaG3M+nIBML7rJiz8b8NzJA5ZuC2MMHFiqQABHR1tmJvw80gDI7G47SkVQTwVAkMyws1cl6lhvYe0Jlx0KCB6NQDSDfFEwLnPDyzXxzzEz88L00kwtaOGyFgWVlGG4nR/gWnAR6+boPMykUapKnUZE41eO6qsw30webK3YRcbidzZ4IQHzg+/VqI4fRPgyR6zLWDKIHKKib/7nMDeKbgrpXYP2b4IpfrpPd9RYpvh1atRkdvdCI4ei9zYzPt5qCDKf6A1gpmwaGN/cf2JihJvx5zHrf+Kv+t5BBawIzR6SIZCG4ZaYF6M8t7cEoVwE0ohi6mFROI3jWwRJRlyjVIXpq2QIdPfyCo6MPngXuuD3sVlQxHMgsP05/kY7o/YaLQEE1Dcz7/7pLrim6YIhtFfGqtmyq0boL6FxooE4o8B1w5Se57oNi9i2geEGgg0/szC1O0XO92NuzWgs3My7sFMnRsxrnDc
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR11MB5511.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(6133799003)(8096899003)(13003099007)(38070700021)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?XQPaw3Zl011MYtbnKpCR+l9w9nTvdevMCSfBhrbntCA77S1eYOpKhYwRFSgf?=
 =?us-ascii?Q?+cttaKP/Qq7+xkHlkx8aVUgny6SgNc7qOPqxbOfztJnm+ZFXLhkZsz1A/LG4?=
 =?us-ascii?Q?QdzqsXUTMX5sX2NENshoE8m3RWWGRmMSJBGVyRYlSKL9T/E2QqTwvPaeuwkJ?=
 =?us-ascii?Q?pCdN8kNV4a0pC513lN+RAc6R/4L8U6ANxfe1qC6JcubDM6jJbBifV9ArBhzJ?=
 =?us-ascii?Q?a5Mwu5bkTXRQTU9R6IC3NpAd0jPi+YJHUMtMJ8TIWjo2M3oJRokmoaFkxefp?=
 =?us-ascii?Q?hPmbmzKAgXTZ4zjnzQw5iy/t50awfUBAPFK9xTH7RV2zhrg3z9iuZ8ZgxapE?=
 =?us-ascii?Q?zKWNVzp2HQ1+31+xUi+ZSMLiQLVRsDkH3UjvQP39qbVLdsgbE0vhfg6urQHn?=
 =?us-ascii?Q?gr3nhLo+R4sZc3kBqDCG7yIB28bl6IyADUcd4OYWfNt5I79caBmzGhn/Z7mt?=
 =?us-ascii?Q?fKb987XQOoVjgKEZN8U+gYK0wqhbDYE1x3oz8x7GwTYnLY4WdV9iaoaWXeY7?=
 =?us-ascii?Q?mpgTr2reSC+WMa4BwpcUy5hFFvghbXHU3FZT3dG/p6/+WMzXPkfug2Xj0aM7?=
 =?us-ascii?Q?vwfsEnblizjR5HcG/1l6gThNKwxZbm0F2YG9ozMXp83EYsUuOKEhIqr2+6oM?=
 =?us-ascii?Q?GpKiBvN39PO/T2C0LJX3urRF6AUxhBjuik2Veq1kbKjBrcvpnJo+XTm3XugC?=
 =?us-ascii?Q?moQJulioyYqJxDjJ2qP75MYFOk9OBQI6X9h4MBpNA7XvDlPiSJvA0/nExd5h?=
 =?us-ascii?Q?3lSrU5F37MwyAQYU2ogn/rXANtNedeSHVLRmRSNDu36v4kqietKFAPf7uvI3?=
 =?us-ascii?Q?o9ha5TkC5tWrXmBTc7QJdiyv7Q87FdAysVVx4NOWd+k4EIqJZrSLD/ZWLULT?=
 =?us-ascii?Q?3P6vVViyIkHuL6niCLcYwzEl//ESN/kgXsi4M9hsKZvDHHoUmTrHjlHlZ3Wu?=
 =?us-ascii?Q?h0gdyCGVB2wSi5+v8juYLsRGHjt1JC440qLQ0ERDoW3VpulMRW+jIEj91ykM?=
 =?us-ascii?Q?WIg680hqpS2XmkDks8VHWENfWtWSoqgvI2v1F+oi3dGrX9Pjw3k5Max54KEy?=
 =?us-ascii?Q?z942xT9vtSxKla9iS6Gwxq2L4WFUkJZlqpRDeuMOurG1uc+b3bBPh1RNl999?=
 =?us-ascii?Q?Ply2+uCYeO4FLGS6jXGc5ZFL/BScJdy+e/aqFrkTos2eOZMjZsMtOYe2tWbN?=
 =?us-ascii?Q?e9rkYl1YfphjctSCNEWrytFe5GFSp6bi2Eks4X2tmWhfPQABdIj6FcvKJ0jJ?=
 =?us-ascii?Q?1xeugs1HKL9bQJp66u2AbhtSbOTzcJ/cdzkmGu/A4P69dKreUoEYBx3YMggy?=
 =?us-ascii?Q?l/YtWA3+lsjAq1btUthYbddRAnLCbsCEyqTicnLEuGKEBh/9nntdS6xy4u+z?=
 =?us-ascii?Q?X6HC1fadaRMXlF6Iq61DVcTewUTKv1+mzQ/E2kvHD6wsHaPe1ZniM/9/o8uM?=
 =?us-ascii?Q?or9Mt+oTVT7vNpjBzm+/Q+di5M2NwcolnRzVI7gN5u1Jf+PvLVr3tYPrBTUo?=
 =?us-ascii?Q?P9KEPfuR75WC9nUlxdJuHTPkRJxWEgNc3FRbWHMnYBr4U831s+FyRUC97kDC?=
 =?us-ascii?Q?j/RMPQ4r81fx2PhfBYiStkMlB2ciMvQLaLOyT09iQVDVplEGufkElAGCpY1K?=
 =?us-ascii?Q?TYsOHKE8+iQwUkC9D/Nv6Ss1NxkobbiWlAgXh3mtZ9eSGotWFuKgWXPKU+Od?=
 =?us-ascii?Q?oFplskd/UXt254o8piqrHX0ri2+H+BR4IkpHtca1VvM/Z3UsVrCw+aduXQ/h?=
 =?us-ascii?Q?sMiZ5kdbaA=3D=3D?=
Content-Type: multipart/alternative;
	boundary="_000_BL1PR11MB5511C796F86C5F2958655475D327ABL1PR11MB5511namp_"
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: lLYuGCld/SlhbV1US+sTl3e9W9EKlASXWsxvKHYbjCh+1aLy1tEJhC71lgmq7xusx2xSOVWAEwRC7/pwi6lmpF3ih4jT8Z293j0q4EJl/nPnTrYd1Cpv0VWllx0ZPfJDO8XyrJVxz9BhJPVecskGeFjhsDNSOIzDquKaNm3Iz84OnFJipY960y3rOSzTELMsJE+flG892iLyzU/pp6KDSEzYwfG70eFuL+fhBba9NW8jzT5HmgnQB/GiO4FOH5C97zA++Z0eByc0RxCCpkSye0R237/EQxXjoXmLzLMqlbGeqXrxbHnIwHS7Hzi0GoFtWwdWDZ9YPh/w7d0szQvAaw==
X-OriginatorOrg: cisco.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1PR11MB5511.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a7541171-dd91-4f0e-82e8-08df60d2f57d
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 08:58:48.7334
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5ae1af62-9505-4097-a69a-c1553ef7840e
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: fOId8iM/8htqa3jWRni8+JLOQvq7qz3a2h9uJWcjoFOEjO06X/Xu3vD4u9uufasD21PI3MUdBjBLYirb1S5jdA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4834
X-Outbound-Client-TLS: ANONYMOUS;alln-opgw-2.cisco.com [173.37.147.250];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 173.37.147.250, alln-opgw-2.cisco.com
X-Outbound-Node: alln-l-core-12.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 08:58:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134967

--_000_BL1PR11MB5511C796F86C5F2958655475D327ABL1PR11MB5511namp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Kindly ignore this series
________________________________
From: Virendrasinh Chauhan via openembedded-devel <cvirendr=3Dcisco.com@lis=
ts.openembedded.org>
Sent: 23 December 2026 13:23
To: openembedded-devel@lists.openembedded.org <openembedded-devel@lists.ope=
nembedded.org>
Subject: [oe] [Internal Review][meta-oe][wrynose][PATCH 1/2] python3-django=
: upgrade 6.0.10 -> 6.0.11

Changes:
- Fix CVE-2026-132092, SQL injection in range and in lookups.
- Fix CVE-2026-132809, heap buffer overflow in OGRGeometry.wkb.
- Fix CVE-2026-119642, admin data exposure via the pk alias.
- Fix CVE-2026-115868, XSS in truncatechars_html.
- Fix CVE-2026-124827, server-side file writes via RasterField.
- Fix CVE-2026-125673, cache poisoning via request path dot segments.
- Fix CVE-2026-127929, admin data exposure via reverse relations.

Changelog:
https://docs.djangoproject.com/en/6.1/releases/6.0.11/

Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
---
 .../{python3-django_6.0.10.bb =3D> python3-django_6.0.11.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-django_6.0.10.bb =3D> =
python3-django_6.0.11.bb} (79%)

diff --git a/meta-python/recipes-devtools/python/python3-django_6.0.10.bb b=
/meta-python/recipes-devtools/python/python3-django_6.0.11.bb
similarity index 79%
rename from meta-python/recipes-devtools/python/python3-django_6.0.10.bb
rename to meta-python/recipes-devtools/python/python3-django_6.0.11.bb
index 46b02a57ef..45e0ae5c21 100644
--- a/meta-python/recipes-devtools/python/python3-django_6.0.10.bb
+++ b/meta-python/recipes-devtools/python/python3-django_6.0.11.bb
@@ -1,7 +1,7 @@
 require python3-django.inc
 inherit python_setuptools_build_meta

-SRC_URI[sha256sum] =3D "6005d030df924f85088454c18bd35dcf082b058aa355ad3df5=
20d8de9aef9f41"
+SRC_URI[sha256sum] =3D "54959d52de552eca94266c7d1ca5eff780245457432b0e8c4b=
26d43637bbc04e"
 SRC_URI +=3D "file://0001-Revert-Bumped-minimum-setuptools-version-to-83.p=
atch"

 # Set DEFAULT_PREFERENCE so that the LTS version of django is built by
--
2.44.1


--_000_BL1PR11MB5511C796F86C5F2958655475D327ABL1PR11MB5511namp_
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
<b>Sent:</b> 23 December 2026 13:23<br>
<b>To:</b> openembedded-devel@lists.openembedded.org &lt;openembedded-devel=
@lists.openembedded.org&gt;<br>
<b>Subject:</b> [oe] [Internal Review][meta-oe][wrynose][PATCH 1/2] python3=
-django: upgrade 6.0.10 -&gt; 6.0.11</font>
<div>&nbsp;</div>
</div>
<div class=3D"BodyFragment"><font size=3D"2"><span style=3D"font-size:11pt;=
">
<div class=3D"PlainText">Changes:<br>
- Fix CVE-2026-132092, SQL injection in range and in lookups.<br>
- Fix CVE-2026-132809, heap buffer overflow in OGRGeometry.wkb.<br>
- Fix CVE-2026-119642, admin data exposure via the pk alias.<br>
- Fix CVE-2026-115868, XSS in truncatechars_html.<br>
- Fix CVE-2026-124827, server-side file writes via RasterField.<br>
- Fix CVE-2026-125673, cache poisoning via request path dot segments.<br>
- Fix CVE-2026-127929, admin data exposure via reverse relations.<br>
<br>
Changelog:<br>
<a href=3D"https://docs.djangoproject.com/en/6.1/releases/6.0.11/">https://=
docs.djangoproject.com/en/6.1/releases/6.0.11/</a><br>
<br>
Signed-off-by: Virendrasinh Chauhan &lt;cvirendr@cisco.com&gt;<br>
---<br>
&nbsp;.../{python3-django_6.0.10.bb =3D&gt; python3-django_6.0.11.bb}&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp; | 2 +-<br>
&nbsp;1 file changed, 1 insertion(+), 1 deletion(-)<br>
&nbsp;rename meta-python/recipes-devtools/python/{python3-django_6.0.10.bb =
=3D&gt; python3-django_6.0.11.bb} (79%)<br>
<br>
diff --git a/meta-python/recipes-devtools/python/python3-django_6.0.10.bb b=
/meta-python/recipes-devtools/python/python3-django_6.0.11.bb<br>
similarity index 79%<br>
rename from meta-python/recipes-devtools/python/python3-django_6.0.10.bb<br=
>
rename to meta-python/recipes-devtools/python/python3-django_6.0.11.bb<br>
index 46b02a57ef..45e0ae5c21 100644<br>
--- a/meta-python/recipes-devtools/python/python3-django_6.0.10.bb<br>
+++ b/meta-python/recipes-devtools/python/python3-django_6.0.11.bb<br>
@@ -1,7 +1,7 @@<br>
&nbsp;require python3-django.inc<br>
&nbsp;inherit python_setuptools_build_meta<br>
&nbsp;<br>
-SRC_URI[sha256sum] =3D &quot;6005d030df924f85088454c18bd35dcf082b058aa355a=
d3df520d8de9aef9f41&quot;<br>
+SRC_URI[sha256sum] =3D &quot;54959d52de552eca94266c7d1ca5eff780245457432b0=
e8c4b26d43637bbc04e&quot;<br>
&nbsp;SRC_URI +=3D &quot;<a href=3D"file://0001-Revert-Bumped-minimum-setup=
tools-version-to-83.patch">file://0001-Revert-Bumped-minimum-setuptools-ver=
sion-to-83.patch</a>&quot;<br>
&nbsp;<br>
&nbsp;# Set DEFAULT_PREFERENCE so that the LTS version of django is built b=
y<br>
-- <br>
2.44.1<br>
<br>
</div>
</span></font></div>
</body>
</html>

--_000_BL1PR11MB5511C796F86C5F2958655475D327ABL1PR11MB5511namp_--
