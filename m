Received: from aer-iport-3.cisco.com (aer-iport-3.cisco.com [173.38.203.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.35919.1796217928568997991
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 05:25:29 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=LEc5+Asp;
 spf=pass (domain: cisco.com, ip: 173.38.203.53, mailfrom: braychur@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=1442; q=dns/txt;
  s=iport01; t=1796217928; x=1797427528;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=TWDBagEfTAwWiMi0JJwTmido0n7V5S/SarBf9lHbK8Q=;
  b=LEc5+AspMcqM6Z3qjDVZwor1nc4HZ5C/yVVa3+ac1FsqMNmIsmdTi0fT
   SX4JIX+Dp+msotTzOhpJ3EhwzopXp2arYrR5errigyCy/V48T/6iqy37t
   e/9pTaApkp21r0OV+WbLmRsSNq67IwkpYZFVQ89ZFg+4auAAT4J22QrC9
   g50Qt9VNO8/Eh1+wTj2W4emN/0z5lTfXC2FA77JW110hiKK+hgif2Dc+s
   FgnwmMPm+Zg4g4gep2JhlpIwWd6Sr+Bs8sdAIyiVUwjLnn0wtSZt48Ido
   dFdoaXw/6QHGknl+6E0AUCJKCSPrAgMDjCM6wsgYYvRBhaqpBskPRXJC2
   w==;
X-CSE-ConnectionGUID: gkMTWiFSRQ6H1fSOHSbThw==
X-CSE-MsgGUID: Km5BxzpVQK2zLTvB6gzxrQ==
X-IPAS-Result: =?us-ascii?q?A0BcAgDcGxBr/85K/pBaglmCV3VhQkkDlCmCIYt5kjSBf?=
 =?us-ascii?q?g8BAQEPPRQEAQGFBQKOIwImNAkOAQIEAwIDAQEBAQEBAQEBAQEBCgEBBQEBA?=
 =?us-ascii?q?QIBBwWBDhOGTw2QEwIBAzIBGAE9USsrGYMCAYJ0AgERtlKCLIEBgykBPwJDU?=
 =?us-ascii?q?NlLgWgBCxQBgTiNZ3UBhH4nG4FJRIR/aRyBXAGCLoV5BIMugXKXS0iBHgNZL?=
 =?us-ascii?q?AFVEw0KCwcFgWgDNRIqFW4yHYEjOxeBBxsGBYEcgR6BEoEDW4ErJl4hgQaBd?=
 =?us-ascii?q?gKCUYIAAgFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBGjU8CSY/FQxnCxoFYQgCD?=
 =?us-ascii?q?QxyORAwHCQvBRcmPBsHgQwnHRsXDgIoBhUhC4EKGA1IESw3FRkEPm4HlEiDH?=
 =?us-ascii?q?lo0LIF9L6V1oRGELIwllTsaM4QEpm8LmH2CWYsylTiBHIRrgWg8gUcLB00jF?=
 =?us-ascii?q?YMiCUoZD445J4NEgX/MXCQ1AgwvAQEHAgcOAwuBaJIAAQE?=
IronPort-Data: A9a23:/1r++64kgBpfZECR28ID+gxRtG/GchMFZxGqfqrLsTDasY5as4F+v
 mEdUG3VaKvbY2agfYojOork9xsDvZbcyYVkQFBu/C03Zn8b8sCt6fZ1gavT04J+CuWZESqLO
 u1HMoGowPgcFyGa+1H1dOi78BGQ7InQLpLkEunIJyttcgFtTSYlmHpLlvUw6mJSqYDR7zil5
 5Wo/KUzBHf/g2QqazhMsfrYwP9SlK2aVA0w7wRWic9j5Dcyp1FNZLoDKKe4KWfPQ4U8NoaSW
 +bZwbilyXjS9hErB8nNuu6TnpoiG+O60aCm0xK6aoD66vRwjnVaPpUTaJLwXXxqZwChxLid/
 jniWauYEm/FNoWU8AgUvoIx/ytWZcWq85efSZSzXFD6I0DuKxPRL/tS4E4eMo49xtl2L1p0z
 KI4cT42STC4jd623+fuIgVsrpxLwMjDNY4F/3UlxjbDALN+HNbIQr7B4plT2zJYasJmRKqCI
 ZBENXwwMFKaO0Mn1lQ/UPrSmM+inHDueD1FsnqepLE85C7YywkZPL3FboOFIYzXHpU9ckCwh
 Web1XTrGi8jF4aN7Qab2CyjlP/VpHauMG4VPPjinhJwu3WU3mEVBRgcWFe3rPX8hkOgVtZ3L
 00P5jFoqrA/8kGuRNTxUxC05nmesXYht8F4GuAgrQXIwa3O7kPBWy4PTyVKb5ots8peqSEW6
 2JlVujBXVRH2IB5g1rEnltIhVte4RQoEFI=
IronPort-HdrOrdr: A9a23:j3/JR6z3hvBZcUYSGgRdKrPwAL1zdoMgy1knxilNoHtuA6ilfq
 +V8sjzuSWYtN9VYgBCpTniAtjkfZqjz/9ICOAqVN/INjUO+lHYTr2KhrGM/9SPIUHDH5ZmtZ
 tIQuxZFMD6C0R8gILR5Qm1FMtl/fy8mZrY4ts3CxxWPHhXg2YK1XYeNjqm
X-Talos-CUID: 9a23:QmDE8WyR/Otb4pm/8SVCBgUbGeUZTXzz903pfW/hB11OaIafdV+PrfY=
X-Talos-MUID: 9a23:TabA6Ak3g5vwjQuW8jDjdnpBMZpC87a2Nnkuy4cih9euayNiKy2k2WE=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,246,1787011200"; 
   d="scan'208";a="61838538"
Received: from aer-l-core-05.cisco.com ([144.254.74.206])
  by aer-iport-3.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 02 Dec 2026 13:25:24 +0000
Received: from sjc-ads-22316.cisco.com (sjc-ads-22316.cisco.com [171.70.24.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-05.cisco.com (Postfix) with ESMTPS id 6BC3A1800023B
	for <openembedded-devel@lists.openembedded.org>; Wed,  2 Dec 2026 13:25:24 +0000 (GMT)
Received: by sjc-ads-22316.cisco.com (Postfix, from userid 1893719)
	id 230AACC1289; Wed,  2 Dec 2026 05:25:23 -0800 (PST)
From: Bansi Raychura <braychur@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][scarthgap][PATCH 2/3] samba: Conditionally report CVE-2026-125633
Date: Wed,  2 Dec 2026 05:25:21 -0800
Message-Id: <20261202132522.4126115-2-braychur@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261202132522.4126115-1-braychur@cisco.com>
References: <20261202132522.4126115-1-braychur@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-22316.cisco.com [171.70.24.48];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.70.24.48, sjc-ads-22316.cisco.com
X-Outbound-Node: aer-l-core-05.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 13:25:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133846
Content-Type: text/plain; charset="utf-8"

Analysis:
- The vulnerability affects optional Samba AD DC functionality.
- Report unpatched when ad-dc is enabled; otherwise the recipe
  reports not-applicable-config. [1]

Reference:
[1] https://access.redhat.com/security/cve/CVE-2026-125633
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-125633

Signed-off-by: Bansi Raychura <braychur@cisco.com>
---
 meta-networking/recipes-connectivity/samba/samba_4.19.9.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-networking/recipes-connectivity/samba/samba_4.19.9.bb b/meta-networking/recipes-connectivity/samba/samba_4.19.9.bb
index 7aa912b..34f8f7f 100644
--- a/meta-networking/recipes-connectivity/samba/samba_4.19.9.bb
+++ b/meta-networking/recipes-connectivity/samba/samba_4.19.9.bb
@@ -58,6 +58,7 @@ UPSTREAM_CHECK_REGEX = "samba\-(?P<pver>4\.19(\.\d+)+).tar.gz"
 inherit systemd waf-samba cpan-base perlnative update-rc.d perl-version pkgconfig
 
 CVE_STATUS[CVE-2011-2411] = "not-applicable-platform: vulnerable only on HP NonStop Servers"
+CVE_STATUS[CVE-2026-125633] = "${@bb.utils.contains('PACKAGECONFIG', 'ad-dc', 'unpatched', 'not-applicable-config: AD DC is disabled and the affected feature is not built', d)}"
 CVE_STATUS[CVE-2026-125634] = "${@bb.utils.contains('PACKAGECONFIG', 'ad-dc', 'unpatched', 'not-applicable-config: AD DC is disabled and the affected feature is not built', d)}"
 
 # remove default added RDEPENDS on perl
-- 
2.35.6

