Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7211.1796975391785088286
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 23:49:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=Dy/xFFFD;
 spf=pass (domain: siemens.com, ip: 52.101.72.44, mailfrom: peter.marko@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=McfceK57tWIQG1iCgNr0K8xTxCLknuFFTvVMv4JA5kKnOOB472T1c5u6y+nC4EFw+M1xbBsPO5I7Rrp8SocfUeJbJ01K3v/daqD80WUCxzFMeJoHaOw+5xEVhg9WBqDkJlXz866t2Qxs268R97n8qAurW8pEeXv7EZ26sxI9vjYs5wm6VMkkoLiIKVbNfBUpnFLSSKduQKAze71orKVaNURO13tBxbn5hWoKH3LJ0hY0v7zfvBNrB0xTb5gLfBzaEGDEFmVVz/dcpvquhLr9exiTGDtRrRtsc+aD4s2mqS5zJ+0933Kj1uXNPoAkVESQVpBQpq0BdPsEW5pa44nqag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GZeA9olraU9NiOJZ44wdRzthhnhvSl88+4DpbUsmf8I=;
 b=mvddC+0towRPv2biIEjDTjpZh9dHLSB6lL5dZJRZICRVAS+rdIvmINz2C/CrO+augcLUvig44Gutrr344jTyNogigzXeb52A2Pu7l0nP+S6L6jbgEQ3faIAB7IK2IBLHbVoKq7kTsrBIPM8G76VM+PZ66GgB32FM8VibeMJ3T7mPl+1Wtuk16/jd3v26JP9fDOvjErViH90EMEQ3iSm5lYlwKaPHu1Ej8aUAJ9EUDf1EcituhH+NoK0enZxZ3GwTPymmSYdZvF/et5r3Ssfl/7Fh8XsnG4LpttPVP3bB23KVvcZAbQ0JC/3YjNjo6ZEjdXTicggfi72RKQal65bo2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GZeA9olraU9NiOJZ44wdRzthhnhvSl88+4DpbUsmf8I=;
 b=Dy/xFFFD1EvHnqfWwVgUzqUKXnStcOZdSFKCEYOitJgjXf3kg/ciLt1em1gICqw7+LapR4+7DwBLTX+iA+qH2bP//b8xWarzPPd0VgGW2BeVYZrozhol6491dRKsaPJOcrxdvTKET959rRjbD4sNk6PN91gMMUSjw7YLZ7w+tXyZgMFr9MTEo540vFsLhAZYvJ60qWT3sRd3PHzEguyOZYO8aYsg5/aegiPDVwJLFrqKjdwhjEWHE0gUN1nns2gzgWBPmVIYFGbiB317M6c+MxBL7M1O0U9BsNSHsbUxQ+W8gVPx70Pnbphyf03vcnG0k7nZqfJvHFWMlTg+r7F3kg==
Received: from AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:420::16)
 by PAXPR10MB5358.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec
 2026 07:49:48 +0000
Received: from AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a905:57e5:8858:d008]) by AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a905:57e5:8858:d008%6]) with mapi id 15.21.0731.000; Fri, 11 Dec 2026
 07:49:47 +0000
From: "Marko, Peter" <Peter.Marko@siemens.com>
To: "raj.khem@gmail.com" <raj.khem@gmail.com>,
	"openembedded-devel@lists.openembedded.org"
	<openembedded-devel@lists.openembedded.org>
CC: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: RE: [oe] [meta-webserver][PATCH 2/2] nginx: Upgrade 1.30.8 -> 1.30.9
Thread-Topic: [oe] [meta-webserver][PATCH 2/2] nginx: Upgrade 1.30.8 -> 1.30.9
Thread-Index: AQHdiUJEqOvR/a7K5029YDzk2gacHrdXdW9g
Date: Fri, 11 Dec 2026 07:49:47 +0000
Message-ID: <AS8PR10MB507393AC5D73B20209D83D71FD532@AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM>
References: <20261211073341.2956120-1-khem.raj@oss.qualcomm.com>
 <20261211073341.2956120-3-khem.raj@oss.qualcomm.com>
In-Reply-To: <20261211073341.2956120-3-khem.raj@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_ActionId=bdfaba05-8e78-4790-a488-032f3786665d;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_ContentBits=0;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Enabled=true;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Method=Standard;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Name=restricted;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_SetDate=2026-12-11T07:48:14Z;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_SiteId=38ae3bcd-9579-4fd4-adda-b42e1495d55a;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Tag=10,
 3, 0, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-traffictypediagnostic: AS8PR10MB5073:EE_|PAXPR10MB5358:EE_
