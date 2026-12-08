Received: from MA0PR01CU012.outbound.protection.outlook.com (MA0PR01CU012.outbound.protection.outlook.com [40.107.57.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5931.1796706291826218260
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 21:04:52 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bmwtechworks.in header.s=selector1 header.b=eCsWTjJq;
 spf=pass (domain: bmwtechworks.in, ip: 40.107.57.54, mailfrom: upstream_ip-jj@bmwtechworks.in)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y3srxG77p8DbW+lnkA6kvi+/X7Rvr7By4HqJ6aN/xZeqXjZPHkJzoCgDS7w+mICnxvA3OJdVQwpC8a+38dVPSH0HnpF2X6ge/gPnyVPXt6jMcmwHJXR6ssYsuU40OJ+8XM7+6YPPrIJiJl3CJn/L1e09EUpKhDP47k9Y5eTRaPFJI0J2ZAkSt/KhfjAUGgzG+S675JBkTnAIx6xrolmkrxAEM4asmeI27Aw20Avu/JerujnhLcasCcLEXflbR2ltSvYsDMQ1+rsuns7F+PNDaFhXxM9VeJ7yhHW4t7sIca/fAf31LyfuCDqjPnWFtYAQSJrZSWk/MHOnZkIDdrCYNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rvqvVlE02jZhe+6R0jCRfARNa62yo+9uyss3ij4MsC4=;
 b=kV4J667xgbIIaic9yIzm16k76TfRJK8CFzgIXr6tizUZdSG6tnSYjCqzMIIwSQuKafXzl9vKML4sWdmsTzcPfFplWHXI+FJ8WnPMwfVf0UPbO75MXUtNiwAWcyTS7Hl+hNS0HvNHliajIyul78blQ6pVd1NHQKxjJNEDLvSvucDJ4HBNmaFW8XCqYjFjP3BYvNdygAPyz0grihwZ+sq4euCf8fzqOQIQw5/N99XcWyZBp/81uDFWZg2UJwkshYRsRP8Db9h+3JnjDE3vo+XaYfXVrS/29Ddl58F6FsQ6w0CZL4g8QPgVO3Bf6S+5rUTl88j5yO/VMQO9UjKCrwOC7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bmwtechworks.in; dmarc=pass action=none
 header.from=bmwtechworks.in; dkim=pass header.d=bmwtechworks.in; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bmwtechworks.in;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rvqvVlE02jZhe+6R0jCRfARNa62yo+9uyss3ij4MsC4=;
 b=eCsWTjJq88BjVCFs4gK6rutevhO27bEhlTMw2ykeYZ9wp11vm1nbthbOPdZSzj+1nXU2ryskCAO/rgTJlZ+H29PiOB7LKPaKVRo5OnRW09vbHtFtxTjfTsUVztSVcAT2KkBq/TqScCECehP3THDQ1ZklxH2M2ukCtDylbFJRZ2h4gWBQg6mtsGfubcd0n0YagwMyjNnETQrXp0kcVsYhr+uRo6sf/kjmiZOVGTQbRCjzKzT7ZiGRYsaCefa0T0L84s3JbLoi1pv+KZrziks/mY2kqvcvZsizq5xlP8ezjey8+DLZa313G+ZsUnXLIpawUE60ZeOCzmv1GBDxopdp4Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bmwtechworks.in;
Received: from PN4P287MB5052.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:308::12)
 by PN2P287MB2159.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:1c8::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 04:47:30 +0000
Received: from PN4P287MB5052.INDP287.PROD.OUTLOOK.COM
 ([fe80::fe2f:5529:1a86:4f36]) by PN4P287MB5052.INDP287.PROD.OUTLOOK.COM
 ([fe80::fe2f:5529:1a86:4f36%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 04:47:30 +0000
From: Jackson James <UpStream_IP-JJ@bmwtechworks.in>
To: openembedded-devel@lists.openembedded.org
CC: Jackson James <Jackson.James@bmwtechworks.in>
Subject: [PATCH 1/2] nginx: fix CVE-2026-56434
Date: Tue,  8 Dec 2026 10:19:11 +0530
Message-ID: <20261208044913.2023091-1-UpStream_IP-JJ@bmwtechworks.in>
X-Mailer: git-send-email 2.43.0
X-ClientProxiedBy: PN3PR01CA0087.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:9a::12) To PN4P287MB5052.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:308::12)
Return-Path: UpStream_IP-JJ@bmwtechworks.in
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PN4P287MB5052:EE_|PN2P287MB2159:EE_
X-MS-Office365-Filtering-Correlation-Id: bab529db-0b4c-4f6d-f870-08df54e65dc1
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|52116014|23010399003|1800799024|366016|11063799006|261009223027099003|13003099007|55112099003|18002099003|260925021911599003|260925021311599003|10067099003|261028144727099003|260925022911599003|56012099006|261102123227099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|38350700014;
X-Microsoft-Antispam-Message-Info: biDHAV2uNIyLKhUDbC16UwtLwbr/Nfxk+2hlXbVM1KjhEWg9hcSKD26+STUXfX+OVyJHsgauRmxe2TYSDVCHnTSoGy5cuFx7lS4yQJwuE06Cdjx124KCR2MHPy4QK9GOKbwatbzbTmhYWhh6PmOAZ5WfghN/qOZq2cKhfoPVzByNB/6nlz60CtuKE0cp2E/eePdqQtO0z08qFqNc/ufCTqgVZoZmf3ZDaOY1iBjhCP3ZHhBamnlyI9aRFzzFfqTe9w1Pds6wUnJeXfV5WpgoUInwYqlPVfjTVNE9+ZUwSqs+2UhaXVsc9xImlOkW+DsmrOdCEEsJ7nlqr2sUdWd/nyZgGu0Pk1yjkR0BIiXLBjzSqUj7PPciHp0VK2gm/fb93adfH0CnKX2FcBn3T4+xr4yNIqIZZGXayJkY9TCwcDUJgXYSNYnopFXhGyTzbIA4LpGRXDUN+BCOQgPebvewmOtUCpmuVh2hGGMPCDs+WY8onOju2dLZNdaK5uthmn3EA08p65JyDmUBfN07/z8HEX7tune1azWuWYsl+oBjlxToWY+x/PucLe4x3izS4eqVeLghYsawj+Ks2xwWmyZg8giR7Iym/b9DDDKUhfm+DQNG2ngHmo6Y2BCU9KJEhTVAHYAppSABmxIuQtMeIIfGoAHC5p7J+nUO5mqeg8UYSHU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PN4P287MB5052.INDP287.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(52116014)(23010399003)(1800799024)(366016)(11063799006)(261009223027099003)(13003099007)(55112099003)(18002099003)(260925021911599003)(260925021311599003)(10067099003)(261028144727099003)(260925022911599003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(38350700014);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?p/lNAz7frb59QR08feVPNnoY8MRK2U4bOqOrp5VICIiI9tvBRZkjpFoDZ/s7?=
 =?us-ascii?Q?ANJOLj6TFyrpEnBnGDwB7eMsOS23ogIepvpuvJKF2gtop89/mudoIeen9SZ7?=
 =?us-ascii?Q?jcWWqBVnTZ0v3F7WpcAnccZiEZ9wBwdXErdfvtkNCU3/QsxyP3tFfbmgcL2k?=
 =?us-ascii?Q?Aj0bJsPxVAYKzciqFO/SUPAUHEkDD1/jEgJAIHQQ7VbfIzPMpOLIc3S10/2p?=
 =?us-ascii?Q?nn79dNhWEAQEvunrMsGqgPZTX3SfbAHcCESx5g+2TSJYLXmkPpFkwcxa/EeX?=
 =?us-ascii?Q?J47EZ7WjVaYo8undFzLZ5oP7JcAwGE2fJMQD1WFuRogdtK+WVeFO26+yQ29+?=
 =?us-ascii?Q?o75JevnjEbPjw1HCY/sDH7R5bPfwEoX8r2fHXExQe91wO2R28DH9M/28MpzE?=
 =?us-ascii?Q?PDhlW4/LfziPUiW1yvIeRpFg2jCT/4RDeTPsIhb76F88vdXxFudexcw1dgae?=
 =?us-ascii?Q?kuEfit3VOD9G4IJ0ZR1REi9PrndXmhRgxiJlwCcMlGf/rr+IApBXY7Xe/KBM?=
 =?us-ascii?Q?hvv42ABHIabUcQNSiJN7zEupqpV0SYvQBwueIxvkHyp5IJ/6l6NAJs/a3ckj?=
 =?us-ascii?Q?n0nz+5N6mkzOFDPhmVcIYgiF4Bw+EkB+z44eKFCh/K5FZwR/Ztq+NFtCp/W+?=
 =?us-ascii?Q?LSgAcqFu9GXdF3Wu+5hrL3Zf9UDXkL+ut6zC5MGI/ONzQB8SGm3wcSuxGJ7B?=
 =?us-ascii?Q?wncJfyA5io+ENSilIG1HbbFtJ/QyTBp5sI7QDBtpJtxvclnxoNFd98/7yV/P?=
 =?us-ascii?Q?G/15qSl+ZIoyoKgzZnzujVhTYKVgcYcv8aMcSxBhc4+fRQ70NhI8PmCz+QH+?=
 =?us-ascii?Q?CkND+HgAHkgXaoS77zdLpGpqJbH/+XDojEab7SjNvZVcnI2CUfP5So/9NJhz?=
 =?us-ascii?Q?2lSM4+jMFm4Q1gKleU/ldhuyeii2mClyvoAD3ejM+gRcYHG6nflOTa2fqyCr?=
 =?us-ascii?Q?GeCwAV5HDS/0KhhRqtbXc8Qenjm741MueVabF/vTgUA1aqjCmsn0jlVH86PQ?=
 =?us-ascii?Q?VC1VDwz+nPyNXC7hLJ3F49tN6F+ZnGVbdpL2bb1fZjUoFbLR1keqzbbs2kCW?=
 =?us-ascii?Q?i+oGWlWCVKUmdDPa4++d0pHzwcbO4EN//uMvnOvmpKx+7xU4Xd1Pu6Vo/JVz?=
 =?us-ascii?Q?hJi+Pmz5b5qVfFWrJPWfRK2SUPy/4hpdcpFo7+BqYFZX6W2B8q4Oq4emxl4A?=
 =?us-ascii?Q?AV3b4/tofgMoCkZY27KxOSnwS3N7UXB3jUJLm4R5Z4XMZAN8gjwkWsFvmryq?=
 =?us-ascii?Q?Jy3rpLyeoEbmC04ae0Vxftp4KXrtOIWLSZKTAchHcw49omIfJ1QXEzDAFn+z?=
 =?us-ascii?Q?4V0agnW5qdlcf2KjbQPEalVSg9vsyji41VGqQTkAlhgXWmkJkUKz0uxxOgLC?=
 =?us-ascii?Q?NexXLT4W+SJw3vrvU+xQc9V+ewwEjj73E6ZG+rhMDZ2FDXh8DP8SmL3WjMwh?=
 =?us-ascii?Q?eyj2YNoGciRhXfoDrpV72cChdzVkHlUOtjoYtIDpFggIDKHkgcLz/OTjBOpR?=
 =?us-ascii?Q?WvKj7D6sG5jguEizjhrZ7Nz9/rVF80g9tRWyrJcQwbnUomYn01ci6wgoy56r?=
 =?us-ascii?Q?B+81eKIcnO0VXeMp0yJrCC3El35RBTNQwC0EsC9E27raloIwl93E3WWHj/Sl?=
 =?us-ascii?Q?a5Zba/jFTdZFZvriyoxQYNQrUbU3TBCxheFJ8uCM26DqYjQmnwCbLUmHtdtA?=
 =?us-ascii?Q?msdRxPNLjnNPy2R+rRmyi5Linn6H6zL64TDMqNtZsfWCGgC4BS1xcLZ7wGdu?=
 =?us-ascii?Q?+Hl6yvHoH8ha4tu7xqZF6tRPjg9zPzc=3D?=
X-OriginatorOrg: bmwtechworks.in
X-MS-Exchange-CrossTenant-Network-Message-Id: bab529db-0b4c-4f6d-f870-08df54e65dc1
X-MS-Exchange-CrossTenant-AuthSource: PN4P287MB5052.INDP287.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 04:47:30.3588
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 970fa6fd-1031-4cc6-8c56-488f3c61cd05
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JH42PkMfTxMF06cS4ohuk5+rjibOtexqwl2L6Q5fG+jg7tZKI438rG927e1xlStqIENOx7Zm92UiyOKwZbWn18V88DoX3Xotw2VK3n6sm0o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN2P287MB2159
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 06:05:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134209
Content-Type: text/plain; charset="utf-8"

From: Jackson James <Jackson.James@bmwtechworks.in>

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

