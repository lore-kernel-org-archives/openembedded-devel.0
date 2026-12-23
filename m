Received: from rcdn-iport-9.cisco.com (rcdn-iport-9.cisco.com [173.37.86.80])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6085.1798012271072058619
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 23:51:11 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=MZuHB0Ex;
 spf=pass (domain: cisco.com, ip: 173.37.86.80, mailfrom: cvirendr@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=5914; q=dns/txt;
  s=iport01; t=1798012271; x=1799221871;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=1eAMRLazo5xUVgqDFPxZ+JXdxXXaAkHFWkIgCSwmTVc=;
  b=MZuHB0ExNz4yrRlM8G3MycmDnFcIHnAm1UpAv4p2oMYTjU0O+zpK3em0
   6c+n6AWegbLD24bgOZc7nPrOVJW8wKd0xYYbxMvqf02fexFyjpgAXC4Cw
   Efpkgk4wzyYk63ltyQMhWTUzXNjFdI7RV4fgiB3h6NjwHOKkSiylfgNzK
   dZmckvLGBjHqaXpDoBhw05KB0FXfnEbRzuszdT9hsB9MI4+1sFynVKZfU
   Qvfa2mkxqM9ecLe5Q/nQwRcWfE+W11t992K1pDuQFQCSeDJXLO+2ixp/2
   gT0mIVgZloPgl1NH7oQlPoSVEzwcnpZHeop5rj5rPU/E5/CW+dw1rajh1
   g==;
X-CSE-ConnectionGUID: dGH5u+QjTli1IBbo5QJvTQ==
X-CSE-MsgGUID: jysA7DVQSJy61qZb/zywjQ==
X-IPAS-Result: =?us-ascii?q?A0BcAgBXfCtr/5T/Ja1aglmCGD91YUJJlCyBNWwDi3aSM?=
 =?us-ascii?q?4F+CwEBAQ83DQQBAYUFAo4oAiY0CQ4BAgYFAQEBAQEKAQEFAQEBAgEHBYEOE?=
 =?us-ascii?q?4ZPDZASAQIBAycLARgBPRwDAQIvKyMIGYIqWAGCdAIBEbxfgXkzgQGDKQE/A?=
 =?us-ascii?q?kNQ2zQBCxQBgTiFQogqXRgBhQAnG32BEIR/gQWBXAICGIEuhl4Egg2BIYFUH?=
 =?us-ascii?q?oMDiWkCgUWKLEiBHgNZLAFVEw0KCwcFgWgDNRIqFW4yHYEjOxeBBxsGBYEcg?=
 =?us-ascii?q?R6BEoEDW4ErJl4hgQaBdQKCUIIAAgFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBG?=
 =?us-ascii?q?jU8CSY/FQxnCxoFYAgCDQxxORAwHCQvBRcmPBsHgQwnHBoWDgIlBhMfC4ECG?=
 =?us-ascii?q?AUHZgcVJygiDUgRLBQjFRkEPm4HlVSDIAEBMQwmGBMBKgGBGFMNG6NtgiGfU?=
 =?us-ascii?q?4E+hC2EdocwlTwaM6pzC5h9jguWBVCEa4FoPIFZTSMVgyIJShkPji4BCguDY?=
 =?us-ascii?q?IUTwwUkNQIJMgEBBwIHDgMLgWiSAAEB?=
IronPort-Data: A9a23:uxyCZqlkHKsIzjpePVsr5F/o5gzRJ0RdPkR7XQ2eYbSJt1+Wr1Gzt
 xJJWWGCa63YamD1fIx2bIW+901TucKDn4VnSVNo/n9nFltH+JHPbTi7wugcHM8zwunrFh8PA
 xA2M4GYRCwMZiaC4Errav6x9yQUOZigHtLUEPTDNj16WThqQSIgjQMLs+Mii+aEu/Dha++2k
 Y20+Zy31GONgWYubDtOsfnb8XuDgdyr0N8mlg1mDRx0lAe2e0k9VPo3Oay3Jn3kdYhYdsbSb
 /rD1ryw4lTC9B4rDN6/+p6jGqHdauePVeQmoiM+t5mK2nCulARrukoIHKZ0hXNsttm8t4sZJ
 OOhGnCHYVxB0qXkwIzxWvTDes10FfUuFLTveRBTvSEPpqHLWyOE/hlgMK05FYE32rtqQlhMy
 fgZcREnZBfevsCo/IvuH4GAhux7RCXqFJkUtnclyXTSCuwrBMmaBa7L/tRfmjw3g6iiH96HO
 JFfMmUpNkmdJUQTaj/7C7pm9AusrnLhcidVrl6PjaE2+GPUigd21dABNfKIJ4PbG54KxhjwS
 mTu/XXiK042CuWk6yvbq2uejKjdjDz5YddHfFG/3rsw6LGJ/UQUEBAQWF6xrPW1h0L7V99BJ
 kg8/is1sbN081SmSNT4VRC0rHOI+BkGVLJt//YS8gqBzO/Qpg2eHGVBF2cHY909v8hwTjsvv
 rOUo+7U6fVUmOX9YRqgGn289Fte5QB9wbc+WBI5
IronPort-HdrOrdr: A9a23:P+/u66ET+Kl6P5adpLqExMeALOsnbusQ8zAXPidKOHhom6Oj+f
 xG8M536fawskdzZJhCo6HkBEDjexLhHPdOiOF7V4tKHjOW2ldAR7sM0WKN+VHd8lXFltJ15O
 NHb7V0DsH2ABxRiMb35xT9LvMbqeP3l5xBQYzlvg5QpcYAUdAH0ztE
X-Talos-CUID: =?us-ascii?q?9a23=3As1fMcWssNIElwEAFgMOMj7yc6IspXV2A0TTpIXO?=
 =?us-ascii?q?8CD9IYreSFGay5p9dxp8=3D?=
X-Talos-MUID: 9a23:NzJd3QvS4pr7/w6oMc2nhiB5HZhE3Z2VKlFTyIw0sY6WJDNyAmLI
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,122,1794873600"; 
   d="scan'208";a="557963706"
Received: from rcdn-l-core-11.cisco.com ([173.37.255.148])
  by rcdn-iport-9.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 23 Dec 2026 07:51:10 +0000
Received: from sjc-ads-22317.cisco.com (sjc-ads-22317.cisco.com [171.70.24.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-11.cisco.com (Postfix) with ESMTPS id 28A0118000164
	for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 07:51:10 +0000 (GMT)
Received: by sjc-ads-22317.cisco.com (Postfix, from userid 1893823)
	id B7406CC1251; Tue, 22 Dec 2026 23:51:09 -0800 (PST)
From: Virendrasinh Chauhan <cvirendr@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [Internal Review][meta-oe][wrynose][PATCH 5/7] nginx: fix CVE-2026-141133
Date: Tue, 22 Dec 2026 23:51:02 -0800
Message-ID: <20261223075108.1415446-5-cvirendr@cisco.com>
X-Mailer: git-send-email 2.44.1
In-Reply-To: <20261223075108.1415446-1-cvirendr@cisco.com>
References: <20261223075108.1415446-1-cvirendr@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-22317.cisco.com [171.70.24.49];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.70.24.49, sjc-ads-22317.cisco.com
X-Outbound-Node: rcdn-l-core-11.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 07:51:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134945
Content-Type: text/plain; charset="utf-8"

Copy full length-delimited names before appending a terminator,
including when deriving the document root.

[1] https://github.com/nginx/nginx/commit/6e3fa7d03c6340964e756c69332676e1ccd2ab64
[2] https://www.cve.org/CVERecord?id=CVE-2026-141133

Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
---
 .../nginx/files/CVE-2026-141133.patch         | 105 ++++++++++++++++++
 .../recipes-httpd/nginx/nginx_1.28.3.bb       |   1 +
 .../recipes-httpd/nginx/nginx_1.29.7.bb       |   1 +
 3 files changed, 107 insertions(+)
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-141133.patch

diff --git a/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141133.patch b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141133.patch
new file mode 100644
index 0000000000..114f281640
--- /dev/null
+++ b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141133.patch
@@ -0,0 +1,105 @@
+From 6e3fa7d03c6340964e756c69332676e1ccd2ab64 Mon Sep 17 00:00:00 2001
+From: Roman Arutyunyan <arut@nginx.com>
+Date: Fri, 20 Nov 2026 17:21:12 +0400
+Subject: [PATCH] Fixed copying names with null characters
+
+Previously, a name was copied with ngx_cpystrn(), which stops at the
+first null character, while the original name length was preserved.
+As a result, the rest of the copy was left uninitialized, but was
+still considered part of the name.
+
+Such names are possible if a null character is specified in the
+configuration, or with variables containing client data, for example
+the request body.  Affected are relative paths, SSL certificate and
+key cache keys, as well as the upstream SSL server name.
+
+Notably, if the "root" or "alias" directive is set using such
+variables, uninitialized memory could be disclosed to the client via
+$document_root.  Also, uninitialized memory could appear in the error
+log if the upstream SSL certificate verification fails.
+
+Names are now copied as is, using their length.  This is similar to
+the change made for URIs in a5895eb50 (1.17.7).
+
+The $document_root disclosure was reported by memN0ps (Palo Alto
+Networks Unit 42).
+
+CVE: CVE-2026-141133
+Upstream-Status: Backport [https://github.com/nginx/nginx/commit/6e3fa7d03c6340964e756c69332676e1ccd2ab64]
+
+(cherry picked from commit 6e3fa7d03c6340964e756c69332676e1ccd2ab64)
+Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
+---
+ src/core/ngx_file.c                  | 3 ++-
+ src/event/ngx_event_openssl_cache.c  | 6 ++++--
+ src/http/ngx_http_upstream.c         | 3 ++-
+ src/stream/ngx_stream_proxy_module.c | 3 ++-
+ 4 files changed, 10 insertions(+), 5 deletions(-)
+
+diff --git a/src/core/ngx_file.c b/src/core/ngx_file.c
+index 8e0d1cb21e..4bb3c7af00 100644
+--- a/src/core/ngx_file.c
++++ b/src/core/ngx_file.c
+@@ -46,7 +46,8 @@ ngx_get_full_name(ngx_pool_t *pool, ngx_str_t *prefix, ngx_str_t *name)
+     }
+
+     p = ngx_cpymem(n, prefix->data, len);
+-    ngx_cpystrn(p, name->data, name->len + 1);
++    p = ngx_cpymem(p, name->data, name->len);
++    *p = '\0';
+
+     name->len += len;
+     name->data = n;
+diff --git a/src/event/ngx_event_openssl_cache.c b/src/event/ngx_event_openssl_cache.c
+index 61fceed7b8..45dbf986aa 100644
+--- a/src/event/ngx_event_openssl_cache.c
++++ b/src/event/ngx_event_openssl_cache.c
+@@ -293,7 +293,8 @@ ngx_ssl_cache_fetch(ngx_conf_t *cf, ngx_uint_t index, char **err,
+     cn->mtime = mtime;
+     cn->uniq = uniq;
+
+-    ngx_cpystrn(cn->id.data, id.data, id.len + 1);
++    ngx_memcpy(cn->id.data, id.data, id.len);
++    cn->id.data[id.len] = '\0';
+
+     ngx_queue_init(&cn->queue);
+
+@@ -417,7 +418,8 @@ ngx_ssl_cache_connection_fetch(ngx_ssl_cache_t *cache, ngx_pool_t *pool,
+     cn->value = value;
+     cn->created = now;
+
+-    ngx_cpystrn(cn->id.data, id.data, id.len + 1);
++    ngx_memcpy(cn->id.data, id.data, id.len);
++    cn->id.data[id.len] = '\0';
+
+     if (id.type == NGX_SSL_CACHE_PATH) {
+
+diff --git a/src/http/ngx_http_upstream.c b/src/http/ngx_http_upstream.c
+index c54ef3949b..2ea54cc518 100644
+--- a/src/http/ngx_http_upstream.c
++++ b/src/http/ngx_http_upstream.c
+@@ -2011,7 +2011,8 @@ ngx_http_upstream_ssl_name(ngx_http_request_t *r, ngx_http_upstream_t *u,
+         return NGX_ERROR;
+     }
+
+-    (void) ngx_cpystrn(p, name.data, name.len + 1);
++    ngx_memcpy(p, name.data, name.len);
++    p[name.len] = '\0';
+
+     name.data = p;
+
+diff --git a/src/stream/ngx_stream_proxy_module.c b/src/stream/ngx_stream_proxy_module.c
+index e8c71b7b21..19f87216fc 100644
+--- a/src/stream/ngx_stream_proxy_module.c
++++ b/src/stream/ngx_stream_proxy_module.c
+@@ -1495,7 +1495,8 @@ ngx_stream_proxy_ssl_name(ngx_stream_session_t *s)
+         return NGX_ERROR;
+     }
+
+-    (void) ngx_cpystrn(p, name.data, name.len + 1);
++    ngx_memcpy(p, name.data, name.len);
++    p[name.len] = '\0';
+
+     name.data = p;
+
+--
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb b/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb
index 92070981e5..d45e88116c 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb
@@ -42,6 +42,7 @@ SRC_URI:append = " \
     file://CVE-2026-141132-dependent_p1.patch \
     file://CVE-2026-141132-dependent_p2.patch \
     file://CVE-2026-141132.patch \
+    file://CVE-2026-141133.patch \
 "
 
 LIC_FILES_CHKSUM = "file://LICENSE;md5=3dc49537b08b14c8b66ad247bb4c4593"
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb b/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb
index 6fd7546226..2a82b51eb3 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb
@@ -42,6 +42,7 @@ SRC_URI:append = " \
     file://CVE-2026-141132-dependent_p1.patch \
     file://CVE-2026-141132-dependent_p2.patch \
     file://CVE-2026-141132.patch \
+    file://CVE-2026-141133.patch \
 "
 
 # 1.28.x branch is the current stable branch, the recommended default
-- 
2.44.1

