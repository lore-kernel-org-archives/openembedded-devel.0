Received: from rcdn-iport-2.cisco.com (rcdn-iport-2.cisco.com [173.37.86.73])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6118.1798012441656414988
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 23:54:01 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=kU4Qs7l7;
 spf=pass (domain: cisco.com, ip: 173.37.86.73, mailfrom: cvirendr@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=1726; q=dns/txt;
  s=iport01; t=1798012441; x=1799222041;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=98eZXSeIJUiOnGgfBabbnc5K7kutaPiT0ZjjqVLmeUQ=;
  b=kU4Qs7l7WozoTQGp+puSzwFPHeYDeivDqEq+66GjLkIaNIaHKoCOMs5m
   gExapGTQO7bsBiJOddP8SfyIyQtp6afgvnDgmBooR42I7mqZDHGaoqL4g
   fwHgsP8IeSKLAyoVOmw82nODNObY4+AqzP0qy0kYx9izFZeR71LTI/yW4
   rd145Yb+jDAa+QUIKDs0Vj8eEx+Ie3dVr713bvmlGmSmOFMqrZ8Caeiru
   qY96ms5hJ2Qp0T+WC+wjnGxX1SLJd1nK1ntx9ax/f6oTUxKCi/OZUdY0u
   bNXYRYntlMTxABnTeIaIYZe43N0hz8UsLSg3tOyrL11EaY0ocksPCjkKi
   g==;
X-CSE-ConnectionGUID: 2ExLMwf/RWavFGvefcBONQ==
X-CSE-MsgGUID: ZWF3xwN3SMaLQf7HkKqncw==
X-IPAS-Result: =?us-ascii?q?A0BVAgB0fStr/5X/Ja1aglmCV3VhQkmULEyBVYt5kjOBf?=
 =?us-ascii?q?gsBAQEPMBQEAQGTLwImNAkOAQIGBQEBAQEBCgEBBQEBAQIBBwWBDhOGTw2QQ?=
 =?us-ascii?q?AsBGAEmgRNEgwIBgnQCARG8XIF5M4EBgykBQ0FQ2zQBCxQBgTiNbHUBhQAnG?=
 =?us-ascii?q?32BEIR/gmEBgSghZYV5BIMumlFIgR4DWSwBVRMNCgsHBYFoAzUSKhVuMh2BI?=
 =?us-ascii?q?zsXgQcbBgWBHIEegRKBA1uBKyZeIYEGgXUCglCCAAIBRkEOB0VTCSVDEkckI?=
 =?us-ascii?q?ggSCQETGiwKgRo1PAkmPxUMZwsaBWAIAg0McTkQMBwkLwUXJjwbB4EMJxwaF?=
 =?us-ascii?q?g4CJQYTHwuBAhgFB2YHFScoIg1IESwUIxUZBD5uB5VUgjFxYS0sggMQlBSRe?=
 =?us-ascii?q?qERhC2EdocwlTwaM6pzmQiOC5YFUIRrgWg8gVlNIxWCbgEBMglKGQ+OYINEx?=
 =?us-ascii?q?30kNQIBATkBAQcCBw4DC4FokACCAAEB?=
IronPort-Data: A9a23:ruU9i6jzBu8odxetxv15fem3X161MBEKZh0ujC45NGQN5FlHY01je
 htvWTzUM/aDazbxfd8nPdy28BsHvMKDx4BrSFdq/38zEy9jpJueD7x1DKtf0wB+jyHnZBg6h
 ynLQoCYdKjYdleF+FHwdOCn/SMhvU2xbuKUIPbePSxsThNTRi4kiBZy88Y0mYcAbeKRW2thg
 vus5ZeOULOZ82QsaDxNsfjY8EoHUMna4Vv0gHRvPZing3eG/5UlJMp3Db28KXL+Xr5VEoaSL
 87fzKu093/u5BwkDNWoiN7TKiXmlZaLYGBiIlIPM0STqkAqSh4ai87XB9JAAatjsAhlqvgqo
 Dl7WTNcfi9yVkHEsLx1vxC1iEiSN4UekFPMCSDXXcB+UyQqflO0q8iCAn3aMqVC1/ZTJH5As
 sYnIS4jQQ6Oiemc55SCH7wEasQLdKEHPasFsX1miDWcBvE8TNWaGePB5MRT23E7gcUm8fT2P
 pVCL2EwKk6dPlsWZgZ/5JEWxI9EglH0bTxCpVSZv4I84nPYy0p6172F3N/9J4DWGJUNwR3Cz
 o7A11bGLEoKK/rE8h+M1kui2c/Mvjr9U51HQdVU8dYv2jV/3Fc7DwUbU1a+q/S1hkOyHt5SN
 UEQ0i4vtrQpskuzQ9/wWhe1rHKJslgbQdU4LgEhwBuGxqyR50OSAXIJC2cbLtcnr8QxAzct0
 zdlgu/UONCmi5XNIVr1y1tehWra1fQ9RYPaWRI5cA==
IronPort-HdrOrdr: A9a23:2asyhKqTxw5TfO9VNvqmTVMaV5obeYIsimQD101hICG9Ffbo9f
 xG88506faZslsssRIb6LO90cu7IE80nKQdieJ6AV7IZmbbUQWTQL2KlbGD/xTQXwvj6+Vaya
 BsN4J6CNH2EBxGqPyS2njcLz7lq+P3l5xBQozlvhNQcT0=
X-Talos-CUID: =?us-ascii?q?9a23=3AYeD62Gv8TDbw1F9v5I4DpWPh6It/X2356WjeZHW?=
 =?us-ascii?q?HAHhHZ6OYR1S634Vdxp8=3D?=
X-Talos-MUID: 9a23:GziIzwkL52c3nc+BBQgIdnpQC+kz87uIU3somLE/tZakNg9pPTyC2WE=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,122,1794873600"; 
   d="scan'208";a="544580732"
Received: from rcdn-l-core-12.cisco.com ([173.37.255.149])
  by rcdn-iport-2.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 23 Dec 2026 07:54:00 +0000
Received: from sjc-ads-22317.cisco.com (sjc-ads-22317.cisco.com [171.70.24.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-12.cisco.com (Postfix) with ESMTPS id A997B180001C6
	for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 07:54:00 +0000 (GMT)
Received: by sjc-ads-22317.cisco.com (Postfix, from userid 1893823)
	id 50260CC1288; Tue, 22 Dec 2026 23:54:00 -0800 (PST)
From: Virendrasinh Chauhan <cvirendr@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [Internal Review][meta-oe][wrynose][PATCH 1/2] python3-django: upgrade 6.0.10 -> 6.0.11
Date: Tue, 22 Dec 2026 23:53:56 -0800
Message-ID: <20261223075358.1416750-1-cvirendr@cisco.com>
X-Mailer: git-send-email 2.44.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-22317.cisco.com [171.70.24.49];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.70.24.49, sjc-ads-22317.cisco.com
X-Outbound-Node: rcdn-l-core-12.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 07:54:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134952
Content-Type: text/plain; charset="utf-8"

Changes:
- Fix CVE-2026-132092, SQL injection in range and in lookups.
- Fix CVE-2026-132809, heap buffer overflow in OGRGeometry.wkb.
- Fix CVE-2026-119642, admin data exposure via the pk alias.
- Fix CVE-2026-115868, XSS in truncatechars_html.
- Fix CVE-2026-124827, server-side file writes via RasterField.
- Fix CVE-2026-125673, cache poisoning via request path dot segments.
- Fix CVE-2026-127929, admin data exposure via reverse relations.

Changelog:
https://docs.djangoproject.com/en/6.1/releases/6.0.11/

Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
---
 .../{python3-django_6.0.10.bb => python3-django_6.0.11.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-django_6.0.10.bb => python3-django_6.0.11.bb} (79%)

diff --git a/meta-python/recipes-devtools/python/python3-django_6.0.10.bb b/meta-python/recipes-devtools/python/python3-django_6.0.11.bb
similarity index 79%
rename from meta-python/recipes-devtools/python/python3-django_6.0.10.bb
rename to meta-python/recipes-devtools/python/python3-django_6.0.11.bb
index 46b02a57ef..45e0ae5c21 100644
--- a/meta-python/recipes-devtools/python/python3-django_6.0.10.bb
+++ b/meta-python/recipes-devtools/python/python3-django_6.0.11.bb
@@ -1,7 +1,7 @@
 require python3-django.inc
 inherit python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "6005d030df924f85088454c18bd35dcf082b058aa355ad3df520d8de9aef9f41"
+SRC_URI[sha256sum] = "54959d52de552eca94266c7d1ca5eff780245457432b0e8c4b26d43637bbc04e"
 SRC_URI += "file://0001-Revert-Bumped-minimum-setuptools-version-to-83.patch"
 
 # Set DEFAULT_PREFERENCE so that the LTS version of django is built by
-- 
2.44.1

