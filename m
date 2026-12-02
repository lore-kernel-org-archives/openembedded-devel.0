Received: from aer-iport-5.cisco.com (aer-iport-5.cisco.com [173.38.203.67])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.35875.1796217828625244354
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 05:23:49 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=a/K/9mmn;
 spf=pass (domain: cisco.com, ip: 173.38.203.67, mailfrom: braychur@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=1480; q=dns/txt;
  s=iport01; t=1796217829; x=1797427429;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=Ffppm2DG4w+R8gX0lbRLj1jFFYWPBhB6ooHyWuXM7K4=;
  b=a/K/9mmnp5Pc1D1SiuAidH0m3gTrp91wBfhresUp/beqm5smXvzm3ogD
   f+nbXfKsukvMKc7B2rKILlsjpfFHnXFGU27RTiVLbakIHiZkrHIw/B07W
   0cmO9ZKCguBIwnwAg3gaBAupjEru5vNhwkEC62BGUtej22vpuyB7tzygX
   7DjQklTJ93lwl3QbBeZIrU8BT51/7Yyfmb5vvdMmWHcfl0cPXipLblNry
   te7eICNPWggY+eOvVL1K1R++30iOhUbma1s8qkkDhX3kWnUeIfeGSgHqJ
   TBv4TxwIBOl2u+oKXlXH0xb3RvCfx/l6UqaZ4j2tqqWoMk9idziwbrPE5
   g==;
X-CSE-ConnectionGUID: QgboZ0G9RvqtvKZDj6p36g==
X-CSE-MsgGUID: +hPeW00mT/6AcMMNllAuiQ==
X-IPAS-Result: =?us-ascii?q?A0BcAgBYGhBr/89K/pBaglmCV3VhQkkDlCmCIYt5kjSBf?=
 =?us-ascii?q?g8BAQEPPRQEAQGFBQKOIwImNAkOAQIEAwIDAQEBAQEBAQEBAQEBCgEBBQEBA?=
 =?us-ascii?q?QIBBwWBDhOGTw2QEwIBAzIBGAE9USsrGYMCAYJ0AgERtk6CLIEBgykBPwJDU?=
 =?us-ascii?q?NlLgWgBCxQBgTiNZ3UBhH4nG4FJRIR/aRyBXAGCLoV5BIMugXKXS0iBHgNZL?=
 =?us-ascii?q?AFVEw0KCwcFgWgDNRIqFW4yHYEjOxeBBxsGBYEcgR6BEoEDW4ErJl4hgQaBd?=
 =?us-ascii?q?gKCUYIAAgFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBGjU8CSY/FQxnCxoFYQgCD?=
 =?us-ascii?q?QxyORAwHCQvBRcmPBsHgQwnHRsXDgIoBhUhC4EKGA1IESw3FRkEPm4HlEiDH?=
 =?us-ascii?q?lo0LIF9L6V1oRGELIwllTsaM4QEpm8LmH2CWYsylTiBHIRrgWg8gUcLB00jF?=
 =?us-ascii?q?YMiCUoZD445J4NEgX/MXCQ1AgwvAQEHAgcOAwuBaJIAAQE?=
IronPort-Data: A9a23:by/jQaBFDl/fDhVW/37iw5YqxClBgxIJ4kV8jS/XYbTApDgm1jxTy
 2AWWT3TMviJNjegfYt1bNnn8x4BvsWGmIdmOVdlrnsFo1CmBibm6XV1Cm+qYkt+++WaFBoPA
 /02M4eGcYZsCC+G+39BC5C5xVFkz6aEW7HgP+DNPyF1VGdMRTwo4f5Zs7ZRbrVA357jXGthh
 fuo+5eBYQX9gWYvWo4pw/vrRC1H7ayaVAww5jTSVdgT1HfCmn8cCo4oJK3ZBxPQXolOE+emc
 P3Ixbe/83mx109F5gSNy+uTnuUiG9Y+DCDW4pZkc/HKbitq+kTe5p0G2M80Mi+7vdkmc+dZk
 72hvbToIesg0zaldO41C3G0GAkmVUFKFSOuzXWX6aSuI0P6n3TE+vpkC3NuEtwi5P9rH0J82
 f5GMGtTYUXW7w626OrTpuhEj8k5ac2uN4QFtzQ4k3fSDO0tRtbIRKCiCd1whWtswJoTQbCBO
 4xDMWUHgBfoO3WjPn8dEpsvl+e1nFH0ciZTrxSeoq9fD237klUsjuOyb4a9ltqiBsVtk3nA/
 mf6uDrQCTQ/Etib4CeEyyf57gPItWahMG4IL5W/7vNsjViZy2AfBRFTWValrP2Rjk+lR8kZL
 FQZ/Ccrp6U++EGnCN7nUHWFTGWstxMGHt4VGOog5UTVlOzf4h2SAS4PSTsphMEaifLajAcCj
 jeh9+4FzxQ02FFJYRpxLoupkA4=
IronPort-HdrOrdr: A9a23:8bWoM6CdGQ82HSXlHemA55DYdb4zR+YMi2TDsHoBLSC9Hfb3qy
 nDppkmPFrP+VUssRIb6LW90de7IE80nKQdieJ6AV7hZniFhILCFu5fBOXZrwEIYxefysdtkY
 F9bqN5FNr8SXJ+jcr8/U2ENuxI+qjhzEht7t2utkuEimpRGsdd0zs=
X-Talos-CUID: 9a23:UB74bm9LTWifK4eHFfuVv3cbEMcXKlKM9mnJP1GbO0prFqXOF1DFrQ==
X-Talos-MUID: 9a23:AxdqJgao9iPDgeBT9D/UiQ46bMJUpPqHA2Uot5ECktSFDHkl
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,246,1787011200"; 
   d="scan'208";a="61563774"
Received: from aer-l-core-06.cisco.com ([144.254.74.207])
  by aer-iport-5.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 02 Dec 2026 13:23:47 +0000
Received: from sjc-ads-22316.cisco.com (sjc-ads-22316.cisco.com [171.70.24.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-06.cisco.com (Postfix) with ESMTPS id C6A0E18000702
	for <openembedded-devel@lists.openembedded.org>; Wed,  2 Dec 2026 13:23:46 +0000 (GMT)
Received: by sjc-ads-22316.cisco.com (Postfix, from userid 1893719)
	id 62B3ACC1289; Wed,  2 Dec 2026 05:23:45 -0800 (PST)
From: Bansi Raychura <braychur@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][wrynose][PATCH 2/3] samba: Conditionally report CVE-2026-125633
Date: Wed,  2 Dec 2026 05:23:43 -0800
Message-Id: <20261202132344.4124628-2-braychur@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261202132344.4124628-1-braychur@cisco.com>
References: <20261202132344.4124628-1-braychur@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-22316.cisco.com [171.70.24.48];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.70.24.48, sjc-ads-22316.cisco.com
X-Outbound-Node: aer-l-core-06.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 13:23:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133844
Content-Type: text/plain; charset="utf-8"

Analysis:
- The vulnerability affects optional Samba AD DC functionality.
- Report unpatched when ad-dc is enabled; otherwise the recipe
  reports not-applicable-config because AD DC is not built. [1]

Reference:
[1] https://access.redhat.com/security/cve/CVE-2026-125633
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-125633

Signed-off-by: Bansi Raychura <braychur@cisco.com>
---
 meta-networking/recipes-connectivity/samba/samba_4.23.11.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-networking/recipes-connectivity/samba/samba_4.23.11.bb b/meta-networking/recipes-connectivity/samba/samba_4.23.11.bb
index 931bb9621d..962e12e62c 100644
--- a/meta-networking/recipes-connectivity/samba/samba_4.23.11.bb
+++ b/meta-networking/recipes-connectivity/samba/samba_4.23.11.bb
@@ -46,6 +46,7 @@ UPSTREAM_CHECK_REGEX = "samba\-(?P<pver>4\.19(\.\d+)+).tar.gz"
 inherit systemd waf-samba cpan-base perlnative update-rc.d perl-version pkgconfig
 
 CVE_STATUS[CVE-2011-2411] = "not-applicable-platform: vulnerable only on HP NonStop Servers"
+CVE_STATUS[CVE-2026-125633] = "${@bb.utils.contains('PACKAGECONFIG', 'ad-dc', 'unpatched', 'not-applicable-config: AD DC is disabled and the affected feature is not built', d)}"
 CVE_STATUS[CVE-2026-125634] = "${@bb.utils.contains('PACKAGECONFIG', 'ad-dc', 'unpatched', 'not-applicable-config: AD DC is disabled and the affected feature is not built', d)}"
 
 # remove default added RDEPENDS on perl
-- 
2.35.6

