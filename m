Received: from alln-iport-7.cisco.com (alln-iport-7.cisco.com [173.37.142.94])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.34273.1798720643620253398
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:37:23 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=eHWs0Jvw;
 spf=pass (domain: cisco.com, ip: 173.37.142.94, mailfrom: hthakar@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=7760; q=dns/txt;
  s=iport01; t=1798720643; x=1799930243;
  h=from:to:cc:subject:date:message-id:mime-version;
  bh=ZkIkcqYt5HR9oueGnB+zYV1by1RihwKEhC0Cjf+wZNY=;
  b=eHWs0Jvwt8kkC5N0ISNCX8mtVfufj+6Gd5GSiJk5sCpYenTH4n5jQOiO
   SRRL6vsxLocoD5MlHKzPkPYlg7ghOux+IV98yaAGNkPY9IBhoTp2ply2A
   NQxZse0k+K7jzIGC1A64fPwSOZjJuiN93xa2ewAm9/kmRh2/bLarSNu9D
   HAX5Kvt6UuHwl2GKCcOcZlxLZpfHYYHPwkcbMylKtRYuAH6pK7VfTyloL
   owQ4C8YLOdviyyYF4s347ym1TZ8ksN1QDFrxBk4IEopz7S3FvVfNW+Njw
   sp+/mqn2iTPmUJfQbs+ejZZZCYhn9ak+S5WcxoFz4qsxPNkTdx/DAz0wz
   g==;
X-CSE-ConnectionGUID: ukTxVpsERwORtwosctXoQw==
X-CSE-MsgGUID: WxBcp853Ta+mNoSjMXtjWw==
X-IPAS-Result: =?us-ascii?q?A0CQBAAVSzZr/4wQJK1aHgEBCxIMZYEgC4E9MVOBCYEli?=
 =?us-ascii?q?G4DhSuIep4sgX4LAQEBDQJEBAEBhQUCjioCJjYHDgECBgUBAQEBAQoBAQUBA?=
 =?us-ascii?q?QECAQcFgQ4ThlAMkBUWZxIBfycEDg0ahH4WQQMBAq9LcwKKHXiBNIEB4D4Vg?=
 =?us-ascii?q?TiIZAErgTYBhBoBG4RlJxsbgXKBV4IygWEaAYMlGoQUgjAEgiKBDIgEA5Jgg?=
 =?us-ascii?q?UQiAyYzLAFVExcLBwWBaAMqLy1uMh2BIzsXL1gbBgWBHIEegRKBA1uBKyZdA?=
 =?us-ascii?q?SGBBoF1AoJQggACAUZBDgdFUwklPgUSRyQiCBIJARMaLAqBGjU8CSY/FQxnC?=
 =?us-ascii?q?xoFYAgCDQxxORAwHCQvBRcmPBsHgQwnHBoWDgIlBhMfC4EAGAUHZgcVJyiBH?=
 =?us-ascii?q?j0UIxUZAwSBNQWUfweDEnICVz5EPT5DNRklDZMGQ48So3kKKIN7ohgXqnOZC?=
 =?us-ascii?q?COjbQKFDQIEAgQFAhEBAQaBbwsqgVlwFYMjUhkPzWWBNwEBBwIHDgMLgWiQA?=
 =?us-ascii?q?i2BUQEB?=
IronPort-PHdr: A9a23:2lHUAxZPuBA3Ssjnl3rj/bP/LTAchN3EVzX9orIuj7ZIN6O78IunY
 ArU5O5mixnCWoCIo/5Hiu+Dq6n7QiRA+peOtnkebYZBHwEIk8QYngEsQYaFBET3IeSsbnkSF
 8VZX1gj9Ha+WXU=
IronPort-Data: A9a23:9aNhzqv7vCv7JCvHlVJxI6a1Z+fnVA5fMUV32f8akzHdYApBsoF/q
 tZmKWCCPvaMamT0eIp+bYm09BtUupKEx9ZmHVRl+Sw2QioSgMeUXt7xwmUckM+xwmwvaGo9s
 q3yv/GZdJhcokf0/0nrb/656ykmiMlkf5KkYMbcICd9WAR4fykojBNnioYRj5Vh6TSDK1vlV
 eja/YuFaTdJ5xYuajhKsvjY8Us21BjPkGpwUmIWNKgjUGD2zxH5PLpHTYmtIn3xRJVjH+LSb
 47r0LGj82rFyAwmA9Wjn6yTWhVirmn6ZFXmZtJ+AsBOszAazsAA+v9T2Mk0NS+7vw60c+VZk
 72hg3AfpTABZcUgkMxFO/VR/roX0aduoNcrKlDn2SCfItGvn3bEm51T4E8K0YIw5+VLEV9W7
 tEiNxc3cg+EnOmq8LWCVbw57igjBJGD0II3s3Vky3TdSP0hW52GG/6M7t5D1zB2jcdLdRrcT
 5NGMnw0MlKZPVsWZg9/5JEWxI9EglH/bz1Rq1uPjaE2+GPUigd21dABNfKEIYzSGZ4JxB7wS
 mTuwHTTCQlKaYejwHmA1HWXhMr/gSHER9dHfFG/3rsw6LGJ/UQUEBAQWF6xrPW1h0L7V99BJ
 kg8/is1sbN081SmSNT4VRC0rHOI+BkGVLJt//YS4QWJzO/Qpg2eHGVBFmUHY909v8hwTjsvv
 rOUo+7U6fVUmOT9YVqW96yfqnW5Pi19EIPITXZsodctizU7nLwOsw==
IronPort-HdrOrdr: A9a23:PqOkWaqqci4nb4HAnvN+KJwaV5s/LNV00zEX/kB9WHVpm5Oj5q
 OTdaUgtSMc1gxxZJh5o6H9BEDhex/hHZ4c2/h2AV7QZniYhILIFvAu0WKM+UybJ8STzJ846U
 4CSdkzNDSTNykGsS+S2mDReLhQoqjjzEnCv5am854Zd3AQV0gW1XYANu/0KDwQeCB2QbACON
 634M1BqzC8eXIRQPiaKxA+NdTrlpngrr6jRQQJKSIGxWC14A+A2frXAhKY1hARX3d1x6s+8W
 /Kqgr95q+ymfC2wB3R2gbonttrcd3apedrNYipsIw4Oz/sggGnaMBKQLuZpg04p+mp9RIDjM
 TMiw1IBbUz11rhOkWO5Tf90Qjp1zgjr1X4z0WDvHflqcvlABonFst6g55DeBex0TthgDg86t
 MJ44uqjesTMfryplW42zEObWAsqqOAmwthrQfUtQ0YbWJRUs4JkWVVxjIqLH5JJlOK1GlgKp
 ghMOjsoNBLbFidc3fV+kNrwNCqQzAPOy3ueDlbhiRQuAImxkyQCCAjtZcidntszuNMd7BUo+
 vDKahmj7dIU4sfar98Hv4IRY+tBnXKWg+kChPbHb3LLtBwB5v2ke+/3JwloOWxPJAYxpo7n5
 rMFFteqG4pYkrrTcmDxodC/BzBSHi0GW2F8LAV27Fp/rnnALb7OyyKT14j18OmvvUEG8XeH/
 K+IohfDfPvJXbnXYxJwwr9UZ9PLmR2arxfhv8rH1aV5s7bIIzjseLWNP7VObr2CD4hHnjyB3
 MSNQKDU/moLnrbLkMQrCKhLk8FIHaPjq6YOJKqjdQu9A==
X-Talos-CUID: =?us-ascii?q?9a23=3AagSTqGpaNZcZoO2yLbGcfDnmUd0mTm3j1Gz9GVC?=
 =?us-ascii?q?fM3p2T6aeVW+Xwbwxxg=3D=3D?=
X-Talos-MUID: 9a23:tl8SNAZKboADJ+BTiC/GjykyaZxU6uerLkc2k7A2p8u7Knkl
X-IronPort-Anti-Spam-Filtered: true
Received: from alln-l-core-03.cisco.com ([173.36.16.140])
  by alln-iport-7.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 31 Dec 2026 12:37:22 +0000
Received: from alln-opgw-4.cisco.com (alln-opgw-4.cisco.com [173.37.147.252])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by alln-l-core-03.cisco.com (Postfix) with ESMTPS id 9EFC618000429
	for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:37:22 +0000 (GMT)
X-CSE-ConnectionGUID: Stu/3WBsTg6PcC+8DnMb0w==
X-CSE-MsgGUID: JQAvPbF5Rg+fZuTFYMxIOg==
Authentication-Results: alln-opgw-4.cisco.com; dkim=pass (signature verified) header.i=@cisco.com
X-IronPort-AV: E=Sophos;i="6.29,138,1794873600"; 
   d="scan'208,217";a="96870931"
Received: from mail-eastus2azon11010064.outbound.protection.outlook.com (HELO BN1PR04CU002.outbound.protection.outlook.com) ([52.101.56.64])
  by alln-opgw-4.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 31 Dec 2026 12:37:22 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vzugt8aOGsZnP6+eRSYzlsMQHBLGoym6rdxPcXWKLRRD8trkfw2Q0ToRq6o2O+YyikBZWMBV2QoBpgjFS+lH32XA9VzDyEOeadkQEly9GzXhpikfZKW/NR+7O3CEpA6bWziOLP0LvRuKjd221joijncOyJikGxpVixWwCP9++c9yqf8m77oPvaGri42tDgDkUPw6IO4rz/nTMvAIe1v4anBa+mPZ0NyIVhResuB3lxyErz/T7fs1HVaas4SEaUxxvb6RslhDfbQL5/c7zukzKwyobpkm7JD+2/avGsPM0s07JEGjeRq4FyytU66GbcsrFlY6PYZw4kMp8IlUcf+qAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZkIkcqYt5HR9oueGnB+zYV1by1RihwKEhC0Cjf+wZNY=;
 b=NYudM8kAm+D+TqASFyu16ABLi9f0l9qHX7pFM3nIm2x6PbSgx69naD6HUSUdv5VUlmgnwPbTeeX5Q0X4Gn48qllotCNlAGs3HlRbzeo284rgql9VQlDsE0Lz0agaz/SzzzDKzdcA40PCRrF0dB+GEVGKkGYw60g8v9HUTvv39LD3/UNy1XuoMm/0lbml0ytxglpdlxYu7+ExLqj5BZHTXX+5HjZjH5wZ+AyqkYUzeIWQg4+sVr0mEn5H116kWs2XPEAkp7NCiMdcd5ZfpfYncw2n+eJF6U8uVXMPiLwwTgtua9wFUkcMPUQtmlUCnZLGEGKml84C3EIIIBM3xQA5aw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cisco.com; dmarc=pass action=none header.from=cisco.com;
 dkim=pass header.d=cisco.com; arc=none
Received: from PH0PR11MB5952.namprd11.prod.outlook.com (2603:10b6:510:147::7)
 by DS6PR11MB082551.namprd11.prod.outlook.com (2603:10b6:8:4c8::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 12:37:19 +0000
Received: from PH0PR11MB5952.namprd11.prod.outlook.com
 ([fe80::baf6:8034:a18e:56e1]) by PH0PR11MB5952.namprd11.prod.outlook.com
 ([fe80::baf6:8034:a18e:56e1%4]) with mapi id 15.21.0779.004; Thu, 31 Dec 2026
 12:37:19 +0000
From: "Hetvi Thakar -X (hthakar - E INFOCHIPS PRIVATE LIMITED at Cisco)"
	<hthakar@cisco.com>
To: "openembedded-devel@lists.openembedded.org"
	<openembedded-devel@lists.openembedded.org>
CC: "Deepak Rathore -X (deeratho - E INFOCHIPS PRIVATE LIMITED at Cisco)"
	<deeratho@cisco.com>, "Viral Chavda (vchavda)" <vchavda@cisco.com>
Subject: [meta-oe][blacksail][RFC] TSC exception request for Nmap 7.993
Thread-Topic: [meta-oe][blacksail][RFC] TSC exception request for Nmap 7.993
Thread-Index: AQHdmSMY74+byHDoW0KGAwsPJEDfLg==
Date: Thu, 31 Dec 2026 12:37:19 +0000
Message-ID: <PH0PR11MB59529C3A254DB87F111E78F3AD2FA@PH0PR11MB5952.namprd11.prod.outlook.com>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR11MB5952:EE_|DS6PR11MB082551:EE_
x-ms-office365-filtering-correlation-id: dbf6b3c4-0bbc-4c65-b738-08df673acf39
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|261223233116899003|366016|1800799024|23010399003|11063799006|56012099006|6133799003|38070700021|8096899003|18002099003|261021121427099003|261022075727099003|261026121527099003|261028144727099003|261026140227099003|261102123227099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info: bE1MLPuAntBnRNhIary+nCNbfnMku8tPMWIEnSrBFwLD9skwOyb7t1wGdb0AxPqj5YOLXoj24EWJgj+rhKboMSTMjsXS8z4EV0BeIY4ZjjkDEmfNpy/vqQeZAMRrAc6Ircdv9Lntw0XcO6X4rOl9NkAgP3xrrJSDLZEjy2l47GFxBsbxsHD22LZPXWeoNd4+XBMCOLyOKUPmewkBR//DyTmQcky3RGSxQLAQG/7wQT5s8aAG6UAvdHzDAZRvw3taqptn8waMALR0C2JWQawR7759E0CzqiVQBfpNbiSMgR27zNZwwSe2vB1K5HnA5PDANwABmYL1cD563CCh4Dq92O5/ZtrkbnMVWbrMCjac6vaO9q9Y0/RZqYTFk+7qkgTj/ZYC/Yok9qb1P4crBWM1uXzzdSgc6quc8NLwGHcE6UE72hIzJl8p2u5l5kKk3SgIeOS/ze1mW3Mjnr2M+cYa8lUe5MMwZem7rzua6gERs9hKtGzE+MJrdNeUwS2H01V3kBGbjpCsDrMw0sz5o77H63z2MXmHRfzN2pfxU53dz8nOB321YpctczKpfvsEREMC2LZwDBBJgpGGPNzJrmhIhG09W2NOtaEpUBc9H+qW3TjHickOV+m36+LAGBygKRDDVPOwBmrnZF0emuzh3pBGnbiTTA8thRUZUJmNGSzn7hcOKkXfhV2592Y6pK6PTKkF+Iu128QLnX/L8oycARmzUXHeeIYkKDrf73DfRYGCTyE=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB5952.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(366016)(1800799024)(23010399003)(11063799006)(56012099006)(6133799003)(38070700021)(8096899003)(18002099003)(261021121427099003)(261022075727099003)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?Windows-1252?Q?Abfk6sa/gwzQdXDPn+s33r2XeG4EtU++AoLM9nJxnXKA8mRjYxH2qi+w?=
 =?Windows-1252?Q?ZfyxGdDZl7nz5Xwu2pS0rqchscVkA5xD2yUds30fa6JDIeMb564ZPEk2?=
 =?Windows-1252?Q?PNeDrv7vPYAKxRh1bUBVCvMRFNuQSRpLMbYkuGfQhZOMq6YilWqYJCR9?=
 =?Windows-1252?Q?W6rUUpp8qYlToqHGb1iE02h/JORT4Q5xdpBArO5X23T4D3WY0IMbU3ON?=
 =?Windows-1252?Q?uARiWLPUrugpnDFBF2gsG2lAnHQJqmz4BywOr84qDMoVZ+7xzBvZwpdh?=
 =?Windows-1252?Q?/zRXkDHywdRdW9U2zAmWLYpJqKMaosDSn8LzEZBHIr3dHkVsxz33j40T?=
 =?Windows-1252?Q?TJZXfb4oXYcKtNdqWRHkxvCMY8uHf9jRfosprS0XH4ZuaaTR0/bgGO6M?=
 =?Windows-1252?Q?GCT/E6rgJaJtv0Cut8pqNXyPw2x/DU7r4i+pkxdBGdQwou5yKslhNJ/6?=
 =?Windows-1252?Q?Wnd13/zbrOhioXhRQF/KAK+J9a4GVvQyeqMVx/a/4hac5KLQp98Xgl2t?=
 =?Windows-1252?Q?b8fHcGVOf8EtdfTRb1P6hX8R/MZ+WzWDA4SooUpLyzcyP7xOqOJ0miW2?=
 =?Windows-1252?Q?HCnWNGEZrzQ1cO4x+S7Dfyj41Lsp/d7b0C8BeSp3ifhhfoSL72mvkCwM?=
 =?Windows-1252?Q?ur9L8tqm1WQxiXml29Cj3gKLCumEJF9GDTG8EnZgDLmCN8yi0TrRxNof?=
 =?Windows-1252?Q?F+JPgAv/chCB/E3baCazha7iltkQw95/6p9hEk097Mw9nYOsUCJTK8DV?=
 =?Windows-1252?Q?tr6ClawhXQq9FXa2gIAKtD7f+U8Rod8bkFY8onbinOdWI0Gy8kbJo4wT?=
 =?Windows-1252?Q?qChg0dZopr7JwAlCDI2cHohWAvoKSeoM6ACOvnhFkW7J+r8Q3Hlv+kGH?=
 =?Windows-1252?Q?t6ByUbL5fSjE0zrk5l6qXIlVaOxuAm71tyoqpikTDc0dUKJItjE2KDCH?=
 =?Windows-1252?Q?LQ8TuF40eCgBukEI6CG4gF9SgR3EGpuKwFjDBVpPlcjscqZ6O/yMmGvU?=
 =?Windows-1252?Q?gcu6ydD+b2OfF6mFRkKOeJ9iFFZrVrlat390n6+ynGoHyMgBoiO9lVG9?=
 =?Windows-1252?Q?Myutr1V3hiTUbo08u2JgkodcCFucSLADogazcC2YdI7kt0NWakvqyZ/a?=
 =?Windows-1252?Q?vblLOBPxXNQUWo1RZ9PJuX+xaoVgPM0hT7MgWZeZi/atLaCS8x/NuNn0?=
 =?Windows-1252?Q?CeBPaMTuk+RR5NN8VQE7VcjtNPcoB02bSvEL7F5eALrSL7ofMHmFzAfT?=
 =?Windows-1252?Q?dl7qFunj4sp5JYiGyWDBcqaGQOk3Zs9ydbKp2/gARgcN+2FQOUANJYMc?=
 =?Windows-1252?Q?FvrMcqBRICEow4s0afvzvwNu+qBZIqO+GHD8pk35S16q8SGzu25KewTO?=
 =?Windows-1252?Q?Gr4QmeCyypyj0/RbSje5XKApB8xCFuZHgvRY5sT5EcyNjAmBZgXrE7wr?=
 =?Windows-1252?Q?ASlAKexCWGPfRNBs1IenpvBrT8LN6Q7ZAmqs/8j0FigDnmdGvVfYGtpk?=
 =?Windows-1252?Q?iQpiFjExBi2d+WYjvitHmEDgJwBhN/x6AD2MMQBBW1NYjL5tsfdzdm5T?=
 =?Windows-1252?Q?L36sjRa+InwicmgaAw4FsihemzOxS/2C+/ulVCDzencoAMPuS0LEy87U?=
 =?Windows-1252?Q?fw7ODeT/Qwtr0H9dK49EnxQSiuOmgz1hUMmH4w3DMk86xxAmidmW+Nd8?=
 =?Windows-1252?Q?JLV8AhhjxoYKZwmWNtQCWqfNZrgz2aURjb6p++nOps5npbUUVnp3LCOB?=
 =?Windows-1252?Q?K5KHFI85l02vjX4THRyha6IGeUqimTma8bu62m6kLTFgovlQcnFUJGzV?=
 =?Windows-1252?Q?RPTgXCs3Y5P9reTg4vYGHUPHyNtnDGHCAwJy/hhIw2whwnV+20tHY3H4?=
 =?Windows-1252?Q?pXUd0wDt6EXvdg=3D=3D?=
Content-Type: multipart/alternative;
	boundary="_000_PH0PR11MB59529C3A254DB87F111E78F3AD2FAPH0PR11MB5952namp_"
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: AXVrWgqmNbRqob28HNWtIhGYAYHnnRYemNeEEIoKXbLi5Gng+TAwO/3RHise861p4pfP+h9UuQpzf/pgkfQW0L4Fl7/wxJiqRlzITtt6Vei02P5+0QjJDiVuqgg05FRn3X0VgQIwC5zlL3t4ESuVSt/2oBrUMr6CLuEb8J0oWrih0oNZJ/MvCMhjScTc1OVpFT18WmKDLP3Ie/+JDtwX6CjPOBkmYcrkV7ByFyaXKItuL1/oVcqU1j/GCF5oe8TbTQSUcEWwjax452TWgzAWZfSX/nSZK4QIBaJHlsfWXkpohiI4cRCrmfzK+SNoBMpxB37w25upcs3/3rCab0Zc+w==
X-OriginatorOrg: cisco.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5952.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dbf6b3c4-0bbc-4c65-b738-08df673acf39
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 12:37:19.1677
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5ae1af62-9505-4097-a69a-c1553ef7840e
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ThBIPYkpS/GJY7CI8Ldwv6lC1vJDkVxkg9jPFiEMeBGAk5qliAqXNsAId5+l+R2KfGvpo8MN/pdBFtJS8WP90g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB082551
X-Outbound-Client-TLS: ANONYMOUS;alln-opgw-4.cisco.com [173.37.147.252];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 173.37.147.252, alln-opgw-4.cisco.com
X-Outbound-Node: alln-l-core-03.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:37:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135206

--_000_PH0PR11MB59529C3A254DB87F111E78F3AD2FAPH0PR11MB5952namp_
Content-Type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable

Hi all,

I=92d like to ask whether we can upgrade Nmap from 7.99 to 7.993 on Blacksa=
il as a one-time stable exception.

The reason for the upgrade is the amount of security-sensitive code we woul=
d otherwise maintain on 7.99. We prepared a 15-commit backport series for 1=
8 CVEs. Several fixes needed manual adaptation because the upstream changes=
 build on a newer parallel DNS resolver and newer NSE code. During review, =
we had to add resolver and question validation to the DNS lifetime backport=
 and bring in AFP encoding changes alongside the exponent fix. Those adapta=
tions leave Blacksail responsible for maintaining and validating its own ve=
rsions of those paths.

Nmap 7.993 brings in the integrated upstream fixes for all 18 CVEs. It also=
 corrects the 7.992 regression that stopped most NSE version scripts from r=
unning. I reproduced six Lua errors on stock 7.992 and verified that the sa=
me version-detection test passed on 7.993. The proposed series is a direct =
upgrade based on master commit e0bad6201345, followed by one DNS follow-up =
for deferred queue cleanup and a hang reproduced when all resolvers disconn=
ect. CVE coverage =B7 Nmap issue #3557

The upgrade also brings in new NSE scripts, including DICOM scripts, and th=
e recipe has no approved stable-release version pattern. That is why I=92m =
requesting a TSC exception for this specific upgrade. Yocto stable branch p=
olicy

On Blacksail qemux86-64, the patch task, full package build, and all five D=
NS regressions passed in both default and SSL-enabled configurations. The S=
SL package passed NSE version detection and authenticated to a DHX2-only Ne=
tatalk server in six of six trials using the OpenSSL 4.0.4 legacy provider.=
 The additional DHCAST128 check listed shares in five of six trials.

Ankur, would you be willing to sponsor this exception for TSC consideration=
? I=92d welcome feedback on whether reducing the downstream security backpo=
rt burden justifies the wider release change.

Thanks,
Hetvi

--_000_PH0PR11MB59529C3A254DB87F111E78F3AD2FAPH0PR11MB5952namp_
Content-Type: text/html; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3DWindows-1=
252">
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Hi all,</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
I=92d like to ask whether we can upgrade Nmap from 7.99 to 7.993 on Blacksa=
il as a one-time stable exception.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
The reason for the upgrade is the amount of security-sensitive code we woul=
d otherwise maintain on 7.99. We prepared a 15-commit backport series for 1=
8 CVEs. Several fixes needed manual adaptation because the upstream changes=
 build on a newer parallel DNS resolver
 and newer NSE code. During review, we had to add resolver and question val=
idation to the DNS lifetime backport and bring in AFP encoding changes alon=
gside the exponent fix. Those adaptations leave Blacksail responsible for m=
aintaining and validating its own
 versions of those paths.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Nmap 7.993 brings in the integrated upstream fixes for all 18 CVEs. It also=
 corrects the 7.992 regression that stopped most NSE version scripts from r=
unning. I reproduced six Lua errors on stock 7.992 and verified that the sa=
me version-detection test passed
 on 7.993. The proposed series is a direct upgrade based on master commit e=
0bad6201345, followed by one DNS follow-up for deferred queue cleanup and a=
 hang reproduced when all resolvers disconnect. CVE coverage =B7 Nmap issue=
 #3557</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
The upgrade also brings in new NSE scripts, including DICOM scripts, and th=
e recipe has no approved stable-release version pattern. That is why I=92m =
requesting a TSC exception for this specific upgrade. Yocto stable branch p=
olicy</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
On Blacksail qemux86-64, the patch task, full package build, and all five D=
NS regressions passed in both default and SSL-enabled configurations. The S=
SL package passed NSE version detection and authenticated to a DHX2-only Ne=
tatalk server in six of six trials
 using the OpenSSL 4.0.4 legacy provider. The additional DHCAST128 check li=
sted shares in five of six trials.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Ankur, would you be willing to sponsor this exception for TSC consideration=
? I=92d welcome feedback on whether reducing the downstream security backpo=
rt burden justifies the wider release change.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Thanks,</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Hetvi</div>
</body>
</html>

--_000_PH0PR11MB59529C3A254DB87F111E78F3AD2FAPH0PR11MB5952namp_--