x-ms-publictraffictype: Email
client-request-id: 7eda0654-449d-4dc1-8b33-2eb4c966d570
request-id: 6dcfc9d4-f30e-41a0-d223-08df575b5460
x-ms-office365-filtering-correlation-id: 6dcfc9d4-f30e-41a0-d223-08df575b5460
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|56012099006|4143699003|22082099003|55112099003|261022075727099003|261026121527099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003|10067099003|38070700021|18002099003;
x-microsoft-antispam-message-info: zNZVZn6E5r8q9kZK8kECYS8o0RXFLsiAZhb1y+WTEtJIUZKs06lackNuPyEtoeJlQ7OU9LMPg+UJlmNMXJ7P7gtIqcfONX9q4rrmfcwX9MzbyrIPmuKH/MZbxKciMYSld+geecC7gXNmX6TWzU/pVz/rdJJ94VUJ9dZq3kH55LNirIrdtzfeAY983XZjDun0cAP9/qdZdBqbGW1csm9qsy/w6cDWhgnoNUw7KbB8I+C9qA4FQrgdlh0bmM1Hj61Vy2vo0xzNfmnmGgB1+xUcEXG6+zhQCbiujG7htV/Gb3E/ih+GqNNnAxEanyGwr8RoP3z04Ba9NUNHrIWsiVhPCSq5KZ71bY68AhVjRH4VOdqFIJSvA0keAjEeBbBGVGURIz8jaXANigDvT8Sjl7c2HW+Lcf5n4HhPUruOoY7yZaLs0RLWbW3U+UGSgTEXzxDJjY+wO6YlV+I4WlSxtJVWO+v7mbmFqWv0NxH0OGt1n9FRndLUJH2FJuX3ekTGrDpRMZjXEzCrEmCNzHlSTjBiO1wnt66rys2Ny5QwBM2Df88Tkx6peVR0LSGa3msU1jtDMyRGbGSiM+6gEbWz+tIs1jdquPqpGDRcWHObVIz2l/GyplBWtfnBNohZYkBJOv2p7r6RUbgkBZBreMELwR2eN6qa5IDOw6jiR2TQ4A+ipEw=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(56012099006)(4143699003)(22082099003)(55112099003)(261022075727099003)(261026121527099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003)(10067099003)(38070700021)(18002099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?hZi2kMZKih9kC4acq9L001o6/o0BfpEgr+L9Z5avf4rKqouh+DawzG7Fb9Te?=
 =?us-ascii?Q?PeS6kzfko0pfKJ7WfiK5PPlg646a9QwhLCKCl6wg6vVw2u3c8OLEhJP5ThgD?=
 =?us-ascii?Q?+JaOygxPUjz3qpR5VRFQ0+hdyez/69Vo8sd/7qevIlwQSVU7SLnGzaOAdSXg?=
 =?us-ascii?Q?Sr3/uXrJoHVxGss6dmv7PfSHG865K8h4WrYAgRT0B2CIGzgSpcRCpsrNYKId?=
 =?us-ascii?Q?yHRLBzV5tYE4tt/kEXWz8mfXABnyv9Gfl1RIbeRDm7P1CyRnFtct6EC7K3mE?=
 =?us-ascii?Q?F+3OqasANlsM8cQjwiPY19+0brugVUDIEPKcVBNiPYH4uWxA6x86A7FVOuUJ?=
 =?us-ascii?Q?6XfPuUpSgAnUcwucjur43J6+XbTz6ongHnjmh7GDQvhgn6M9NoEtvUtLS7pI?=
 =?us-ascii?Q?AHetY/0Bxk1JZsPCwzl23YAL6l1FIBMuOhJeJWQFD72wuYEtoiOAOT/CYday?=
 =?us-ascii?Q?8n8P8C/EukejM9dw9rRHlQZvYmOo2lid/JjdomeGITWzoEKAaVArSH8kau/a?=
 =?us-ascii?Q?cIwz9un9VEQuKNtVCoN4vdOlycwrMgCcpDTWMN6Lnt7XGxDHoZLpxqSBr/qe?=
 =?us-ascii?Q?lHm9yGWHM0ugGVCyqObnpUVC0vqjkoZJcmQVZsasaNk82AXFnr25Y2VzBhes?=
 =?us-ascii?Q?0Y51ZodpA8jKXmukdaiNj/2eaavmo53wfeE4WX/Ez/2x5h57/HBux1Ne2u8f?=
 =?us-ascii?Q?rLhEmHDrhqrIfn3es7rzCLr71jGdplUVJpGiQfvnoazZOrbsRBVHR4C3IdId?=
 =?us-ascii?Q?SXUq9skU7QRFPLWdu+7cMBwhqMc10AcL4KmgvbGHOwxrkyKFnAiM5Y3ZXiWi?=
 =?us-ascii?Q?YJ24hwY91EKR/cMwNDFDwN5y9LdiZSdlyKA/1ldFEcFB4IoAMDUd/9aDdUar?=
 =?us-ascii?Q?PmdVTReQpJ5glTpeFjRIpJq7C+o7RrAaecBGLKZmsfw0ns66R1zS7KfJwIfp?=
 =?us-ascii?Q?hvWwFqajyT+IxrqGqTxY9gFc0yYJLmyaPj/C73hOS+zzTpE82Q9YzbdB8IfL?=
 =?us-ascii?Q?iFZGsjnQo6BraagU9cvGEw69YUkQcZ6D0zLy68aSRU4CAnzZwbMrwKO7R/iY?=
 =?us-ascii?Q?7zABp/56dCU+KNTKmtxYyS9ThmlEpd1LG/MWZwyomry3rR+q1zryAfEcD38S?=
 =?us-ascii?Q?OWmnJfcLbiVQ0Kxz2CTgmjNjl1tdQnkO+/5GZb+0K58zxYiKNnBJ1LYkkxKm?=
 =?us-ascii?Q?evKkFS50zD95tkKqRxYMEJvlwFuu7OVjtm/COfnvJMENvFGn7avqyvC2G1z7?=
 =?us-ascii?Q?ronLNe8wJQ8JgkhU6kawBsXuAUPJ97lTbznfUTJnYZE/MT5B+UslNfa8wbJM?=
 =?us-ascii?Q?Ahz/a2JHfsMhbFl2eOMJmuLurDfIYu9SV0xaM4J3RZjcya8sGJcFL4L3QxB/?=
 =?us-ascii?Q?MDtRTZu/+mhnpObcE2mTks/65yIhwUP2zEI7CtZLZzXeujOlDMprlS8Ne6q1?=
 =?us-ascii?Q?PzHJHxyYLVJw7QuCGy0xzQqMCqbXEpu0OgRvK8woJYpnnfMyDWwLb0ZFLo4b?=
 =?us-ascii?Q?8et1nhzAU9xME6iGuHjchdqhgd++I6822V5Qyt+CmeYSRyWPWyUUBYzwkcT6?=
 =?us-ascii?Q?YiMOiNGjxFE0tzqLkgnwEG7bdqQE3gjzJHui6evI8RIUIf7lxIcElF2Lup2g?=
 =?us-ascii?Q?jH2tMOiILx2r82F2Cmi0iLINilL7TY6d7z+fuPK9IecgTYf13NNmh7lT3Lc5?=
 =?us-ascii?Q?jJ27C8wrRshkYEt2x2LLxVoygcjtyxRih+792nYBDWN7e0I7NKcbncEft6lj?=
 =?us-ascii?Q?9mVW8Kxx0g=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 6dcfc9d4-f30e-41a0-d223-08df575b5460
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 07:49:47.8612
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DnhMSRFEGukyMsEWU2sO4O16NjbjqHMzqzuYsSNiqVulbzmyQEALiVFojIrQ0Qoma3N631GsKGdEuz3dL6OoKg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR10MB5358
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 07:49:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134339

This patch is missing CVE_STATUS flags updates.
I have sent nginx upgrade with that already yesterday:
https://lists.openembedded.org/g/openembedded-devel/message/134316

Peter

> -----Original Message-----
> From: Khem Raj via openembedded-devel
> <raj.khem=3Dgmail.com@lists.openembedded.org>
> Sent: Friday, December 11, 2026 8:34 AM
> To: openembedded-devel@lists.openembedded.org
> Cc: Khem Raj <khem.raj@oss.qualcomm.com>
> Subject: [oe] [meta-webserver][PATCH 2/2] nginx: Upgrade 1.30.8 -> 1.30.9
>=20
> Security release, fixes:
>=20
> - CVE-2026-137663: use-after-free when a subrequest was created while
>   discarding the request body
> - CVE-2026-141128: segfault with TLSv1.3 when a connection switched to
>   keepalive with a pending write
> - CVE-2026-141132: buffer overflow with underscores_in_headers when
> proxying
>   to FastCGI, SCGI or uwsgi backends
> - CVE-2026-141133: worker memory disclosure via $document_root
> - CVE-2026-141135: use-after-free with HTTP/3 and OCSP stapling
> - CVE-2026-141138: buffer overflow in ngx_http_mp4_module
>=20
> Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
> ---
>  .../recipes-httpd/nginx/{nginx_1.30.8.bb =3D> nginx_1.30.9.bb}    | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>  rename meta-webserver/recipes-httpd/nginx/{nginx_1.30.8.bb =3D>
> nginx_1.30.9.bb} (92%)
>=20
> diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.30.8.bb b/meta-
> webserver/recipes-httpd/nginx/nginx_1.30.9.bb
> similarity index 92%
> rename from meta-webserver/recipes-httpd/nginx/nginx_1.30.8.bb
> rename to meta-webserver/recipes-httpd/nginx/nginx_1.30.9.bb
> index ef737edcf9..ed67d8519a 100644
> --- a/meta-webserver/recipes-httpd/nginx/nginx_1.30.8.bb
> +++ b/meta-webserver/recipes-httpd/nginx/nginx_1.30.9.bb
> @@ -2,7 +2,7 @@ require nginx.inc
>=20
>  LIC_FILES_CHKSUM =3D
> "file://LICENSE;md5=3D79da1c70d587d3a199af9255ad393f99"
>=20
> -SRC_URI[sha256sum] =3D
> "f867314ada32e717b949930859656c48a72dc6657aec598db58af2f98a40e1c1"
> +SRC_URI[sha256sum] =3D
> "ac9d2bdee6da1f98e12eedf25775048dab2ca2253a4979f54f0402eaaf414039"
>=20
>  inherit upstream-version-is-even
>=20
