Received: from aer-iport-7.cisco.com (aer-iport-7.cisco.com [173.38.203.69])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.35333.1796217644239441867
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 05:20:44 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=Gp71L1K6;
 spf=pass (domain: cisco.com, ip: 173.38.203.69, mailfrom: braychur@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=1481; q=dns/txt;
  s=iport01; t=1796217644; x=1797427244;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=zQDmGe2AIfq95s56DghAxy4bZjNTN1iv2XFuKpsLs7A=;
  b=Gp71L1K6FtPBPQEhbNxHiHhg4skMdOySjcEFhh1did4oyEA6jEW2Qs4I
   DMQwUcIoWHgrRmkDtoIO3YzBX7qDwOq/wP39JaF/BGX5D4tgA6l0XBgzs
   6Q9oKV0bBVHF+faYqLdoga6ekNF7kcJTlU9y7V0Lvx03xf6tBd1192yEA
   7LWcBK646ndAk+xEromq6aF0osDMDV38ZC6ckQidGjzUP/knKhsNK2t63
   4f0PliVt6dwIpEBJ5kogRVh7oKWOfbi6oNpKf2q/wtqLl2bkmCnSBDJb+
   UpWDfY9sjmMnSdpiIa9r5UzAOonudy13SJXIU/bu0PkDUOKIgvAgSiVXI
   Q==;
X-CSE-ConnectionGUID: iYNCvlcaTQ6X7zsBsVMhYw==
X-CSE-MsgGUID: CTbaB4qJT/GTq5VgujtS1Q==
X-IPAS-Result: =?us-ascii?q?A0BcAgBYGhBr/9NK/pBaglmCV3VhQkkDlCmOGpI0gX4PA?=
 =?us-ascii?q?QEBDz0UBAEBhQUCjiMCJjQJDgECBAMCAwEBAQEBAQEBAQEBAQoBAQUBAQECA?=
 =?us-ascii?q?QcFgQ4Thk8NkBMCAQMyARgBPVErKxmDAgGCdAIBEbZOgiyBAYMpAT8CQ1DZS?=
 =?us-ascii?q?4FoAQsUAYE4jWd1AYR+JxuBSUSEf2kcgVwBgi6FeQSDHBKBcpdLSIEeA1ksA?=
 =?us-ascii?q?VUTDQoLBwWBaAM1EioVbjIdgSM7F4EHGwYFgRyBHoESgQNbgSsmXiGBBoF2A?=
 =?us-ascii?q?oJRggACAUZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJj8VDGcLGgVhCAIND?=
 =?us-ascii?q?HI5EDAcJC8FFyY8GweBDCcdGxcOAigGFSELgQoYDUgRLDcVGQQ+bgeUSIMeW?=
 =?us-ascii?q?jQsgiyldaERhCyMJZU7GjOEBKZvC5h9glmLMpU4gRyEa4FoPIFHCwdNIxWDI?=
 =?us-ascii?q?glKGQ+OOSeDRIF/zFwkNQIMLwEBBwIHDgMLgWiSAAEB?=
IronPort-Data: A9a23:1PTdoqKn6iJJyUUkFE+RhpQlxSXFcZb7ZxGr2PjKsXjdYENSgmQCn
 WEeDD2OaK2NNmT0eNh3b4i08EoO78SEmtQ2SgAd+CA2RRqmiyZq6fd1j6vUF3nPRiEWZBs/t
 63yUvGZcoZpCCea9k3wWlTYhSEU/bmSQbbhA/LzNCl0RAt1IA8skhsLd9QR2uaEuvDnRVnS0
 T/Oi5eHYgH8gWYuajl8B5+r8XuDgtyj4Fv0gXRmDRx7lAe2v2UYCpsZOZawIxPQKqFIHvS3T
 vr017qw+GXU5X8FUrtJRZ6iLyXm6paLVeS/oiI+t5qK23CulQRuukoPD8fwXG8M49m/c3+d/
 /0W3XC4YV9B0qQhA43xWTEAe811FfUuFLMqvRFTvOTLp3AqfUcAzN1vPWcdI4kT89pOX1ER5
 +cyMw4obiGc0rfeLLKTEoGAh+wqIdOuOMYUvWttiGiBS/0nWpvEBa7N4Le03h9p2pwIR6uCI
 ZVFL2A2NXwsYDUXUrsTIJgklfajhmTlWzZZs1mS46Ew5gA/ySQvjOiwYIaPKrRmQ+1+okyRj
 D7f3Vi+LS0DaeKQ1DiZySuV07qncSTTHdh6+KeD3vlyjVuew2YeBBEbWR63rOe0jma6WslDM
 AoT4icooK04+UCnQ9W7WAe3yENopTYVVsAVF6gx7xuAj/OMpQ2YHWMDCDVGbbTKqfMLeNDj7
 XfR9/uBONClmOT9pa61nltMkQ6PBA==
IronPort-HdrOrdr: A9a23:rmpreKFYbx93GKn/pLqExMeALOsnbusQ8zAXPidKOHhom6Oj+f
 xG8M536fawskdzZJhCo6HkBED/exLhHPdOiOF7V4tKHjOW2ldAR7sM0WKN+VHd8lXFltJ15O
 NHb7V0DsH2ABxRiMb35xT9LvMbqeP3l5xBQYzlvg5QpcYAUdAH0ztE
X-Talos-CUID: 9a23:6N0g1m0nq2l/QfkZ0aD9VrxfG/EDWWPZx37sGhGIVnRyYqarbF+h5/Yx
X-Talos-MUID: 9a23:hXFWEwQk7wcl/9lZRXTHuDtrHptxwZjpJ3wUzKsJpsuYDnVJbmI=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,246,1787011200"; 
   d="scan'208";a="64858428"
Received: from aer-l-core-10.cisco.com ([144.254.74.211])
  by aer-iport-7.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 02 Dec 2026 13:20:40 +0000
Received: from sjc-ads-22316.cisco.com (sjc-ads-22316.cisco.com [171.70.24.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-10.cisco.com (Postfix) with ESMTPS id 6B7AC180001F9
	for <openembedded-devel@lists.openembedded.org>; Wed,  2 Dec 2026 13:20:40 +0000 (GMT)
Received: by sjc-ads-22316.cisco.com (Postfix, from userid 1893719)
	id 178AFCC1289; Wed,  2 Dec 2026 05:20:39 -0800 (PST)
From: Bansi Raychura <braychur@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][blacksail][PATCH 2/3] samba: Conditionally report CVE-2026-125633
Date: Wed,  2 Dec 2026 05:20:36 -0800
Message-Id: <20261202132037.4120251-2-braychur@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261202132037.4120251-1-braychur@cisco.com>
References: <20261202132037.4120251-1-braychur@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-22316.cisco.com [171.70.24.48];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.70.24.48, sjc-ads-22316.cisco.com
X-Outbound-Node: aer-l-core-10.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 13:20:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133840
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
 meta-networking/recipes-connectivity/samba/samba_4.23.11.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-networking/recipes-connectivity/samba/samba_4.23.11.bb b/meta-networking/recipes-connectivity/samba/samba_4.23.11.bb
index 3fcef3241b..051cfbeae5 100644
--- a/meta-networking/recipes-connectivity/samba/samba_4.23.11.bb
+++ b/meta-networking/recipes-connectivity/samba/samba_4.23.11.bb
@@ -46,6 +46,7 @@ UPSTREAM_CHECK_REGEX = "samba\-(?P<pver>\d+\.\d+(\.\d+)+).tar.gz"
 inherit systemd waf-samba cpan-base perlnative update-rc.d perl-version pkgconfig
 
 CVE_STATUS[CVE-2011-2411] = "not-applicable-platform: vulnerable only on HP NonStop Servers"
+CVE_STATUS[CVE-2026-125633] = "${@bb.utils.contains('PACKAGECONFIG', 'ad-dc', 'unpatched', 'not-applicable-config: AD DC is disabled and the affected feature is not built', d)}"
 CVE_STATUS[CVE-2026-125634] = "${@bb.utils.contains('PACKAGECONFIG', 'ad-dc', 'unpatched', 'not-applicable-config: AD DC is disabled and the affected feature is not built', d)}"
 CVE_STATUS[CVE-2026-2340] = "fixed-version: fixed since v4.23.8"
 
-- 
2.35.6

