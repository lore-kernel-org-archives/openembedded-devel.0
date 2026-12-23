Received: from rcdn-iport-3.cisco.com (rcdn-iport-3.cisco.com [173.37.86.74])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6153.1798012441498595456
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 23:54:01 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=W6QINNTT;
 spf=pass (domain: cisco.com, ip: 173.37.86.74, mailfrom: cvirendr@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=1681; q=dns/txt;
  s=iport01; t=1798012441; x=1799222041;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=E7TSmqDH89pvLrvff5bLPY9Br6HKUD/kPDu9Tsu9Pkg=;
  b=W6QINNTTOB6mdHeMDIefrVJGH+ePy5CKh+vraBfBTSH9voKRGwYKiCjR
   M2VmTtytcZn4KpBmdkjtu/45Yo2maV/mbGCo6Qsd6K0IGWH4HnetQNnav
   LIH2/1pXRCdVc0Vkl0Q7t0ZXhh/wT1X7WpjJ0qhgIPvAjwmbmOFBWZKSd
   EkotVi0paeHCk5C+8SByfiki67CcoF4BxC4BzqRnLpxzr3jQ45JrkeaP8
   l6nDPUAvWftTCm9mlGxyqy4mnPmHEFjPgulJPJTEojwheidRQY9vu3pZR
   Z/AxSHA2nKND8VfUK99ikWBVwJDJdmayxcxifkRY4VuXWVmJU3vNIuQb8
   w==;
X-CSE-ConnectionGUID: 6p4wZ562S9Sy9THA/2armQ==
X-CSE-MsgGUID: ++agEU3uRJWJxkMjfprlWQ==
X-IPAS-Result: =?us-ascii?q?A0BYAgBXfCtr/5L/Ja1aglmCV3VhQkmULEyBVYt5kjOBf?=
 =?us-ascii?q?gsBAQEPMBQEAQGFBQKOKAImNAkOAQIGBQEBAQEBCgEBBQEBAQIBBwWBDhOGT?=
 =?us-ascii?q?w2QEwIBAycLARgBJhdRKysZgwIBgnQCARG8X4F5M4EBgykBQ0FQ2zQBCxQBg?=
 =?us-ascii?q?TiNbHUBhQAnG32BEIR/gmEBgSghZYV5BIMumlFIgR4DWSwBVRMNCgsHBYFoA?=
 =?us-ascii?q?zUSKhVuMh2BIzsXgQcbBgWBHIEegRKBA1uBKyZeIYEGgXUCglCCAAIBRkEOB?=
 =?us-ascii?q?0VTCSVDEkckIggSCQETGiwKgRo1PAkmPxUMZwsaBWAIAg0McTkQMBwkLwUXJ?=
 =?us-ascii?q?jwbB4EMJxwaFg4CJQYTHwuBAhgFB2YHFScoIg1IESwUIxUZBD5uB5VUgjFxY?=
 =?us-ascii?q?S0sghOUFJF6oRGELYR2hzCVPBozqnOZCI4LlgVQhGuBaDyBWU0jFYJuAQEyC?=
 =?us-ascii?q?UoZD45gg0TIGCQ1AgEBOQEBBwIHDgMLgWiQAIIAAQE?=
IronPort-Data: A9a23:Q3j+4axvwdVaXqo6Q2d6t+dnxyrEfRIJ4+MujC+fZmUNrF6WrkUBm
 msaDT2Hb6qDZGujfYx0bN+z9k4Ev8TVmodiTAs/rFhgHilAwSbn6Xt1DatR0we6dJCroJdPt
 p1GAjX4BJlqCCKa/lH9aOWJQUBUjcmgXqD7BPPPJhd/TAplTDZJoR94kobVuKYw6TSCK13L4
 4KaT/H3Ygf/hWcuaDlMsspvlTs21BjMkGJA1rABTagjUG/2zxE9EJ8ZLKetGHr0KqE8NvK6X
 evK0Iai9Wrf+Ro3Yvv9+losWhRXKlJ6FVHmZkt+A8BOsDAbzsAB+vpT2M4nVKtio27hc+adZ
 zl6ncfYpQ8BZsUgkQmGOvVSO3kW0aZuoNcrLZUj2CCe5xWuTpfi/xlhJB8uYZIqp7gtOjB15
 K0kCBlKNBmZgtvjldpXSsE07igiBNPgMIVavjRryivUSK53B5vCWK7No9Rf2V/chOgXQq2YP
 JVfM2cyKk2cPXWjOX9PYH46tOy2h2PydTFCgFmUvqEwpWPUyWSd1ZCwbYuOIoPVGZ89ckCw5
 SHP8EnEWQwgFuO92Tmg8Hy0nOvwpHauMG4VPPjinhJwu3WU3mEVBRgcWFe3rPX8hkOgVtZ3L
 00P5jFoqrA/8kGuRNTxUxC05nmesXYht8F4CeY27kSJj6HT+QvcXjlCRT9aY9tgv8gzLdA36
 mK0cxrSLWQHmNWopbi1r994cRva1fApEFI/
IronPort-HdrOrdr: A9a23:qA+Aaa8lEkbOa5BEFOluk+D0I+orL9Y04lQ7vn2ZLiYlFvBw+P
 rBoB1273LJYXMqKRIdcLO7Scy9qBHnlKKdiLN5VdzJYOClghrLEGgI1+TfKlPbdxEWjtQ86Y
 5QN45jFdb3EV92yez+4AW+DpIc5ePvytHOuQ8bpE0dND2DrMpbnmFENjo=
X-Talos-CUID: =?us-ascii?q?9a23=3A+hV4LmuMadFWRBD4LRd/9yXS6It7aiHC/iqOeXT?=
 =?us-ascii?q?pMnc4dJ28DgWZ4qZdxp8=3D?=
X-Talos-MUID: =?us-ascii?q?9a23=3ApqHfDw0B6n2WNhTNI0jNOkCLrDUjoOenB20wyog?=
 =?us-ascii?q?8mfamJS9VOTmFljCIe9py?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,122,1794873600"; 
   d="scan'208";a="559307742"
Received: from rcdn-l-core-09.cisco.com ([173.37.255.146])
  by rcdn-iport-3.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 23 Dec 2026 07:54:00 +0000
Received: from sjc-ads-22317.cisco.com (sjc-ads-22317.cisco.com [171.70.24.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-09.cisco.com (Postfix) with ESMTPS id AE7F718000203
	for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 07:54:00 +0000 (GMT)
Received: by sjc-ads-22317.cisco.com (Postfix, from userid 1893823)
	id 53A3BCC1289; Tue, 22 Dec 2026 23:54:00 -0800 (PST)
From: Virendrasinh Chauhan <cvirendr@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [Internal Review][meta-oe][wrynose][PATCH 2/2] python3-django: upgrade 5.2.19 -> 5.2.20
Date: Tue, 22 Dec 2026 23:53:57 -0800
Message-ID: <20261223075358.1416750-2-cvirendr@cisco.com>
X-Mailer: git-send-email 2.44.1
In-Reply-To: <20261223075358.1416750-1-cvirendr@cisco.com>
References: <20261223075358.1416750-1-cvirendr@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-22317.cisco.com [171.70.24.49];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.70.24.49, sjc-ads-22317.cisco.com
X-Outbound-Node: rcdn-l-core-09.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 07:54:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134951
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
https://docs.djangoproject.com/en/6.1/releases/5.2.20/

Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
---
 .../{python3-django_5.2.19.bb => python3-django_5.2.20.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-django_5.2.19.bb => python3-django_5.2.20.bb} (70%)

diff --git a/meta-python/recipes-devtools/python/python3-django_5.2.19.bb b/meta-python/recipes-devtools/python/python3-django_5.2.20.bb
similarity index 70%
rename from meta-python/recipes-devtools/python/python3-django_5.2.19.bb
rename to meta-python/recipes-devtools/python/python3-django_5.2.20.bb
index 46c1cca1fa..b1c0828101 100644
--- a/meta-python/recipes-devtools/python/python3-django_5.2.19.bb
+++ b/meta-python/recipes-devtools/python/python3-django_5.2.20.bb
@@ -3,4 +3,4 @@ inherit python_setuptools_build_meta
 
 SRC_URI += "file://0001-fix-test_msgfmt_error_including_non_ascii-test.patch \
             file://0001-pyproject-lower-setuptools-requirement.patch"
-SRC_URI[sha256sum] = "ad03d8abc51dbff95ebf34b27123cf0c26a3b62db7ba0cd520783686362533d1"
+SRC_URI[sha256sum] = "37a2895b4039ad388ffc8fb62603aba497b0c2fe884eb40ead3e8ad7a3ccad57"
-- 
2.44.1

