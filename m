Received: from aer-iport-4.cisco.com (aer-iport-4.cisco.com [173.38.203.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.35437.1796217941743051477
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 05:25:42 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=CiF6TMox;
 spf=pass (domain: cisco.com, ip: 173.38.203.54, mailfrom: braychur@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=1580; q=dns/txt;
  s=iport01; t=1796217941; x=1797427541;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=EN4Rd3FVNP1sUCA6fB8yHghPmW0yYNN3b6XKjuD6SAQ=;
  b=CiF6TMoxCHJBQomJD/3R/z8PsMEAeL+x5OhAD3mmdYqsbUoF/GslEopY
   6ZNwm/QxBVTF2eZwD7OAi3jksRbXoY0B1sZwcxZBDTblYgNdCS7d2tDM6
   jiOtIxMZIDDPmUxaQ/EI8Ptv2Gz9PhGME5YmfCPqnV9TWyeLHDUAppPUe
   1ohBAjeT7Bq2OE204M+FTA+MSgtV5c4/Gqisr88ZujBTLVRrrwY9B/Ons
   Trti3IB9KWATs8fez2XiwgN6cTmFT7m0rgQraiWvS8D9iK0lPwB++aBZy
   6j0myxpaDnciprub7zKGNIv181L1eV9uqUvZwnXM+CFrrxrtYz4/TPfwb
   g==;
X-CSE-ConnectionGUID: SHm39j6hTMSfgM4JNIBjqg==
X-CSE-MsgGUID: OESd3ZG1R3e5ILpyugr1yQ==
X-IPAS-Result: =?us-ascii?q?A0BcAgDcGxBr/9NK/pBaglmCV3VhQkkDlCmOGpI0gX4PA?=
 =?us-ascii?q?QEBDz0UBAEBhQUCjiMCJjQJDgECBAMCAwEBAQEBAQEBAQEBAQoBAQUBAQECA?=
 =?us-ascii?q?QcFgQ4Thk8NkBMCAQMyARgBPVErKxmDAgGCdAIBEbZSgiyBAYMpAT8CQ1DZS?=
 =?us-ascii?q?4FoAQsUAYE4jWd1AYR+JxuBSUSEf2kcgVwBgi6FeQSDHBKBcpdLSIEeA1ksA?=
 =?us-ascii?q?VUTDQoLBwWBaAM1EioVbjIdgSM7F4EHGwYFgRyBHoESgQNbgSsmXiGBBoF2A?=
 =?us-ascii?q?oJRggACAUZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJj8VDGcLGgVhCAIND?=
 =?us-ascii?q?HI5EDAcJC8FFyY8GweBDCcdGxcOAigGFSELgQoYDUgRLDcVGQQ+bgeUSIMeW?=
 =?us-ascii?q?jQsgiyldaERhCyMJZU7GjOEBKZvC5h9glmLMpU4gRyEa4FoPIFHCwdNIxWDI?=
 =?us-ascii?q?glKGQ+OOSeDRIF/zFwkNQIMLwEBBwIHDgMLgWiSAAEB?=
IronPort-Data: A9a23:48lVMawPZ07ivg6bsxB6t+dgxyrEfRIJ4+MujC+fZmUNrF6WrkUBm
 DEYDT3SOK3ZMzTzfoxybIS+9E8EuMCHn9NlGVBsq1hgHilAwSbn6Xt1DatR0we6dJCroJdPt
 p1GAjX4BJlqCCKa/lH9aOWJQUBUjcmgXqD7BPPPJhd/TAplTDZJoR94kobVuKYw6TSCK13L4
 4yaT/H3Ygf/hWcuajhMsMpvlTs21BjMkGJA1rABTagjUG/2zxE9EJ8ZLKetGHr0KqE8NvK6X
 evK0Iai9Wrf+Ro3Yvv9+losWhRXKlJ6FVHmZkt+A8BOsDAbzsAB+vpT2M4nVKtio27hc+adZ
 zl6ncfYpQ8BZsUgkQmGOvVSO3kW0aZuoNcrLZUj2CCe5xWuTpfi/xlhJHoWONZJ+Lh3PUR1+
 /M9dBIrTzqBnu3jldpXSsE07igiBMDmJsYb/3pn1zycVK5gSpHYSKKM7thdtNsyrpkSQbCEO
 pZfNmYpNk2ZC/FMEg9/5JYWlv2hl3L/bidwo1OOrq1x6G/WpOB0+OaxaYKIJo3RLSlTtmG1n
 W6dzUugOEoXaf270SuY/Wj1l9aayEsXX6pXTtVU7MVCh0WewGEWAhAaWVa35PW0lEO6c9ZeM
 FAPvC02oK4/8UamQtXwU1u/unHsg/IHc9NdCag+rQqK0KeRul7fDWkfRTkHY9sj3CMreQEXO
 payt4uBLVRSXHe9EBpxKp/8QeuOBBUo
IronPort-HdrOrdr: A9a23:ftKxW6HtqKKhhBUypLqExMeALOsnbusQ8zAXPidKOHhom6Oj+f
 xG8M536fawskdzZJhCo6HkBED/exLhHPdOiOF7V4tKHjOW2ldAR7sM0WKN+VHd8lXFltJ15O
 NHb7V0DsH2ABxRiMb35xT9LvMbqeP3l5xBQYzlvg5QpcYAUdAH0ztE
X-Talos-CUID: 9a23:zPPgBWCHY1KAJT76ExJH8RVFGJ4lTljmwnj1f22eKExrUbLAHA==
X-Talos-MUID: =?us-ascii?q?9a23=3ASEON7QwydStuWzk1D8QtWVL3Yv+aqIODM0xWo7p?=
 =?us-ascii?q?fgZKJaA1UIyaAgy7uU7Zyfw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,246,1787011200"; 
   d="scan'208";a="64105493"
Received: from aer-l-core-10.cisco.com ([144.254.74.211])
  by aer-iport-4.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 02 Dec 2026 13:25:24 +0000
Received: from sjc-ads-22316.cisco.com (sjc-ads-22316.cisco.com [171.70.24.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-10.cisco.com (Postfix) with ESMTPS id 71DFD180001F9
	for <openembedded-devel@lists.openembedded.org>; Wed,  2 Dec 2026 13:25:24 +0000 (GMT)
Received: by sjc-ads-22316.cisco.com (Postfix, from userid 1893719)
	id 28BE1CC128A; Wed,  2 Dec 2026 05:25:23 -0800 (PST)
From: Bansi Raychura <braychur@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][scarthgap][PATCH 3/3] samba: Conditionally report CVE-2026-125627
Date: Wed,  2 Dec 2026 05:25:22 -0800
Message-Id: <20261202132522.4126115-3-braychur@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261202132522.4126115-1-braychur@cisco.com>
References: <20261202132522.4126115-1-braychur@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-22316.cisco.com [171.70.24.48];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.70.24.48, sjc-ads-22316.cisco.com
X-Outbound-Node: aer-l-core-10.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 13:25:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133847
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
 meta-networking/recipes-connectivity/samba/samba_4.19.9.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-networking/recipes-connectivity/samba/samba_4.19.9.bb b/meta-networking/recipes-connectivity/samba/samba_4.19.9.bb
index 34f8f7f..22f47e4 100644
--- a/meta-networking/recipes-connectivity/samba/samba_4.19.9.bb
+++ b/meta-networking/recipes-connectivity/samba/samba_4.19.9.bb
@@ -58,6 +58,7 @@ UPSTREAM_CHECK_REGEX = "samba\-(?P<pver>4\.19(\.\d+)+).tar.gz"
 inherit systemd waf-samba cpan-base perlnative update-rc.d perl-version pkgconfig
 
 CVE_STATUS[CVE-2011-2411] = "not-applicable-platform: vulnerable only on HP NonStop Servers"
+CVE_STATUS[CVE-2026-125627] = "${@bb.utils.contains('PACKAGECONFIG', 'ad-dc', 'unpatched', 'not-applicable-config: AD DC is disabled and the affected feature is not built', d)}"
 CVE_STATUS[CVE-2026-125633] = "${@bb.utils.contains('PACKAGECONFIG', 'ad-dc', 'unpatched', 'not-applicable-config: AD DC is disabled and the affected feature is not built', d)}"
 CVE_STATUS[CVE-2026-125634] = "${@bb.utils.contains('PACKAGECONFIG', 'ad-dc', 'unpatched', 'not-applicable-config: AD DC is disabled and the affected feature is not built', d)}"
 
-- 
2.35.6

