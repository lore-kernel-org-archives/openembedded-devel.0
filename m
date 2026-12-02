Received: from aer-iport-5.cisco.com (aer-iport-5.cisco.com [173.38.203.67])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.35332.1796217642390736713
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 05:20:42 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=Tr6wyzWp;
 spf=pass (domain: cisco.com, ip: 173.38.203.67, mailfrom: braychur@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=1343; q=dns/txt;
  s=iport01; t=1796217642; x=1797427242;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=aFZM2kWgCGbq9laGP3sfP9IY8yFQhBIF2DutYr9Sqew=;
  b=Tr6wyzWp65rQSaVernwHHJSGyf9QPLlkV990xyKwdlG07wBQMI6EtTCU
   fcG/VCAoQ1Dz0UM2zfcYQ8Sie1BMWoRvcD2NRebMxwf43dv3BGzWD0Ysf
   gFVZ52bSmeHCYQpK2QlQgP9v1cfcff/YCWgY2xXWh0EekLmDFWh5kMccB
   ga3WScV2Gw+ID/HXvAd8zLuxn8IUNkwubhLqwGiQQT5s3URjhIcqSV8DP
   RGqbn5f5Oxy2qx0pD6v7iT3MkFL+VSCWSKV7rnCouKEMHZRIIgOeV435y
   PvfK+7jji0NeUvjixQ0yykbo70qwFgNCGIGf8gdCcLhY2h3wmopL4ZsnJ
   g==;
X-CSE-ConnectionGUID: xH2EsrhaR+6sjDu0AmZxSg==
X-CSE-MsgGUID: mVnnfA6uRJWwgdi2BgXO1Q==
X-IPAS-Result: =?us-ascii?q?A0BYAgBYGhBr/9BK/pBaglmCV3VhQkkDlCmCIYt5kjSBf?=
 =?us-ascii?q?g8BAQEPPRQEAQGTKgImNAkOAQIEAwIDAQEBAQEBAQEBAQEBCgEBBQEBAQIBB?=
 =?us-ascii?q?wWBDhOGTw2QSwEYAYE5RIMCAYJ0AgERtk6CLIEBgykBPwJDUNlLgWgBCxQBg?=
 =?us-ascii?q?TiNZ3UBhH4nG4FJRIR/aRyBXAGCLoV5BIMugXKXS0iBHgNZLAFVEw0KCwcFg?=
 =?us-ascii?q?WgDNRIqFW4yHYEjOxeBBxsGBYEcgR6BEoEDW4ErJl4hgQaBdgKCUYIAAgFGQ?=
 =?us-ascii?q?Q4HRVMJJUMSRyQiCBIJARMaLAqBGjU8CSY/FQxnCxoFYQgCDQxyORAwHCQvB?=
 =?us-ascii?q?RcmPBsHgQwnHRsXDgIoBhUhC4EKGA1IESw3FRkEPm4HlEiDHlo0LIF9L6V1o?=
 =?us-ascii?q?RGELIwllTsaM4QEpm8LmH2CWYsylTiBHIRrgWg8gUcLB00jFYMiCUoZD445J?=
 =?us-ascii?q?4NEgX/MXCQ1AgwvAQEHAgcOAwuBaJIAAQE?=
IronPort-Data: A9a23:wWnnUaAazUvEuBVW/37iw5YqxClBgxIJ4kV8jS/XYbTApDtz1TNVm
 zFLWW2EaKrfNGDwetoiat/io0sB6pHUy9VjOVdlrnsFo1CmBibm6XV1Cm+qYkt+++WaFBoPA
 /02M4eGcYZsCC+G+39BC5C5xVFkz6aEW7HgP+DNPyF1VGdMRTwo4f5Zs7ZRbrVA357jXGthh
 fuo+5eBYQX9gWYvWo4pw/vrRC1H7ayaVAww5jTSVdgT1HfCmn8cCo4oJK3ZBxPQXolOE+emc
 P3Ixbe/83mx109F5gSNy+uTnuUiG9Y+DCDW4pZkc/HKbitq+kTe5p0G2M80Mi+7vdkmc+dZk
 72hvbToIesg0zaldO41C3G0GAkmVUFKFSOuzXWX6aSuI0P6n3TE09U0IVosPYQiubhsA01Tr
 dUdGiA2YUXW7w626OrTpuhEj8k5ac2uN4QFtzQ4knfSDO0tRtbIRKCiCd1whWtswJoTQbCBO
 4xDMWoHgBfoO3WjPn8dEpsvl+e1nFH0ciZTrxSeoq9fD237klUsjuO2YIK9ltqiQPtTmEix+
 H/83VvmDR0bbvaQ+R3cyyf57gPItWahMG4IL5W/7vNsjViZy2AfBRFTWValrP2Rjk+lR8kZL
 FQZ/Ccrp6U++EGnCN7nUHWFTGWstxMGHt4VGOog5UTVlezf4h2SAS4PSTsphMEaifLajAcCj
 jeh9+4FzxQ22FFJYRpxLoupkA4=
IronPort-HdrOrdr: A9a23:IaVUoazeC2p/s840YXaTKrPwHL1zdoMgy1knxilNoHtuA66lfq
 +V8sjzuSWYtN9zYgBCpTn/Asi9qBrnnPYfi7X5Vo3MYOCJggeVxflZjbfK8nnHBzD08PJb2O
 NLdqhzD8C1MH1B5PyKhTVR170bsb66GGfCv5a780tQ
X-Talos-CUID: 9a23:qfbLNmGQyGCgh25OqmJ31BQ5Adole0eekmzSD1LgIGNbWIaaHAo=
X-Talos-MUID: 9a23:QIAE3AZK5seKLOBTsgHqgj9LatpSwZuxB0wMy78Ji+7dDHkl
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,246,1787011200"; 
   d="scan'208";a="61563380"
Received: from aer-l-core-07.cisco.com ([144.254.74.208])
  by aer-iport-5.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 02 Dec 2026 13:20:40 +0000
Received: from sjc-ads-22316.cisco.com (sjc-ads-22316.cisco.com [171.70.24.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-07.cisco.com (Postfix) with ESMTPS id 673FF18000227
	for <openembedded-devel@lists.openembedded.org>; Wed,  2 Dec 2026 13:20:40 +0000 (GMT)
Received: by sjc-ads-22316.cisco.com (Postfix, from userid 1893719)
	id 1437CCC1288; Wed,  2 Dec 2026 05:20:39 -0800 (PST)
From: Bansi Raychura <braychur@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][blacksail][PATCH 1/3] samba: Conditionally report CVE-2026-125634
Date: Wed,  2 Dec 2026 05:20:35 -0800
Message-Id: <20261202132037.4120251-1-braychur@cisco.com>
X-Mailer: git-send-email 2.35.6
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-22316.cisco.com [171.70.24.48];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.70.24.48, sjc-ads-22316.cisco.com
X-Outbound-Node: aer-l-core-07.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 13:20:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133839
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
 meta-networking/recipes-connectivity/samba/samba_4.23.11.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-networking/recipes-connectivity/samba/samba_4.23.11.bb b/meta-networking/recipes-connectivity/samba/samba_4.23.11.bb
index c0d8fe4a00..3fcef3241b 100644
--- a/meta-networking/recipes-connectivity/samba/samba_4.23.11.bb
+++ b/meta-networking/recipes-connectivity/samba/samba_4.23.11.bb
@@ -46,6 +46,7 @@ UPSTREAM_CHECK_REGEX = "samba\-(?P<pver>\d+\.\d+(\.\d+)+).tar.gz"
 inherit systemd waf-samba cpan-base perlnative update-rc.d perl-version pkgconfig
 
 CVE_STATUS[CVE-2011-2411] = "not-applicable-platform: vulnerable only on HP NonStop Servers"
+CVE_STATUS[CVE-2026-125634] = "${@bb.utils.contains('PACKAGECONFIG', 'ad-dc', 'unpatched', 'not-applicable-config: AD DC is disabled and the affected feature is not built', d)}"
 CVE_STATUS[CVE-2026-2340] = "fixed-version: fixed since v4.23.8"
 
 # remove default added RDEPENDS on perl
-- 
2.35.6

