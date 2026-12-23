Received: from rcdn-iport-6.cisco.com (rcdn-iport-6.cisco.com [173.37.86.77])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6120.1798012271263266945
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 23:51:11 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=OjRAHj5L;
 spf=pass (domain: cisco.com, ip: 173.37.86.77, mailfrom: cvirendr@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=3153; q=dns/txt;
  s=iport01; t=1798012271; x=1799221871;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=h6RRSm2LZrZoSU1w2hs8u3KQEJwkyxp7c8oN/5inTqA=;
  b=OjRAHj5LWGPM3cz5yin2Hx6QDwGWkOt8G/yr5OtDNK6CYLBFT33sKSA0
   IKpIygeVXdHhaCEzSngLBAZDiiUCyXLC+FVIF5ppawynl263U51o7HQcE
   fyTzD/B5DM5D4Ke7Fm12VMPEhuyICaOXX/dQGbR9BTCg0w4nqxCHZdQHr
   DLj4GveZtJ0WQsQPwi8tPwuMvMaOYAS/OQpBnnmO8dBSBEv3pohl8pir5
   GyyEZjXBDaYRwK1EMto9+NudydzyHk1Z8IsrNsHm2eo37bDQarXoWYZGr
   hOFHDQjVtXZqbw9dNe+PfZk2JCQVtRwXh9SqMDkYsKY8oEWsG/YLg/Qtd
   A==;
X-CSE-ConnectionGUID: a5V6L6VJQKClRNKHFmdlhg==
X-CSE-MsgGUID: IZtgvsjbRX6KTk9ntUU/Qg==
X-IPAS-Result: =?us-ascii?q?A0AJAwBXfCtr/47/Ja1aglmCV3VhQkkDjVmGUIIhi3mSM?=
 =?us-ascii?q?4F+CwEBAQ8wFAQBAYUFAo4oAiY0CQ4BAgYFAQEBAQEKAQEFAQEBAgEHBYEOE?=
 =?us-ascii?q?4ZPDZATAgEDMgEYAT1RKysZgwIBgnQCAREGvFmCLIEBgykBPwJD3AQBCxQBg?=
 =?us-ascii?q?TiNbHaFACcbfYEQhH+BBYFcAQIBGIdqIgSCDYEhgXKYX0iBHgNZLAFVEw0KC?=
 =?us-ascii?q?wcFgWgDNRIqFW4yHYEjOxeBBxsGBYEcgR6BEoEDW4ErJl4hgQaBdQKCUIIAA?=
 =?us-ascii?q?gFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBGjU8CSY/FQxnCxoFVQsIAg0McTkQM?=
 =?us-ascii?q?BwkLwUXJjwbB4EMJxwaFg4CJQYTHwuBAhgFB2YHFScoIg1IESwUIxUZBD5uB?=
 =?us-ascii?q?5VUgyJaCSwpAoITpg6hEYQthHaHMJU8GjOqc5kIjguWVYRrgWg8gVlNIxWDI?=
 =?us-ascii?q?glKGQ+OOSeIV8MFJDUCDC8BAQcCBw4DC4FokgABAQ?=
IronPort-Data: A9a23:iUy+F695ykycD6Tt04Z4DrUD0H+TJUtcMsCJ2f8bNWPcYEJGY0x3x
 2QXCGGDOPmPNDb2fdh+OYjn90NV65KHm9JrSQtvqC1EQiMRo6IpJzg2wmQcns+2BpeeJK6yx
 5xGMrEsFOhtEDmB4E/rYuK8xZVF/fngbqLmD+LZMTxGSwZhSSMw4TpugOdRbrRA2bBVOCvT/
 4mjyyHjEAX9gWAtaDhPs/vrRC5H5ZwehhtJ5jTSWtgT1LPuvyF9JI4SI6i3M0z5TuF8dsamR
 /zOxa2O5WjQ+REgELuNyt4XpWVTH9Y+lSDX4pZnc/DKbipq/0Te4Y5nXBYoUnq7vh3S9zxHJ
 HqhgrTrIeshFvWkdO3wyHC0GQkmVUFN0OevzXRSLaV/wmWeG0YAzcmCA2k/YLNG3rhJI1ht3
 vgiDhMtQBWPg+K5lefTpulE3qzPLeHxN48Z/3UlxjbDALN+HNbIQr7B4plT2zJYasJmRKmFI
 ZFGL2AyMVKZP0cn1lQ/UPrSmM+jmHjlfjtUsnqepLE85C7YywkZPL3FbYeFJI3SFZ8F9qqej
 kP042vnGRMQDuzB6gaGo3Swu9KIpCyuDer+E5X9rJaGmma7wXQeDhATX1a3rfS1z0KzRd9bA
 0gV4TY1668q+UqmS9PwUxG1rDiDpBF0ZjZLO/cx5AfIzu/f5ByUQzBZCDVAc9ch8sQxQFTGy
 2O0oj8gPhQ32JX9dJ5X3u78Qe+aUcTNEVI/WA==
IronPort-HdrOrdr: A9a23:7jHZz6BSS2M7zpHlHemA55DYdb4zR+YMi2TDsHoBLSC9Hfb3qy
 nDppkmPFrP+VUssRIb6LW90cu7IE80nKQdieJ6AV7hZniFhILCFu5fBOXZrwEIYxefysdtkY
 F9bqN5FNr8SXJ+jcr8/U2ENuxI+qjhzEht7t2utkuEimpRGsdd0zs=
X-Talos-CUID: 9a23:SJ0O9W+uisG8kXAUttmVv0dJJJ4BLEP/9VT7J3WeKkZHTbGRSVDFrQ==
X-Talos-MUID: 9a23:YdtTigbUnIqL3uBTlg3wiy95Ns1S0/qNNENcl4k7ho69Onkl
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,122,1794873600"; 
   d="scan'208";a="558690828"
Received: from rcdn-l-core-05.cisco.com ([173.37.255.142])
  by rcdn-iport-6.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 23 Dec 2026 07:51:10 +0000
Received: from sjc-ads-22317.cisco.com (sjc-ads-22317.cisco.com [171.70.24.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-05.cisco.com (Postfix) with ESMTPS id 6B36218000374
	for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 07:51:10 +0000 (GMT)
Received: by sjc-ads-22317.cisco.com (Postfix, from userid 1893823)
	id C45E4CC1258; Tue, 22 Dec 2026 23:51:09 -0800 (PST)
From: Virendrasinh Chauhan <cvirendr@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [Internal Review][meta-oe][wrynose][PATCH 7/7] nginx: document CVE-2026-141138 module status
Date: Tue, 22 Dec 2026 23:51:04 -0800
Message-ID: <20261223075108.1415446-7-cvirendr@cisco.com>
X-Mailer: git-send-email 2.44.1
In-Reply-To: <20261223075108.1415446-1-cvirendr@cisco.com>
References: <20261223075108.1415446-1-cvirendr@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-22317.cisco.com [171.70.24.49];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.70.24.49, sjc-ads-22317.cisco.com
X-Outbound-Node: rcdn-l-core-05.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 07:51:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134947
Content-Type: text/plain; charset="utf-8"

The affected MP4 module is disabled in the Wrynose defaults.
Report the vulnerability as unpatched when configure options
enable the module.

[1] https://nginx.org/en/security_advisories.html
[2] https://www.cve.org/CVERecord?id=CVE-2026-141138

Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
---
 meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb | 1 +
 meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb | 1 +
 2 files changed, 2 insertions(+)

diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb b/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb
index 990bd0c8c9..6e9dbf8eb4 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb
@@ -54,3 +54,4 @@ CVE_STATUS[CVE-2026-1642] = "fixed-version: fixed since v1.28.2"
 CVE_STATUS[CVE-2026-40460] = "${@ 'unpatched' if '--with-http_v3_module' in ((d.getVar('EXTRA_OECONF') or '').split() + (d.getVar('PACKAGECONFIG_CONFARGS') or '').split()) else 'not-applicable-config: ngx_http_v3_module is not enabled'}"
 CVE_STATUS[CVE-2026-60005] = "${@ 'unpatched' if '--with-http_slice_module' in ( (d.getVar('EXTRA_OECONF') or '').split() + (d.getVar('PACKAGECONFIG_CONFARGS') or '').split()) else 'not-applicable-config: ngx_http_slice_module is not enabled' }"
 CVE_STATUS[CVE-2026-141135] = "${@ 'unpatched' if '--with-http_v3_module' in ((d.getVar('EXTRA_OECONF') or '').split() + (d.getVar('PACKAGECONFIG_CONFARGS') or '').split()) else 'not-applicable-config: ngx_http_v3_module is not enabled'}"
+CVE_STATUS[CVE-2026-141138] = "${@ 'unpatched' if '--with-http_mp4_module' in ((d.getVar('EXTRA_OECONF') or '').split() + (d.getVar('PACKAGECONFIG_CONFARGS') or '').split()) else 'not-applicable-config: ngx_http_mp4_module is not enabled'}"
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb b/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb
index a02050b3ae..205bd659ae 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb
@@ -56,3 +56,4 @@ SRC_URI[sha256sum] = "673f8fb8c0961c44fbd9410d6161831453609b44063d3f2948253fc2b5
 CVE_STATUS[CVE-2026-40460] = "${@ 'unpatched' if '--with-http_v3_module' in ((d.getVar('EXTRA_OECONF') or '').split() + (d.getVar('PACKAGECONFIG_CONFARGS') or '').split()) else 'not-applicable-config: ngx_http_v3_module is not enabled'}"
 CVE_STATUS[CVE-2026-60005] = "${@ 'unpatched' if '--with-http_slice_module' in ( (d.getVar('EXTRA_OECONF') or '').split() + (d.getVar('PACKAGECONFIG_CONFARGS') or '').split()) else 'not-applicable-config: ngx_http_slice_module is not enabled' }"
 CVE_STATUS[CVE-2026-141135] = "${@ 'unpatched' if '--with-http_v3_module' in ((d.getVar('EXTRA_OECONF') or '').split() + (d.getVar('PACKAGECONFIG_CONFARGS') or '').split()) else 'not-applicable-config: ngx_http_v3_module is not enabled'}"
+CVE_STATUS[CVE-2026-141138] = "${@ 'unpatched' if '--with-http_mp4_module' in ((d.getVar('EXTRA_OECONF') or '').split() + (d.getVar('PACKAGECONFIG_CONFARGS') or '').split()) else 'not-applicable-config: ngx_http_mp4_module is not enabled'}"
-- 
2.44.1

