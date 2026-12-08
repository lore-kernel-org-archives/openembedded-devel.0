Received: from MA0PR01CU009.outbound.protection.outlook.com (MA0PR01CU009.outbound.protection.outlook.com [52.101.227.68])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5801.1796705820705816912
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 20:57:01 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bmwtechworks.in header.s=selector1 header.b=o/fAHIrn;
 spf=pass (domain: bmwtechworks.in, ip: 52.101.227.68, mailfrom: upstream_ip-jj@bmwtechworks.in)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nIL0nZoqC5YNeVj3EBY45++c5mdFAxItg9ftCDK2rr3uzrjGdu06+G55Heo+XGC6izYfeZNdI251iE9fTN1b7MaFKz6SABlGhJvM6aSTXRIW/3cHYUVY47z/4JktFhBym8wKHFRu9bDUEAgV1wiemL0ElS9+wy/PjPyNB0PSPfxmstplI3if8ihuBnhe7YQBgstYJZDrP4RYlYi3F6Qu/7GL8m5PICu4j6Rg8CkD+k1ftcf2C9UWXTLLStYn3Or/k1TCaRxPnK9aCWmuRzlThmjvwKVCkexFPvTMZX50J7DBdUR0VVu42dFkG0+DzHV+L3v4EywPm3qDj1q4ToQRFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=COFNVCshvybGNk7N4+tFm5QRLxD2AR3e+lIEr60K7Wo=;
 b=irxdjynlL7UxOxMwAikRupPBIutCmuVKJnvFLsfPy7HosBzipnFpX97pj8KEcQ7PiflXA/8JFo0gMEMtpbKqx+uRZntO73cfJzlZB/ddGlVrS9exrIZHDusJGQC7+d5Jzbee258MvWbHd3Fk13DltH19Qrs9Eftyg+4lgoR2x3x0tlDHYSCj5v+CVyiMkCaG0yCeGFCnVGy4AFc9a9n9sIQJh/bLTT6Mhm+oJQaGUZJoj3c19struxcz6wy/eF9h21dbVtLnEH75d5CqnhRhTzviSw/3CsEzBnhoCVQqSVEKkM5YmSH7O4JgETaJVCTG5Yt7dhVsEXTNrxhwF6pKuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bmwtechworks.in; dmarc=pass action=none
 header.from=bmwtechworks.in; dkim=pass header.d=bmwtechworks.in; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bmwtechworks.in;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=COFNVCshvybGNk7N4+tFm5QRLxD2AR3e+lIEr60K7Wo=;
 b=o/fAHIrnockPO8lx4FnIVRtBsnmVOrEoUZB0pbB7yUbEy+mad2hVqBJqdBX8QXFm53j6mqsMQS4fe92aPkPhc5pklVNRVnijIkNiuH6DwS3ZSsbYo6Q6uuSUifGfMfUtPQNHk4kGC15+scK4XK1u0pb9Whd4+JQtFQlCFSqM0sY3WGu0lFpKgVICqS4K/OslQx2KLLxVLORXQ/QX4TpG5eYohn7hzaUvwpHI1G4dH8E86yb6kEOW5n9dW+UlFu17lCuBhfeJ0HnGGEphjF+tpsUAh7RYBbkS/CQmmQ1Ny87r33F/SahzcV35gfKYrFiLwFWjrHf1oVuqrruMAPnCoQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bmwtechworks.in;
