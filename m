Received: from rcdn-iport-1.cisco.com (rcdn-iport-1.cisco.com [173.37.86.72])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.51399.1797864583593341495
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:49:43 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=V26Xkoa0;
 spf=pass (domain: cisco.com, ip: 173.37.86.72, mailfrom: asparmar@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=5770; q=dns/txt;
  s=iport01; t=1797864583; x=1799074183;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=IgnWKVck7KuCj+AL9Tn3pxGJYqiabjtOLFNLQseEIBI=;
  b=V26Xkoa05+gzgXrRvYln8FSt7jRCI6LLvSMBCH6c4s46M+rmLWyn5GR4
   qcPSITZZ/5seBqf00XtOLCywILGZvnA1jVaGElkuVXjl2XIp8pWz53H3d
   z9D3EX4uiARkTKugV42EopRppY+kB6RHmPCrsZ3QHmy8CeDCRiL6ogJ31
   oMX0My40jPxjJRvboiMtJTn6gPkvukducpOYDnocJnldI2+knHkb72OPN
   uV+aicung40jpdLZ0imp5cU39s+HegHhOrbL31UZNYpBqkpX5NLWb41c9
   ef/J9/ZDrZwRk/kWcc4Xjj74pcSHahSsiY7ecPyt5OGMEenR8hZJm8twq
   A==;
X-CSE-ConnectionGUID: MF+xT+2jRkKGIrhnmwSL2w==
X-CSE-MsgGUID: 8av1YJ9PQzarMhJxswRNoA==
X-IPAS-Result: =?us-ascii?q?A0BAAgDZOylr/5L/Ja1aHgEBCxIMggULgld1YUJJA5Qpg?=
 =?us-ascii?q?iGeLIF+CwEBAQ83DQQBAYQ/jm4CJjQJDgECBgUBAQEBAQoBAQUBAQECAQcFg?=
 =?us-ascii?q?Q4Thk8NkBIBLQsBGAFZAwECWiMhgwIBgnQCARG9aoF5M4EBgykBgVTbNAELF?=
 =?us-ascii?q?AGBOIVCiCpdGAFEhDwnGxuBcoEVg2qBBYEjOQKIJgSCIoEMgVSBAYwJAoFHi?=
 =?us-ascii?q?hlIgR4DWSwBVRMNCgsHBYFoAzUSKhVuMh2BIzsXgQcbBgWBHIEegRKBA1uBK?=
 =?us-ascii?q?yZeIYEGgXUCglCCAAIBRkEOB0VTCSVDEkckIggSCQETGiwKgRo1PAkmPxUMZ?=
 =?us-ascii?q?wsaBWAIAg0MbzkQMBwkLwUXJjwbB4EMJxwaFg4CJQYTHwuBAxgFB2gHFScZB?=
 =?us-ascii?q?RgNSBEsNxUZBD5uB5VDgnQmBz1RASkCgRiBBw2TN5I+oREKKIN7jCaVPBozh?=
 =?us-ascii?q?VulGAuYfYs4glOIfY1YhGuBaDyBWXAVgyIJShkPjjmDa85bJDUCCQMvAQEHA?=
 =?us-ascii?q?gcOAwuBaJIAAQE?=
IronPort-Data: A9a23:SUe7ua+S09O1nXf/ZQ/9DrUD0H+TJUtcMsCJ2f8bNWPcYEJGY0x3x
 mUfCj2COvaIZGenc9snPoWzoR4Gvp7dm4RrTlZupX1EQiMRo6IpJzg2wmQcns+2BpeeJK6yx
 5xGMrEsFOhtEDmB4E/rYuK8xZVF/fngbqLmD+LZMTxGSwZhSSMw4TpugOdRbrRA2bBVOCvT/
 4mjyyHjEAX9gWAtaDhNs/vrRC5H5ZwehhtJ5jTSWtgT1LPuvyF9JI4SI6i3M0z5TuF8dsamR
 /zOxa2O5WjQ+REgELuNyt4XpWVTH9Y+lSDX4pZnc/DKbipq/0Te4Y5nXBYoUnq7vh3S9zxHJ
 HqhgrTrIeshFvWkdO3wyHC0GQkmVUFN0OevzXRSLaV/wmWeG0YAzcmCA2kTE84IxqUtA1tN1
 tM5MjALaw+4o7iplefTpulE3qzPLeHxN48Z/3UlxjbDALN+ENbIQr7B4plT2zJYasJmRKmFI
 ZFGL2AyMVKZP0Mn1lQ/UPrSmM+hnWH2aThRsnqepLE85C7YywkZPL3FbYeKJ43aFJkN9qqej
 jLP4T3IIEAiDc6W0x+F0GK3mdXpmgquDer+E5X9rJaGmma7wXQeDhATX1a3rfS1z0KzRd9bA
 0gV4TY1668q+UqmS9PwUxG1rDiDpBF0ZjZLO/cx5AfIzu/f5ByUQzBVCDVAc9ch8sQxQFTGy
 2O0oj8gPhQ32JX9dJ5X3u78Qe+aUcTNEVI/WA==
IronPort-HdrOrdr: A9a23:CZQHZqpTJfi6M3HofoffJz0aV5obeYIsimQD101hICG9Ffbo9f
 xG88506faZslsssRIb6LO90de7IE80nKQdieJ6AV7IZmbbUQWTQL2KlbGD/xTQXwvj6+Vaya
 BsN4J6CNH2EBxGqPyS2njcLz7lq+P3l5xBQozlvhNQcT0=
X-Talos-CUID: =?us-ascii?q?9a23=3AdlYu+GmOt8mmyW1xcpUV4xTjkr/XOVjzj2fsYBW?=
 =?us-ascii?q?6M2VKZ5yPSVmV55hAydU7zg=3D=3D?=
X-Talos-MUID: 9a23:qanBlwTa8OcPdA8cRXS8jS87BeU52528AVookbcWoNa+EytZbmI=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="557598940"
Received: from rcdn-l-core-09.cisco.com ([173.37.255.146])
  by rcdn-iport-1.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 21 Dec 2026 14:49:42 +0000
Received: from sjc-ads-20495.cisco.com (sjc-ads-20495.cisco.com [171.70.188.248])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (4096 bits) client-digest SHA256)
	(Client CN "ciscoit-managed-infra-smtp-auth.cisco.com", Issuer "Internal Private TLS SubCA" (verified OK))
	by rcdn-l-core-09.cisco.com (Postfix) with ESMTPS id 6F8161800058B
	for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 14:49:42 +0000 (GMT)
