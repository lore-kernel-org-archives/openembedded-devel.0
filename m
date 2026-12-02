Received: from aer-iport-8.cisco.com (aer-iport-8.cisco.com [173.38.203.70])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.35727.1796217419761145966
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 05:17:00 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=D0IReVIc;
 spf=pass (domain: cisco.com, ip: 173.38.203.70, mailfrom: braychur@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=1335; q=dns/txt;
  s=iport01; t=1796217419; x=1797427019;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=gfGIGx7dqt0R7OuENouCvQyk75K1QAXaIxUiODdhNF0=;
  b=D0IReVIc5Vp5CnSvdwkU3cd+nLRIoC+zevmd46/1VK0c/NyuCQAJDDPz
   3KF950KDF1H4M9vXeAFEWnTvuoFPraUM+9TCJomHE4YtDoS2dG4N97veI
   liWaKJ6keq+wYBAq41Ej2FSD7M77gO/mDEII6sjzjBX6cZzahQS+xzDLR
   Po1fWmpfhlcyaVZkppLvEVTuD3tTW757a3q6JBMLccqmfytiv1avobcfv
   w8nFAZpqtBY7uGJ3C9uQriOkb1yDKpyTsLib8c8PwTTcCd4NMGfyApAJS
   T8p4NCvm1f/HxWf+R4M4SYkdR1mpRlAXeB/IxgVvsVAWRcBlgTZNyR4Zc
   g==;
X-CSE-ConnectionGUID: qnNTUCVhTKO0CeYzqBwYcg==
X-CSE-MsgGUID: 3/OaIGyQToa940iMb+NQAA==
X-IPAS-Result: =?us-ascii?q?A0BYAgBeGRBr/9BK/pBaglmCV3VhQkkDlCmCIYt5kjSBf?=
 =?us-ascii?q?g8BAQEPPRQEAQGTKgImNAkOAQIEAwIDAQEBAQEBAQEBAQEBCgEBBQEBAQIBB?=
 =?us-ascii?q?wWBDhOGTw2QSwEYAYE5RIMCAYJ0AgERtk2CLIEBgykBPwJDUNlLgWgBCxQBg?=
 =?us-ascii?q?TiNZ3UBhH4nG4FJRIR/aRyBXAGCLoV5BIMugXKXS0iBHgNZLAFVEw0KCwcFg?=
 =?us-ascii?q?WgDNRIqFW4yHYEjOxeBBxsGBYEcgR6BEoEDW4ErJl4hgQaBdgKCUYIAAgFGQ?=
 =?us-ascii?q?Q4HRVMJJUMSRyQiCBIJARMaLAqBGjU8CSY/FQxnCxoFYQgCDQxyORAwHCQvB?=
 =?us-ascii?q?RcmPBsHgQwnHRsXDgIoBhUhC4EKGA1IESw3FRkEPm4HlEiDHlo0LIF9L6V1o?=
 =?us-ascii?q?RGELIwllTsaM4QEpm8LmH2CWYsylTiBHIRrgWg8gUcLB00jFYMiCUoZD445g?=
 =?us-ascii?q?2uBf8xcJDUCDC8BAQcCBw4DC4FokgABAQ?=
IronPort-Data: A9a23:xWxCfKBtpSh9chVW/37iw5YqxClBgxIJ4kV8jS/XYbTApDghhWZWm
 GYYDTvVOfqNY2D2c9l1Oou09UsG78TdxtNlOVdlrnsFo1CmBibm6XV1Cm+qYkt+++WaFBoPA
 /02M4eGcYZsCC+G+39BC5C5xVFkz6aEW7HgP+DNPyF1VGdMRTwo4f5Zs7ZRbrVA357jXGthh
 fuo+5eBYQX9gWYvWo4pw/vrRC1H7ayaVAww5jTSVdgT1HfCmn8cCo4oJK3ZBxPQXolOE+emc
 P3Ixbe/83mx109F5gSNy+uTnuUiG9Y+DCDW4pZkc/HKbitq+kTe5p0G2M80Mi+7vdkmc+dZk
 72hvbToIesg0zaldO41C3G0GAkmVUFKFSOuzXWX6aSuI0P6n3TE2vNIMHwdA40k2cEvKmx/5
 +UyNwEGYUXW7w626OrTpuhEj8k5ac2uN4QFtzQ4knfSDO0tRtbIRKCiCd1whWtswJoTQbCBO
 4xDMWoHgBfoO3WjPn8dEpsvl+e1nFH0ciZTrxSeoq9fD237klUsgOm2bYG9ltqiHoJyl2e3t
 1v6+G2oXkkbEdbc7wOs2yf57gPItWahMG4IL5W/7vNsjViZy2AfBRFTWValrP2Rjk+lR8kZL
 FQZ/Ccrp6U++EGnCN7nUHWFTGWstxMGHt4VGOog5UTVlezf4h2SAS4PSTsphMEaifLajAcCj
 jeh9+4FzxQ22FFJYRpxLoupkA4=
IronPort-HdrOrdr: A9a23:lQeSbK+Tpvw/EmGG3J5uk+DoI+orL9Y04lQ7vn2ZLiYlEPBw+P
 rBoB1273LJYVUqKRIdcK67WZVoKEm0nfUe3WB7B9iftWfd1FdAVLsD0aLShxv9Bib56ulRkY
 1kc6R4FZnMKGISt7ee3OF9eOxQp+VuN8uT9IPj80s=
X-Talos-CUID: 9a23:Eh8TlmCCpSrffKv6EzBh0nIpMf4lTl76lFzdEl2hI3lYQ7LAHA==
X-Talos-MUID: 9a23:Ypf9cwojz4/yIxJtVWUez2olE85JzLWXNEcEwMleuuyOdgpJEh7I2Q==
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,246,1787011200"; 
   d="scan'208";a="61589353"
Received: from aer-l-core-07.cisco.com ([144.254.74.208])
  by aer-iport-8.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 02 Dec 2026 13:16:57 +0000
Received: from sjc-ads-22316.cisco.com (sjc-ads-22316.cisco.com [171.70.24.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-07.cisco.com (Postfix) with ESMTPS id 620F61800021F
	for <openembedded-devel@lists.openembedded.org>; Wed,  2 Dec 2026 13:16:57 +0000 (GMT)
Received: by sjc-ads-22316.cisco.com (Postfix, from userid 1893719)
	id 0DEC2CC1288; Wed,  2 Dec 2026 05:16:56 -0800 (PST)
From: Bansi Raychura <braychur@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][master][PATCH 1/3] samba: Conditionally report CVE-2026-125634
Date: Wed,  2 Dec 2026 05:16:53 -0800
Message-Id: <20261202131655.4109912-1-braychur@cisco.com>
X-Mailer: git-send-email 2.35.6
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-22316.cisco.com [171.70.24.48];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.70.24.48, sjc-ads-22316.cisco.com
X-Outbound-Node: aer-l-core-07.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 13:17:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133836
Content-Type: text/plain; charset="utf-8"

Analysis:
- The vulnerability affects optional Samba AD DC functionality.
- Report unpatched when ad-dc is enabled; otherwise the recipe
  reports not-applicable-config because the AD DC is not built. [1]

Reference:
[1] https://access.redhat.com/security/cve/CVE-2026-125634
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-125634

Signed-off-by: Bansi Raychura <braychur@cisco.com>
---
 meta-networking/recipes-connectivity/samba/samba_4.25.1.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-networking/recipes-connectivity/samba/samba_4.25.1.bb b/meta-networking/recipes-connectivity/samba/samba_4.25.1.bb
index a5c299eef7..da308e0515 100644
--- a/meta-networking/recipes-connectivity/samba/samba_4.25.1.bb
+++ b/meta-networking/recipes-connectivity/samba/samba_4.25.1.bb
@@ -42,6 +42,7 @@ UPSTREAM_CHECK_REGEX = "samba\-(?P<pver>\d+\.\d+(\.\d+)+).tar.gz"
 inherit systemd waf-samba cpan-base perlnative update-rc.d perl-version pkgconfig
 
 CVE_STATUS[CVE-2011-2411] = "not-applicable-platform: vulnerable only on HP NonStop Servers"
+CVE_STATUS[CVE-2026-125634] = "${@bb.utils.contains('PACKAGECONFIG', 'ad-dc', 'unpatched', 'not-applicable-config: AD DC is disabled and the affected feature is not built', d)}"
 
 # remove default added RDEPENDS on perl
 RDEPENDS:${PN}:remove = "perl"
-- 
2.35.6

