Received: from aer-iport-5.cisco.com (aer-iport-5.cisco.com [173.38.203.67])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.35875.1796217828625244354
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 05:23:49 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=dqquLERZ;
 spf=pass (domain: cisco.com, ip: 173.38.203.67, mailfrom: braychur@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=1618; q=dns/txt;
  s=iport01; t=1796217828; x=1797427428;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=O8MaGWX++XqflLUzJfzK3wsMdJD6FuNGn6r2+Ot6+Ls=;
  b=dqquLERZnqK0O4SlEh6M596NJXso80Gj0x6hin4dFvCtskoio5jFFbKY
   xKjNYqxs7XBguLjCUjArCU3sslnHEhSz7OT0VjUN3QZwp2KlL52gCEO6w
   A12OWaHBPRuVDKEhr2V1VqqsqxAMe9zOJC3Y7WvXumrZ2NwI7u0G6bx38
   4KkC/kPxx8G9GeVFABh8FvP7+ATwaDD5YQjjA2TWRM1J2Qbi0IlBKRbQv
   Ij5foZ98egvl2QpHZjewSZ93ysERS+zUGnjKRu4wCt2JEQ+t/nq/phs0j
   MscGld8/dMX/TvV9w1duh/DMs0+4iJVMkmF9SIR6JPtzcr/3lCnIJ8kY8
   w==;
X-CSE-ConnectionGUID: 79V4KiWERlCHGVpz6p1KzA==
X-CSE-MsgGUID: YeP1tZn+RCmm39aEm81MDQ==
X-IPAS-Result: =?us-ascii?q?A0BcAgBYGhBr/85K/pBaglmCV3VhQkkDlCmOGpI0gX4PA?=
 =?us-ascii?q?QEBDz0UBAEBhQUCjiMCJjQJDgECBAMCAwEBAQEBAQEBAQEBAQoBAQUBAQECA?=
 =?us-ascii?q?QcFgQ4Thk8NkBMCAQMyARgBPVErKxmDAgGCdAIBEbZOgiyBAYMpAT8CQ1DZS?=
 =?us-ascii?q?4FoAQsUAYE4jWd1AYR+JxuBSUSEf2kcgVwBgi6FeQSDHBKBcpdLSIEeA1ksA?=
 =?us-ascii?q?VUTDQoLBwWBaAM1EioVbjIdgSM7F4EHGwYFgRyBHoESgQNbgSsmXiGBBoF2A?=
 =?us-ascii?q?oJRggACAUZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJj8VDGcLGgVhCAIND?=
 =?us-ascii?q?HI5EDAcJC8FFyY8GweBDCcdGxcOAigGFSELgQoYDUgRLDcVGQQ+bgeUSIMeW?=
 =?us-ascii?q?jQsgiyldaERhCyMJZU7GjOEBKZvC5h9glmLMpU4gRyEa4FoPIFHCwdNIxWDI?=
 =?us-ascii?q?glKGQ+OOSeDRIF/zFwkNQIMLwEBBwIHDgMLgWiSAAEB?=
IronPort-Data: A9a23:w6fop60HG2dbzQQPYvbD5YRwkn2cJEfYwER7XKvMYLTBsI5bp2MDy
 jZKXDyDM6qMajbzLYskat+wpkkF6peAz4c2HgRl3Hw8FHgiRegpqji6wuYcGwvIc6UvmWo+t
 512huHodZ5yEzmE4Ef3b9ANlFEkvYmQXL3wFeXYDS54QA5gWU8JhAlq8wIDqtYAbeORXUXX5
 rsen+WFYAX7gmQsaDpPg06+gEoHUMra6WtwUmMWPZinjHeG/1EJAZQWI72GLneQauF8Au6gS
 u/f+6qy92Xf8g1FIovNfmHTKxBirhb6ZGBiu1IOM0SQqkEqSh8ajs7XAMEhhXJ/0F1lqTzeJ
 OJl7vRcQS9xVkHFdX90vxNwS0mSNoUekFPLzOTWXcG7lyX7n3XQL/pGUxAIYa4ZxctNBUpu2
 sIAOm4VNzORrrfjqF67YrEEasULJcTxeYdasXZ6wHSBULAtQIvIROPB4towMDUY35wSW6yDO
 4xGNXw1NEqojx5nYj/7DLo0hu65jXniaRVTqUmeouw85G27IAlZjuGwboGKJYbiqcN9r0ug/
 370+SfDKRQfb42W5D/Vq1eAv7qa9c/8cMdIfFGizdZtmFCVy2kZBREaWFf+rfSnh0qWX9NEN
 1dS/TIjq6U3/kGnQtTxGRqirxa5UgU0UtdKVul/4waXx++MvkCSB3MPSXhKb9lOWNIKeAHGH
 2Shx7vBbQGDepXMIZ5B3t94dQ+PBBU=
IronPort-HdrOrdr: A9a23:uI5O9qOYAO9o7cBcTu2jsMiBIKoaSvp037BN7TEUdfU7SKKlfq
 yV8cjzkCWE6wr5O0tQ/OxoRpPgfZq0z/cciuMs1PWZLWvbUQCTQ72Kg7GP/9SZIU3D398Y87
 t8eK5jD9C1J117gcHmpDScKb8bsb66GGTCv5am85+rJjsaDZ1d0w==
X-Talos-CUID: 9a23:l5vhZG19bpfwQ/ot5pkYLrxfRZEbLl7c81rqJ2SYJlhxWuONEHyC0fYx
X-Talos-MUID: =?us-ascii?q?9a23=3ARoPcmQ84nPbEl6o+BRqa6oeQf/Zl2/2yOkZOq74?=
 =?us-ascii?q?DvpLVPAF1a264oA3iFw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,246,1787011200"; 
   d="scan'208";a="61563772"
Received: from aer-l-core-05.cisco.com ([144.254.74.206])
  by aer-iport-5.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 02 Dec 2026 13:23:47 +0000
Received: from sjc-ads-22316.cisco.com (sjc-ads-22316.cisco.com [171.70.24.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-05.cisco.com (Postfix) with ESMTPS id C060B1800023B
	for <openembedded-devel@lists.openembedded.org>; Wed,  2 Dec 2026 13:23:46 +0000 (GMT)
Received: by sjc-ads-22316.cisco.com (Postfix, from userid 1893719)
	id 67DF5CC128A; Wed,  2 Dec 2026 05:23:45 -0800 (PST)
From: Bansi Raychura <braychur@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][wrynose][PATCH 3/3] samba: Conditionally report CVE-2026-125627
Date: Wed,  2 Dec 2026 05:23:44 -0800
Message-Id: <20261202132344.4124628-3-braychur@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261202132344.4124628-1-braychur@cisco.com>
References: <20261202132344.4124628-1-braychur@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-22316.cisco.com [171.70.24.48];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.70.24.48, sjc-ads-22316.cisco.com
X-Outbound-Node: aer-l-core-05.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 13:23:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133842
Content-Type: text/plain; charset="utf-8"

Analysis:
- The vulnerability affects optional Samba AD DC functionality.
- Report unpatched when ad-dc is enabled; otherwise the recipe
  reports not-applicable-config because AD DC is not built. [1]

Reference:
[1] https://access.redhat.com/security/cve/CVE-2026-125627
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-125627

Signed-off-by: Bansi Raychura <braychur@cisco.com>
---
 meta-networking/recipes-connectivity/samba/samba_4.23.11.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-networking/recipes-connectivity/samba/samba_4.23.11.bb b/meta-networking/recipes-connectivity/samba/samba_4.23.11.bb
index 962e12e62c..5aa2546431 100644
--- a/meta-networking/recipes-connectivity/samba/samba_4.23.11.bb
+++ b/meta-networking/recipes-connectivity/samba/samba_4.23.11.bb
@@ -46,6 +46,7 @@ UPSTREAM_CHECK_REGEX = "samba\-(?P<pver>4\.19(\.\d+)+).tar.gz"
 inherit systemd waf-samba cpan-base perlnative update-rc.d perl-version pkgconfig
 
 CVE_STATUS[CVE-2011-2411] = "not-applicable-platform: vulnerable only on HP NonStop Servers"
+CVE_STATUS[CVE-2026-125627] = "${@bb.utils.contains('PACKAGECONFIG', 'ad-dc', 'unpatched', 'not-applicable-config: AD DC is disabled and the affected feature is not built', d)}"
 CVE_STATUS[CVE-2026-125633] = "${@bb.utils.contains('PACKAGECONFIG', 'ad-dc', 'unpatched', 'not-applicable-config: AD DC is disabled and the affected feature is not built', d)}"
 CVE_STATUS[CVE-2026-125634] = "${@bb.utils.contains('PACKAGECONFIG', 'ad-dc', 'unpatched', 'not-applicable-config: AD DC is disabled and the affected feature is not built', d)}"
 
-- 
2.35.6

