Received: from rcdn-iport-5.cisco.com (rcdn-iport-5.cisco.com [173.37.86.76])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6119.1798012270993166078
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 23:51:11 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=E645vcnG;
 spf=pass (domain: cisco.com, ip: 173.37.86.76, mailfrom: cvirendr@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=7346; q=dns/txt;
  s=iport01; t=1798012271; x=1799221871;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=iL4aisMji7361+TV+8+UgxxdD/fJ2D+rrDlGadlTc68=;
  b=E645vcnGDBLVUNVtYt6aXkfZFxS3KJil5t14DMLbnRkI21lFZQevIjsE
   RB6Ktxa41jLvVvwMSqbpJHpr1hFxenCzlloWrT8ex8IARXNvD2JgrSG4d
   SKm+cDlV0nOYitDx/VDKY69MwhgZl2yv//1jGGcHEYjO7bzXEOA0y3lTh
   oXuHjHO+5nHt2RfOvQa/Q4G2lq2XSZaEA3YJnVzZgkImrCKG8wFi3mFJd
   ZyTc9AZtpVwW6KSWTCanO9+8WiRbVou/Yam+qDinNIwWOy2WBrfzadIUq
   cC7iU0JBx7bcdXnAHxS0/BNf5IBKXHFGiSV9SPlcunKR0je1Fgp0SvsMY
   g==;
X-CSE-ConnectionGUID: iBiSdCWKS0mCMc+kbte7Pw==
X-CSE-MsgGUID: YO1IKGc6S5qbqlFXGmKjqg==
X-IPAS-Result: =?us-ascii?q?A0BYAgD7fCtr/5D/Ja1aglmCGD91YUJJlCyBNWyLeZIzg?=
 =?us-ascii?q?X4LAQEBDzcNBAEBky8CJjQJDgECBgUBAQEBAQoBAQUBAQECAQcFgQ4Thk8Nk?=
 =?us-ascii?q?BIBLQsBGAFZAwECWiMhgipYAYJ0AgERvF+BeTOBAYMpAT8CQ1DbNAELFAGBO?=
 =?us-ascii?q?IVCiCpdGAGFACcbfYEQglCCL4EFgVwCAhiBHoZuBIMugVSNCgKBRYosSIEeA?=
 =?us-ascii?q?1ksAVUTDQoLBwWBaAM1EioVbjIdgSM7F4EHGwYFgRyBHoESgQNbgSsmXiGBB?=
 =?us-ascii?q?oF1AoJQggACAUZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJj8VDGcLGgVgC?=
 =?us-ascii?q?AINDHE5EDAcJC8FFyY8GweBDCccGhYOAiUGEx8LgQIYBQdmBxUnKCINSBEsF?=
 =?us-ascii?q?CMVGQQ+bgeVVIMiASwQUQEqAYE0MAcbDR8BR5JDkmShEYQthHaHMJU8GjOqc?=
 =?us-ascii?q?wuYfY4LllWEa4FoPIFZTSMVgyIJShkPji4BCguDYIUTwwUkNQIJMgEBBwIHD?=
 =?us-ascii?q?gMLgWiQAYF/AQE?=
IronPort-Data: A9a23:8OC3NqzmWY4nX83PcP96t+dnxyrEfRIJ4+MujC+fZmUNrF6WrkVWm
 2ocX2vUbv6Camv9eth0bdi09RgHuZbXnNBiSQc+q1hgHilAwSbn6Xt1DatR0we6dJCroJdPt
 p1GAjX4BJlqCCKa/lH9aOWJQUBUjcmgXqD7BPPPJhd/TAplTDZJoR94kobVuKYw6TSCK13L4
 4KaT/H3Ygf/hWcuaDlMsspvlTs21BjMkGJA1rABTagjUG/2zxE9EJ8ZLKetGHr0KqE8NvK6X
 evK0Iai9Wrf+Ro3Yvv9+losWhRXKlJ6FVHmZkt+A8BOsDAbzsAB+vpT2M4nVKtio27hc+adZ
 zl6ncfYpQ8BZsUgkQmGOvVSO3kW0aZuoNcrLZUj2CCe5xWuTpfi/xlhJEAcPLYU0dlUOjlL3
 tkTazMHch3cv/3jldpXSsE07igiBNPgMIVavjRryivUSK55B5vCWK7No9Rf2V/chOgXQq2YP
 JVfM2cyKk2cP3WjOX9PYH46tOy2h2PydTFCgFmUvqEwpWPUyWSd1ZCwbYuMJoTbH5o9ckCwl
 0Wf3kfWCU8hacWV0D6rwl2ppe3WknauMG4VPPjinhJwu3WU3mEVBRgcWFe3rPX8hkOgVtZ3L
 00P5jFoqrA/8kGuRNTxUxC05nmesXYht8F4CeY27kSJj6HT+QvcXjdCRT9aY9tgv8gzLdA36
 mK0cxrSLWQHmNWopbi1rN94cRva1fApEFI/
IronPort-HdrOrdr: A9a23:kw/7769KVTP7kJYKvEluk+DoI+orL9Y04lQ7vn2ZLiYlEPBw+P
 rBoB1273LJYVUqKRIdcLK7WZVoKEm0nfUe3WB7B9iftWfd1FdAVLsD0aLShxv9Bib56ulRkY
 1kc6R4FZnMKGISt7ee3OF9eOxQp+VuN8uT9IPj80s=
X-Talos-CUID: =?us-ascii?q?9a23=3AuPIosGlxRfIj55PtrkcUwBf3/97XOXz3zUzcCHC?=
 =?us-ascii?q?bMj5sY5ieClya5K47q9U7zg=3D=3D?=
X-Talos-MUID: =?us-ascii?q?9a23=3AHFyX4AyB9LP4Ww6CcUEmDkFbH6iaqJWJUWEuvp5?=
 =?us-ascii?q?YgJSdPzV0FQeyiRe1W4Byfw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,122,1794873600"; 
   d="scan'208";a="559140927"
Received: from rcdn-l-core-07.cisco.com ([173.37.255.144])
  by rcdn-iport-5.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 23 Dec 2026 07:51:10 +0000
Received: from sjc-ads-22317.cisco.com (sjc-ads-22317.cisco.com [171.70.24.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-07.cisco.com (Postfix) with ESMTPS id 06389180003C6
	for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 07:51:10 +0000 (GMT)
Received: by sjc-ads-22317.cisco.com (Postfix, from userid 1893823)
	id 9E941CC1288; Tue, 22 Dec 2026 23:51:09 -0800 (PST)
From: Virendrasinh Chauhan <cvirendr@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [Internal Review][meta-oe][wrynose][PATCH 1/7] nginx: fix CVE-2026-132779
Date: Tue, 22 Dec 2026 23:50:58 -0800
Message-ID: <20261223075108.1415446-1-cvirendr@cisco.com>
X-Mailer: git-send-email 2.44.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-22317.cisco.com [171.70.24.49];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.70.24.49, sjc-ads-22317.cisco.com
X-Outbound-Node: rcdn-l-core-07.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 07:51:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134946
Content-Type: text/plain; charset="utf-8"

Backport the HTTP and core output-chain fixes for excessive CPU
use with TLS 1.3 early data. The corresponding core patch follows
the HTTP write-filter patch in both recipes.

[1] https://github.com/nginx/nginx/commit/32c3957216a69e7d047f9bfb790ef5b00b6d4984
[2] https://www.cve.org/CVERecord?id=CVE-2026-132779

Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
---
 .../nginx/files/CVE-2026-132779_p1.patch      | 77 +++++++++++++++++++
 .../nginx/files/CVE-2026-132779_p2.patch      | 58 ++++++++++++++
 .../recipes-httpd/nginx/nginx_1.28.3.bb       |  2 +
 .../recipes-httpd/nginx/nginx_1.29.7.bb       |  2 +
 4 files changed, 139 insertions(+)
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-132779_p1.patch
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-132779_p2.patch

diff --git a/meta-webserver/recipes-httpd/nginx/files/CVE-2026-132779_p1.patch b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-132779_p1.patch
new file mode 100644
index 0000000000..c769d87c5c
--- /dev/null
+++ b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-132779_p1.patch
@@ -0,0 +1,77 @@
+From 98cf776e3c035b1819744861fda97841e285960c Mon Sep 17 00:00:00 2001
+From: Roman Arutyunyan <arut@nginx.com>
+Date: Tue, 17 Nov 2026 23:02:36 +0400
+Subject: [PATCH] Avoid repeating send_chain() when it sent nothing
+
+Previously, ngx_http_write_filter() re-posted the write event to
+continue a capped send whenever output data remained and
+c->write->ready was still set.  This was wrong when c->send_chain()
+returned without sending anything while the write event still looked
+ready, notably when SSL_write() returned SSL_ERROR_WANT_READ.  The
+event was then re-posted on every event loop iteration, busy-looping
+the worker at 100% CPU.
+
+The implicit progress check was lost in 00f4be1ce (1.21.4).  It is
+now restored by requiring that c->send_chain() advanced c->sent.
+
+Reported by yxd05.
+
+CVE: CVE-2026-132779
+Upstream-Status: Backport [https://github.com/nginx/nginx/commit/98cf776e3c035b1819744861fda97841e285960c]
+
+(cherry picked from commit 98cf776e3c035b1819744861fda97841e285960c)
+Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
+---
+ src/http/ngx_http_write_filter_module.c | 13 +++++++------
+ 1 file changed, 7 insertions(+), 6 deletions(-)
+
+diff --git a/src/http/ngx_http_write_filter_module.c b/src/http/ngx_http_write_filter_module.c
+index 9188ee948d..a16c04a55c 100644
+--- a/src/http/ngx_http_write_filter_module.c
++++ b/src/http/ngx_http_write_filter_module.c
+@@ -47,7 +47,7 @@ ngx_module_t  ngx_http_write_filter_module = {
+ ngx_int_t
+ ngx_http_write_filter(ngx_http_request_t *r, ngx_chain_t *in)
+ {
+-    off_t                      size, sent, nsent, limit;
++    off_t                      size, sent, psent, nsent, limit;
+     ngx_uint_t                 last, flush, sync;
+     ngx_msec_t                 delay;
+     ngx_chain_t               *cl, *ln, **ll, *chain;
+@@ -308,13 +308,14 @@ ngx_http_write_filter(ngx_http_request_t *r, ngx_chain_t *in)
+
+     if (r->limit_rate) {
+
++        psent = sent;
+         nsent = c->sent;
+
+         if (r->limit_rate_after) {
+
+-            sent -= r->limit_rate_after;
+-            if (sent < 0) {
+-                sent = 0;
++            psent -= r->limit_rate_after;
++            if (psent < 0) {
++                psent = 0;
+             }
+
+             nsent -= r->limit_rate_after;
+@@ -323,7 +324,7 @@ ngx_http_write_filter(ngx_http_request_t *r, ngx_chain_t *in)
+             }
+         }
+
+-        delay = (ngx_msec_t) ((nsent - sent) * 1000 / r->limit_rate);
++        delay = (ngx_msec_t) ((nsent - psent) * 1000 / r->limit_rate);
+
+         if (delay > 0) {
+             c->write->delayed = 1;
+@@ -331,7 +332,7 @@ ngx_http_write_filter(ngx_http_request_t *r, ngx_chain_t *in)
+         }
+     }
+
+-    if (chain && c->write->ready && !c->write->delayed) {
++    if (chain && c->write->ready && !c->write->delayed && sent != c->sent) {
+         ngx_post_event(c->write, &ngx_posted_next_events);
+     }
+
+--
diff --git a/meta-webserver/recipes-httpd/nginx/files/CVE-2026-132779_p2.patch b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-132779_p2.patch
new file mode 100644
index 0000000000..609d030ed5
--- /dev/null
+++ b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-132779_p2.patch
@@ -0,0 +1,58 @@
+From 32c3957216a69e7d047f9bfb790ef5b00b6d4984 Mon Sep 17 00:00:00 2001
+From: Roman Arutyunyan <arut@nginx.com>
+Date: Tue, 17 Nov 2026 23:44:39 +0400
+Subject: [PATCH] Core: avoid repeating send_chain() when it sent nothing
+
+Previously, ngx_chain_writer() re-posted the write event to continue
+a capped send whenever output data remained and c->write->ready was
+still set.  This was wrong when c->send_chain() returned without
+sending anything while the write event still looked ready, notably
+when SSL_write() returned SSL_ERROR_WANT_READ.  The event was then
+re-posted on every event loop iteration, busy-looping the worker at
+100% CPU.
+
+The re-post was introduced without a progress check in b3b368184
+(1.21.4).  A check is now added by requiring that c->send_chain()
+advanced c->sent.
+
+CVE: CVE-2026-132779
+Upstream-Status: Backport [https://github.com/nginx/nginx/commit/32c3957216a69e7d047f9bfb790ef5b00b6d4984]
+
+(cherry picked from commit 32c3957216a69e7d047f9bfb790ef5b00b6d4984)
+Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
+---
+ src/core/ngx_output_chain.c | 6 ++++--
+ 1 file changed, 4 insertions(+), 2 deletions(-)
+
+diff --git a/src/core/ngx_output_chain.c b/src/core/ngx_output_chain.c
+index eb467e06a8..b3a623e1c0 100644
+--- a/src/core/ngx_output_chain.c
++++ b/src/core/ngx_output_chain.c
+@@ -670,7 +670,7 @@ ngx_chain_writer(void *data, ngx_chain_t *in)
+ {
+     ngx_chain_writer_ctx_t *ctx = data;
+
+-    off_t              size;
++    off_t              size, sent;
+     ngx_chain_t       *cl, *ln, *chain;
+     ngx_connection_t  *c;
+
+@@ -787,6 +787,8 @@ ngx_chain_writer(void *data, ngx_chain_t *in)
+         return NGX_OK;
+     }
+
++    sent = c->sent;
++
+     chain = c->send_chain(c, ctx->out, ctx->limit);
+
+     ngx_log_debug1(NGX_LOG_DEBUG_CORE, c->log, 0,
+@@ -796,7 +798,7 @@ ngx_chain_writer(void *data, ngx_chain_t *in)
+         return NGX_ERROR;
+     }
+
+-    if (chain && c->write->ready) {
++    if (chain && c->write->ready && c->sent != sent) {
+         ngx_post_event(c->write, &ngx_posted_next_events);
+     }
+
+--
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb b/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb
index 055b2aba3e..b0041d978d 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb
@@ -35,6 +35,8 @@ SRC_URI:append = " \
     file://CVE-2026-113425_p4.patch \
     file://CVE-2026-121810.patch \
     file://CVE-2026-125283.patch \
+    file://CVE-2026-132779_p1.patch \
+    file://CVE-2026-132779_p2.patch \
 "
 
 LIC_FILES_CHKSUM = "file://LICENSE;md5=3dc49537b08b14c8b66ad247bb4c4593"
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb b/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb
index fb2172fc66..e161d2bb75 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb
@@ -35,6 +35,8 @@ SRC_URI:append = " \
     file://CVE-2026-113425_p4.patch \
     file://CVE-2026-121810.patch \
     file://CVE-2026-125283.patch \
+    file://CVE-2026-132779_p1.patch \
+    file://CVE-2026-132779_p2.patch \
 "
 
 # 1.28.x branch is the current stable branch, the recommended default
-- 
2.44.1

