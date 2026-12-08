Received: from MA0PR01CU009.outbound.protection.outlook.com (MA0PR01CU009.outbound.protection.outlook.com [52.101.227.68])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5801.1796705820705816912
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 20:57:02 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bmwtechworks.in header.s=selector1 header.b=maem6cKc;
 spf=pass (domain: bmwtechworks.in, ip: 52.101.227.68, mailfrom: upstream_ip-jj@bmwtechworks.in)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X2rUVFblS1Z2KDdsTbAt9NC1BSlD84jOm3zFLw0x7W4W3Or+SaZSshB35P225T7xNVAXRGv0IOvVzh2+giHi32NsqBsS+Q12iG2GqrW9qX+n/3IoQuSE0g/H2HcuOwg3MdBimdh2Vc2YV6alAu/bFlAVPG/oQvejZkWBPGxsx7/wezy+8g7bdSedpkusRfRj4vwOhV+R9H3x3u/+wiqng0vIYMxX0CUJ36JsZeOgNubsxm2qWp0O1OjLCRI9KbQAHrxr6ZIpE9WFQou4EB5jmB+aeHZBD7gAyxZed7ApDIXfL/zq0OdmXXGqniJMA718lO5a9LgAFWFQZv5IzRqUsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y9s9ckBmmcY0av/eDzZ7kQ6GN0X73iXmU8QeSa8w4z8=;
 b=xqLJteugDFODl0NqUT8byfo5N3pluLptBpZCQSa0K7K3cKxInbHG7R19FeDIfFJENZiLTq17sE1Xqa1/BMwQNQYml0W6m3bFKX+EvixwHLirwnphLZfrZKeQqDx2Ff97RUf7ihnpzSq/sKS55HoRYiplWXGE6W80yyzLPfS919RmFTMDgZOORi+VFAwd6wup7RMWzBK5IWD3onacFXKki+LiSYj6cBTtUfs62y+fhfYCOIziG/lINBYb7q16wzRi0w43v9COC21QN97/VbhXKSWk06f4m3g2q1A9jxzfrY1om0vOtqw+TjR6k0MoC9w+9oqeVm4r5F00fO/RG0FVbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bmwtechworks.in; dmarc=pass action=none
 header.from=bmwtechworks.in; dkim=pass header.d=bmwtechworks.in; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bmwtechworks.in;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y9s9ckBmmcY0av/eDzZ7kQ6GN0X73iXmU8QeSa8w4z8=;
 b=maem6cKcT3KPOssNajIurhIt2FsVbOIwtqWwH5BbvcoXwEpm0OYoBR7ZvV0idzPSo1KCsicjFDCKUSeNQHCnvJV6cYPJJUdsJBhYO3rg8L68XQyyQ341u9rhVcK2mVT2Nqx8Mir7dKe0AHifk3w/Fd8p7nJ4Z8zd5k9Mx9aTiN6KePz2kyV9LxKh3ZXDwFhF7Go4+LdwJAvT/XWqw4K3xvbpyOkAWnBuHxIh3FfgdNauh2SOpjTZl3N4Sx1vBZVTEDVPtBf9ApfYnvQScqaMLJZameKWuZ9YGzVWl+/yylU4lxryMhWp33JBVkP6nre79Ml9mrrXiwGCTsH5aDMWGw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bmwtechworks.in;
