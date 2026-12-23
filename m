Received: from rcdn-iport-9.cisco.com (rcdn-iport-9.cisco.com [173.37.86.80])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6085.1798012271072058619
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 23:51:11 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=Zh+12eqI;
 spf=pass (domain: cisco.com, ip: 173.37.86.80, mailfrom: cvirendr@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=2752; q=dns/txt;
  s=iport01; t=1798012271; x=1799221871;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=l/D5ANVGSvC4Z7M5fFsizU1Ce80LIP/+wEPM9h1gMso=;
  b=Zh+12eqIt+NN3r+Y+vKdjblvBzDUmstFTVKxdoigGo+Olb91aVaHQwn2
   wbMTUzon1SwMSM7ppOo12W0ym/IlhrjHH4bNDANG3Fv3Vgjuq+J33WjDJ
   /H9cyItZlWYRdTKwI/XlhIK4EZvhkacQxZAL8LwnVRPkY2hDqawp+Ls8y
   jkx/eaIxSCD9M+dCX2kDyduHhwJwFMypiDnv5XLX6fYm39K4DM4XzYUEz
   mbnwy8/Fm+yXGDQyyRjJcP5CeyTguzdWUUyTFFdlKqQsUz1GbBpAU15/j
   mepl8zv9UIlvIYqLyErOtvLRjPqiMMmenuF7uPVKtmcemKmigdEu9xBae
   w==;
X-CSE-ConnectionGUID: AF37hYp8RrKBDNrLmlRXog==
X-CSE-MsgGUID: EO91ACwNQZ+Jgroy6JVgKg==
X-IPAS-Result: =?us-ascii?q?A0AJAwBXfCtr/5X/Ja1aglmCV3VhQkkDjVmGUIIhi3mSM?=
 =?us-ascii?q?4F+CwEBAQ8wFAQBAYUFAo4oAiY0CQ4BAgYFAQEBAQEKAQEFAQEBAgEHBYEOE?=
 =?us-ascii?q?4ZPDZATAgEDMgEYAT1RKysZgwIBgnQCAREGvFmCLIEBgykBPwJD3AQBCxQBg?=
 =?us-ascii?q?TiNbHaFACcbfYEQhH+BBYFcAQIBGIIThVciBIINgSGBcphfSIEeA1ksAVUTD?=
 =?us-ascii?q?QoLBwWBaAM1EioVbjIdgSM7F4EHGwYFgRyBHoESgQNbgSsmXiGBBoF1AoJQg?=
 =?us-ascii?q?gACAUZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJj8VDGcLGgVVCwgCDQxxO?=
 =?us-ascii?q?RAwHCQvBRcmPBsHgQwnHBoWDgIlBhMfC4ECGAUHZgcVJygiDUgRLBQjFRkEP?=
 =?us-ascii?q?m4HlVSDIloJLCkBAYITpg6hEYQthHaHMJU8GjOqc5kIjguWVYRrgWg8gVlNI?=
 =?us-ascii?q?xWDIglKGQ+OOSeIV8MFJDUCDC8BAQcCBw4DC4FokgABAQ?=
IronPort-Data: A9a23:dNiLaa3dgb43yOb3AvbD5YNwkn2cJEfYwER7XKvMYLTBsI5bpzQBy
 TBMCDrTafnYajT1cosnPN7joUMAvpLXxtIwSwM53Hw8FHgiRegpqji6wuYcGwvIc6UvmWo+t
 512huHodZ5yEzmE4Ef3b9ANlFEkvYmQXL3wFeXYDS54QA5gWU8JhAlq8wIDqtYAbeORXUXX6
 Lsen+WFYAX7gmQuaTpNg06+gEoHUMra6WtwUmMWPZinjHeG/1EJAZQWI72GLneQauF8Au6gS
 u/f+6qy92Xf8g1FIovNfmHTKxBirhb6ZGBiu1IOM0SQqkEqSh8ajs7XAMEhhXJ/0F1lqTzeJ
 OJl7vRcQS9xVkHFdX90vxNwS0mSNoUekFPLzOTWXcG7lyX7n3XQL/pGJW9tYo0p4rZNG0Jk2
 doCDDUJVCCEiLfjqF67YrEEasULNsLnOsYb/3pn1zycVKxgSpHYSKKM7thdtNsyrpkRRrCFO
 IxDNGcpNUiRC/FMEg9/5JYWl/mpnHT5fydwo1OOrq1x6G/WpOB0+OWwb4uLIYPSFa25mG61g
 TOf1k/mJCgod/6Q0z2UrFCSiczAyHaTtIU6UefQGuRRqFqLy2oeDRcbWVe2rby1h1CzX/pbK
 lcI4WwptaU0+UmhQ9XxUhH+p2SL1iPwQPJKGOE8rQXIwa3O7kPAXC4PTyVKb5ots8peqSEW6
 2JlVujBXVRH2IB5g1rEnltIhVte4RQoEFI=
IronPort-HdrOrdr: A9a23:CSycqqpEfGYcvZf6LFJxWT8aV5oHeYIsimQD101hICG9Ffbo8/
 xG88506faZslsssTQb6LO90cq7MBbhHPxOgLX5VI3KNGKNhILrFvAB0WKI+VLd8kPFmtK1rZ
 0BT4FOTPvtEFN9kcH2pCO8E9om3Z271ZrAv5a485+oJjsaEp2JKGxCe2CmLnE=
X-Talos-CUID: =?us-ascii?q?9a23=3AM+wStWnpl83RiJVkhLlY4obg8wfXOVTzlyjQElf?=
 =?us-ascii?q?oM3xKYpGzU3uV/JlUlMU7zg=3D=3D?=
X-Talos-MUID: 9a23:vlEGgwSOLr71d8NjRXTBo2A7Hex3xZ2cS2ICi5IX5eu6Og9/bmI=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,122,1794873600"; 
   d="scan'208";a="557963708"
Received: from rcdn-l-core-12.cisco.com ([173.37.255.149])
  by rcdn-iport-9.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 23 Dec 2026 07:51:10 +0000
Received: from sjc-ads-22317.cisco.com (sjc-ads-22317.cisco.com [171.70.24.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-12.cisco.com (Postfix) with ESMTPS id 6B4801800025A
	for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 07:51:10 +0000 (GMT)
Received: by sjc-ads-22317.cisco.com (Postfix, from userid 1893823)
	id BDAD6CC1253; Tue, 22 Dec 2026 23:51:09 -0800 (PST)
From: Virendrasinh Chauhan <cvirendr@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [Internal Review][meta-oe][wrynose][PATCH 6/7] nginx: document CVE-2026-141135 module status
Date: Tue, 22 Dec 2026 23:51:03 -0800
Message-ID: <20261223075108.1415446-6-cvirendr@cisco.com>
X-Mailer: git-send-email 2.44.1
In-Reply-To: <20261223075108.1415446-1-cvirendr@cisco.com>
References: <20261223075108.1415446-1-cvirendr@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-22317.cisco.com [171.70.24.49];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.70.24.49, sjc-ads-22317.cisco.com
X-Outbound-Node: rcdn-l-core-12.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 07:51:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134948
Content-Type: text/plain; charset="utf-8"

The affected HTTP/3 module is disabled in the Wrynose defaults.
Report the vulnerability as unpatched when configure options
enable the module.

[1] https://nginx.org/en/security_advisories.html
[2] https://www.cve.org/CVERecord?id=CVE-2026-141135

Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
---
 meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb | 1 +
 meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb | 1 +
 2 files changed, 2 insertions(+)

diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb b/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb
index d45e88116c..990bd0c8c9 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb
@@ -53,3 +53,4 @@ CVE_STATUS[CVE-2025-53859] = "cpe-stable-backport: Fix is included in 1.28.1"
 CVE_STATUS[CVE-2026-1642] = "fixed-version: fixed since v1.28.2"
 CVE_STATUS[CVE-2026-40460] = "${@ 'unpatched' if '--with-http_v3_module' in ((d.getVar('EXTRA_OECONF') or '').split() + (d.getVar('PACKAGECONFIG_CONFARGS') or '').split()) else 'not-applicable-config: ngx_http_v3_module is not enabled'}"
 CVE_STATUS[CVE-2026-60005] = "${@ 'unpatched' if '--with-http_slice_module' in ( (d.getVar('EXTRA_OECONF') or '').split() + (d.getVar('PACKAGECONFIG_CONFARGS') or '').split()) else 'not-applicable-config: ngx_http_slice_module is not enabled' }"
+CVE_STATUS[CVE-2026-141135] = "${@ 'unpatched' if '--with-http_v3_module' in ((d.getVar('EXTRA_OECONF') or '').split() + (d.getVar('PACKAGECONFIG_CONFARGS') or '').split()) else 'not-applicable-config: ngx_http_v3_module is not enabled'}"
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb b/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb
index 2a82b51eb3..a02050b3ae 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb
@@ -55,3 +55,4 @@ SRC_URI[sha256sum] = "673f8fb8c0961c44fbd9410d6161831453609b44063d3f2948253fc2b5
 
 CVE_STATUS[CVE-2026-40460] = "${@ 'unpatched' if '--with-http_v3_module' in ((d.getVar('EXTRA_OECONF') or '').split() + (d.getVar('PACKAGECONFIG_CONFARGS') or '').split()) else 'not-applicable-config: ngx_http_v3_module is not enabled'}"
 CVE_STATUS[CVE-2026-60005] = "${@ 'unpatched' if '--with-http_slice_module' in ( (d.getVar('EXTRA_OECONF') or '').split() + (d.getVar('PACKAGECONFIG_CONFARGS') or '').split()) else 'not-applicable-config: ngx_http_slice_module is not enabled' }"
+CVE_STATUS[CVE-2026-141135] = "${@ 'unpatched' if '--with-http_v3_module' in ((d.getVar('EXTRA_OECONF') or '').split() + (d.getVar('PACKAGECONFIG_CONFARGS') or '').split()) else 'not-applicable-config: ngx_http_v3_module is not enabled'}"
-- 
2.44.1

