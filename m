Received: from rcdn-iport-6.cisco.com (rcdn-iport-6.cisco.com [173.37.86.77])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6802.1798016311647687999
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 00:58:31 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=bm+Ekyaz;
 spf=pass (domain: cisco.com, ip: 173.37.86.77, mailfrom: cvirendr@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=5914; q=dns/txt;
  s=iport01; t=1798016311; x=1799225911;
  h=from:to:subject:date:message-id:references:in-reply-to:
   mime-version;
  bh=KcdZzjFeLT8rZVjLCum+/PY7o5uZyqC8kr2guqddzRA=;
  b=bm+Ekyaz22//jw+ifEaXFyaC7DzsTUyOnrPk1PyIiNklPdL/94iGdRc3
   0JK4pfTm0kf+FPCaobCXjDI2e5K7aMSfaZkqItasZoWLYQDfo8nutY/rL
   U7/ogyW4u5BAb19x7JIkkNJmWC17/jiuYMlT4kkN5hV8MRFER/hDuyZvs
   NfH5Foq8uttRZGM3/mI8x/yl3KwJvS2eMAdHFjek8JegNX0nZOppzNXI6
   YfCceIC0oiPUpMzeM9b1bm/oVpn9KnEOkRD1lgRdcmK11LAlz1+B9muuc
   mgiyddxojtC6kkWkln17IKzeoyYfSW6wwwWOf9Vq9PwPv+nkmDzfPD9d2
   g==;
X-CSE-ConnectionGUID: plCbvyXMRRyEdnZ/kUP4Tg==
X-CSE-MsgGUID: K5PJYYyNQBG4yqGItQNB4g==
X-IPAS-Result: =?us-ascii?q?A0D8AgCujCtr/43/Ja1agS6BK4E9ATBTFnMCgRESGi+IJ?=
 =?us-ascii?q?QOFK4ZZgiEDnimBdAoLAQEBDQIhAQ4UBAEBhQUCjigCJjQJDgECBgUBAQEBA?=
 =?us-ascii?q?QoBAQUBAQECAQcFgQ4Thk8NkBIBAQEBAwERFSQBJhcCAQgRBAEBLycKHQgCB?=
 =?us-ascii?q?BMIGoJhgh0WQQMBAg6xK3MCih14gQEzgQGDKQFDQdwEAQsUAYE4hUKDIQEBK?=
 =?us-ascii?q?4E2gl+BJBgBhQAnGxuBcoFXgSiBQj6CYQEDgSUhGoQUgjAEgiJ6EhuCOowJA?=
 =?us-ascii?q?QGBRYosUnIiAyYzLAFVExcLBwWBJUMDKi8tI0sFLR2BIzsXER5YGwYFEiAqQ?=
 =?us-ascii?q?ENbgRKBA1uBKyZeAh9ELRWBdQKCUIEjXQIBRkEOB0VTCRYPPgUSRyQiCBIJA?=
 =?us-ascii?q?RMaLAqBGjU8CSY/FQxbDAsaBRlHCAILAgxxKBEQEx0cJC8FFyY8GweBDCccG?=
 =?us-ascii?q?hYOAiUGEx8LgQIYBQdmBxUnFhJ3PRQjFRkDBIE1BZRlB16CMXFhLSwELIFjl?=
 =?us-ascii?q?BR0jh6OYJUZCiiDe4wmjUCIMheqc5kII41olgWFDwIEAgQFAhEBAQaBaDyBW?=
 =?us-ascii?q?XAVgm4BATIJShkPjmCDRMdXegIBATkBAQcCBw4DC4FokACCAAEB?=
IronPort-PHdr: A9a23:KON/nxS8ToGn4Un6z47jiXZTa9pso47LVj580XJvo6hFfqLm+IztI
 wmGo/5sl1TOG47c7qEMh+nXtvX4UHcbqdaasX8EeYBRTRJNl8gMngIhDcLEQU32JfLndWo7S
 exJVURu+DewNk09JQ==
IronPort-Data: A9a23:3qdej6NBeMiehervrR3/lsFynXyQoLVcMsEvi/4bfWQNrUoj3zwOz
 jMcXW2EPa6LZ2HxKt0gPI+1phwOuMSHxtFrSXM5pCpnJ55oRWUpJjg4wmPYZX76whjrFRo/h
 ykmQoCeap1yFjmM/ErF3oHJ9RFUzbuPSqf3FNnKMyVwQR4MYCo6gHqPocZh6mJTqYb/WVLlV
 e/a+ZWFZgb/gWUsawr41orawP9RlKWq0N8nlgRWicBj5Df2i3QTBZQDEqC9R1OQapVUBOOzW
 9HYx7i/+G7Dlz91Yj9yuu+mGqGiaue60Tmm0hK6aYD76vRxjnBaPpIACRYpQRw/ZwNlMDxG4
 I4lWZSYEW/FN0BX8QgXe0Ew/ypWZcWq9FJbSJSymZT78qHIT5fj6+1qJ0soLL09wNxmLG1Ix
 7sbFQhRUh/W0opawJrjIgVtrt4oIM+uOMYUvWttiGmFS/0nWpvEBa7N4Le03h9p2ZsIRqmYP
 ZdEL2MzNXwsYDUXUrsTIJkgnf2lgHXlWzZZs1mS46Ew5gA/ySQsjeiya4OMJYziqcN9vRugh
 FP37kLAKD5GJcWw6Ca81Fjwibqa9c/8cMdIfFGizdZtmFCVy2kZBREaWFf+rfSnh0qWX9NEN
 1dS/TIjq6U3/kGnQtTxGRqirxa5UgU0QdFcFag+rQqK0KeRu1rfDWkfRTkHY9sj3CMreQEXO
 payt4qBLRRksaaeTjSW8bL8kN94EXF9wbMqDcPccTY43g==
IronPort-HdrOrdr: A9a23:8DvpAa3c43VMMyTxnaShxAqjBbtxeYIsimQD101hICG9Lfbo9P
 xGzc566farslcssSkb6K+90cm7LU80hqQFn7X5XI3SEDUO11HYV72KgbGSpwEIXheOitK1tp
 0QPJSWaueAd2SS5PySiGLXYrRQpeVvsprY+Ns2pE0dKz2CHpsQlzuRfTzra3GeKjM2YqYRJd
 633OYCjTymfngcc8S8AVc4f8Wrnbf2vaOjSyQrQzo85iezrR7A0tPHOind8gYVUjtJz7tnym
 7Yjgz/6JyktvGw2jXc22XQ45k+oqqu9jJEPqOxo/lQDg+pphejZYxnVbHHlisyuvuT5FEjl8
 SJiws8PuxogkmhPl2dkF/I4U3NwTwu43jtxRuzmn34u/H0Qzo8Fo5omZ9ZSB3E8EAt1esMk5
 6jnljp9aa/Pymw2BgV1OK4EC2CUXDE50bKpNRjykC3l7FuMYO547ZvpH+9W61wbR4SoLpXYN
 WGSvuspcp+QBe9c23TuHVpzZiHW3Q+GQrDf2050/bliAS/WBtCvhYlLAt1pAZbyHowJqM0lN
 jsI+BmkqpDQdQRar84DOAdQdGvAmiIWh7UNnmOSG6XX53vFki94qIf2o9FrN2CadgN1t8/iZ
 7BWFRXuSo7fF/vE9SH2NlO/grWSGuwUDzxwoUGjqIJ94HUVf7uK2mOWVoum8yvr7EWBdDaQe
 +6PNZTD+X4JWXjFI5V10n1WoVUK3MZTMoJ0+xLEW6ms4bOMMnnp+bbePHcKP7kFislQHr2Bj
 8ZUD36NKx7nzaWs7/D8W/ssl/WCzjCFMhLYdrnFsAouf0wCrE=
X-Talos-CUID: 9a23:EQGfSW1uobpMokGWnDmkHrxfAsQOeGPM/FLqGV6VBWBbD76ocQOs9/Yx
X-Talos-MUID: 9a23:ZDwMeAhAbGweYdTHLqxUdcMpF5pQwZWfGWY0u7paqtCrFDBJHR3Bg2Hi
X-IronPort-Anti-Spam-Filtered: true
Received: from rcdn-l-core-04.cisco.com ([173.37.255.141])
  by rcdn-iport-6.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 23 Dec 2026 08:58:30 +0000
Received: from rcdn-opgw-1.cisco.com (rcdn-opgw-1.cisco.com [72.163.7.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-04.cisco.com (Postfix) with ESMTPS id 73A2818000189
	for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 08:58:30 +0000 (GMT)
X-CSE-ConnectionGUID: UnzbQbOsS0OywX0SDqImSA==
X-CSE-MsgGUID: ElXWRZtOT1yOmN7l+ydXJA==
Authentication-Results: rcdn-opgw-1.cisco.com; dkim=pass (signature verified) header.i=@cisco.com
X-IronPort-AV: E=Sophos;i="6.29,122,1794873600"; 
   d="scan'208,217";a="79449097"
Received: from mail-eastusazon11012061.outbound.protection.outlook.com (HELO BL0PR03CU003.outbound.protection.outlook.com) ([52.101.53.61])
  by rcdn-opgw-1.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 23 Dec 2026 08:58:30 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hf7xEpzLqFpufc7o5yZI6O/xtUdSirKtwDLsLy2SulNd5ehCqsgEeC1i4J/jJYMT0ibl2IW5bk0pOnsFRssU82zBpNl6JYc6hrxUiVTlQ3L6ttXPo7/3xbVpcQLKUoAO/ZJpPArcw+LYyLO2Z84leQeinVMyfLqABk2/KyjR1hcJcRCeJohbd8X307EPqq76kfGz1ShHxgX+GvGBVQ0uEKfGf8p+ECO6m14Nzaws1EcftwE1Roh0TwVRRRSbJPgBxhPr+AX2ALbISSTHCUhQm5Sgnf3dAr4u+ue1eK2lq1kmWlT7mDNb+pP1c4H6NSc0y1lFo/2/YSUz1bPlS7iJJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KcdZzjFeLT8rZVjLCum+/PY7o5uZyqC8kr2guqddzRA=;
 b=YGBzme5SJo2Snu+DAqbgy9Hw9qp/Ut8kbXO1qF9LcdZaWk/tgZ01l9VgD6fptGDpbwtNLXWd+XRc3uNhHP/+YZWovXqhcxr76xiT5KUsk892sVv0g4x/W6dnykCITQe4aHAY9XAc0brOXzt0lPmOsfemBMTxAtcQamcLHvM41RZUEgwSBoYf8oTK8ME3e1ymawVfpi7QvHU6Cjvio48Uzz1G90jeqlof/qqgpA0hMokkyw9zTjurWnZIrXyhn6STe0k6Q7jdcMymJ72tJ6+bUWRcMVA0Vk4z+Lm0QW54ITkhw1uPpbR9nHA2vo1Q0085CsC2aWdmKOPxOJBBwBgy0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cisco.com; dmarc=pass action=none header.from=cisco.com;
 dkim=pass header.d=cisco.com; arc=none
Received: from BL1PR11MB5511.namprd11.prod.outlook.com (2603:10b6:208:317::7)
 by CO1PR11MB4834.namprd11.prod.outlook.com (2603:10b6:303:90::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 08:58:27 +0000
Received: from BL1PR11MB5511.namprd11.prod.outlook.com
 ([fe80::a993:90c:1eeb:cbd]) by BL1PR11MB5511.namprd11.prod.outlook.com
 ([fe80::a993:90c:1eeb:cbd%4]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 08:58:26 +0000
From: "Chauhan Virendrasinh -X (cvirendr - E INFOCHIPS PRIVATE LIMITED at
 Cisco)" <cvirendr@cisco.com>
To: "openembedded-devel@lists.openembedded.org"
	<openembedded-devel@lists.openembedded.org>, "Chauhan Virendrasinh -X
 (cvirendr - E INFOCHIPS PRIVATE LIMITED at Cisco)" <cvirendr@cisco.com>
Subject: Re: [oe] [Internal Review][meta-oe][wrynose][PATCH 2/2]
 python3-django: upgrade 5.2.19 -> 5.2.20
Thread-Topic: [oe] [Internal Review][meta-oe][wrynose][PATCH 2/2]
 python3-django: upgrade 5.2.19 -> 5.2.20
Thread-Index: AQHdkrLQ+CdhhoowOECcGqBDR9Buf7dqUftj
Date: Wed, 23 Dec 2026 08:58:26 +0000
Message-ID: <BL1PR11MB5511F150BBA3C09D8CA88FC4D327A@BL1PR11MB5511.namprd11.prod.outlook.com>
References: <20261223075358.1416750-1-cvirendr@cisco.com>
 <18F3D2CA1A59802A.1469984@lists.openembedded.org>
In-Reply-To: <18F3D2CA1A59802A.1469984@lists.openembedded.org>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1PR11MB5511:EE_|CO1PR11MB4834:EE_
x-ms-office365-filtering-correlation-id: 97d1123d-345e-4167-a235-08df60d2e859
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|56012099006|4143699003|11063799006|6133799003|8096899003|13003099007|38070700021|22082099003|18002099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info: BwQwWZo5jKSlHTpA9ny8+Za35Qdp3oBjJfixFRpXi55F9eo/KPj79OnPAWPwv2WQMx/S2DPCdremg8cbednKribEqrvqOUKdNWjm5Buz4jkkbhO/4DT5QEGzgVc7LdV9EgVXg+lUHMLV7dx+RtwdJUpGJ/u79z5dURql1YDuShEx2wJTjajJsmAkn9RpFT5OFVg4kkAIfb4p6KGONuchUTwt79AtTylZhNEc9Xtbx5rE6vI2gODAMhsN7z2bw31Mdcz3dFwnWyQF4dq0EQjqd8Twpv27qX5WjYXJZx0oR+7tqgxi3Z7GWcsc7qim7I6FPwZl6AcOIlD13QmmkMAaoxJdo3273oU/vD75upogIt06tFTaTJIkiOWh4TvVElBkZ4iQ92DR54x39/K9fKlqNDTfVbKpZcUO5z/6lQbEk4oXM7A221j2856vYJXdJYE666g//oGU1971s9tS/Sa6yzKsy1Vw9sP7NKr9BwSYXP93ne4Voxl6soU2DRb7m6h6/4p8/xJrphCpmvwxMZrF8sYVXfvjXDsz17WjJuLl5fiZjVNl8pPZtEgk3GPESlWuz4Wi0KETo/+XfSfcoowfO6yDPTaOUcQ/umJIaDR5jB+PKIWHC6rMHwM/QYu9QNVxuaewrxV9P2fBwqvWG7za5Kn0mm1OI9JU6wRf7uXMBJor5+01GWGrZStMvxH4n30R
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR11MB5511.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(56012099006)(4143699003)(11063799006)(6133799003)(8096899003)(13003099007)(38070700021)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?7C+45cZbmgCTJEwyT2Oc/+63t4S5gsbCPWGWXGowBG0v49YhcaSzCJ2OeXxk?=
 =?us-ascii?Q?GB9ujkXoL9ELrqtYl8iDAkaBm34XB0TmTgAAKdEmmZyT1mkoft0n2W2FOCCB?=
 =?us-ascii?Q?H+7RPrGSii0F7jqXlTjf0yUPFMY2XaC0hSmzYvQp14RqRlOLL317sPgkM+x+?=
 =?us-ascii?Q?NzgK2CYQnwshyER129FM/EPYgwMp/4UJHwIovI4eOCx/tDdAxQ+smHoNtCOS?=
 =?us-ascii?Q?Jipb3EXjTPBMHYg2Oh6Dc1sexRdI0BPe0MMfmGM4xgWXYpiDz9wnBX6V9A2K?=
 =?us-ascii?Q?q3MewdYdPlTZJkSXt7xJvWHyXay9q/mhGC6AYyrR52LvQyGurFOCMRNrH0Bg?=
 =?us-ascii?Q?kOPao8xtXqeygn3bI8PaLLw7wsXm0ok52a7BbLmbkZ5WObaIVB90xXGVlHmA?=
 =?us-ascii?Q?tKQAUEHXiyUbYrbAvYxkqV/2IjsYvALJxh1alltXOuaHXj9nY9nIwAftp+hd?=
 =?us-ascii?Q?+TxLEomNSwbEbR5OVrEskn73s6S9unbpQ2r8wPZza12uBeJuwS0q1yfEzh7f?=
 =?us-ascii?Q?TRabELt2I3omUJO/PJOBi2BpiO6inZkSVXD76NmyAi2dppl9nKugsujm/ZN2?=
 =?us-ascii?Q?4WkstPTf9tWW7/Gah+GxsrCd03H2LVL7XMelIajqTLi+1GspQ00hNecmbJfG?=
 =?us-ascii?Q?hpnQTy4JTZSafVCJsIJQgtmtoHliJXniZAvHWx9vmKkwmCMfYFG1mXGaPJ8g?=
 =?us-ascii?Q?yr5aA5Mo8EjvHU+aOdvjz7CO5RF5sj+4KqWj30Dh2CdgBkbxHpdMCUlxp7On?=
 =?us-ascii?Q?5/0m4ymhLNtAnsHTxo4+8rWeUH2VnGZekHDAekGTsUdF8hpnCbMVnr9BEczA?=
 =?us-ascii?Q?QZvuRIaD7+GdpDqDz2tk9rTQnD7oixMBM9yuxNeoHCLGbuQq5vD6/lFzLQAd?=
 =?us-ascii?Q?BCNKJh1j+vuta49DyxNQul6Wd6YdsJ/JhrJw7wfFxKiYQ2Tctr63vKKeH2g6?=
 =?us-ascii?Q?P+ShBsr9Tb7lgZ9sWGVicGvhv7SxDgPbFY1ylAikzUJg7EiiBWZkkkkDap9G?=
 =?us-ascii?Q?mOCGxUp2HJdyF+9n3DuOnuiaHein2ugMZq6ZZRYybbPi1r+soWLsyBIK7kY3?=
 =?us-ascii?Q?wzMBR85xkepnV8xl0VtDRGdly2VVnTyIM4CTWynFvXAHM/ntGn9XHYCoata4?=
 =?us-ascii?Q?OVRkZr33bwAqULlAXWsjncSIKE+y9QJjHxmo5zhpig019kWcb3XGb5ns94bs?=
 =?us-ascii?Q?634rxyuv8nDJIWI0kV2H2OV3B20sOovgjvE4zgrvV47z41G2m44SPK+E3T8I?=
 =?us-ascii?Q?ZaAEKj/KImnBSJ+6vg9E2HSZ4+xk+1N4IhDKDo37/BfuWU1z+J/qPwfn/Qwp?=
 =?us-ascii?Q?+/CxGjPg4/i19i5rPGL4tDU4+cOKoHowfGfI19+m+ZlCxbJ2zNDWowks7Wxi?=
 =?us-ascii?Q?OADHH7ybSsIMtnLJdW+xWKidnp0qJEiAfpbf4L99SUoP3CSV08ru1gyIBrsC?=
 =?us-ascii?Q?OiGf1sHZ2dcJiBRYVrfResreXTQKNyuH8iqPw0MH6SEBozt3kJw8p2yuLI3+?=
 =?us-ascii?Q?3EM80BAIIkIOEEesx/l8uQ/dPCwzOfimo9F01Z5Xw8r76hW6NxkF6zWsa7sH?=
 =?us-ascii?Q?JV9BRIJsk6QP8fT+lAT7oQI0BJfg9bg9gyHo3deXtQrNVDrKprQnMQgTGjlv?=
 =?us-ascii?Q?ctZc2w1KBnGYuO9487skoUpld+KFRt6aOBQZtWePvmqvC/D2jcliycAPmQrB?=
 =?us-ascii?Q?Lk7EkXFpkwueMPEE6zGmNEIlzlBSrdaB3Z+0TjyAzxW1yEl6KLaXOG3CnfuL?=
 =?us-ascii?Q?4rBrt2rcgA=3D=3D?=
Content-Type: multipart/alternative;
	boundary="_000_BL1PR11MB5511F150BBA3C09D8CA88FC4D327ABL1PR11MB5511namp_"
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: XZy9HH2sbBoXEbvTcBZs0UGu2anzsT/0KYTmvgMWnYuMfo/ws/pymhUamH35BVnqWAuHLZMVRcS18B9qFtp92DBHAppespIjFyfMp1QGdPFpNDtb4IzqXOi7mDZjufGASg0/Ub0nMgZF6Eoo2Gi+UWV0YFee1uPOyRMD4KG+Eg00fTeMt7bm2sycD7uZ0GGjelsNaj6XYiP/IhWiSGUbN10jlBkx9XhLaqw+X2J9/ViLZXuDqcqj2/epeLA+7rbOrCLH2/vQNKD//8hQFfsNZ+uRDZYdxXhBkVIceChhLZ6PaIPk5L+j/UEJydn4PynZs12LF/Mz2cVyAoDTcS9jWg==
X-OriginatorOrg: cisco.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1PR11MB5511.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 97d1123d-345e-4167-a235-08df60d2e859
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 08:58:26.7466
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5ae1af62-9505-4097-a69a-c1553ef7840e
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 96cnjZipELTviDCzoX5PBRV3EvOY4mZnXiHjVVLXBhlRVlFRqCdGeXN3NdVu19grjdFBiz3E6yU6Ir2PKrgORw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4834
X-Outbound-Client-TLS: ANONYMOUS;rcdn-opgw-1.cisco.com [72.163.7.162];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 72.163.7.162, rcdn-opgw-1.cisco.com
X-Outbound-Node: rcdn-l-core-04.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 08:58:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134966

--_000_BL1PR11MB5511F150BBA3C09D8CA88FC4D327ABL1PR11MB5511namp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Kindly ignore this series .
________________________________
From: Virendrasinh Chauhan via openembedded-devel <cvirendr=3Dcisco.com@lis=
ts.openembedded.org>
Sent: 23 December 2026 13:23
To: openembedded-devel@lists.openembedded.org <openembedded-devel@lists.ope=
nembedded.org>
Subject: [oe] [Internal Review][meta-oe][wrynose][PATCH 2/2] python3-django=
: upgrade 5.2.19 -> 5.2.20

Changes:
- Fix CVE-2026-132092, SQL injection in range and in lookups.
- Fix CVE-2026-132809, heap buffer overflow in OGRGeometry.wkb.
- Fix CVE-2026-119642, admin data exposure via the pk alias.
- Fix CVE-2026-115868, XSS in truncatechars_html.
- Fix CVE-2026-124827, server-side file writes via RasterField.
- Fix CVE-2026-125673, cache poisoning via request path dot segments.
- Fix CVE-2026-127929, admin data exposure via reverse relations.

Changelog:
https://docs.djangoproject.com/en/6.1/releases/5.2.20/

Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
---
 .../{python3-django_5.2.19.bb =3D> python3-django_5.2.20.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-django_5.2.19.bb =3D> =
python3-django_5.2.20.bb} (70%)

diff --git a/meta-python/recipes-devtools/python/python3-django_5.2.19.bb b=
/meta-python/recipes-devtools/python/python3-django_5.2.20.bb
similarity index 70%
rename from meta-python/recipes-devtools/python/python3-django_5.2.19.bb
rename to meta-python/recipes-devtools/python/python3-django_5.2.20.bb
index 46c1cca1fa..b1c0828101 100644
--- a/meta-python/recipes-devtools/python/python3-django_5.2.19.bb
+++ b/meta-python/recipes-devtools/python/python3-django_5.2.20.bb
@@ -3,4 +3,4 @@ inherit python_setuptools_build_meta

 SRC_URI +=3D "file://0001-fix-test_msgfmt_error_including_non_ascii-test.p=
atch \
             file://0001-pyproject-lower-setuptools-requirement.patch"
-SRC_URI[sha256sum] =3D "ad03d8abc51dbff95ebf34b27123cf0c26a3b62db7ba0cd520=
783686362533d1"
+SRC_URI[sha256sum] =3D "37a2895b4039ad388ffc8fb62603aba497b0c2fe884eb40ead=
3e8ad7a3ccad57"
--
2.44.1


--_000_BL1PR11MB5511F150BBA3C09D8CA88FC4D327ABL1PR11MB5511namp_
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
Kindly ignore this series .</div>
<div id=3D"appendonsend"></div>
<hr style=3D"display:inline-block;width:98%" tabindex=3D"-1">
<div id=3D"divRplyFwdMsg" dir=3D"ltr"><font face=3D"Calibri, sans-serif" st=
yle=3D"font-size:11pt" color=3D"#000000"><b>From:</b> Virendrasinh Chauhan =
via openembedded-devel &lt;cvirendr=3Dcisco.com@lists.openembedded.org&gt;<=
br>
<b>Sent:</b> 23 December 2026 13:23<br>
<b>To:</b> openembedded-devel@lists.openembedded.org &lt;openembedded-devel=
@lists.openembedded.org&gt;<br>
<b>Subject:</b> [oe] [Internal Review][meta-oe][wrynose][PATCH 2/2] python3=
-django: upgrade 5.2.19 -&gt; 5.2.20</font>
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
<a href=3D"https://docs.djangoproject.com/en/6.1/releases/5.2.20/">https://=
docs.djangoproject.com/en/6.1/releases/5.2.20/</a><br>
<br>
Signed-off-by: Virendrasinh Chauhan &lt;cvirendr@cisco.com&gt;<br>
---<br>
&nbsp;.../{python3-django_5.2.19.bb =3D&gt; python3-django_5.2.20.bb}&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp; | 2 +-<br>
&nbsp;1 file changed, 1 insertion(+), 1 deletion(-)<br>
&nbsp;rename meta-python/recipes-devtools/python/{python3-django_5.2.19.bb =
=3D&gt; python3-django_5.2.20.bb} (70%)<br>
<br>
diff --git a/meta-python/recipes-devtools/python/python3-django_5.2.19.bb b=
/meta-python/recipes-devtools/python/python3-django_5.2.20.bb<br>
similarity index 70%<br>
rename from meta-python/recipes-devtools/python/python3-django_5.2.19.bb<br=
>
rename to meta-python/recipes-devtools/python/python3-django_5.2.20.bb<br>
index 46c1cca1fa..b1c0828101 100644<br>
--- a/meta-python/recipes-devtools/python/python3-django_5.2.19.bb<br>
+++ b/meta-python/recipes-devtools/python/python3-django_5.2.20.bb<br>
@@ -3,4 +3,4 @@ inherit python_setuptools_build_meta<br>
&nbsp;<br>
&nbsp;SRC_URI +=3D &quot;<a href=3D""></a>file://0001-fix-test_msgfmt_error=
_including_non_ascii-test.patch \<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <a=
 href=3D"file://0001-pyproject-lower-setuptools-requirement.patch&quot;">
file://0001-pyproject-lower-setuptools-requirement.patch&quot;</a><br>
-SRC_URI[sha256sum] =3D &quot;ad03d8abc51dbff95ebf34b27123cf0c26a3b62db7ba0=
cd520783686362533d1&quot;<br>
+SRC_URI[sha256sum] =3D &quot;37a2895b4039ad388ffc8fb62603aba497b0c2fe884eb=
40ead3e8ad7a3ccad57&quot;<br>
-- <br>
2.44.1<br>
<br>
</div>
</span></font></div>
</body>
</html>

--_000_BL1PR11MB5511F150BBA3C09D8CA88FC4D327ABL1PR11MB5511namp_--
