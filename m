Received: from rcdn-iport-7.cisco.com (rcdn-iport-7.cisco.com [173.37.86.78])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6128.1798012279183831264
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 23:51:19 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=EZNnKYlG;
 spf=pass (domain: cisco.com, ip: 173.37.86.78, mailfrom: cvirendr@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=10374; q=dns/txt;
  s=iport01; t=1798012279; x=1799221879;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=kPWlqAYZG7zmigSnqF0GJ7TKDbjobpi/IoGRTgKxj6Q=;
  b=EZNnKYlG6Wi5AzwFZwdmqTrxdF0l3xyGhJCxE53ZOZqrhovc+zkFvBvZ
   Gw4oGQZFeL50kK7fR3fu/6qsiDieojszajOAmvI0c+lZ/EfoNOQcS2KyY
   N5ZdbmpKpfV5ybszuv6MTjULpsVg1kWnqzkCmI4IovjszIkGKdoVO5yfC
   09RI1PPbO2HvJQpEcfCQj3gM3c4Yoyk+OlOTUxaeoJGg3U+CsZmh2doD9
   VawcDoO172vZE0vlrAE2+2EkVrwPKXUeqoCHls+iWHJDnDMhTSb/ULfeT
   456+FM+NbM9p7SYBtMzAsQaWnNgP+Zo5BE2xyv6dMM1AoZoWapwcAf1gE
   A==;
X-CSE-ConnectionGUID: IZHDaKGqRBuxROmTFyG43Q==
X-CSE-MsgGUID: bb5Ni4/mS06fV0RR7xWJsQ==
X-IPAS-Result: =?us-ascii?q?A0BcAgD7fCtr/5L/Ja1aglmCV3VhQkmULIE1bAOLdpIzg?=
 =?us-ascii?q?X4LAQEBDzcNBAEBhQUCjigCJjQJDgECBgUBAQEBAQoBAQUBAQECAQcFgQ4Th?=
 =?us-ascii?q?k8NkBIBAgEDJwsBGAE9HAMBAi8rIwgZgwIBgnQCARG8X4F5M4EBgykBPwJDU?=
 =?us-ascii?q?Ns0AQsUAYE4hUKIKl0YAYUAJxt9gRCBFYNqgQWBXAICGIgMBIMugVQejGwCg?=
 =?us-ascii?q?UWKLEiBHgNZLAFVEw0KCwcFgWgDNRIqFW4yHYEjOxeBBxsGBYEcgR6BEoEDW?=
 =?us-ascii?q?4ErJl4hgQaBdQKCUIIAAgFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBGjU8CSY/F?=
 =?us-ascii?q?QxnCxoFYAgCDQxxORAwHCQvBRcmPBsHgQwnHBoWDgIlBhMfC4ECGAUHZgcVJ?=
 =?us-ascii?q?ygiDUgRLBQjFRkEPm4HlVSDIi0QUQEqAYFFJig7km8nB5I2oRGELYR2hzCVP?=
 =?us-ascii?q?BozqnMLmH2OC5YFUIRrgWg8gVlNIxWDIglKGQ+OLQEBCguDYIUTwwUkNQIJM?=
 =?us-ascii?q?gEBBwIHDgMLgWiSAAEB?=
IronPort-Data: A9a23:SoKKoKMJD9V6857vrR31lsFynXyQoLVcMsEvi/4bfWQNrUoh0jdUm
 2IdX22Eb/mJZTf1fY9+bYjj8UkP65SDxoRnSXM5pCpnJ55oRWUpJjg4wmPYZX76whjrFRo/h
 ykmQoCeap1yFjmM/ErF3oHJ9RFUzbuPSqf3FNnKMyVwQR4MYCo6gHqPocZh6mJTqYb/WVLlV
 e/a+ZWFZgb/gWUsawr41orawP9RlKWq0N8nlgRWicBj5Df2i3QTBZQDEqC9R1OQapVUBOOzW
 9HYx7i/+G7Dlz91Yj9yuu+mGqGiaue60Tmm0hK6aYD76vRxjnBaPpIACRYpQRw/ZwNlMDxG4
 I4lWZSYEW/FN0BX8QgXe0Ew/ypWZcWq9FJbSJSymZT78qHIT5fj69RcLG0/HqIBwMxqEVtp8
 MA2OR9RNSnW0opawJrjIgVtrt4oIM+uOMYUvWttiGmIS/0nWpvEBa7N4Le03h9p2ZsIRqmYP
 ZdEL2MzMnwsYDUXUrsTIJkgnf2lgHXlWzZZs1mS46Ew5gA/ySQsjei0bYqKJ4DiqcN9lEzFg
 GOauGHCWk8UCoSl82WVzVC3v7qa9c/8cMdIfFGizdZtmFCVy2kZBREaWFf+rfSnh0qWX9NEN
 1dS/TIjq6U3/kGnQtTxGRqirxa5UgU0QdFcFag+rQqK0KeRu1ffDWkfRTkHY9sj3CMreQEXO
 payt4uBLVRSXHe9GRpxKp/8QeuOBBUo
IronPort-HdrOrdr: A9a23:aso1YKziN2lsGbmHH/dOKrPwAL1zdoMgy1knxilNoHtuA6ilfq
 +V8sjzuSWYtN9VYgBCpTniAtjkfZq/z/9ICOAqVN/INjUO+lHYTr2KhrGM/9SPIUHDH5ZmtZ
 tIQuxZFMD6C0R8gILR5Qm1FMtl/fy8mZrY4ts3CxxWPHhXg2YK1XYeNjqm
X-Talos-CUID: =?us-ascii?q?9a23=3AxSWAOGu7IgWlNFhOk75i5pCq6IsEQF3xxVT/OnW?=
 =?us-ascii?q?SFHZTb7ipZ06/pPhdxp8=3D?=
X-Talos-MUID: 9a23:Lqdk2gao2crSAOBTvTWxojA+c8JTu/qgNhg3q8oWhOufDHkl
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,122,1794873600"; 
   d="scan'208";a="558158754"
Received: from rcdn-l-core-09.cisco.com ([173.37.255.146])
  by rcdn-iport-7.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 23 Dec 2026 07:51:10 +0000
Received: from sjc-ads-22317.cisco.com (sjc-ads-22317.cisco.com [171.70.24.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-09.cisco.com (Postfix) with ESMTPS id 16A74180004BF
	for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 07:51:10 +0000 (GMT)
Received: by sjc-ads-22317.cisco.com (Postfix, from userid 1893823)
	id B087FCC12B3; Tue, 22 Dec 2026 23:51:09 -0800 (PST)
From: Virendrasinh Chauhan <cvirendr@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [Internal Review][meta-oe][wrynose][PATCH 4/7] nginx: fix CVE-2026-141132
Date: Tue, 22 Dec 2026 23:51:01 -0800
Message-ID: <20261223075108.1415446-4-cvirendr@cisco.com>
X-Mailer: git-send-email 2.44.1
In-Reply-To: <20261223075108.1415446-1-cvirendr@cisco.com>
References: <20261223075108.1415446-1-cvirendr@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-22317.cisco.com [171.70.24.49];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.70.24.49, sjc-ads-22317.cisco.com
X-Outbound-Node: rcdn-l-core-09.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 07:51:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134950
Content-Type: text/plain; charset="utf-8"

Avoid relinking request headers during variable lookup. Apply
the matching-helper and length-initialization prerequisites first.

[1] https://github.com/nginx/nginx/commit/f6f56c269c8777f612aa67a10159ba1ee12570b4
[2] https://www.cve.org/CVERecord?id=CVE-2026-141132

Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
---
 .../files/CVE-2026-141132-dependent_p1.patch  | 113 ++++++++++++++++++
 .../files/CVE-2026-141132-dependent_p2.patch  |  29 +++++
 .../nginx/files/CVE-2026-141132.patch         | 111 +++++++++++++++++
 .../recipes-httpd/nginx/nginx_1.28.3.bb       |   3 +
 .../recipes-httpd/nginx/nginx_1.29.7.bb       |   3 +
 5 files changed, 259 insertions(+)
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-141132-dependent_p1.patch
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-141132-dependent_p2.patch
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-141132.patch

diff --git a/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141132-dependent_p1.patch b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141132-dependent_p1.patch
new file mode 100644
index 0000000000..a720843438
--- /dev/null
+++ b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141132-dependent_p1.patch
@@ -0,0 +1,113 @@
+From c3fbdcbbc680b3e620070655827f10b6f87d6d8e Mon Sep 17 00:00:00 2001
+From: Sergey Kandaurov <pluknet@nginx.com>
+Date: Fri, 20 Nov 2026 16:40:56 +0000
+Subject: [PATCH] Variables: factored out matching of unknown headers
+
+CVE: CVE-2026-141132
+Upstream-Status: Backport [https://github.com/nginx/nginx/commit/c3fbdcbbc680b3e620070655827f10b6f87d6d8e]
+
+(cherry picked from commit c3fbdcbbc680b3e620070655827f10b6f87d6d8e)
+Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
+---
+ src/http/ngx_http_variables.c | 65 +++++++++++++++++++++--------------
+ 1 file changed, 39 insertions(+), 26 deletions(-)
+
+diff --git a/src/http/ngx_http_variables.c b/src/http/ngx_http_variables.c
+index b929cf18c6..7e60707e55 100644
+--- a/src/http/ngx_http_variables.c
++++ b/src/http/ngx_http_variables.c
+@@ -36,6 +36,8 @@ static ngx_int_t ngx_http_variable_unknown_header_out(ngx_http_request_t *r,
+     ngx_http_variable_value_t *v, uintptr_t data);
+ static ngx_int_t ngx_http_variable_unknown_trailer_out(ngx_http_request_t *r,
+     ngx_http_variable_value_t *v, uintptr_t data);
++static ngx_int_t ngx_http_unknown_header_match(ngx_table_elt_t *header,
++    ngx_str_t *var, size_t prefix);
+ static ngx_int_t ngx_http_variable_request_line(ngx_http_request_t *r,
+     ngx_http_variable_value_t *v, uintptr_t data);
+ static ngx_int_t ngx_http_variable_cookie(ngx_http_request_t *r,
+@@ -936,9 +938,9 @@ ngx_http_variable_unknown_header(ngx_http_request_t *r,
+     ngx_http_variable_value_t *v, ngx_str_t *var,
+     ngx_list_part_t *part, size_t prefix)
+ {
+-    u_char           *p, ch;
++    u_char           *p;
+     size_t            len;
+-    ngx_uint_t        i, n;
++    ngx_uint_t        i;
+     ngx_table_elt_t  *header, *h, **ph;
+
+     ph = &h;
+@@ -958,30 +960,7 @@ ngx_http_variable_unknown_header(ngx_http_request_t *r,
+             i = 0;
+         }
+
+-        if (header[i].hash == 0) {
+-            continue;
+-        }
+-
+-        if (header[i].key.len != var->len - prefix) {
+-            continue;
+-        }
+-
+-        for (n = 0; n < var->len - prefix; n++) {
+-            ch = header[i].key.data[n];
+-
+-            if (ch >= 'A' && ch <= 'Z') {
+-                ch |= 0x20;
+-
+-            } else if (ch == '-') {
+-                ch = '_';
+-            }
+-
+-            if (var->data[n + prefix] != ch) {
+-                break;
+-            }
+-        }
+-
+-        if (n != var->len - prefix) {
++        if (ngx_http_unknown_header_match(&header[i], var, prefix) != NGX_OK) {
+             continue;
+         }
+
+@@ -1039,6 +1018,40 @@ ngx_http_variable_unknown_header(ngx_http_request_t *r,
+ }
+
+
++static ngx_int_t
++ngx_http_unknown_header_match(ngx_table_elt_t *header, ngx_str_t *var,
++    size_t prefix)
++{
++    u_char      ch;
++    ngx_uint_t  n;
++
++    if (header->hash == 0) {
++        return NGX_DECLINED;
++    }
++
++    if (header->key.len != var->len - prefix) {
++        return NGX_DECLINED;
++    }
++
++    for (n = 0; n < var->len - prefix; n++) {
++        ch = header->key.data[n];
++
++        if (ch >= 'A' && ch <= 'Z') {
++            ch |= 0x20;
++
++        } else if (ch == '-') {
++            ch = '_';
++        }
++
++        if (var->data[n + prefix] != ch) {
++            return NGX_DECLINED;
++        }
++    }
++
++    return NGX_OK;
++}
++
++
+ static ngx_int_t
+ ngx_http_variable_request_line(ngx_http_request_t *r,
+     ngx_http_variable_value_t *v, uintptr_t data)
+--
diff --git a/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141132-dependent_p2.patch b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141132-dependent_p2.patch
new file mode 100644
index 0000000000..6ad1fb3f6a
--- /dev/null
+++ b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141132-dependent_p2.patch
@@ -0,0 +1,29 @@
+From 54dd5c27d1bc442527ef3994c0216acf9763f2c6 Mon Sep 17 00:00:00 2001
+From: Sergey Kandaurov <pluknet@nginx.com>
+Date: Wed, 25 Nov 2026 18:38:14 +0400
+Subject: [PATCH] Variables: fixed NGX_SUPPRESS_WARN misuse
+
+CVE: CVE-2026-141132
+Upstream-Status: Backport [https://github.com/nginx/nginx/commit/54dd5c27d1bc442527ef3994c0216acf9763f2c6]
+
+(cherry picked from commit 54dd5c27d1bc442527ef3994c0216acf9763f2c6)
+Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
+---
+ src/http/ngx_http_variables.c | 2 --
+ 1 file changed, 2 deletions(-)
+
+diff --git a/src/http/ngx_http_variables.c b/src/http/ngx_http_variables.c
+index ab234b9749..b929cf18c6 100644
+--- a/src/http/ngx_http_variables.c
++++ b/src/http/ngx_http_variables.c
+@@ -942,9 +942,7 @@ ngx_http_variable_unknown_header(ngx_http_request_t *r,
+     ngx_table_elt_t  *header, *h, **ph;
+
+     ph = &h;
+-#if (NGX_SUPPRESS_WARN)
+     len = 0;
+-#endif
+
+     header = part->elts;
+
+--
diff --git a/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141132.patch b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141132.patch
new file mode 100644
index 0000000000..29e2e46357
--- /dev/null
+++ b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141132.patch
@@ -0,0 +1,111 @@
+From f6f56c269c8777f612aa67a10159ba1ee12570b4 Mon Sep 17 00:00:00 2001
+From: Sergey Kandaurov <pluknet@nginx.com>
+Date: Fri, 20 Nov 2026 17:28:25 +0000
+Subject: [PATCH] Variables: avoid relinking when looking up unknown headers
+
+Linking headers through the "next" field during $http_* lookup
+conflicts with combining headers with identical names in FastCGI,
+SCGI, and uwsgi (d8a7c653e, 54ce38187, 321ff71a6), notably with
+underscores_in_headers switched on (inherently unsecure) and two
+headers supplied, such as "X-Foo" and "X_Foo", which are distinct
+for combining, but both match $http_x_foo.  If the lookup happened
+after the request length was calculated, such as when evaluating a
+non-cacheable variable, the request buffer could overflow.
+
+The problem appeared in 7dc6f4e25 (1.23.0).
+
+CVE: CVE-2026-141132
+Upstream-Status: Backport [https://github.com/nginx/nginx/commit/f6f56c269c8777f612aa67a10159ba1ee12570b4]
+
+(cherry picked from commit f6f56c269c8777f612aa67a10159ba1ee12570b4)
+Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
+---
+ src/http/ngx_http_variables.c | 42 ++++++++++++++++++++++++-----------
+ 1 file changed, 29 insertions(+), 13 deletions(-)
+
+diff --git a/src/http/ngx_http_variables.c b/src/http/ngx_http_variables.c
+index f31f0dbc49..ed39cd3c0e 100644
+--- a/src/http/ngx_http_variables.c
++++ b/src/http/ngx_http_variables.c
+@@ -938,12 +938,14 @@ ngx_http_variable_unknown_header(ngx_http_request_t *r,
+     ngx_http_variable_value_t *v, ngx_str_t *var,
+     ngx_list_part_t *part, size_t prefix)
+ {
+-    u_char           *p;
++    u_char           *p, *end;
+     size_t            len;
+     ngx_uint_t        i;
+-    ngx_table_elt_t  *header, *h, **ph;
++    ngx_list_part_t  *start;
++    ngx_table_elt_t  *header, *h;
+
+-    ph = &h;
++    h = NULL;
++    start = part;
+     len = 0;
+
+     header = part->elts;
+@@ -966,12 +968,9 @@ ngx_http_variable_unknown_header(ngx_http_request_t *r,
+
+         len += header[i].value.len + 2;
+
+-        *ph = &header[i];
+-        ph = &header[i].next;
++        h = &header[i];
+     }
+
+-    *ph = NULL;
+-
+     if (h == NULL) {
+         v->not_found = 1;
+         return NGX_OK;
+@@ -979,7 +978,7 @@ ngx_http_variable_unknown_header(ngx_http_request_t *r,
+
+     len -= 2;
+
+-    if (h->next == NULL) {
++    if (len == h->value.len) {
+
+         v->len = h->value.len;
+         v->valid = 1;
+@@ -1001,17 +1000,34 @@ ngx_http_variable_unknown_header(ngx_http_request_t *r,
+     v->not_found = 0;
+     v->data = p;
+
+-    for ( ;; ) {
++    end = p + len;
++
++    part = start;
++    header = part->elts;
++
++    for (i = 0; /* void */ ; i++) {
++
++        if (i >= part->nelts) {
++            if (part->next == NULL) {
++                break;
++            }
++
++            part = part->next;
++            header = part->elts;
++            i = 0;
++        }
++
++        if (ngx_http_unknown_header_match(&header[i], var, prefix) != NGX_OK) {
++            continue;
++        }
+
+-        p = ngx_copy(p, h->value.data, h->value.len);
++        p = ngx_copy(p, header[i].value.data, header[i].value.len);
+
+-        if (h->next == NULL) {
++        if (p == end) {
+             break;
+         }
+
+         *p++ = ','; *p++ = ' ';
+-
+-        h = h->next;
+     }
+
+     return NGX_OK;
+--
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb b/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb
index 900865210e..92070981e5 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb
@@ -39,6 +39,9 @@ SRC_URI:append = " \
     file://CVE-2026-132779_p2.patch \
     file://CVE-2026-137663.patch \
     file://CVE-2026-141128.patch \
+    file://CVE-2026-141132-dependent_p1.patch \
+    file://CVE-2026-141132-dependent_p2.patch \
+    file://CVE-2026-141132.patch \
 "
 
 LIC_FILES_CHKSUM = "file://LICENSE;md5=3dc49537b08b14c8b66ad247bb4c4593"
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb b/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb
index 49b41be087..6fd7546226 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb
@@ -39,6 +39,9 @@ SRC_URI:append = " \
     file://CVE-2026-132779_p2.patch \
     file://CVE-2026-137663.patch \
     file://CVE-2026-141128.patch \
+    file://CVE-2026-141132-dependent_p1.patch \
+    file://CVE-2026-141132-dependent_p2.patch \
+    file://CVE-2026-141132.patch \
 "
 
 # 1.28.x branch is the current stable branch, the recommended default
-- 
2.44.1

