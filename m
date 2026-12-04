Received: from aer-iport-8.cisco.com (aer-iport-8.cisco.com [173.38.203.70])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4821.1796378314761721951
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 01:58:35 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=M85X8Jrb;
 spf=pass (domain: cisco.com, ip: 173.38.203.70, mailfrom: yurade@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=1238; q=dns/txt;
  s=iport01; t=1796378314; x=1797587914;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Sq1JXgp07YqmYccnKvWngS4/+TRuJcmzSrHf9FTkJs8=;
  b=M85X8JrbSeUdhbe6zutS7ykovjhbFASTGXuDlbB7MXApfwQ+5dqXuTh9
   IZnaGfUc1E9YZ+VyDIXU0a6tfCIEDG2ULFV3av+raXJTfzpsclfb9YlEP
   PAO8SgopMEBrvlsDnaBROGnnbi4cN+w2JbUQYac9dXMgYpcVz2XLkP/m8
   VjnIglhUmhBeN0Feg1TDKWxMbF+uG3w6XuxJWqkT5hQW7N39OzH6nzPxh
   T7cDu5iTTl2JMNR/zg5bfq3wSLMjiM2cPZiXnhD0RdfoGKQJc4XzMmBHF
   DyBiNIlqaB5met2YSAA97JDulpHAqXh42zfoUCkCgDldpO8V07kC0uI8y
   Q==;
X-CSE-ConnectionGUID: oPgwd3sXQzKQb3Iyc1DjqQ==
X-CSE-MsgGUID: hSIOfC3DTTOEmiVZ3Jj5NQ==
X-IPAS-Result: =?us-ascii?q?A0BAAgCSjRJr/9RK/pBaglmCV3VhQkkDlCmgToF+DwEBA?=
 =?us-ascii?q?Q9EDQQBAYQ/jmwCJjQJDgECBAMCAwEBAQEBAQEBAQEBAQoBAQUBAQECAQcFg?=
 =?us-ascii?q?Q4Thk8NkEsBGAGBOUSDAgGCdAIBEbhkgiyBAYMpAT8CQ1DZS4FoAQsUAYE4j?=
 =?us-ascii?q?Wl1AYR+JxuBSUSBFYNqgQWBXAKCLYV5BIMumgRIgR4DWSwBVRMNCgsHBYFoA?=
 =?us-ascii?q?zUSKhVuMh2BIzsXgQcbBgWBHIEegRKBA1uBKyZeIYEGgXYCglGCAAIBRkEOB?=
 =?us-ascii?q?0VTCSVDEkckIggSCQETGiwKgRo1PAkmPxUMZwsaBWEIAg0McjkQMBwkLwUXJ?=
 =?us-ascii?q?jwbB4EMJx0bFw4CKAYVIQuBCxoFBzQYDUgRLDcVGQQ+bgeUeoMfgQ4sgiyld?=
 =?us-ascii?q?aERhC2MJZU7GjOqcwuYfY4LllSEa4FoPIFZMxoIGxWDIglKGQ+OOSeDRIUTy?=
 =?us-ascii?q?HskNQIMLwEBBwIHDgMLgWiSAAEB?=
IronPort-Data: A9a23:En3XJq5MqYICfCymPfRVgwxRtG3GchMFZxGqfqrLsTDasY5as4F+v
 mQaXDuHaPmIZmT8Kdxwa4Tk9kIFsJLRzoI2GwBr/Hs3Zn8b8sCt6fZ1gavT04J+CuWZESqLO
 u1HMoGowPgcFyGa+1H1dOi78BGQ7InQLpLkEunIJyttcgFtTSYlmHpLlvUw6mJSqYDR7zil5
 5Wo8qUzBHf/g2QqazhMt/rawP9SlK2aVA0w7wRWic9j5Dcyp1FNZLoDKKe4KWfPQ4U8NoaSW
 +bZwbilyXjS9hErB8nNuu6TnpoiG+O60aCm0xK6aoD66vRwjnVaPpUTaJLwXXxqZwChxLid/
 jniWauYEm/FNoWU8AgUvoIx/ytWZcWq85efSZSzXFD6I0DuKxPRL/tS4E4eOrUX5eosGlF35
 98hImssfxvaq+Cv+efuIgVsrpxLwMjDNY4F/3UlxjbDALN/GNbIQr7B4plT2zJYasJmRKqCI
 ZBENXwwMFKaOkcn1lQ/UPrSmM+5m2P2fzBwo1OOrq1x6G/WpOB0+Oa3aIOKK4XQLSlTtkajh
 0XI1D/VPi09Gdme9wje0HDxoNaayEsXX6pXTtVU7MVCh0WewGEWAhAaWVa35PW0lEO6c9ZeM
 FAPvC02oK4/8UamQtXwU1u/unHsg/IHc9NdCag+rQqK0KeRul/fDWkfRTkHY9sj3CMreQEXO
 payt4uBLVRSXHe9EBpxKp/8QeuOBBUo
IronPort-HdrOrdr: A9a23:qc6er6E6ru1N6DcbpLqE2MeALOsnbusQ8zAXPidKOH5om6Oj+f
 xG8M536faWskdzZJhfo7G90cC7KBu2n6KdirN/AV7NZmXbUROTTL1K3M/F3yDqHTH4+6p20K
 dtdLU7NfjLZGIK6PoTJGKDYrEdKB7tytHNudvj
X-Talos-CUID: =?us-ascii?q?9a23=3AUlqOP2m1xw05RwntbipPerUOB/TXOXrlw2jceFS?=
 =?us-ascii?q?IMHRKcbfOaE6boY9mivM7zg=3D=3D?=
X-Talos-MUID: 9a23:eCdDSwUdtpDj+e7q/D/XpRZsH5xE35iJJUUMr6ddmcvZExUlbg==
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,78,1794873600"; 
   d="scan'208";a="62017912"
Received: from aer-l-core-11.cisco.com ([144.254.74.212])
  by aer-iport-8.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 04 Dec 2026 09:58:31 +0000
Received: from sjc-ads-1246.cisco.com (sjc-ads-1246.cisco.com [171.70.58.188])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (4096 bits) client-digest SHA256)
	(Client CN "ciscoit-managed-infra-smtp-auth.cisco.com", Issuer "Internal Private TLS SubCA" (verified OK))
	by aer-l-core-11.cisco.com (Postfix) with ESMTPS id 4181E180007D7
	for <openembedded-devel@lists.openembedded.org>; Fri,  4 Dec 2026 09:58:31 +0000 (GMT)
