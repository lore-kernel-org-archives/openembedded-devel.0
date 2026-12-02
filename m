Received: from aer-iport-6.cisco.com (aer-iport-6.cisco.com [173.38.203.68])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.35792.1796217644506920550
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 05:20:44 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=Bqr7I9Rw;
 spf=pass (domain: cisco.com, ip: 173.38.203.68, mailfrom: braychur@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=1659; q=dns/txt;
  s=iport01; t=1796217644; x=1797427244;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=8FxwzntcmK6qsqTm1WNB5YCClVTJ7HAoeIitClDCXso=;
  b=Bqr7I9RwkjS37j7pXKNxJxp30UkNoCKwXYUMfxbSd9wUhxCAYM69rArA
   g2e2bOT9dti1cz/aRrvdelqJ7+Py0I15DlBF4ZEw7nFC9zizJD8rtRI4z
   0FygMECmBW5d6THpoFLLYS2GMo/idTFcI7/VY2WZxlv/pXxENQDFiB9RD
   /83d+RezmUKSuD7NYXMrlFBX63s0GbDoOyM3uH8RVP5wy2naeoIJ2ohy4
   OQc5OqYUH93hc9xnKooSTtkgDgYsi65fiy3gmPjUq1JGNgvyQ3uJRGusd
   /Ik/FA4LzypKO1GXTBbrTKLJYmoO/zDqoA+JeM/+LdYOLgAZnGW5UOti6
   w==;
X-CSE-ConnectionGUID: prQKnazBQKGC5ZFaMEvtuQ==
X-CSE-MsgGUID: TVltGjIkTJedrBG/sDBSJQ==
X-IPAS-Result: =?us-ascii?q?A0BcAgBYGhBr/8xK/pBaglmCV3VhQkkDlCmOGpI0gX4PA?=
 =?us-ascii?q?QEBDz0UBAEBhQUCjiMCJjQJDgECBAMCAwEBAQEBAQEBAQEBAQoBAQUBAQECA?=
 =?us-ascii?q?QcFgQ4Thk8NkBMCAQMyARgBPVErKxmDAgGCdAIBEbZOgiyBAYMpAT8CQ1DZS?=
 =?us-ascii?q?4FoAQsUAYE4jWd1AYR+JxuBSUSEf2kcgVwBgi6FeQSDLoFyl0tIgR4DWSwBV?=
 =?us-ascii?q?RMNCgsHBYFoAzUSKhVuMh2BIzsXgQcbBgWBHIEegRKBA1uBKyZeIYEGgXYCg?=
 =?us-ascii?q?lGCAAIBRkEOB0VTCSVDEkckIggSCQETGiwKgRo1PAkmPxUMZwsaBWEIAg0Mc?=
 =?us-ascii?q?jkQMBwkLwUXJjwbB4EMJx0bFw4CKAYVIQuBChgNSBEsNxUZBD5uB5RIgx5aN?=
 =?us-ascii?q?CyCLKV1oRGELIwllTsaM4QEpm8LmH2CWYsylTiBHIRrgWg8gUcLB00jFYMiC?=
 =?us-ascii?q?UoZD445J4NEgX/MXCQ1AgwvAQEHAgcOAwuBaJIAAQE?=
IronPort-Data: A9a23:6ehMV6MBDfPvZePvrR3ylsFynXyQoLVcMsEvi/4bfWQNrUolhTNRy
 WVOXmmFM/neamH1KNhxa4rioU1UusTQn4NjGnM5pCpnJ55oRWUpJjg4wmPYZX76whjrFRo/h
 ykmQoCeap1yFjmM/ErF3oHJ9RFUzbuPSqf3FNnKMyVwQR4MYCo6gHqPocZh6mJTqYb/WVzlV
 e/a+ZWFZgb/g2QsaQr41orawP9RlKWq0N8nlgRWicBj5Df2i3QTBZQDEqC9R1OQapVUBOOzW
 9HYx7i/+G7Dlz91Yj9yuu+mGqGiaue60Tmm0hK6aYD76vRxjnBaPpIACRYpQRw/ZwNlMDxG4
 I4lWZSYEW/FN0BX8QgXe0Ew/ypWZcWq9FJbSJSymZT78qHIT5fj6+10NWIwNJ8yw8VYKjx82
 /U9BS4RcynW0opawJrjIgVtrs0uNozveYgYoHwllWqfBvc9SpeFSKLPjTNa9G5s2oYUQKqYO
 JZfM2IzBPjDS0Un1lM/Aog3jeyom2PXeDxDo1XTrq0yi4TW5FIojOGyaYSNEjCMbflrmlq3p
 EPFw0b0DgswG5uE5RC+0Ev504cjmgu+Aur+DoaQ8eZnhlCWzGEfBBAaEFe2v/S9okq/QM5Eb
 UsM9ywjqKI/+ECmQp/6RRLQnZKflhcRQZ9UVuY98gzIkvGS6AeCDW9CRTlEADA7iPILqfUR/
 gfht7vU6fZH6dV5lVr1Gm+okA6P
IronPort-HdrOrdr: A9a23:/glwIa/0mkC/XrjYPsFuk+D0I+orL9Y04lQ7vn2ZLiYlFvBw+P
 rBoB1273LJYXMqKRIdcLO7Scy9qA3nlKKdiLN5VdzJYOClghrLEGgI1+TfKlPbdxEWjtQ86Y
 5QN45jFdb3EV92yez+4AW+DpIc5ePvytHOuQ8bpE0dND2DrMpbnmFENjo=
X-Talos-CUID: 9a23:paWcd29qxZR1yQOCs32Vv1YOI+Mje2/39VT/CBKKJ29MZaOJVGbFrQ==
X-Talos-MUID: 9a23:njP4eAntvrC8HwuJVX5adnpeCsN0zKaPC3wvnJkckebDLgBaABWk2WE=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,246,1787011200"; 
   d="scan'208";a="61417160"
Received: from aer-l-core-03.cisco.com ([144.254.74.204])
  by aer-iport-6.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 02 Dec 2026 13:20:40 +0000
Received: from sjc-ads-22316.cisco.com (sjc-ads-22316.cisco.com [171.70.24.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-03.cisco.com (Postfix) with ESMTPS id 7E5C4180006D7
	for <openembedded-devel@lists.openembedded.org>; Wed,  2 Dec 2026 13:20:40 +0000 (GMT)
Received: by sjc-ads-22316.cisco.com (Postfix, from userid 1893719)
	id 1D621CC128A; Wed,  2 Dec 2026 05:20:39 -0800 (PST)
From: Bansi Raychura <braychur@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][blacksail][PATCH 3/3] samba: Conditionally report CVE-2026-125627
Date: Wed,  2 Dec 2026 05:20:37 -0800
Message-Id: <20261202132037.4120251-3-braychur@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261202132037.4120251-1-braychur@cisco.com>
References: <20261202132037.4120251-1-braychur@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-22316.cisco.com [171.70.24.48];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.70.24.48, sjc-ads-22316.cisco.com
X-Outbound-Node: aer-l-core-03.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 13:20:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133841
Content-Type: text/plain; charset="utf-8"

Analysis:
- The vulnerability affects optional Samba AD DC functionality.
- Report unpatched when ad-dc is enabled; otherwise the recipe
  reports not-applicable-config. [1]

Reference:
[1] https://access.redhat.com/security/cve/CVE-2026-125627
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-125627

Signed-off-by: Bansi Raychura <braychur@cisco.com>
---
 meta-networking/recipes-connectivity/samba/samba_4.23.11.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-networking/recipes-connectivity/samba/samba_4.23.11.bb b/meta-networking/recipes-connectivity/samba/samba_4.23.11.bb
index 051cfbeae5..6b2bafb0d6 100644
--- a/meta-networking/recipes-connectivity/samba/samba_4.23.11.bb
+++ b/meta-networking/recipes-connectivity/samba/samba_4.23.11.bb
@@ -46,6 +46,7 @@ UPSTREAM_CHECK_REGEX = "samba\-(?P<pver>\d+\.\d+(\.\d+)+).tar.gz"
 inherit systemd waf-samba cpan-base perlnative update-rc.d perl-version pkgconfig
 
 CVE_STATUS[CVE-2011-2411] = "not-applicable-platform: vulnerable only on HP NonStop Servers"
+CVE_STATUS[CVE-2026-125627] = "${@bb.utils.contains('PACKAGECONFIG', 'ad-dc', 'unpatched', 'not-applicable-config: AD DC is disabled and the affected feature is not built', d)}"
 CVE_STATUS[CVE-2026-125633] = "${@bb.utils.contains('PACKAGECONFIG', 'ad-dc', 'unpatched', 'not-applicable-config: AD DC is disabled and the affected feature is not built', d)}"
 CVE_STATUS[CVE-2026-125634] = "${@bb.utils.contains('PACKAGECONFIG', 'ad-dc', 'unpatched', 'not-applicable-config: AD DC is disabled and the affected feature is not built', d)}"
 CVE_STATUS[CVE-2026-2340] = "fixed-version: fixed since v4.23.8"
-- 
2.35.6

