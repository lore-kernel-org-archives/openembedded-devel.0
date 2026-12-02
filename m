Received: from aer-iport-5.cisco.com (aer-iport-5.cisco.com [173.38.203.67])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.35435.1796217927899554344
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 05:25:28 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=VXy/JZH7;
 spf=pass (domain: cisco.com, ip: 173.38.203.67, mailfrom: braychur@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=1295; q=dns/txt;
  s=iport01; t=1796217928; x=1797427528;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=/M8wim9+YWejoIXXcUqVIciQmYtwfqHN8FIvx4qZx8A=;
  b=VXy/JZH7+o98sxYMvLMCp2YsyR2KRDlGH7bStLuyO803p0fHcKIQisHo
   4QUQWQQYA6UfqMPcjBoqqrNGrI59nDx1nuoG6zcq1AKBFIVyfIfgwKllH
   acj+kyNLYapmU7yc8DAFZI7m7EyW83pnllJHTmuOltQliAj714mNAQY3i
   vUMWYNOOMV8ORiHb4gPJxWGtLr8yZf8nwKXqpNhYAeaGnas8+w+iDl4aG
   x3+wsa+61RNxVMBjnAF+7L69+mji6faldcM/OTfOfWQciGqRPRWtxDu/S
   rdnPDtD3oU03M0C4tSSeTwdKz65qk06U54aKBKxKqQX+YqT+6/zI6t52i
   Q==;
X-CSE-ConnectionGUID: 7trjvUDRQ7mTn2116xJ41A==
X-CSE-MsgGUID: zeJutfnSRT+hT+p+weJ8jQ==
X-IPAS-Result: =?us-ascii?q?A0BYAgBnGxBr/9NK/pBaglmCV3VhQkkDlCmCIYt5kjSBf?=
 =?us-ascii?q?g8BAQEPPRQEAQGTKgImNAkOAQIEAwIDAQEBAQEBAQEBAQEBCgEBBQEBAQIBB?=
 =?us-ascii?q?wWBDhOGTw2QSwEYAYE5RIMCAYJ0AgERtlGCLIEBgykBPwJDUNlLgWgBCxQBg?=
 =?us-ascii?q?TiNZ3UBhH4nG4FJRIR/aRyBXAGCLoV5BIMugXKXS0iBHgNZLAFVEw0KCwcFg?=
 =?us-ascii?q?WgDNRIqFW4yHYEjOxeBBxsGBYEcgR6BEoEDW4ErJl4hgQaBdgKCUYIAAgFGQ?=
 =?us-ascii?q?Q4HRVMJJUMSRyQiCBIJARMaLAqBGjU8CSY/FQxnCxoFYQgCDQxyORAwHCQvB?=
 =?us-ascii?q?RcmPBsHgQwnHRsXDgIoBhUhC4EKGA1IESw3FRkEPm4HlEiDHlo0LIF9L6V1o?=
 =?us-ascii?q?RGELIwllTsaM4QEpm8LmH2CWYsylTiBHIRrgWg8gUcLB00jFYMiCUoZD445J?=
 =?us-ascii?q?4NEgX/MXCQ1AgwvAQEHAgcOAwuBaJIAAQE?=
IronPort-Data: A9a23:AMSviaxW3OO3g+r5t1V6t+dgxyrEfRIJ4+MujC+fZmUNrF6WrkVUx
 mVOUT+Bb6qDNmTxeN0jOYyw8xxX6JDVzYJhTlRkqVhgHilAwSbn6Xt1DatR0we6dJCroJdPt
 p1GAjX4BJlqCCKa/lH9aOWJQUBUjcmgXqD7BPPPJhd/TAplTDZJoR94kobVuKYw6TSCK13L4
 4yaT/H3Ygf/hWcuajhMsMpvlTs21BjMkGJA1rABTagjUG/2zxE9EJ8ZLKetGHr0KqE8NvK6X
 evK0Iai9Wrf+Ro3Yvv9+losWhRXKlJ6FVHmZkt+A8BOsDAbzsAB+vpT2M4nVKtio27hc+adZ
 zl6ncfYpQ8BZsUgkQmGOvVSO3kW0aZuoNcrLZUj2CCe5xWuTpfi/xlhJB4qJ48Gx8pNOD5Ly
 fpCcWlTfjLf3svjldpXSsE07igiBMDmJsYb/3pn1zycVK5gSpHYSKKM7thdtNsyrpkSQbCEO
 pZfNmYpNk2ZC/FMEg9/5JYWlv2hl3L/bidwo1OOrq1x6G/WpOB0+Oa0bYSJI4XVLSlTtlSVh
 H/a8WLCOC1ZNODc0Xma/1D8hNaayEsXX6pXTtVU7MVCh0WewGEWAhAaWVa35PW0lEO6c9ZeM
 FAPvC02oK4/8UamQtXwU1u/unHsg/IHc9NdCag+rQqK0KeRul7fDWkfRTkHY9sj3CMreQEXO
 payt4uBLVRSXHe9EBpxKp/8QeuOBBUo
IronPort-HdrOrdr: A9a23:c1bPLaNWQCNp58BcTvGjsMiBIKoaSvp037BN7TESdfU7SKKlfq
 yV8cjztiWE6wr5JktApTnoAsDpKhnhHPVOjrX5U43PYOCfgguVBbAny5f+yDv9HCC73Otc2a
 B8N5VaMrTLfD1HZQKQ2njeLz7mq+P3lJyVuQ==
X-Talos-CUID: =?us-ascii?q?9a23=3AmuczgGqAl6DaiIddZVJeg9zmUZ85aH/D8VvqGhC?=
 =?us-ascii?q?9NWAzEeTLWX3MoYoxxg=3D=3D?=
X-Talos-MUID: =?us-ascii?q?9a23=3A3MzvhQ09g6kzdWdqGuTjXpuu3zUj8amMFVwDl64?=
 =?us-ascii?q?8h4qECW9oeCiQrmS1e9py?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,246,1787011200"; 
   d="scan'208";a="61564117"
Received: from aer-l-core-10.cisco.com ([144.254.74.211])
  by aer-iport-5.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 02 Dec 2026 13:25:24 +0000
Received: from sjc-ads-22316.cisco.com (sjc-ads-22316.cisco.com [171.70.24.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-10.cisco.com (Postfix) with ESMTPS id 6324A180001CF
	for <openembedded-devel@lists.openembedded.org>; Wed,  2 Dec 2026 13:25:24 +0000 (GMT)
Received: by sjc-ads-22316.cisco.com (Postfix, from userid 1893719)
	id 194C1CC1288; Wed,  2 Dec 2026 05:25:23 -0800 (PST)
From: Bansi Raychura <braychur@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][scarthgap][PATCH 1/3] samba: Conditionally report CVE-2026-125634
Date: Wed,  2 Dec 2026 05:25:20 -0800
Message-Id: <20261202132522.4126115-1-braychur@cisco.com>
X-Mailer: git-send-email 2.35.6
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-22316.cisco.com [171.70.24.48];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.70.24.48, sjc-ads-22316.cisco.com
X-Outbound-Node: aer-l-core-10.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 13:25:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133845
Content-Type: text/plain; charset="utf-8"

Analysis:
- The vulnerability affects optional Samba AD DC functionality.
- Report unpatched when ad-dc is enabled; otherwise the recipe
  reports not-applicable-config. [1]

Reference:
[1] https://access.redhat.com/security/cve/CVE-2026-125634
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-125634

Signed-off-by: Bansi Raychura <braychur@cisco.com>
---
 meta-networking/recipes-connectivity/samba/samba_4.19.9.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-networking/recipes-connectivity/samba/samba_4.19.9.bb b/meta-networking/recipes-connectivity/samba/samba_4.19.9.bb
index 5e649ec..7aa912b 100644
--- a/meta-networking/recipes-connectivity/samba/samba_4.19.9.bb
+++ b/meta-networking/recipes-connectivity/samba/samba_4.19.9.bb
@@ -58,6 +58,7 @@ UPSTREAM_CHECK_REGEX = "samba\-(?P<pver>4\.19(\.\d+)+).tar.gz"
 inherit systemd waf-samba cpan-base perlnative update-rc.d perl-version pkgconfig
 
 CVE_STATUS[CVE-2011-2411] = "not-applicable-platform: vulnerable only on HP NonStop Servers"
+CVE_STATUS[CVE-2026-125634] = "${@bb.utils.contains('PACKAGECONFIG', 'ad-dc', 'unpatched', 'not-applicable-config: AD DC is disabled and the affected feature is not built', d)}"
 
 # remove default added RDEPENDS on perl
 RDEPENDS:${PN}:remove = "perl"
-- 
2.35.6

