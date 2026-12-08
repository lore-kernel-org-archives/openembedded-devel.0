Received: from PNYPR01CU001.outbound.protection.outlook.com (PNYPR01CU001.outbound.protection.outlook.com [52.101.225.22])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6498.1796709302468684864
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 21:55:03 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bmwtechworks.in header.s=selector1 header.b=tfWLP2vU;
 spf=pass (domain: bmwtechworks.in, ip: 52.101.225.22, mailfrom: upstream_ip-jj@bmwtechworks.in)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jq/INq6d4KRA++QLcItKpi1RijzaKIEeyGE7FU1fES5VfJ5V3Ffq9roxOxDGSWMV+Ig7F7HAu7LtRZttShWhP1uLn2UQheJ2cCWye+pOLXTbLKL6Mt/lySa26crX67UMG7A4BeEtO2F0bGt/VkwsP2x88cNarm+avwC/il19jzEywnmMs3o9b+yqaw3a4xDspHR2JRZeEtH+WUkErphONfiaTnUnUe3BwzCkF5P0oQINXmjxUrlak8uMl1wK34IJz0CJ0HfiIVPFNo52cxjJO5SW7QSCjxdjXHOWBO8hFlx9w7BqXSQK/cnROMKJUWfDhJudaLchnFDHLsMcduFCGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rvqvVlE02jZhe+6R0jCRfARNa62yo+9uyss3ij4MsC4=;
 b=CWnGK/QXJr61uC3QW2LKOY8A1HLgcRV+xSpnD8wuSF+6nsBqMZ4oSUxr3CPVeq9kvwUiADCI6VP2rFlj3QaMi9Eb6kQZvpn+I25rVidWNRwe5PbubLADaJLmk0NcAPwPK6em43YHGL8O2tOPlwSpcXq91glR26IGBdYxm7lg9V5g1hzd6q/M/PUUQ83JJea+Y1SinB8dBE76SjkopoiKcRYkzfSKmwS4qacXqaMNG+/umNyCf1FUGl8dSXM1i2eVKSWw5nIVQo0k61lWb01vT1QtcwHwr0xNP3KuYPCsZzOgDurTdbWkIEvA+UnViRLtaVTqcARGZ/9jpCUJTa2zWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bmwtechworks.in; dmarc=pass action=none
 header.from=bmwtechworks.in; dkim=pass header.d=bmwtechworks.in; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bmwtechworks.in;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rvqvVlE02jZhe+6R0jCRfARNa62yo+9uyss3ij4MsC4=;
 b=tfWLP2vUGWnnUB7fLMsPv7k3ukNKtiHA0d0QSB/qcHVTMTEgHqF4LyUd5aTCqxQ41kFGU6vpOcEJwublqZACc0LZtwi4bQQT/IP9mtcixxsb9bCNndeBu4bF8HWwqXnuBKyJheowJctKIk7ay0LjuQMH5x0d3LOIKdQ+D4Z8Nb1i2gxH7FF7XjjhCloJ0XcdYPLRdxvBB1UaoCEfRezjVwnHlBTX1KHLtlG6AQfcB+h3IEiGe3oL6oXhjiGzPfsHqLVrF8bbaBDDg2r4IMoNGUqGZDvc9AazrkiY0mTbtIjk6+XoopRcb6mNcm9pkKCMcgnYx7mVsGz+8QyhDLqyXA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bmwtechworks.in;
Received: from PN4P287MB5052.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:308::12)
 by PN4P287MB4446.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:2df::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 05:54:55 +0000
