Received: from aer-iport-2.cisco.com (aer-iport-2.cisco.com [173.38.203.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9227.1796394559122799963
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 06:29:19 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=YHyj9d8d;
 spf=pass (domain: cisco.com, ip: 173.38.203.52, mailfrom: hthakar@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=3919; q=dns/txt;
  s=iport01; t=1796394559; x=1797604159;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=7KehQYTJ0GMl/FdG9Ld+YNhZD2b1kArIDnRjneNqBB4=;
  b=YHyj9d8dg4lLzQZCjCxZEEFR+kXCYomcLUq9PWvS4vD5OAVsffzLRvu0
   YIxN1YEuJvz6/HA/DBFbaiqJV62nySWS45fo9aZ/Kktgp2204F4QXFSA+
   JJmq4I4BFgXVlA6zIr+PVd+b3km6C53Ah2sW6TxaZLz3JVg10myoYbJuI
   vgOtGnRmAQ5h2766ZPkI7XAXFWSeJoSOMOz6ONNHEw403x3igxiCzI7Yu
   tCXNHe/LXSbYenaZz4kYeA3re3w70LdWJsfqQIhO5G8uQHcFanYR78ZJ+
   dp10TGfP27m+AhJ29NcEw8efhuEB95kwKSbDt2dqrEbRlSyIryYEGap+y
   g==;
X-CSE-ConnectionGUID: F+z3ZdEnRFOUCBl9E1op7w==
X-CSE-MsgGUID: dh7k5c1mRwqNybLQdxp0rw==
X-IPAS-Result: =?us-ascii?q?A0BOAgC8zBJr/9NK/pBaglmCGD91YUJJA4RWj1OCIQOLZ?=
 =?us-ascii?q?pJEgX4PAQEBD0QNBAEBhD9GAo4kAiY0CQ4BAgQDAgMBAQEBAQEBAQEBAQEKA?=
 =?us-ascii?q?QEFAQEBAgEHBYEOE4ZPDZASAQIBAyMECwEYAT0JEwMBAgMCJgICIAsjCBAJg?=
 =?us-ascii?q?wIBgjoDNwIBEZ05myR6fzOBAYMpAYFU2EwNgloBCxQBgQouhUKDACABhQZdG?=
 =?us-ascii?q?AGEficbG4FygRWDaoEFgRpCAoEnhBWCagSCInoSgVSGNgOGWAKBSIlVSIECH?=
 =?us-ascii?q?ANZLAFVEw0KCwcFgWgDNRIqFW4yHYEjOxcvWBsGBYEcgR6BEoEDW4ErJl4hg?=
 =?us-ascii?q?QaBdgKCUYIAAgFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBGjU8CSY/FQxnCxoFY?=
 =?us-ascii?q?QgCDQxyORAwHCQvBRcmPBsHgQwnHRsXDgIoBhUhC4ELGgUHNBgNSBEsNxUZB?=
 =?us-ascii?q?D0BbgeUeoMfAYENAStWgRZATqUnoCBxCiiDe4wljz+FfBozqnMLmH2OC4QLk?=
 =?us-ascii?q?WEbTYRrgWg8gVlwFYMiCUoZD445gR8BAoJJzAMkNQIJAy8BAQcCBw4DC4Fok?=
 =?us-ascii?q?ACCAAEB?=
IronPort-Data: A9a23:oPwTtaKVqZbuGeF9FE+RhZQlxSXFcZb7ZxGr2PjKsXjdYENS0DNUy
 zAZWz3VOauIMWT9ftF0O4my/EoHusfRyYc1TAYd+CA2RRqmiyZq6fd1j6vUF3nPRiEWZBs/t
 63yUvGZcoZpCCea9k3wWlTYhSEU/bmSQbbhA/LzNCl0RAt1IA8skhsLd9QR2uaEuvDnRVnc0
 T/Oi5eHYgH8gWYoajt8B5+r8XuDgtyj4Fv0gXRmDRx7lAe2v2UYCpsZOZawIxPQKqFIHvS3T
 vr017qw+GXU5X8FUrtJRZ6iLyXm6paLVeS/oiI+t5qK23CulQRuukoPD8fwXG8M49m/c3+d/
 /0W3XC4YV9B0qQhA43xWTEAe811FfUuFLMqvRFTvOTLp3AqfUcAzN1AT1NtD4E1/NxZJlxl3
 /hJBWkKdk+c0rfeLLKTEoGAh+wqIdOuOMYUvWttiGiBS/0nWpvEBa7N4Le03h9p2pwIR6uCI
 ZVFL2A2NXwsYDUXUrsTIJIinO6rj2PXeDxDo1XTrq0yi4TW5FItjuOxaIGEEjCMbclVwUXFr
 TvDxXvgJAAQEOWT2SLd6G3504cjmgu+Aur+DoaQ8eZnhlCWzGEfBBAaEFe2v/S9okq/QM5Eb
 UsM9ywjqKI/+ECmQp/6RRLQnZKflhcRQZ9UVuY98gzIk/KS6AeCDW9CRTlEADA7iPILqfUR/
 gfht7vU6fZH6dV5lVr1Gm+okA6P
IronPort-HdrOrdr: A9a23:yTLLHa1ZWPRCSDdulgHq/QqjBJAkLtp133Aq2lEZdPUzSL3+qy
 nOpoV+6faaslgssR0b9OxofZPwIk80lqQFhLX5Q43CYOCOggLBR+tfBMnZsl/d8kbFmdK1u5
 0NT0EHMr3NJGk/q9rm6w+lFNtl6tyG/Ke0wdr69R5WPGdXg2UK1XYANu5deXcGPTV7OQ==
X-Talos-CUID: =?us-ascii?q?9a23=3Aue/QyWhq1bGmmLZuzK6kaOYnkDJuXD7Pl0XcDkm?=
 =?us-ascii?q?CJ0FUY5eRGHLJ/7s7jJ87?=
X-Talos-MUID: 9a23:1v9NFwXZWJ97tizq/DPs2zI/P55t2bu3LlEHtawKq9HcLzMlbg==
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,78,1794873600"; 
   d="scan'208";a="64634039"
Received: from aer-l-core-10.cisco.com ([144.254.74.211])
  by aer-iport-2.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 04 Dec 2026 14:29:17 +0000
Received: from sjc-ads-2020.cisco.com (sjc-ads-2020.cisco.com [171.70.61.208])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (4096 bits) client-digest SHA256)
	(Client CN "ciscoit-managed-infra-smtp-auth.cisco.com", Issuer "Internal Private TLS SubCA" (verified OK))
	by aer-l-core-10.cisco.com (Postfix) with ESMTPS id AD47718000B59
	for <openembedded-devel@lists.openembedded.org>; Fri,  4 Dec 2026 14:29:16 +0000 (GMT)
Received: by sjc-ads-2020.cisco.com (Postfix, from userid 1887505)
	id 5C682CC124C; Fri,  4 Dec 2026 06:29:15 -0800 (PST)
From: "Hetvi Thakar -X (hthakar - E INFOCHIPS PRIVATE LIMITED at Cisco)" <hthakar@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][scarthgap][PATCH 1/3]  python3-virtualenv: fix CVE-2026-102938
Date: Fri,  4 Dec 2026 06:29:13 -0800
Message-Id: <20261204142915.2633237-2-hthakar@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261204142915.2633237-1-hthakar@cisco.com>
References: <20261204142915.2633237-1-hthakar@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: VERIFIED;sjc-ads-2020.cisco.com [171.70.61.208];TLSv1.3;TLS_AES_256_GCM_SHA384;256;ciscoit-managed-infra-smtp-auth.cisco.com
X-Outbound-SMTP-Client: 171.70.61.208, sjc-ads-2020.cisco.com
X-Outbound-Node: aer-l-core-10.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 14:29:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134033
Content-Type: text/plain; charset="utf-8"

From: Hetvi Thakar <hthakar@cisco.com>

This patch backports the upstream fix in [1], identified by the
upstream security advisory in [2], to virtualenv 20.25.3.

[1] https://github.com/pypa/virtualenv/commit/a30f995461043acb6cacbf3a890951563ccf7140
[2] https://github.com/pypa/virtualenv/security/advisories/GHSA-9h9j-4vrj-gf7g

Signed-off-by: Hetvi Thakar <hthakar@cisco.com>
---
 .../python3-virtualenv/CVE-2026-102938.patch  | 59 +++++++++++++++++++
 .../python/python3-virtualenv_20.25.3.bb      |  1 +
 2 files changed, 60 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-102938.patch

diff --git a/meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-102938.patch b/meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-102938.patch
new file mode 100644
index 0000000000..42e267ad8b
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-102938.patch
@@ -0,0 +1,59 @@
+From a30f995461043acb6cacbf3a890951563ccf7140 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Bern=C3=A1t=20G=C3=A1bor?= <gaborjbernat@gmail.com>
+Date: Thu, 17 Sep 2026 18:06:12 +0200
+Subject: [PATCH] 🐛 fix(create): keep pyvenv.cfg values on a single line (#3247)
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+CVE: CVE-2026-102938
+Upstream-Status: Backport [https://github.com/pypa/virtualenv/commit/a30f995461043acb6cacbf3a890951563ccf7140]
+
+Backport Changes:
+- Retain 20.25.3 path normalization and the exclusive write_file used by
+  the CVE-2026-113721 backport. Apply the upstream one-line check to keys
+  and normalized values immediately before serializing each field.
+- Omit the upstream property tests, fuzz task, test configuration and changelog.
+
+Signed-off-by: Hetvi Thakar <hthakar@cisco.com>
+---
+ src/virtualenv/create/pyenv_cfg.py | 12 +++++++++++-
+ 1 file changed, 11 insertions(+), 1 deletion(-)
+
+diff --git a/src/virtualenv/create/pyenv_cfg.py b/src/virtualenv/create/pyenv_cfg.py
+index ae8aa30d0d014d8cb8891d4be5d8b7a46074bd01..82beb28908504bb59a4364dcf56827c9e6f6b5dd 100644
+--- a/src/virtualenv/create/pyenv_cfg.py
++++ b/src/virtualenv/create/pyenv_cfg.py
+@@ -6,6 +6,9 @@ from collections import OrderedDict
+ 
+ from virtualenv.util.path import write_file
+ 
++# The reader uses str.splitlines() and the format has no line escaping.
++_LINE_BOUNDARIES = ("\n", "\r", "\v", "\f", "\x1c", "\x1d", "\x1e", "\x85", "\u2028", "\u2029")
++
+ 
+ class PyEnvCfg:
+     def __init__(self, content, path) -> None:
+@@ -36,7 +39,7 @@ class PyEnvCfg:
+         text = ""
+         for key, value in self.content.items():
+             normalized_value = os.path.realpath(value) if value and os.path.exists(value) else value
+-            line = f"{key} = {normalized_value}"
++            line = f"{_one_line(key)} = {_one_line(normalized_value)}"
+             logging.debug("\t%s", line)
+             text += line
+             text += "\n"
+@@ -63,6 +66,13 @@ class PyEnvCfg:
+         return f"{self.__class__.__name__}(path={self.path})"
+ 
+ 
++def _one_line(text):
++    """Keep a configuration field on a single line."""
++    for boundary in _LINE_BOUNDARIES:
++        text = text.replace(boundary, " ")
++    return text
++
++
+ __all__ = [
+     "PyEnvCfg",
+ ]
diff --git a/meta-python/recipes-devtools/python/python3-virtualenv_20.25.3.bb b/meta-python/recipes-devtools/python/python3-virtualenv_20.25.3.bb
index ac2e376b40..88f5146cc5 100644
--- a/meta-python/recipes-devtools/python/python3-virtualenv_20.25.3.bb
+++ b/meta-python/recipes-devtools/python/python3-virtualenv_20.25.3.bb
@@ -25,6 +25,7 @@ SRC_URI += "file://CVE-2026-22702.patch \
             file://CVE-2026-113721.patch \
             file://CVE-2026-113722.patch \
             file://seed-record-exclusive-write.patch \
+            file://CVE-2026-102938.patch \
 "
 SRC_URI[sha256sum] = "7bb554bbdfeaacc3349fa614ea5bff6ac300fc7c335e9facf3a3bcfc703f45be"
 
-- 
2.35.6