Received: from PN4P287MB5052.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:308::12)
 by MA0P287MB1205.INDP287.PROD.OUTLOOK.COM (2603:1096:a01:df::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 04:56:54 +0000
Received: from PN4P287MB5052.INDP287.PROD.OUTLOOK.COM
 ([fe80::fe2f:5529:1a86:4f36]) by PN4P287MB5052.INDP287.PROD.OUTLOOK.COM
 ([fe80::fe2f:5529:1a86:4f36%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 04:56:54 +0000
From: Jackson James <UpStream_IP-JJ@bmwtechworks.in>
To: openembedded-devel@lists.openembedded.org
CC: jacksonjjjames <jackson.jj.james@bti.bmwgroup.com>,
	Jackson James <Jackson.James@bmwtechworks.in>
Subject: [meta-webserver][scarthgap][PATCH 2/2] nginx: fix CVE-2026-118899
Date: Tue,  8 Dec 2026 10:28:39 +0530
Message-ID: <20261208045839.2024645-2-UpStream_IP-JJ@bmwtechworks.in>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208045839.2024645-1-UpStream_IP-JJ@bmwtechworks.in>
References: <20261208045839.2024645-1-UpStream_IP-JJ@bmwtechworks.in>
X-ClientProxiedBy: PN2PR01CA0058.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:22::33) To PN4P287MB5052.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:308::12)
Return-Path: UpStream_IP-JJ@bmwtechworks.in
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PN4P287MB5052:EE_|MA0P287MB1205:EE_
X-MS-Office365-Filtering-Correlation-Id: 78b9c51e-8c3e-4209-c316-08df54e7ade4
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|52116014|376014|1800799024|23010399003|366016|55112099003|38350700014|10067099003|260925021311599003|260925021911599003|260925022911599003|56012099006|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261026121527099003|22082099003|18002099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info: +4Dzs66XS4I+AE1vY9QNjJPYhe1w7+RZVnscV5rXECsQL2joI+zU/0hkrssFjelihO7hvB8A95/yJ/jGACzIjBYXBG7CI47hnPbfJRmxXfBZhj3OiYTouxeXLNdMIEt21wi2jSqQfOE6I2RUm9noQJa0lX/wmzLzs2VFazqM1PUDtrcq5taTOsGnujCKuTuYkpCPapTBmybqRLxLFByE/G9NDgfPfI0U630Q1CSWg37gZoFq0Ezt0EWZHZX17zInPj0PSmOQiyjrcG6tXv0lFn37Ue/cBZVCn5wZWnKTw42udUpFDfLRg8gDfyzx6iq5QuzDKPX9undqYPhWt+aa4lGSUXUPagJQQ7jiY0VWT4gXkdFj9SrfwzzqckR6urhrNU99b3V/MmM2da81pQsFbZIsrXDqBGzQLXZpM7cvZAnuh+BGIM4Gyo0zDqSDwTDqWN1UaSxVtnM2kezg//yDS0l+A37WwdhqUutyuI0d9kCOAtaIuecXbsfQJJqfO7qbkTHNkczDEHo1JQwtEBL/a6PUSZdohoS8uPs5QHJ75aalK3CRe5qB0PzKuUmnIvLfd0R2xenX7KD+H/S62CFMIWOcFrfGIgHaJ+O7/MRSrIvKV7N/Vi9U6bk5Rqhr+Qo1sr0a2gZkLbXVVVujroCoFKOHnIse4P6jC7jgCoHLoNE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PN4P287MB5052.INDP287.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(1800799024)(23010399003)(366016)(55112099003)(38350700014)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(56012099006)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261026121527099003)(22082099003)(18002099003)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+xWUXg2ayIG70t1MO0MGwkrNLeUkXZTAE2cogKFvWepjVc0rbvTXTbJA/d8r?=
 =?us-ascii?Q?63KZ2ewdUYtulMI+5Neyila3VveA+GZ3v4/rj2ioqUQQqJd0ULVb+jxWn4at?=
 =?us-ascii?Q?fXFfMLf7xvW0syrgwINmn0YJaj1JWDf9XfxWZpJyhIRrLc3r43SIlvPfp+75?=
 =?us-ascii?Q?1g5wFBKVJW+TyuEUNKUAYJi6m0FsnHsGAJ/RrIki3xnnXppP1GDcdH760JNK?=
 =?us-ascii?Q?829Pi7wa9azDGF2MhjjgEhw8H0wxjcs/znCZm0ET2JH8Zp/i9mA3cMFdhLk8?=
 =?us-ascii?Q?UHrNMSD2CiiZRVDPsRt52u8DxvnH11FgJFVgVBDnHIuyXTqe+BaSJCp+ORdC?=
 =?us-ascii?Q?6i5zCKJ+uoPK3Dp59amtcYwtgoo9SlsDkFXtmkn/lf/G4miVyqtaXHec/49T?=
 =?us-ascii?Q?LTTXpkwYP6RfFa2AoZeQEym7b5+ISLBEpVnWiZwbWe1au+H8ka5lB+gRvIsR?=
 =?us-ascii?Q?AmR4LQuRIOFCrWq0l+oXfvw7cGQHhoS4Zk/FKAcuB8PdEft2iVlGupxu1nex?=
 =?us-ascii?Q?orHBmp4zMwmwcD31Ii2MGFRnoFYM/H1fNMnfRyhYur9xkLRyz3OC8NzSF4gz?=
 =?us-ascii?Q?SlWjuBKpVHDvrpDcEtaYxB9Mi/GTQmMI3jF09XBn8Vno34rz4D9dymwpoINw?=
 =?us-ascii?Q?MO2q7GuinUgA9O2NKVOEioh0zZGq51mUHrjeSyUSlaEDoPm1p8y+gUYKKoMZ?=
 =?us-ascii?Q?pcZc+6zre2Ea3eFtVFkf5m83khB4pmF8ce+9kFzfeyJvzIeWJJm+qr+CqCwF?=
 =?us-ascii?Q?e02fuxE62OAeob2y63GiSgeRxf1caKIkmq6ysk1YgB12t5kRUa0AwuXJOy+d?=
 =?us-ascii?Q?Y7kP3sX4J9x5qneO1VEvUQdR+s1Ce2kMy0FbKTFBKb96h8exdttQqNqBRRKM?=
 =?us-ascii?Q?s8Q+Q7L7FOQd5YR7k8p5ZL/9BUJdMiSWq+EfbUeyls27UhQx6FNKLa5V3XH4?=
 =?us-ascii?Q?PMHAMmANEEOD7JAP8LH22aN6fUzu4/zcQejjeGfOvm3ZIZRGWWZi93YCCe2q?=
 =?us-ascii?Q?qRkZbSyMSL070mdg2qWM4hiaRoKedaOzUTNB9481Bys3APxHX5KHA8WpxD/M?=
 =?us-ascii?Q?CjIEMd1cMWmmMaUYa1N+C0ceRC4kxrw94dbYYXKjPiShzkTPN0cX/HZsInuo?=
 =?us-ascii?Q?B0k0DDG8RK/XngW053kYnhNYe257BX3SFZRa8pErWrq0GUdtHH5bTcYnqLRF?=
 =?us-ascii?Q?bAyGwSvvIpKN7xpf4SX2yLtr59tWya81+3FfqUADB6NhxLWH0HqO0V8bT6Tn?=
 =?us-ascii?Q?NaKYiAV/k8ek3myKkWgiTCXYQkwUwgsZHok+p6By0oCrqZHJs665YnoadunT?=
 =?us-ascii?Q?ClDFhAukorsWnx1H/QdCDFV2ulnaYz1mDehGHo49uascYPXX++5A4ho+mPxk?=
 =?us-ascii?Q?In6SBDRIGmg12VOzCB3u4T++01yvn6N6iuLA9ahv9xMTxTdql4PPuXt7Qd7f?=
 =?us-ascii?Q?76YZlgsBhlVR7zHeMdN7w7zRDu5Vw7dyc3XIJXwYc0QCdHnEtbxiHJhQw3DF?=
 =?us-ascii?Q?nKIHA7UwcoHbx9NvQJzlDQ5SAQVqiqpaqO9CcqaPcqQkTsn1h3ydc2fQz4F8?=
 =?us-ascii?Q?XcCuuWU2BpMQ4hG1n9hdwAwIhlN32gjbnPQ8QL5Wn4O48TdloKsoiMF+hHEW?=
 =?us-ascii?Q?iiSIJ/VOTOpL6opF0uCL6F9nFTRGT8TIEjD4Eg1r216pLsk2BcIhaq3CIPtt?=
 =?us-ascii?Q?PU+3XwfiHcZc+KHwAVx6IcYrZI/fZE7NePJx7kkjDHaDJN0MOtuvMFY3dbzT?=
 =?us-ascii?Q?XSUjNrgPshMRoVWiTby+pjcHdaDMuzw=3D?=
X-OriginatorOrg: bmwtechworks.in
X-MS-Exchange-CrossTenant-Network-Message-Id: 78b9c51e-8c3e-4209-c316-08df54e7ade4
X-MS-Exchange-CrossTenant-AuthSource: PN4P287MB5052.INDP287.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 04:56:54.2351
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 970fa6fd-1031-4cc6-8c56-488f3c61cd05
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZCrl3e0AFEYVQKfWhnmFYL4u4E5vJAI4M4gdyejRWe0kDb7c8Bc7vBRoFXbbdcI+E/PYBjEVF/ask6+vWDnPwNoJWeafqwqv0ixSVewb6sQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA0P287MB1205
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 06:05:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134207
Content-Type: text/plain; charset="utf-8"

From: jacksonjjjames <jackson.jj.james@bti.bmwgroup.com>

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

