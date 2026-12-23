Received: from rcdn-iport-1.cisco.com (rcdn-iport-1.cisco.com [173.37.86.72])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6084.1798012270954539266
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 23:51:11 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=Mwj/RENW;
 spf=pass (domain: cisco.com, ip: 173.37.86.72, mailfrom: cvirendr@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=4127; q=dns/txt;
  s=iport01; t=1798012271; x=1799221871;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=Lo7rrfxBHWN0ERFa437J6ju0DqsaVi27+AGa1nwS/qY=;
  b=Mwj/RENWU0kudyeA0Fxl/X/LAuN7U5R9LKu2WaWL0pVw8DbFbg/uHKXx
   OOdoyZUlslqVQEsO95FkQNPMc4hjYZZ+eUcv6wy9nlgdcxZbxeAiwK3p7
   0RK0Im+uJWoauGxnm1g8Ut1QUUYo90TNODFZTinGK6KlfQsyEv//tzJr3
   eY75/356DGtI44ZqwTTelcUAcvkzqltsB+qLGcaK9Cm/NaOaryGK8K/XG
   wPbLF6faND1/9kEE/7I2V5YRR1t/XDsCAL2Ydy56CqLovOB+iCkqu8zZe
   0rimbRNvO2bewA6FSFUtPBHQV0OMTqid0ihxaJr/VAMZOqJm0JQh/5Zc3
   g==;
X-CSE-ConnectionGUID: 7exfnVmoQaWeP2ZFy2KiGg==
X-CSE-MsgGUID: ONKm98ftTve6+l2hkhr51g==
X-IPAS-Result: =?us-ascii?q?A0BcAgBXfCtr/4//Ja1aglmCV3VhQkmULIE1bAOLdpIzg?=
 =?us-ascii?q?X4LAQEBDzcNBAEBhQUCjigCJjQJDgECBgUBAQEBAQoBAQUBAQECAQcFgQ4Th?=
 =?us-ascii?q?k8NkBIBAgEDJwsBGAE9HAMBAi8rIwgZgwIBgnQCARG8X4F5M4EBgykBPwJDU?=
 =?us-ascii?q?Ns0AQsUAYE4hUKIKl0YAYUAJxt9gRCEf4EFgVwCAhiIDASDLoFUjQoCgUWKL?=
 =?us-ascii?q?EiBHgNZLAFVEw0KCwcFgWgDNRIqFW4yHYEjOxeBBxsGBYEcgR6BEoEDW4ErJ?=
 =?us-ascii?q?l4hgQaBdQKCUIIAAgFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBGjU8CSY/FQxnC?=
 =?us-ascii?q?xoFYAgCDQxxORAwHCQvBRcmPBsHgQwnHBoWDgIlBhMfC4ECGAUHZgcVJygiD?=
 =?us-ascii?q?UgRLBQjFRkEPm4HlVSDIj1RARMXAQSBZyiTKpJkoRGELYR2hzCVPBozhASUG?=
 =?us-ascii?q?pJVC5h9jguWBVCEa4FoPIFZTSMVgyIJShkPji8KC4NghRPDBSQ1AgkyAQEHA?=
 =?us-ascii?q?gcOAwuBaJIAAQE?=
IronPort-Data: A9a23:UJkV3qpID03cXKWwpATzr2+4N51eBmJIZBIvgKrLsJaIsI4StFCzt
 garIBmEbq3famf9c913PI3jpxlT7cPRyINiQANk/iE0QyIRoOPIVI+TRqvS04x+DSFioGZPt
 Zh2hgzodZhsJpPkjk7zdOWn9T8sj/zgqoPUUIbsIjp2SRJvVBAvgBdin/9RqoNziLBVOSvV0
 T/Ji5OZYg7NNwJcaDpOtfvZ8kg35ZwehRtB1rAATaET1LPhvyF94KI3fcmZM3b+S49IKe+2L
 86r5K255G7Q4yA2AdqjlLvhGmVSKlIFFVHT4pb+c/HKbilq/kTe4I5iXBYvQRs/ZwGyojxE4
 I4lWapc5useFvakdOw1C3G0GszlVEFM0OevzXOX6aR/w6BaGpfh660GMa04AWEX0rl6EW9Iy
 /kfETkyYyjZtcynmpG6ZeY506zPLOGzVG8ekmtrwTecCbMtRorOBv2Uo9RZxzw3wMtJGJ4yZ
 eJANmEpN0uGOUASfA5LU/rSn8/w7pX7WzZGqUiYo6Yty2PS1wd2lrPqNbI5f/TXGJUIzxnH/
 DquE2LRJTc5MY3Pxya57H/yxeuVnSD7Qt9LG+jtnhJtqBjJroAJMzURTVa9rPyzh0KyVt4aJ
 0EK9y4Gqakp6FftScHwWRC9qnOIshMQHd1KHIUHBBql0KHY5UOdQ2MDVDMEMIJgv84tTjts3
 ViM9z/0OQFSXHSuYSr13t+pQfmaYED58Udqifc4cDY4
IronPort-HdrOrdr: A9a23:E6DJy6BJ5+7CdaLlHemA55DYdb4zR+YMi2TDsHoBLSC9Hfb3qy
 nDppkmPFrP+VUssRIb6LW90cu7IE80nKQdieJ6AV7hZniFhILCFu5fBOXZrwEIYxefysdtkY
 F9bqN5FNr8SXJ+jcr8/U2ENuxI+qjhzEht7t2utkuEimpRGsdd0zs=
X-Talos-CUID: =?us-ascii?q?9a23=3APWQHlWilojOV22xpkiAnBZ2UVDJuLXDNwnHuJki?=
 =?us-ascii?q?BAFlkcOenZ07K26JLnJ87?=
X-Talos-MUID: 9a23:5VQPFgYRmQ7RJeBTkBnPgWAyOttU/anwS0RXkZYGoZTdOnkl
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,122,1794873600"; 
   d="scan'208";a="558597720"
Received: from rcdn-l-core-06.cisco.com ([173.37.255.143])
  by rcdn-iport-1.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 23 Dec 2026 07:51:10 +0000
Received: from sjc-ads-22317.cisco.com (sjc-ads-22317.cisco.com [171.70.24.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-06.cisco.com (Postfix) with ESMTPS id 0AD0B1800026C
	for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 07:51:10 +0000 (GMT)
Received: by sjc-ads-22317.cisco.com (Postfix, from userid 1893823)
	id A2B3ACC1289; Tue, 22 Dec 2026 23:51:09 -0800 (PST)
From: Virendrasinh Chauhan <cvirendr@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [Internal Review][meta-oe][wrynose][PATCH 2/7] nginx: fix CVE-2026-137663
Date: Tue, 22 Dec 2026 23:50:59 -0800
Message-ID: <20261223075108.1415446-2-cvirendr@cisco.com>
X-Mailer: git-send-email 2.44.1
In-Reply-To: <20261223075108.1415446-1-cvirendr@cisco.com>
References: <20261223075108.1415446-1-cvirendr@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-22317.cisco.com [171.70.24.49];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.70.24.49, sjc-ads-22317.cisco.com
X-Outbound-Node: rcdn-l-core-06.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 07:51:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134944
Content-Type: text/plain; charset="utf-8"

Avoid discarding the main request body from a subrequest.

[1] https://github.com/nginx/nginx/commit/0cc54fb8c92fb1498e35d8f34a94211a1bb5e733
[2] https://www.cve.org/CVERecord?id=CVE-2026-137663

Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
---
 .../nginx/files/CVE-2026-137663.patch         | 51 +++++++++++++++++++
 .../recipes-httpd/nginx/nginx_1.28.3.bb       |  1 +
 .../recipes-httpd/nginx/nginx_1.29.7.bb       |  1 +
 3 files changed, 53 insertions(+)
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-137663.patch

diff --git a/meta-webserver/recipes-httpd/nginx/files/CVE-2026-137663.patch b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-137663.patch
new file mode 100644
index 0000000000..cc65dbab26
--- /dev/null
+++ b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-137663.patch
@@ -0,0 +1,51 @@
+From 0cc54fb8c92fb1498e35d8f34a94211a1bb5e733 Mon Sep 17 00:00:00 2001
+From: Roman Arutyunyan <arut@nginx.com>
+Date: Fri, 13 Nov 2026 17:54:55 +0400
+Subject: [PATCH] Avoid discarding body in subrequests
+
+If a subrequest is created while the request body is being discarded,
+the subrequest inherits "r->discard_body = 1".  It retains this flag
+even after the body is fully discarded by the main request.  For a
+subrequest, this flag is not a reliable indication of a body being
+discarded, rather it's a snapshot of the body discard state at the
+moment of the subrequest creation.  However, previously, this flag was
+used to install ngx_http_discarded_request_body_handler() on the
+subrequest finalization.  This could result in duplicate body discard,
+followed by a duplicate request count decrement, eventually leading
+to use-after-free.
+
+Fix is to ignore r->discard_body for subrequests.  Subrequests are not
+supposed to read or discard request body.
+
+CVE: CVE-2026-137663
+Upstream-Status: Backport [https://github.com/nginx/nginx/commit/0cc54fb8c92fb1498e35d8f34a94211a1bb5e733]
+
+(cherry picked from commit 0cc54fb8c92fb1498e35d8f34a94211a1bb5e733)
+Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
+---
+ src/http/ngx_http_request.c | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/src/http/ngx_http_request.c b/src/http/ngx_http_request.c
+index c8ada1cec5..4177c4de8a 100644
+--- a/src/http/ngx_http_request.c
++++ b/src/http/ngx_http_request.c
+@@ -3018,7 +3018,7 @@ ngx_http_finalize_connection(ngx_http_request_t *r)
+
+     if (r->main->count != 1) {
+
+-        if (r->discard_body) {
++        if (r == r->main && r->discard_body) {
+             r->read_event_handler = ngx_http_discarded_request_body_handler;
+             ngx_add_timer(r->connection->read, clcf->lingering_timeout);
+
+@@ -3083,7 +3083,7 @@ ngx_http_set_write_handler(ngx_http_request_t *r)
+
+     r->http_state = NGX_HTTP_WRITING_REQUEST_STATE;
+
+-    r->read_event_handler = r->discard_body ?
++    r->read_event_handler = (r == r->main && r->discard_body) ?
+                                 ngx_http_discarded_request_body_handler:
+                                 ngx_http_test_reading;
+     r->write_event_handler = ngx_http_writer;
+--
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb b/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb
index b0041d978d..7a0626846e 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb
@@ -37,6 +37,7 @@ SRC_URI:append = " \
     file://CVE-2026-125283.patch \
     file://CVE-2026-132779_p1.patch \
     file://CVE-2026-132779_p2.patch \
+    file://CVE-2026-137663.patch \
 "
 
 LIC_FILES_CHKSUM = "file://LICENSE;md5=3dc49537b08b14c8b66ad247bb4c4593"
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb b/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb
index e161d2bb75..1c85747f57 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb
@@ -37,6 +37,7 @@ SRC_URI:append = " \
     file://CVE-2026-125283.patch \
     file://CVE-2026-132779_p1.patch \
     file://CVE-2026-132779_p2.patch \
+    file://CVE-2026-137663.patch \
 "
 
 # 1.28.x branch is the current stable branch, the recommended default
-- 
2.44.1