Received: from PN4P287MB5052.INDP287.PROD.OUTLOOK.COM
 ([fe80::fe2f:5529:1a86:4f36]) by PN4P287MB5052.INDP287.PROD.OUTLOOK.COM
 ([fe80::fe2f:5529:1a86:4f36%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 05:54:55 +0000
From: Jackson James <UpStream_IP-JJ@bmwtechworks.in>
To: openembedded-devel@lists.openembedded.org
CC: Jackson James <Jackson.James@bmwtechworks.in>
Subject: [meta-webserver][scarthgap][PATCH 1/2] nginx: fix CVE-2026-56434
Date: Tue,  8 Dec 2026 11:26:41 +0530
Message-ID: <20261208055642.2032639-1-UpStream_IP-JJ@bmwtechworks.in>
X-Mailer: git-send-email 2.43.0
X-ClientProxiedBy: MA5P287CA0165.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1ba::7) To PN4P287MB5052.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:308::12)
Return-Path: UpStream_IP-JJ@bmwtechworks.in
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PN4P287MB5052:EE_|PN4P287MB4446:EE_
X-MS-Office365-Filtering-Correlation-Id: c953017d-4f79-4af7-bb14-08df54efc8a6
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|52116014|376014|23010399003|1800799024|11063799006|261009223027099003|261021123027099003|261021121427099003|18002099003|13003099007|55112099003|56012099006|260925021311599003|260925021911599003|260925022911599003|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: JIVKnj8w46MUsbcC3fVIr4FYFJMq2E2LzoRWXDwLdbQ6QC/Inc9qosg8yAaq8O/xGOF93vtmVK6GxCqw9PkJhHd1ZdeKsEXT2uNIPKcnFl4A/VN7aOk+CBpwf52Dmmy4mwP2D2fsLLkt5ZL0KxmdyGnlKKoagLjZGnD+ZZahuLURySY7/XcY4CbVXItKgMire/l0Vx8GhHVrCL8hpR1a2jBhhpUSPevtOomhkms6si3gMr3pPF722ULRQRCsQzlrepaqdYQFzEU0FUzisFNT2cjJ0rGroaWyorKcL2ah+5YbM4YVvGqaT/Ax6LH82kBCEalfWmbSZKdwymDLLd6LVEirtHidmqf8lypscpV+jzSsJMbPfVSpEnPOV3GZig9hqtFO9+45bOL6jf81KLx2L01yakHIQf4VQADVTJjbfzskFQWh29B3UX3fXM/Ea3NALIoajLU2zDeLF0or6n6xFZ7q8LoWNzeLRiqxyRg0j/lczTe/DfK5IzD2x9TKbVn0Q96T9Ggu3RKLvXtLRYVosUd/mscbiPrXpOOsd9+5/BlZpd9Hb/BRRvKZKwnsqsnt0RXkiy4vM8ID3kT2lbuMMNKlgMwhFJOcH/hJsFze24JwNNmuZM+4x/2hRIGzVc1aBYKKHE5zsjeyQgROOuZnZoNVVVNyvjMw13vFrfdctY8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PN4P287MB5052.INDP287.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(52116014)(376014)(23010399003)(1800799024)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(18002099003)(13003099007)(55112099003)(56012099006)(260925021311599003)(260925021911599003)(260925022911599003)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+/hiRQpCLQFGHDhYhGAN5Gy8YYRYhFO17mq3REQIw4U7hqMW6Wd+26VINIw3?=
 =?us-ascii?Q?EipLBy3FHKBW+Xarmn78XlwCIUgWefe/nbuJe6k0WQgtKL3ExQZ2TqsrcD5z?=
 =?us-ascii?Q?tWRQirJl+UOSx1F80vArxOxo+cHWZPe/uCz5asbvfnf9nrgAfBvKu7KPt6Hv?=
 =?us-ascii?Q?S/UMSpbM+WDsoQfIYCKnS4Deh1nkLVTFKOcqdbHv+mN31HmUXq+0z/EN0EZk?=
 =?us-ascii?Q?pChfC9LXnuilBi8s/LsItMPtvHs9EFOyGiolpGR+gbVMvBbcR0VqmlyIuNWK?=
 =?us-ascii?Q?GP21DO3NTlnF43zeRGoXFjS7PO5JSHXbSyA3s49T24X6OH6b2b9ytu+gFkTL?=
 =?us-ascii?Q?Dpl+Hgnop2veNS3TKKiQqH6SDAjf15KSGfr4xykbwpY7h+gZYpcSHPuKIbcQ?=
 =?us-ascii?Q?Dtw9nLFKpsZbTKM+MaWs/55pM0OwtkwWJB+QBvnuqlkwmlR04HVHGHl0pwYz?=
 =?us-ascii?Q?pZEOSCMe7jQoowWENCosL62avogqZKBNTC2pk+FCYMyAOYDcmwqzBOPWnYVt?=
 =?us-ascii?Q?hldXzZGoDUCyAH/EwfyBcp0Z85ScK1RbqAY1nkqmAKWW/C1oDMEdV4ynS1em?=
 =?us-ascii?Q?tWvvWt5RA2ijt7TQy9YDt0Y4l+77I8+Z4NgJwy02zTXaO+wwdcFp25n4qDx3?=
 =?us-ascii?Q?reXi0Y/nswX5OpVINsS8zlxVsNWWiZqbIsst+sImTZsEDkS04KzUcJ4fvt29?=
 =?us-ascii?Q?thk/YxZ68GsBDCSotC80EQ4kyPqFL7HHnusfxhwHfVtswhVgGe7vyl+v+yMQ?=
 =?us-ascii?Q?qIx0+foYtI7nco/WVUg+wR6y55V5VH+/N8HOSgNahQgxWbBBw44OB6oyOqN3?=
 =?us-ascii?Q?7a9PPLc8rE1cLDxsNom3PkMA/QZA0NhdGudMengCgHDTRO9F1KAjWcio/ykt?=
 =?us-ascii?Q?KgEtqEFEvzRkYxxov1E4xSzGdCirGd0LLUA7xTgmcGGYcfZss6wzlW4IqD6u?=
 =?us-ascii?Q?v2VZXQTMBqP4hlNLvfbMv+Abj1D1jj3yaS7jE6T40GcI28aZ8L0d2OvXAqLk?=
 =?us-ascii?Q?Nu8xabk9+qLbIU8a48eqOstxgN6vVB0M2fmxubIU3ltNsB69iY9HvMImcrP1?=
 =?us-ascii?Q?etweTusS1RqnNtn2VVn1oui3pvu8qjMnwVxNEPZOAvcEaXLg52nNT1LALf12?=
 =?us-ascii?Q?sV0HxsLV6bWEuYXFHcdZzqtf9IZoPR0xQMZ0q6iWWu33CuCx/7rcLt6SZUPK?=
 =?us-ascii?Q?wAjY0epo1nw481GwA2CzAfS01xh0qrNEZ4xKDi5PBuMfHGgP9m0PBT19+tFP?=
 =?us-ascii?Q?r4WJ5iKopwgQ8exKy7eegwn5pd1ms2grrY02PZkl0NyhBAyfh5ZYleT+wTDk?=
 =?us-ascii?Q?BeubP6JQDuh44wxW6oSF4ri6Qt2FJ2wmqQ5d+a9uNWgPwnMxv6kwAlpbjrMa?=
 =?us-ascii?Q?Kzd3K0we5NdWW1ya/8YiVsNl9kMSoQTPWgBFnjxJgcoQxWK90lZ7A45NEOqP?=
 =?us-ascii?Q?rlUsja6H3M6ft37abvRdVgSOOvVpUPx936M2ypcZH/tn4NO2FYidcbaZYRzK?=
 =?us-ascii?Q?Ozoku5cc0se3CkLEMwGUmtbDctHbQInV2eYWxdE3RxJz1AsssWldCOaAMU+w?=
 =?us-ascii?Q?JUHsS/cFVuo6KITo9hWv2KeBJXD/inEGXgTLa5YEa3nRv5ui9kk4cokXhXkp?=
 =?us-ascii?Q?uJ/qIG09+UFUBBWUI0Igib22+ZEJSoVqk1OxWt5UcLl/MUhaM+4Uv5/+e426?=
 =?us-ascii?Q?UGEo30Jy1t+KSkUlKYD/t9ozRP+9BgUgD9776lISakUowQVwuU+Kd0YTZP+A?=
 =?us-ascii?Q?fAh4BgnXXvMG+qu04rS8Yw6UwcBv68k=3D?=
X-OriginatorOrg: bmwtechworks.in
X-MS-Exchange-CrossTenant-Network-Message-Id: c953017d-4f79-4af7-bb14-08df54efc8a6
X-MS-Exchange-CrossTenant-AuthSource: PN4P287MB5052.INDP287.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 05:54:55.1355
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 970fa6fd-1031-4cc6-8c56-488f3c61cd05
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tzu51sO43SqRzH96OF0PXVxaFYkQ8Q56K2VeO7fn3MPLqqKkGoH+O1G8YuVbxWW/a8/pKkrbJn/50e9mp4kqHSnH6utyJ01/jLwpwwIkfRE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN4P287MB4446
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 06:06:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134210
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

