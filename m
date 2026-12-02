Received: from aer-iport-5.cisco.com (aer-iport-5.cisco.com [173.38.203.67])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.35254.1796217421683907546
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 05:17:02 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=EC5zCQIe;
 spf=pass (domain: cisco.com, ip: 173.38.203.67, mailfrom: braychur@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=1624; q=dns/txt;
  s=iport01; t=1796217421; x=1797427021;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=vZ7IQ32KZxIHxjKM8lopoz1PUTTxJ1w2uB1QHqGAHYo=;
  b=EC5zCQIeFB7my0X/7szzoWHURKAj8ktLIgk0BHB3wKp5UK1VBWrBPWgL
   pfCBxESl40JC+PI2Ylo+3iTTLOjfVcYbLDF7XU4kXuo3H/Jp0aZss07Zc
   MPZyFAvZXzsMvQHDLlzFrmjPLwSqOiCqEdJKbfPezt7EtH3AnM3/OGvcL
   +ZoEABa98aHlZtFIyL91E8LYcYYXuK2Wck5iuEeeRcJHNlBDs5mNRqlHI
   kPOmkvgebp8pFKZg5DUUuK5CwK5DhecKkNEfREAYorkmepoDD54nN5Wx4
   xNjjOBAdEqTZP1NxSNq++8EggwVAt5KaBc2cB2cGWN6XQQjcnLyKVUkhG
   A==;
X-CSE-ConnectionGUID: fmycymk7T4mT+m0INTd5YA==
X-CSE-MsgGUID: TI882H83R86pXowrATpX+A==
X-IPAS-Result: =?us-ascii?q?A0BcAgBeGRBr/9VK/pBaglmCV3VhQkkDlCmCIYt5kjSBf?=
 =?us-ascii?q?g8BAQEPPRQEAQGFBQKOIwImNAkOAQIEAwIDAQEBAQEBAQEBAQEBCgEBBQEBA?=
 =?us-ascii?q?QIBBwWBDhOGTw2QEwIBAzIBGAE9USsrGYMCAYJ0AgERtk2CLIEBgykBPwJDU?=
 =?us-ascii?q?NlLgWgBCxQBgTiNZ3UBhH4nG4FJRIR/aRyBXAGCLoV5BIMugXKXS0iBHgNZL?=
 =?us-ascii?q?AFVEw0KCwcFgWgDNRIqFW4yHYEjOxeBBxsGBYEcgR6BEoEDW4ErJl4hgQaBd?=
 =?us-ascii?q?gKCUYIAAgFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBGjU8CSY/FQxnCxoFYQgCD?=
 =?us-ascii?q?QxyORAwHCQvBRcmPBsHgQwnHRsXDgIoBhUhC4EKGA1IESw3FRkEPm4HlEiDH?=
 =?us-ascii?q?lo0LIF9L6V1oRGELIwllTsaM4QEpm8LmH2CWYsylTiBHIRrgWg8gUcLB00jF?=
 =?us-ascii?q?YMiCUoZD445g2uBf8xcJDUCDC8BAQcCBw4DC4FokgABAQ?=
IronPort-Data: A9a23:O8NrhKxFXTeVIxkg/P56t+dgxyrEfRIJ4+MujC+fZmUNrF6WrkUAz
 zAZXj+AaKzZZzH0Kdtwb4/npkIE7Z6Ax4BqT1Y4r1hgHilAwSbn6Xt1DatR0we6dJCroJdPt
 p1GAjX4BJlqCCKa/lH9aOWJQUBUjcmgXqD7BPPPJhd/TAplTDZJoR94kobVuKYw6TSCK13L4
 4yaT/H3Ygf/hWcuajhMsMpvlTs21BjMkGJA1rABTagjUG/2zxE9EJ8ZLKetGHr0KqE8NvK6X
 evK0Iai9Wrf+Ro3Yvv9+losWhRXKlJ6FVHmZkt+A8BOsDAbzsAB+vpT2M4nVKtio27hc+adZ
 zl6ncfYpQ8BZsUgkQmGOvVSO3kW0aZuoNcrLZUj2CCe5xWuTpfi/xlhJE8zLIYJ/+UoPT1Ly
 b8dcBErUhzetsvjldpXSsE07igiBMDmJsYb/3pn1zycVKxgSpHYSKKM7thdtNsyrpkSQbCEO
 pZfNmYpNk2bC/FMEg9/5JYWlv2hl3L/bidwo1OOrq1x6G/WpOB0+Oa0bYSPJIzTLSlTtnq59
 jKc3zSiOEFELOyY1iCszmqcxcaayEsXX6pXTtVU7MVCh0WewGEWAhAaWVa35PW0lEO6c9ZeM
 FAPvC02oK4/8UamQtXwU1u/unHsg/IHc9NdCag+rQqK0KeRulzfDWkfRTkHY9sj3CMreQEXO
 payt4uBLVRSXHe9EBpxKp/8QeuOBBUo
IronPort-HdrOrdr: A9a23:/8oPHqHHR/ynhiwjpLqExMeALOsnbusQ8zAXPidKOHhom6Oj+f
 xG8M536fawskdzZJhCo6HkBED/exLhHPdOiOF7V4tKHjOW2ldAR7sM0WKN+VHd8lXFltJ15O
 NHb7V0DsH2ABxRiMb35xT9LvMbqeP3l5xBQYzlvg5QpcYAUdAH0ztE
X-Talos-CUID: 9a23:AjSiWGx3/tT5uTbKDtZvBgUaH9EuY3jek0uMJnP7DD5IboGZFG65rfY=
X-Talos-MUID: 9a23:82g5SgR67BvF6cIdRXTQpWEybuc4uJ7+Vlg9loockvWcBW9ZbmI=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,246,1787011200"; 
   d="scan'208";a="61562681"
Received: from aer-l-core-12.cisco.com ([144.254.74.213])
  by aer-iport-5.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 02 Dec 2026 13:16:57 +0000
Received: from sjc-ads-22316.cisco.com (sjc-ads-22316.cisco.com [171.70.24.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-12.cisco.com (Postfix) with ESMTPS id 798CA1800022F
	for <openembedded-devel@lists.openembedded.org>; Wed,  2 Dec 2026 13:16:57 +0000 (GMT)
Received: by sjc-ads-22316.cisco.com (Postfix, from userid 1893719)
	id 14FB8CC128A; Wed,  2 Dec 2026 05:16:56 -0800 (PST)
From: Bansi Raychura <braychur@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][master][PATCH 3/3] samba: Conditionally report CVE-2026-125627
Date: Wed,  2 Dec 2026 05:16:55 -0800
Message-Id: <20261202131655.4109912-3-braychur@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261202131655.4109912-1-braychur@cisco.com>
References: <20261202131655.4109912-1-braychur@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-22316.cisco.com [171.70.24.48];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.70.24.48, sjc-ads-22316.cisco.com
X-Outbound-Node: aer-l-core-12.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 13:17:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133838
Content-Type: text/plain; charset="utf-8"

Analysis:
- The vulnerability affects optional Samba AD DC functionality.
- Report unpatched when ad-dc is enabled; otherwise the recipe
  reports not-applicable-config because the AD DC is not built. [1]

Reference:
[1] https://access.redhat.com/security/cve/CVE-2026-125627
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-125627

Signed-off-by: Bansi Raychura <braychur@cisco.com>
---
 meta-networking/recipes-connectivity/samba/samba_4.25.1.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-networking/recipes-connectivity/samba/samba_4.25.1.bb b/meta-networking/recipes-connectivity/samba/samba_4.25.1.bb
index 4e57b4543d..110f197e19 100644
--- a/meta-networking/recipes-connectivity/samba/samba_4.25.1.bb
+++ b/meta-networking/recipes-connectivity/samba/samba_4.25.1.bb
@@ -44,6 +44,7 @@ inherit systemd waf-samba cpan-base perlnative update-rc.d perl-version pkgconfi
 CVE_STATUS[CVE-2011-2411] = "not-applicable-platform: vulnerable only on HP NonStop Servers"
 CVE_STATUS[CVE-2026-125634] = "${@bb.utils.contains('PACKAGECONFIG', 'ad-dc', 'unpatched', 'not-applicable-config: AD DC is disabled and the affected feature is not built', d)}"
 CVE_STATUS[CVE-2026-125633] = "${@bb.utils.contains('PACKAGECONFIG', 'ad-dc', 'unpatched', 'not-applicable-config: AD DC is disabled and the affected feature is not built', d)}"
+CVE_STATUS[CVE-2026-125627] = "${@bb.utils.contains('PACKAGECONFIG', 'ad-dc', 'unpatched', 'not-applicable-config: AD DC is disabled and the affected feature is not built', d)}"
 
 # remove default added RDEPENDS on perl
 RDEPENDS:${PN}:remove = "perl"
-- 
2.35.6