Received: by sjc-ads-20495.cisco.com (Postfix, from userid 1877012)
	id 1644FCC1634; Mon, 21 Dec 2026 06:49:42 -0800 (PST)
From: "Ashishkumar Parmar X (asparmar - E INFOCHIPS PRIVATE LIMITED at Cisco)" <asparmar@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][scarthgap][PATCH 1/4] python3-aiohttp: fix CVE-2026-128124
Date: Mon, 21 Dec 2026 06:49:31 -0800
Message-Id: <20261221144934.2837943-1-asparmar@cisco.com>
X-Mailer: git-send-email 2.35.6
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: VERIFIED;sjc-ads-20495.cisco.com [171.70.188.248];TLSv1.3;TLS_AES_256_GCM_SHA384;256;ciscoit-managed-infra-smtp-auth.cisco.com
X-Outbound-SMTP-Client: 171.70.188.248, sjc-ads-20495.cisco.com
X-Outbound-Node: rcdn-l-core-09.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 14:49:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134759
Content-Type: text/plain; charset="utf-8"

From: Ashishkumar Parmar <asparmar@cisco.com>

This patch applies the upstream stable-branch fix for domain
matching. It replaces greedy wildcard matching with fnmatch
translation while preserving the current Host and port behavior.
The embedded patch includes focused matching regressions.

The aiohttp security advisory [2] lists commit [1] as the
stable-branch fix for this CVE. Commit [1] was cherry-picked
from the original upstream fix [3].

[1] https://github.com/aio-libs/aiohttp/commit/c6ac0e44c3c573ff9616f4a6a532992538b31e43
[2] https://github.com/aio-libs/aiohttp/security/advisories/GHSA-jm3w-gw2p-xjfj
[3] https://github.com/aio-libs/aiohttp/commit/766b882820da0651c84090e366a3b024b4a263c9

Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
---
 .../python3-aiohttp/CVE-2026-128124.patch     | 102 ++++++++++++++++++
 .../python/python3-aiohttp_3.9.5.bb           |   1 +
 2 files changed, 103 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-128124.patch

