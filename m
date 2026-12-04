Received: from aer-iport-3.cisco.com (aer-iport-3.cisco.com [173.38.203.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9230.1796394560392681140
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 06:29:20 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=W55IIS89;
 spf=pass (domain: cisco.com, ip: 173.38.203.53, mailfrom: hthakar@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=3368; q=dns/txt;
  s=iport01; t=1796394560; x=1797604160;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=AOorDcXsUy1JE0uZOsjuoLLilQr7g8d4MuD+Si9XMgM=;
  b=W55IIS89wRZ0Eq4EOzEtsmtsZxEeLJ1gEnJMc6nG4mEaFb+xsgnNQxVA
   9stp05uUKgYOJYjr/RvWmt5RegUd8yScd4SsLyV8kQbsBewMjrU3/Tb6F
   yzTMouy/JwWCIfVFncmU606aGaBrJWGUcJS8ugWXDQV6o/4REMFJnsEfa
   oi2Ac2665BYKEghu/0enRePMCc40kvreT4KfCoTN4F49YnealgjOOYnEM
   KvD0U2KIrmtL/cv8XpvEQqgORyAnwI8oQqMCeWi7U5K5sRnoPmtKVOcgn
   1tcCFKV1yQvnufQ1eNJ22TOM/dF2AbS//2TTerwoLHjhNjuqVVxE5cCa5
   Q==;
X-CSE-ConnectionGUID: Wo1Ul5PwRduF5M0Yu0vJng==
X-CSE-MsgGUID: 9OB0413rQ7mZzxvqftH8rA==
X-IPAS-Result: =?us-ascii?q?A0BOAgC7zRJr/9BK/pBaglmCV3VhQkkDhFaPU4IhA4tmk?=
 =?us-ascii?q?kQUgWoPAQEBD0QNBAEBhD9GAo4kAiY0CQ4BAgQDAgMBAQEBAQEBAQEBAQEKA?=
 =?us-ascii?q?QEFAQEBAgEHBYEOE4ZPDZASAQIBAyMECwEYAT0JEwMBAgMCJgICIAsjCBAJg?=
 =?us-ascii?q?wIBgjoDNwIBEZ0mmyR6fzOBAYMpAYFU2EwNgloBCxQBgQouhUKDACABhQZdG?=
 =?us-ascii?q?AFEhDonGxuBcoEVg2qBBYEaQgKBJx+DdoJqBIIiehKBVI0RAoFIiVVIgQIcA?=
 =?us-ascii?q?1ksAVUTDQoLBwWBaAM1EioVbjIdgSM7Fy9YGwYFgRyBHoESgQNbgSsmXiGBB?=
 =?us-ascii?q?oF2AoJRggACAUZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJj8VDGcLGgVhC?=
 =?us-ascii?q?AINDHI5EDAcJC8FFyY8GweBDCcdGxcOAigGFSELgQsaBQc0GA1IESw3FRkEP?=
 =?us-ascii?q?QFuB5R6gx8xXQErVoEWQE6lJ6AgcQoog3uMJY8/hXwaM6pzC5h9jguEC5Fha?=
 =?us-ascii?q?IRrgWg8gVlwFYMiCUoZD445g2vMAyQ1AgkDLwEBBwIHDgMLgWiQACyBVAEB?=
IronPort-Data: A9a23:yIF0uqIJYCO3aKWbFE+RhZQlxSXFcZb7ZxGr2PjKsXjdYENS0GYEz
 DQXUGqEa/jcMDbyfNAkao+1/BwB75HWzIRmTQcd+CA2RRqmiyZq6fd1j6vUF3nPRiEWZBs/t
 63yUvGZcoZpCCea9k3wWlTYhSEU/bmSQbbhA/LzNCl0RAt1IA8skhsLd9QR2uaEuvDnRVnc0
 T/Oi5eHYgH8gWYoajt8B5+r8XuDgtyj4Fv0gXRmDRx7lAe2v2UYCpsZOZawIxPQKqFIHvS3T
 vr017qw+GXU5X8FUrtJRZ6iLyXm6paLVeS/oiI+t5qK23CulQRuukoPD8fwXG8M49m/c3+d/
 /0W3XC4YV9B0qQhA43xWTEAe811FfUuFLMqvRFTvOTLp3AqfUcAzN1RCxgLOdAg5dx7HE8T0
 KQpNWgTTBaM0rfeLLKTEoGAh+wqIdOuOMYUvWttiGmGS/0nWpvEBa7N4Le03h9p2pwIR6uCI
 ZVFL2A3PHwsYDUXUrsTIJIinO6rj2PXeDxDo1XTrq0yi4TW5FIriumxa4aLEjCMbZRytB7E/
 zncxjv8MAMKKsWR1RrV6Fv504cjmgu+Aur+DoaQ8eZnhlCWzGEfBBAaEFe2v/S9okq/QM5Eb
 UsM9ywjqKI/+ECmQp/6RRLQnZKflhcRQZ9UVuY98gzIkvWS6AeCDW9CRTlEADA7iPILqfUR/
 gfht7vU6fZH6dV5lVr1Gm+okA6P
IronPort-HdrOrdr: A9a23:+/V3k6g6HjiV/29ZQVVivfSlOHBQXvgji2hC6mlwRA09TyX+rb
 HIoB17726RtN9/Yh8dcLy7VZVoBEmslqKdgrNhWItKIjOGhILAFugLhuHfKn/bak/DH4Vmup
 uIHZITNDSJNzhHpPe/xhWkGNA9x9TC2qWpieDCi0pJd2hRGsddB8MTMHfiLqWwLzM2fKYEKA
 ==
X-Talos-CUID: =?us-ascii?q?9a23=3A7brfW2gk6E1sy26Kfmo5C/dFnjJuTXqE8XONG1C?=
 =?us-ascii?q?CBXtHFZjNeELI5oFinJ87?=
X-Talos-MUID: =?us-ascii?q?9a23=3AAdDCbg2Ox9c0ZddJQ1PC59rHMzUjsoOEUBxUyo8?=
 =?us-ascii?q?/5My2JzxuIjmBrGSta9py?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,78,1794873600"; 
   d="scan'208";a="62294346"
Received: from aer-l-core-07.cisco.com ([144.254.74.208])
  by aer-iport-3.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 04 Dec 2026 14:29:16 +0000
Received: from sjc-ads-2020.cisco.com (sjc-ads-2020.cisco.com [171.70.61.208])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (4096 bits) client-digest SHA256)
	(Client CN "ciscoit-managed-infra-smtp-auth.cisco.com", Issuer "Internal Private TLS SubCA" (verified OK))
	by aer-l-core-07.cisco.com (Postfix) with ESMTPS id B0B2C18000227
	for <openembedded-devel@lists.openembedded.org>; Fri,  4 Dec 2026 14:29:16 +0000 (GMT)
Received: by sjc-ads-2020.cisco.com (Postfix, from userid 1887505)
	id 5F201CC124D; Fri,  4 Dec 2026 06:29:15 -0800 (PST)
From: "Hetvi Thakar -X (hthakar - E INFOCHIPS PRIVATE LIMITED at Cisco)" <hthakar@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][scarthgap][PATCH 2/3]  python3-virtualenv: fix CVE-2026-113713
Date: Fri,  4 Dec 2026 06:29:14 -0800
Message-Id: <20261204142915.2633237-3-hthakar@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261204142915.2633237-1-hthakar@cisco.com>
References: <20261204142915.2633237-1-hthakar@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: VERIFIED;sjc-ads-2020.cisco.com [171.70.61.208];TLSv1.3;TLS_AES_256_GCM_SHA384;256;ciscoit-managed-infra-smtp-auth.cisco.com
X-Outbound-SMTP-Client: 171.70.61.208, sjc-ads-2020.cisco.com
X-Outbound-Node: aer-l-core-07.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 14:29:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134035
Content-Type: text/plain; charset="utf-8"

From: Hetvi Thakar <hthakar@cisco.com>

This patch backports the upstream fix in [1], identified by the
upstream security advisory in [2], to virtualenv 20.25.3.

[1] https://github.com/pypa/virtualenv/commit/b81995c3feab9e1edb453c75ffc6616e1a77335e
[2] https://github.com/pypa/virtualenv/security/advisories/GHSA-4f8h-vr72-p32c

Signed-off-by: Hetvi Thakar <hthakar@cisco.com>
---
 .../python3-virtualenv/CVE-2026-113713.patch  | 36 +++++++++++++++++++
 .../python/python3-virtualenv_20.25.3.bb      |  1 +
 2 files changed, 37 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-113713.patch

diff --git a/meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-113713.patch b/meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-113713.patch
new file mode 100644
index 0000000000..f42884830d
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-113713.patch
@@ -0,0 +1,36 @@
+From b81995c3feab9e1edb453c75ffc6616e1a77335e Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Bern=C3=A1t=20G=C3=A1bor?= <gaborjbernat@gmail.com>
+Date: Sat, 17 Oct 2026 10:09:55 -0700
+Subject: [PATCH] 🐛 fix(seed): copy from temporary app-data (#3437)
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+CVE: CVE-2026-113713
+Upstream-Status: Backport [https://github.com/pypa/virtualenv/commit/b81995c3feab9e1edb453c75ffc6616e1a77335e]
+
+Backport Changes:
+- Apply the constructor guard in the 20.25.3 seeder and keep the older
+  module's logging convention.
+- Omit the upstream regression tests and changelog.
+
+Signed-off-by: Hetvi Thakar <hthakar@cisco.com>
+---
+ src/virtualenv/seed/embed/via_app_data/via_app_data.py | 4 +++-
+ 1 file changed, 3 insertions(+), 1 deletion(-)
+
+diff --git a/src/virtualenv/seed/embed/via_app_data/via_app_data.py b/src/virtualenv/seed/embed/via_app_data/via_app_data.py
+index 7e58bfc6e0e56afd6115b443a77da28feda59fb0..6aac27739bc0fc52cba4a4f4bf31ff918bb481ca 100644
+--- a/src/virtualenv/seed/embed/via_app_data/via_app_data.py
++++ b/src/virtualenv/seed/embed/via_app_data/via_app_data.py
+@@ -21,7 +21,9 @@ from .pip_install.symlink import SymlinkPipInstall
+ class FromAppData(BaseEmbed):
+     def __init__(self, options) -> None:
+         super().__init__(options)
+-        self.symlinks = options.symlink_app_data
++        self.symlinks = options.symlink_app_data and not self.app_data.transient
++        if options.symlink_app_data and self.app_data.transient:
++            logging.debug("copy seed packages because temporary app-data is removed after creation")
+ 
+     @classmethod
+     def add_parser_arguments(cls, parser, interpreter, app_data):
diff --git a/meta-python/recipes-devtools/python/python3-virtualenv_20.25.3.bb b/meta-python/recipes-devtools/python/python3-virtualenv_20.25.3.bb
index 88f5146cc5..b39b923298 100644
--- a/meta-python/recipes-devtools/python/python3-virtualenv_20.25.3.bb
+++ b/meta-python/recipes-devtools/python/python3-virtualenv_20.25.3.bb
@@ -26,6 +26,7 @@ SRC_URI += "file://CVE-2026-22702.patch \
             file://CVE-2026-113722.patch \
             file://seed-record-exclusive-write.patch \
             file://CVE-2026-102938.patch \
+            file://CVE-2026-113713.patch \
 "
 SRC_URI[sha256sum] = "7bb554bbdfeaacc3349fa614ea5bff6ac300fc7c335e9facf3a3bcfc703f45be"
 
-- 
2.35.6