Received: by sjc-ads-1246.cisco.com (Postfix, from userid 1889728)
	id E8695CC12A6; Fri,  4 Dec 2026 01:58:29 -0800 (PST)
From: Yogita Urade <yurade@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [oe][meta-python][wrynose][PATCH] python3-tornado: set status for CVE-2026-137540
Date: Fri,  4 Dec 2026 01:58:29 -0800
Message-Id: <20261204095829.3376814-1-yurade@cisco.com>
X-Mailer: git-send-email 2.35.6
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: VERIFIED;sjc-ads-1246.cisco.com [171.70.58.188];TLSv1.3;TLS_AES_256_GCM_SHA384;256;ciscoit-managed-infra-smtp-auth.cisco.com
X-Outbound-SMTP-Client: 171.70.58.188, sjc-ads-1246.cisco.com
X-Outbound-Node: aer-l-core-11.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 09:58:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134027
Content-Type: text/plain; charset="utf-8"

CVE-2026-137540 affects Tornado's StaticFileHandler on Windows, where
NTFS alternate data stream paths can bypass the static-file path checks.
Mark the CVE as not applicable for this recipe's supported
platforms.

See the upstream advisory [1] and Debian tracker [2].

[1] https://github.com/tornadoweb/tornado/security/advisories/GHSA-p3r8-9mfh-25p7
[2] https://security-tracker.debian.org/tracker/CVE-2026-137540

Signed-off-by: Yogita Urade <yurade@cisco.com>
---
 meta-python/recipes-devtools/python/python3-tornado_6.5.7.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-python/recipes-devtools/python/python3-tornado_6.5.7.bb b/meta-python/recipes-devtools/python/python3-tornado_6.5.7.bb
index dd61da78be..fc97201671 100644
--- a/meta-python/recipes-devtools/python/python3-tornado_6.5.7.bb
+++ b/meta-python/recipes-devtools/python/python3-tornado_6.5.7.bb
@@ -61,3 +61,4 @@ BBCLASSEXTEND  += "native nativesdk"
 CVE_STATUS[CVE-2026-49853] = "fixed-version: fixed since v6.5.6"
 CVE_STATUS[CVE-2026-49854] = "fixed-version: fixed since v6.5.6"
 CVE_STATUS[CVE-2026-49855] = "fixed-version: fixed since v6.5.6"
+CVE_STATUS[CVE-2026-137540] = "not-applicable-platform: Windows-specific"
-- 
2.35.6