diff --git a/meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-128124.patch b/meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-128124.patch
new file mode 100644
index 000000000..e9de0c720
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-128124.patch
@@ -0,0 +1,102 @@
+From d7ce22e775de08379b2c53c003544f12432beed1 Mon Sep 17 00:00:00 2001
+From: Sam Bull <git@sambull.org>
+Date: Mon, 5 Oct 2026 00:34:47 +0100
+Subject: [PATCH] Improve performance of domain matching (#13943) (#13945)
+
+(cherry picked from commit 766b882820da0651c84090e366a3b024b4a263c9)
+
+CVE: CVE-2026-128124
+Upstream-Status: Backport [https://github.com/aio-libs/aiohttp/commit/c6ac0e44c3c573ff9616f4a6a532992538b31e43]
+
+Backport Changes:
+- The current matcher includes Host and port in one regex. Use
+  fnmatch.translate() for its domain wildcard without changing the
+  existing Host, port, or canonical behavior.
+- Adapt the upstream matching cases to the current Host behavior and
+  add a long-host regression case.
+- Omit CHANGES/13943.bugfix.rst, which is changelog-only, and
+  tests/test_benchmarks_web_urldispatcher.py, an upstream benchmark
+  absent from the current source tree.
+
+Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
+---
+ aiohttp/web_urldispatcher.py |  7 ++++---
+ tests/test_urldispatch.py    | 23 +++++++++++++++++++++++
+ 2 files changed, 27 insertions(+), 3 deletions(-)
+
+diff --git a/aiohttp/web_urldispatcher.py b/aiohttp/web_urldispatcher.py
+index 864f8dde..b4ab1745 100644
+--- a/aiohttp/web_urldispatcher.py
++++ b/aiohttp/web_urldispatcher.py
+@@ -1,6 +1,7 @@
+ import abc
+ import asyncio
+ import base64
++import fnmatch
+ import functools
+ import hashlib
+ import html
+@@ -851,12 +852,12 @@ class MaskDomain(Domain):
+ 
+     def __init__(self, domain: str) -> None:
+         super().__init__(domain)
+-        mask = self._domain.replace(".", r"\.").replace("*", ".*")
+-        self._mask = re.compile(mask)
++        self._pattern = self._domain.replace(".", r"\.").replace("*", ".*")
++        self._mask = re.compile(fnmatch.translate(self._domain))
+ 
+     @property
+     def canonical(self) -> str:
+-        return self._mask.pattern
++        return self._pattern
+ 
+     def match_domain(self, host: str) -> bool:
+         return self._mask.fullmatch(host) is not None
+diff --git a/tests/test_urldispatch.py b/tests/test_urldispatch.py
+index cec4cd0a..12ea127b 100644
+--- a/tests/test_urldispatch.py
++++ b/tests/test_urldispatch.py
+@@ -1,6 +1,7 @@
+ import pathlib
+ import platform
+ import re
++import time
+ from collections.abc import Container, Iterable, Mapping, MutableMapping, Sized
+ from urllib.parse import unquote
+ 
+@@ -1046,6 +1047,19 @@ def test_domain_valid():
+         ("*.example.com", "jpg.example.com", True),
+         ("*.example.com", "a.example.com", True),
+         ("*.example.com", "example.com", False),
++        # Preserve this version's exact Host and port matching behavior.
++        ("*.example.com:81", "a.example.com:81", True),
++        ("*.example.com:81", "a.example.com", False),
++        ("*.example.com:81", "a.example.com:8181", False),
++        ("*.example.com", "a.b.example.com", True),
++        ("*.example.com", ".example.com", True),
++        ("*", "a:b", True),
++        ("*.*.example.com", "a.b.example.com", True),
++        ("*.*.example.com", "a.example.com", False),
++        ("**.example.com", "a.example.com", True),
++        ("a*b.example.com", "axxb.example.com", True),
++        ("x*x.example.com", "x.example.com", False),
++        ("*.example.com:81", "a.example.com:81:9", False),
+     ],
+ )
+ def test_match_domain(a, b, result):
+@@ -1056,6 +1070,15 @@ def test_match_domain(a, b, result):
+     assert rule.match_domain(b) is result
+ 
+ 
++def test_mask_domain_multiple_wildcards_long_host() -> None:
++    rule = MaskDomain("*.*.*.example.com")
++    host = "a." * 1500
++
++    start = time.perf_counter()
++    assert rule.match_domain(host) is False
++    assert time.perf_counter() - start < 1.0
++
++
+ def test_add_subapp_errors(app):
+     with pytest.raises(TypeError):
+         app.add_subapp(1, web.Application())
diff --git a/meta-python/recipes-devtools/python/python3-aiohttp_3.9.5.bb b/meta-python/recipes-devtools/python/python3-aiohttp_3.9.5.bb
index e880c61e8..7730d53bd 100644
--- a/meta-python/recipes-devtools/python/python3-aiohttp_3.9.5.bb
+++ b/meta-python/recipes-devtools/python/python3-aiohttp_3.9.5.bb
@@ -50,6 +50,7 @@ SRC_URI += "file://CVE-2024-52304.patch \
            file://CVE-2026-69243_p2.patch \
            file://CVE-2026-69243_CVE-2026-128129.patch \
            file://CVE-2026-69244.patch \
+           file://CVE-2026-128124.patch \
            "
 
 CVE_STATUS[CVE-2026-34515] = "not-applicable-platform: Vulnerability only affects applications running on Windows"
-- 
2.35.6