Received: from PN4P287MB5052.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:308::12)
 by MA0P287MB1205.INDP287.PROD.OUTLOOK.COM (2603:1096:a01:df::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 04:56:52 +0000
Received: from PN4P287MB5052.INDP287.PROD.OUTLOOK.COM
 ([fe80::fe2f:5529:1a86:4f36]) by PN4P287MB5052.INDP287.PROD.OUTLOOK.COM
 ([fe80::fe2f:5529:1a86:4f36%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 04:56:52 +0000
From: Jackson James <UpStream_IP-JJ@bmwtechworks.in>
To: openembedded-devel@lists.openembedded.org
CC: jacksonjjjames <jackson.jj.james@bti.bmwgroup.com>,
	Jackson James <Jackson.James@bmwtechworks.in>
Subject: [meta-webserver][scarthgap][PATCH 1/2] nginx: fix CVE-2026-56434
Date: Tue,  8 Dec 2026 10:28:38 +0530
Message-ID: <20261208045839.2024645-1-UpStream_IP-JJ@bmwtechworks.in>
X-Mailer: git-send-email 2.43.0
X-ClientProxiedBy: PN2PR01CA0058.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:22::33) To PN4P287MB5052.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:308::12)
Return-Path: UpStream_IP-JJ@bmwtechworks.in
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PN4P287MB5052:EE_|MA0P287MB1205:EE_
X-MS-Office365-Filtering-Correlation-Id: 7712b089-4d79-4f32-1928-08df54e7acb5
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|52116014|376014|1800799024|23010399003|366016|55112099003|38350700014|10067099003|260925021311599003|260925021911599003|260925022911599003|56012099006|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261026121527099003|18002099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info: chiq1/zrN7ZxTEhz6NK4xWW8LHEP4zTWGWqPDGVJ8Sj06mD7Ke2d//ovlqXIM0C2dpzbRDCswDB4L5GHZTcM7ZIlbrIfOgWsZtvQfp1AnRa2zCFe/tD3l8uTgRIhZVaimLQpTEoalEmIMTXYZHE1BawTjUlhXPnCT0Aku7FAWFyDjEn6LvtviGqhzNvJ1EgHlrIlVMd+nVtqfUrisNHc2Q1O9wuvtWCQnNzcok5aq/72sJbkhoT+z+a4BinqFyvcmjdwZ960nC+K0r3GulNYsM0fdgmdzeX9xVVHam1ZORMFrinHUw5+Jcj2Y5foWHLZkLgDRskKG/Xi0ZusDqYIgJf42FBLzHju1B1rb/oejd/YoEPZdIpik8Hfy5gUU5JBUaLfC21Z+hjzLDyxNlPnAsNKQFVQ+ndAKsQWQnL32Hg+aV9Dn+P+ll1i7ieuWu5EcN2Cc5DDamDAsk2NgIIejNr4os9J7G+BI03hSDBWKuCk/bW6ub72xhrxH1K5TXsoNUzbTLr+b+HRbrmy8j1R4BbfsKY0w54YXuOjBCSq3wE4zYvUC66ktENcxr6kkyk7hwnJ9YaqKT3QsVxwnKxNpLqSGbGPXoszY0XhBkEFBo9sFyTC/TYFbchxWBNg5kYwyWCYSRD1Gn6fjQkqZu/jztH3zyu9pQZ22fHZ62TBfVA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PN4P287MB5052.INDP287.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(1800799024)(23010399003)(366016)(55112099003)(38350700014)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(56012099006)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261026121527099003)(18002099003)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?YDG93W5nAD67HgrCu8qgsQ6O9lnbHOpzuTBhlEi8tvurG+AP6qVIK1/VGpuP?=
 =?us-ascii?Q?M75ssi0BzUtV4Rf7YLEVGQM1PGBNx+ocJiGgd/oO3+SVJzID+NWhfRL/renm?=
 =?us-ascii?Q?SSiNkRxRJqB61OI1EyKH/hedA2fVjl4N7mQj7x8uxb+XpUO7rgQYuMWXYdx+?=
 =?us-ascii?Q?zurfa4nWgoCM0OrPyBT0Wa1k0DBZJxAou6pRwCigYG+d9UbMLEn8y4WQi5vS?=
 =?us-ascii?Q?6Wafc0/waIW7pPGt5yb7phHyb98bCOjySRDuTibdHZrSHuNHHu97U/Mtx9KK?=
 =?us-ascii?Q?NxBNmC/7fhDwnj8cfM6ZqVHPjth6u/ykZnV4jngi683EemDOPk7RUjhjRz98?=
 =?us-ascii?Q?trGQZshtQFyFcM55jOuYJYjSkgDI4vC2geXZnpti8FVGOdsp4GGetjwK5FyD?=
 =?us-ascii?Q?PPbIKOZKSINs9mjIA5VERvadIjWE2jyH8hGZWXrLGFF8ibWkRlBdAeI5eqKa?=
 =?us-ascii?Q?BDpaz5hA/YCI3PzvIlDQ8vCOuFGU89joSW8/nm/G7iXzbPwQTPfHtBi/fKQQ?=
 =?us-ascii?Q?5tBfF59Yfkz8eAJKuJXfMHx+BVkTUCTO3UDBAJyPDuPIq5Q+S9dlwTQqePul?=
 =?us-ascii?Q?X6NV9p32w3kekOvHEA/WAIc8aJvTYpQPWWda5T4Tf+TQQt0KM1eDscMtOmN0?=
 =?us-ascii?Q?rA7wZ/SMZCdSwAsLoZRkabKvK+pYyawc+aiK2RL78Q3CkRyIXaOHmg7Yjycc?=
 =?us-ascii?Q?KM8OpbGtLEh4izN4/SwOSOWf6qhNaGgFvWp1cuLW2yvhC0y3WpGsFOxf49io?=
 =?us-ascii?Q?H1i4tBPmIURsqI++djvaEBm/yI7wwGuTeb6b+xXaVlSByINnoftAPD/DLJhL?=
 =?us-ascii?Q?EvQa4EyQG9UjDzkV3BittT+0jW4jwD+als0X6coCNVwjEXUgfqkmEya9vSp1?=
 =?us-ascii?Q?l9vw/oKJ8EF2dc9hR880nkNcvZQUao/xcgjyYIfb8sKczttxkqlbV5g1hWev?=
 =?us-ascii?Q?3l1bcLLS0/bCTAM7Qe/7vpwx6l6nIbpKlCwZ3GcmPwE9yUJZEgArcd5jXNeX?=
 =?us-ascii?Q?EmrbPNO6W+X0L5wUFcyH7n36WVWbEpnBMAF/0qJvhFjdyH4oYxzZKj76HmMu?=
 =?us-ascii?Q?rJSqP8+ih8K6Jj64TQ+9peb/7gl3pa0WNVlz7iA+DBSXaoxFZv00oZHjaf/O?=
 =?us-ascii?Q?sZvt1yytQpeurIwvhhNKOSsVxmzfmznNu81Bf3FhvaFL4xsDLQsetUhhKKFX?=
 =?us-ascii?Q?+t6sF/RLYPOsiQ0hI2/lXhbIeKv4/FhP2qe9BrmkuTSAfQDytVDFqfuJnrzX?=
 =?us-ascii?Q?etAbfwuzcRn/z0Hk0Yh5cNhux0iOP56n0gxfx19p/+/NeLKBCFsoz2zpQErK?=
 =?us-ascii?Q?EFY5jY54gfbNZKh2sqQb/YIHq5ngQBNQ+DkWqg4dmCPTyg5N32Oyg4jFnm5S?=
 =?us-ascii?Q?QDQsp1AdFygn/1fR6U0fPaIb9GfrucAO8lw2MLV4/4S+hyxdQ+ItzsABGv/X?=
 =?us-ascii?Q?GFCZbEDHmLU6L1oSIsWQixOhFYtHAcLwA9L1COtie/R2scJAgsvDulqhkFzp?=
 =?us-ascii?Q?oM6ERBqQhH2imjIDB00ZjTJPWgGmG/l48/Sw88ugQ2TZ+L+FDRgggQiGNt9N?=
 =?us-ascii?Q?3Mog3a8s7M+9Ka4AyhvakiEJSUwNEHOz36OsGboe/vJuCYo/7Bb8wLxSbQm3?=
 =?us-ascii?Q?PdqXbYjBCg0zPKFnT2GYo6wsuFsVdLilhVH7qWgDwkCawrB1Kb2DLZKvf9/L?=
 =?us-ascii?Q?cVqmygcU86Z3l0XBytLetlai1IYDJIXnf48S46ZPfYxOaB6PQ4mK8kXTj+o5?=
 =?us-ascii?Q?Dlpo0frlqvg7O63iG9RZKE5cqBWj4SI=3D?=
X-OriginatorOrg: bmwtechworks.in
X-MS-Exchange-CrossTenant-Network-Message-Id: 7712b089-4d79-4f32-1928-08df54e7acb5
X-MS-Exchange-CrossTenant-AuthSource: PN4P287MB5052.INDP287.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 04:56:52.2408
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 970fa6fd-1031-4cc6-8c56-488f3c61cd05
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6KVm0GlXEVLcthuuP5d1XIsuYgQj2ihsy5HVrNUcsakkzhg/UIOzbv8LzdsoN4W/tcqcomaeRki6E+LyOfso4Gs0evshNK5eZYnaBn4krcM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA0P287MB1205
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 06:05:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134206
Content-Type: text/plain; charset="utf-8"

From: jacksonjjjames <jackson.jj.james@bti.bmwgroup.com>

This patch applies the upstream fix as referenced in [2],
using the commit shown in [1].

[1] https://github.com/nginx/nginx/commit/ddde692db11ab8238e9ca661007f64c9f=
6d764d2
[2] https://nginx.org/en/security_advisories.html

Signed-off-by: Jackson James <Jackson.James@bmwtechworks.in>
---
 .../nginx/files/CVE-2026-56434.patch          | 71 +++++++++++++++++++
 .../recipes-httpd/nginx/nginx_1.24.0.bb       |  1 +
 .../recipes-httpd/nginx/nginx_1.26.3.bb       |  5 +-
 3 files changed, 76 insertions(+), 1 deletion(-)
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-56434=
.patch

diff --git a/meta-webserver/recipes-httpd/nginx/files/CVE-2026-56434.patch =
b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-56434.patch
new file mode 100644
index 0000000000..b249585f9c
--- /dev/null
+++ b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-56434.patch
@@ -0,0 +1,71 @@
+From ddde692db11ab8238e9ca661007f64c9f6d764d2 Mon Sep 17 00:00:00 2001
+From: Roman Arutyunyan <arut@nginx.com>
+Date: Mon, 29 Jun 2026 21:49:27 +0400
+Subject: [PATCH] Avoid duplicate subrequest finalization
+
+Previously, if a subrequest was posted twice, it could be finalized in
+both calls, excessively reducing r->main->count and potentially leading
+to a use-after-free.
+
+The fix is to avoid posting a request if it's already posted. Also,
+as a hardening measure, r->write_event_handler is now reset to a no-op
+handler during active subrequest finalization.
+
+The problem manifests itself in ngx_http_ssi_filter_module during
+unbuffered proxying. If a subrequest is created for an SSI include
+statement while the main request has some data postponed by another
+include, this subrequest becomes double-posted when the main request
+data is flushed. The first post comes from ngx_http_subrequest() and
+the second one comes from ngx_http_postpone_filter(). In case of a
+quick subrequest finalization, the above mentioned problem happens.
+
+Reported by P4P3R-HAK.
+
+CVE: CVE-2026-56434
+Upstream-Status: Backport [https://github.com/nginx/nginx/commit/ddde692db=
11ab8238e9ca661007f64c9f6d764d2]
+
+(cherry picked from commit ddde692db11ab8238e9ca661007f64c9f6d764d2)
+Signed-off-by: Jackson James <Jackson.James@bmwtechworks.in>
+---
+ src/http/ngx_http_request.c | 12 ++++++++++--
+ 1 file changed, 10 insertions(+), 2 deletions(-)
+
+diff --git a/src/http/ngx_http_request.c b/src/http/ngx_http_request.c
+index 514c021..585e768 100644
+--- a/src/http/ngx_http_request.c
++++ b/src/http/ngx_http_request.c
+@@ -2454,6 +2454,14 @@ ngx_http_post_request(ngx_http_request_t *r, ngx_ht=
tp_posted_request_t *pr)
+ {
+     ngx_http_posted_request_t  **p;
+
++    for (p =3D &r->main->posted_requests; *p; p =3D &(*p)->next) {
++        if ((*p)->request =3D=3D r) {
++            ngx_log_debug0(NGX_LOG_DEBUG_HTTP, r->connection->log, 0,
++                           "http request already posted");
++            return NGX_OK;
++        }
++    }
++
+     if (pr =3D=3D NULL) {
+         pr =3D ngx_palloc(r->pool, sizeof(ngx_http_posted_request_t));
+         if (pr =3D=3D NULL) {
+@@ -2464,8 +2472,6 @@ ngx_http_post_request(ngx_http_request_t *r, ngx_htt=
p_posted_request_t *pr)
+     pr->request =3D r;
+     pr->next =3D NULL;
+
+-    for (p =3D &r->main->posted_requests; *p; p =3D &(*p)->next) { /* voi=
d */ }
+-
+     *p =3D pr;
+
+     return NGX_OK;
+@@ -2585,6 +2591,8 @@ ngx_http_finalize_request(ngx_http_request_t *r, ngx=
_int_t rc)
+
+             r->main->count--;
+
++            r->write_event_handler =3D ngx_http_request_empty_handler;
++
+             if (pr->postponed && pr->postponed->request =3D=3D r) {
+                 pr->postponed =3D pr->postponed->next;
+             }
+--
+2.43.0
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.24.0.bb b/meta-webs=
erver/recipes-httpd/nginx/nginx_1.24.0.bb
index 8dab9f3326..4a268b0ba3 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.24.0.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.24.0.bb
@@ -26,6 +26,7 @@ SRC_URI:append =3D " \
                   file://CVE-2026-42533-4.patch \
                   file://CVE-2026-42533-5.patch \
                   file://CVE-2026-15176.patch \
+                  file://CVE-2026-56434.patch \
 "
=20
 SRC_URI[sha256sum] =3D "77a2541637b92a621e3ee76776c8b7b40cf6d707e69ba53a94=
0283e30ff2f55d"
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.26.3.bb b/meta-webs=
erver/recipes-httpd/nginx/nginx_1.26.3.bb
index 658b1c0fce..2e13f308a1 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.26.3.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.26.3.bb
@@ -6,7 +6,10 @@ DEFAULT_PREFERENCE =3D "-1"
=20
 LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3Da6547d7e5628787ee2a9c5a3480eb62=
8"
=20
-SRC_URI:append =3D " file://CVE-2026-28755.patch"
+SRC_URI:append =3D " \
+    file://CVE-2026-28755.patch \
+    file://CVE-2026-56434.patch \
+"
=20
 SRC_URI[sha256sum] =3D "69ee2b237744036e61d24b836668aad3040dda461fe6f570f1=
787eab570c75aa"
=20
--=20
2.43.0

