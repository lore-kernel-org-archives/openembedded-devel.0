Received: from MA0PR01CU012.outbound.protection.outlook.com (MA0PR01CU012.outbound.protection.outlook.com [40.107.57.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6220.1796709303980704708
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 21:55:04 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bmwtechworks.in header.s=selector1 header.b=FAduNJbQ;
 spf=pass (domain: bmwtechworks.in, ip: 40.107.57.48, mailfrom: upstream_ip-jj@bmwtechworks.in)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BN4TCvtwnLltcmXABp9OsdxDQpBpwztRCRYN8qTc8USvncANGRsi+91pTp26eghFwz9GkN9KX5A52N7xMy5bnZj26YnwkeuueQtyvnMsP6G11oYsgXwPN2SghmhZqau6u0VElz2PyVgOGkava57M3SKqA2d2C0sU9gkilQtB4NRYTrE5i/Tf59iRgUpWHYeK09GVXTCS2mMqZQtCRNtG07ih4SwSFgyY++3HSl3rHC6qp3l3ORMSrj8BBGqCa8ZNWFuTUSq7YfKa8IkVhASmadUOyKRuCkg0Dox1tD6HbKZeMEUtXp4dv/LXYY3AkYOW67vNy2tt6fVLyiymqHBErw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ODBWnwMM/Jsu7vdPjrhpqFLlwDrwvJVUWPDvx69JhSI=;
 b=GgyIeZ9T7sPJXNvekN230BXq+CqK2Q6ZzmmIcMzz+7pwtbk2HAKwf8X96hmdos8tDALy0MIUE/aUx2pMvrNrkEQcq+TQPsMLDY8ZdqcyariEZN/Q5HhqjTuL8RzrTTXBGFacqNn8rt69K5353ObmM6OcxYUUy8vO5WoEc0L4F3vkJU+XDIS6pMhrlZUTZv349sgwcTwHk1RwSvbiNroqTfRNVS0BNaa9EexphLv6oetCHidZJiAcFtl5bLm3ZsLM8CfQjlP1dg393So+hdtdXQ2gm8MxPp0LU8qLuziGkypp+cLTdK3uPgaPDhSF+Kb9Jb2vlVS0UaD/yEOAR52X9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bmwtechworks.in; dmarc=pass action=none
 header.from=bmwtechworks.in; dkim=pass header.d=bmwtechworks.in; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bmwtechworks.in;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ODBWnwMM/Jsu7vdPjrhpqFLlwDrwvJVUWPDvx69JhSI=;
 b=FAduNJbQTTb2rE6+Gcwykc3/OtCpdCZkTNSqfDPRKn8t3TS4HgmFohKL5AHz5HwNQz6Q74raYQ7B7NKreXYdg4diMFsQarMS1hWXv+tOB1ZE/IQxb/HPeeoOHsMTJx74ZMNrruhqifO/fKci4a8JTtGMqJGxNZRj0J8dHl+Tn2bIMi28xpqzhMvFWeaB/QXhn1eszV4hnQZkeIDA0D+J6RrdY25FK/L740uEilCW83nmjhLxyil8UrsPqEs/x35zwbofGlkzdC03B2SBSELtobwgMT5vuZvpZJ2swHxkpsdqr2eHRF1LCurZu8PYtuNw0bMypFpOwSO9Z2kbl2L1JQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bmwtechworks.in;
Received: from PN4P287MB5052.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:308::12)
 by PN5P287MB134029.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:351::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 05:54:57 +0000
Received: from PN4P287MB5052.INDP287.PROD.OUTLOOK.COM
 ([fe80::fe2f:5529:1a86:4f36]) by PN4P287MB5052.INDP287.PROD.OUTLOOK.COM
 ([fe80::fe2f:5529:1a86:4f36%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 05:54:57 +0000
From: Jackson James <UpStream_IP-JJ@bmwtechworks.in>
To: openembedded-devel@lists.openembedded.org
CC: Jackson James <Jackson.James@bmwtechworks.in>
Subject: [meta-webserver][scarthgap][PATCH 2/2] nginx: fix CVE-2026-118899
Date: Tue,  8 Dec 2026 11:26:42 +0530
Message-ID: <20261208055642.2032639-2-UpStream_IP-JJ@bmwtechworks.in>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208055642.2032639-1-UpStream_IP-JJ@bmwtechworks.in>
References: <20261208055642.2032639-1-UpStream_IP-JJ@bmwtechworks.in>
X-ClientProxiedBy: MA5P287CA0165.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1ba::7) To PN4P287MB5052.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:308::12)
Return-Path: UpStream_IP-JJ@bmwtechworks.in
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PN4P287MB5052:EE_|PN5P287MB134029:EE_
X-MS-Office365-Filtering-Correlation-Id: 7199faaa-14bb-4bb7-c9a3-08df54efc9c3
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|52116014|376014|55112099003|38350700014|10067099003|56012099006|260925021311599003|261102123227099003|260925021911599003|260925022911599003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|22082099003|18002099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info: duCrsP+1PEjikqMd/9p835CiNoHc65jbFewrZgx39OE6cpYd5bzKy0ooZyY7WByM6Z7jSsIG/+eXJtkQ/nefbsMlD3tDtFJXiA2eTUK1uQKyEZige4b/YWrPrC+AjKtqYSKIUfc1Ift5VyvxgRAl9OsrWARMoifA2O0nGDkjfJCO3rv3QOKfpEfJmUqOKraoIak0a+BEgDbhTClABnNSetWzmaZzs6k0KsWKCdJFKg3ev1ZA7k6eMcNl+u/CxAo1lD8S8xO4+oLVUx4K0oQu4KWlrzk6+WMXExVDob/3EZYs9+ivxtmVqw3D9OFUf8G2LzynwFZS0LOSL/X2Gyp4lRuWCE/byOaJHNyAN7cpC+Q2nnpBbKuag+jBowRDJF4T4/S2ktteWcnLzogxRnyslb3ucibduXv5rhOzxsI/cYPcNW+lnzZN0VPlywmi4Y0TG8DffoEmgTPLVF0HYfTW00Fb3v+dp0Zdlv3ikDkhQmx/GNMU8LJ1BHDLdfu2oVhMTs7wdDyYDPGSC7g6gtZt6efCdHbJg6Rbuq/tnTzrHBDCiigQ5oaHsnzHOgCCmQVcmmDXZhpdHJaVGVn/ngoTc2qoZjbqqV6UVH0Ei1BLWjQpIMM88MHk4A60cNZ4vmXmnGsIicum4lNJYY6bTwHn32zgVrM18YPeSp0/XTcDxLg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PN4P287MB5052.INDP287.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(52116014)(376014)(55112099003)(38350700014)(10067099003)(56012099006)(260925021311599003)(261102123227099003)(260925021911599003)(260925022911599003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?GWyMJBq08Xz2Z4HbkdorEf1/acpb/R7U7vOPr/Ntv+r0slA0ZU4RtTQP1GiF?=
 =?us-ascii?Q?pZDTbDNLmka6mrvBtaALT+h7CiSjMZ/ePyDO9JwEMvKEC+sXyp2Kw7eU5eMa?=
 =?us-ascii?Q?oPfoWX114uBReZbedUzkbdiuLJFR/Znu54FNcGktVq5DmavApYqmypv7wazd?=
 =?us-ascii?Q?BoFY/EuDIvqsKL07NPTRCrl1Zxnr5Y8m1X2RiTvqDgFzr1lwic5qDeih9tr+?=
 =?us-ascii?Q?5tRkr3W9uALqB6hE5iQkO8vhwLNfClWioNTj6edZWuh2qms+4wTsG6yOZF99?=
 =?us-ascii?Q?DWf7H2Oap4gcZF1QdV9btJJPRtNFXOyue3hCKGMs3s2Z27HWYAQmhxonwA53?=
 =?us-ascii?Q?tBlWLAwQYCiJfSM7tEiKhx2kzTz8p88dfJ/lZjNsHgU5jbS8Lb/4TLOgnkXv?=
 =?us-ascii?Q?NCDAEXQeFcGcsLhue8RkpDNBmL4nVNDv8voR8iQy7VKaMk/0PeXYbkM3tXTJ?=
 =?us-ascii?Q?y7K0cm4SfzpbUL6ze/bMMsHOpB5Lyp5tIFU35BCyqL2XzL6aI6d4gBKjnJ8R?=
 =?us-ascii?Q?3IJ2NSfhccjsQgnwASjwTKyLndVvBgt+hqeD6pfk2VKx3QjMefZ1Nmpis0vT?=
 =?us-ascii?Q?320Zw7A9CJkQqZUGhg85xQNJ37Sz2ev1/LYfdemKFTvYsYChPrgRBugmOe7C?=
 =?us-ascii?Q?cP23D6Q4fH0IA2hrgCG+DPFlFTmV1vHxq6zjMk8dHQ2FYpsR0OiMRQaCFmuv?=
 =?us-ascii?Q?/Mcv0MdmMjokEIJROzdrepbcIjCVZLOBeTEhvOGdKETsP0dJT1CuPg+k34cp?=
 =?us-ascii?Q?k0naX5ZQ+gMF5ez7tTjEUXivB6Vf5kzLmsnWD/W+c+rQA0ACQsMxWk2ubhLg?=
 =?us-ascii?Q?7pyfD/ZK7mhszgEyk6UvwHfqSsXWmpyK3bkoaWVT6eUkf5IK/aN1pDYk/vAM?=
 =?us-ascii?Q?qDXtHfR1c2NWz0CmDUC7xPAGMmWbUMFvjjlQyjjzoxE/Df9dEUnvyHn5U8D7?=
 =?us-ascii?Q?Ti19s436ZWaCpIuAzRvGAbHJLZsL/eA+GIQpulnj6hybKA7va1s9s85ELZvU?=
 =?us-ascii?Q?vARA4PtUGuFHF1rjl/NOh5PbSprAlNl6STo0RvyQaNye2nx/FhDzlVq9GL33?=
 =?us-ascii?Q?V3TYcB6I7VCf9F+nnqBWZBbw9n89Ts5igqOyZ/ATZzATcwpY1MlbFRRGeaZz?=
 =?us-ascii?Q?I6dTADd1OpAWAlR0Yvdv7Bn4SBkMa8Mo5x0xmQN5Y5eeuAdE3FJm0UzSUrs1?=
 =?us-ascii?Q?mpWWO3cIAOLgWZ31D7mQB0PDH0605naCITRTX/62UgYZ1jQ4htA8uKFypGLF?=
 =?us-ascii?Q?2BVRw9QIEHGWQip+rcA0iQTzibbbSf22iJadDANZqdK8qdkVvuQuXJwEFW0V?=
 =?us-ascii?Q?V7NCJXgpwVWwk9VIoxTgkVF7MRJ88CXRVR2/wTd6dJGaC9KqZXUJRqinEbG6?=
 =?us-ascii?Q?PSnyrQfB+6eWczD60YPrv61+8xXo+DpmEZ9V1xVDVlcHglcq2SKoYRGd2Jbf?=
 =?us-ascii?Q?rP5Tv0Gl5wCAret0KQzvPpgzu9ju4L2TwlvusLaeN28TFEixBt4wMWGkGSh+?=
 =?us-ascii?Q?N7/E70p6g/9BbIY5BJyCZE5LqQ+ld0hx9E/fLvzVgqD+ZoLCfnYGQ/azDgGH?=
 =?us-ascii?Q?uMKl1IkZrPdgS8Tgqrw4SA/OuEf8LNCg8OwHFu8Uo6SXwhWA2hbnYhuRQwW7?=
 =?us-ascii?Q?jyNt3N8twKdEL7qqj3dciqxKQhopgUDjyS7rknnVMo+NJQPu/FN2yI/Z4M5t?=
 =?us-ascii?Q?3SPgSSQQmqPLJUMfWGdaAFRds2eQwY8h+8iOmODl6bF2giG2SS0pwRLjuDJS?=
 =?us-ascii?Q?C0ZB2yL8X5o6Z0A/3FGOndZbAn8SDgM=3D?=
X-OriginatorOrg: bmwtechworks.in
X-MS-Exchange-CrossTenant-Network-Message-Id: 7199faaa-14bb-4bb7-c9a3-08df54efc9c3
X-MS-Exchange-CrossTenant-AuthSource: PN4P287MB5052.INDP287.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 05:54:56.9639
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 970fa6fd-1031-4cc6-8c56-488f3c61cd05
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4z1RkOlgv4meeO2aPHh6FKzJUzg0+/4cGZ5uPP+KU9ML6K/IijoBXe9CdADPYLNgL1DY+F8H7/xWmsYelpYlok0xWDd518KHbh0Qg2BWgfI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN5P287MB134029
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 06:06:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134211
Content-Type: text/plain; charset="utf-8"

From: Jackson James <Jackson.James@bmwtechworks.in>

This patch applies the upstream nginx stable backport for
CVE-2026-118899. The upstream fix commit is referenced in [1],
and the public CVE advisory is referenced in [2].
The individual backported commit links are recorded in the
embedded patch headers.

[1] https://github.com/nginx/nginx/commit/1b723277aa556ba4c6e40cc8f0f0b465e=
29c0a13
[2] https://ubuntu.com/security/CVE-2026-118899

Signed-off-by: Jackson James <Jackson.James@bmwtechworks.in>
---
 .../nginx/files/CVE-2026-118899.patch         | 43 +++++++++++++++++++
 .../recipes-httpd/nginx/nginx_1.24.0.bb       |  1 +
 .../recipes-httpd/nginx/nginx_1.26.3.bb       |  1 +
 3 files changed, 45 insertions(+)
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-11889=
9.patch

diff --git a/meta-webserver/recipes-httpd/nginx/files/CVE-2026-118899.patch=
 b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-118899.patch
new file mode 100644
index 0000000000..1a32e40cad
--- /dev/null
+++ b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-118899.patch
@@ -0,0 +1,43 @@
+From 1b723277aa556ba4c6e40cc8f0f0b465e29c0a13 Mon Sep 17 00:00:00 2001
+From: Maxim Dounin <mdounin@mdounin.ru>
+Date: Sat, 30 Mar 2024 05:06:59 +0300
+Subject: [PATCH] Request body: explicit handling of NGX_AGAIN.
+
+Request body reading indirectly uses the "do { c->recv() } while
+(c->read->ready)" form, which is not really correct, as for example with
+SSL c->read->ready may be still set when c->recv() returns NGX_AGAIN due
+to SSL_ERROR_WANT_WRITE (see 7351:2b5528023f6b), and therefore this form
+might be an infinite loop.
+
+Added explicit NGX_AGAIN handling for the sake of correctness.
+
+CVE: CVE-2026-118899
+Upstream-Status: Backport [https://github.com/nginx/nginx/commit/1b723277a=
a556ba4c6e40cc8f0f0b465e29c0a13]
+
+Signed-off-by: Elijah Zupancic <e.zupancic@...>
+Origin: <https://freenginx.org/hg/nginx/rev/392e8e2fd22a8461e75a67d5d33d85=
c07974e1e3>
+Signed-off-by: Jackson James <Jackson.James@bmwtechworks.in>
+---
+ src/http/ngx_http_request_body.c | 3 ++-
+ 1 file changed, 2 insertions(+), 1 deletion(-)
+diff --git a/src/http/ngx_http_request_body.c b/src/http/ngx_http_request_=
body.c
+index 93c69220c5..6e24131518 100644
+--- a/src/http/ngx_http_request_body.c
++++ b/src/http/ngx_http_request_body.c
+@@ -307,6 +307,7 @@ ngx_http_do_read_client_request_body(ngx_http_request_=
t *r)
+     c =3D r->connection;
+     rb =3D r->request_body;
+     flush =3D 1;
++    n =3D NGX_AGAIN;
+
+     ngx_log_debug0(NGX_LOG_DEBUG_HTTP, c->log, 0,
+                    "http read client request body");
+@@ -432,7 +433,7 @@ ngx_http_do_read_client_request_body(ngx_http_request_=
t *r)
+             break;
+         }
+
+-        if (!c->read->ready || rb->rest =3D=3D 0) {
++        if (n =3D=3D NGX_AGAIN || !c->read->ready || rb->rest =3D=3D 0) {
+
+             clcf =3D ngx_http_get_module_loc_conf(r, ngx_http_core_module=
);
+             ngx_add_timer(c->read, clcf->client_body_timeout);
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.24.0.bb b/meta-webs=
erver/recipes-httpd/nginx/nginx_1.24.0.bb
index 4a268b0ba3..b1131786d7 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.24.0.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.24.0.bb
@@ -27,6 +27,7 @@ SRC_URI:append =3D " \
                   file://CVE-2026-42533-5.patch \
                   file://CVE-2026-15176.patch \
                   file://CVE-2026-56434.patch \
+                  file://CVE-2026-118899.patch \
 "
=20
 SRC_URI[sha256sum] =3D "77a2541637b92a621e3ee76776c8b7b40cf6d707e69ba53a94=
0283e30ff2f55d"
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.26.3.bb b/meta-webs=
erver/recipes-httpd/nginx/nginx_1.26.3.bb
index 2e13f308a1..5e45304c4b 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.26.3.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.26.3.bb
@@ -9,6 +9,7 @@ LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3Da6547d7e5628787e=
e2a9c5a3480eb628"
 SRC_URI:append =3D " \
     file://CVE-2026-28755.patch \
     file://CVE-2026-56434.patch \
+    file://CVE-2026-118899.patch \
 "
=20
 SRC_URI[sha256sum] =3D "69ee2b237744036e61d24b836668aad3040dda461fe6f570f1=
787eab570c75aa"
--=20
2.43.0

