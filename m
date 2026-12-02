Received: from aer-iport-4.cisco.com (aer-iport-4.cisco.com [173.38.203.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.35729.1796217421472924136
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 05:17:01 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=UdLG2jCZ;
 spf=pass (domain: cisco.com, ip: 173.38.203.54, mailfrom: braychur@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=1446; q=dns/txt;
  s=iport01; t=1796217421; x=1797427021;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=qaOTZc2GGy8D1Pez49UAac+ZjfVQTczD54Ybjx0HQ8E=;
  b=UdLG2jCZtTjKltvw1iBGBmVpM3AsBwHG72M1akhcbBi401PH/63UCZmx
   VsJMdu6z68YcGvNunOnuhdMv9tXlS4e083TAJvUaa0vbx2lC48dzDDlI/
   dahqFu1m5MTPudbtWw392FK7yJ1/FdPNheT75NLmj6MEa3uqlmH4pWhhf
   eU6n04k1Jz6qFF1a+hiyc+DkMU9TwMukapub6F0QT8hP2katWWTiFaqKr
   zhbzoor7TiJS7mYCtTx2ZZBn4b+8r6kfb4W63ifprdzxGYl6S+IWHoAaf
   +XCgffxpOBdttDKIyDJyNvpj/ezzKhWRhH044tJ6LjQeSCUQXPa0DZwao
   w==;
X-CSE-ConnectionGUID: c/af5Y/hRG2/WLfNfso7zw==
X-CSE-MsgGUID: 7V5voR6eTWKcpT04tRqyrQ==
X-IPAS-Result: =?us-ascii?q?A0BcAgBeGRBr/9BK/pBaglmCV3VhQkkDlCmCIYt5kjSBf?=
 =?us-ascii?q?g8BAQEPPRQEAQGFBQKOIwImNAkOAQIEAwIDAQEBAQEBAQEBAQEBCgEBBQEBA?=
 =?us-ascii?q?QIBBwWBDhOGTw2QEwIBAzIBGAE9USsrGYMCAYJ0AgERtk2CLIEBgykBPwJDU?=
 =?us-ascii?q?NlLgWgBCxQBgTiNZ3UBhH4nG4FJRIR/aRyBXAGCLoV5BIMugXKXS0iBHgNZL?=
 =?us-ascii?q?AFVEw0KCwcFgWgDNRIqFW4yHYEjOxeBBxsGBYEcgR6BEoEDW4ErJl4hgQaBd?=
 =?us-ascii?q?gKCUYIAAgFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBGjU8CSY/FQxnCxoFYQgCD?=
 =?us-ascii?q?QxyORAwHCQvBRcmPBsHgQwnHRsXDgIoBhUhC4EKGA1IESw3FRkEPm4HlEiDH?=
 =?us-ascii?q?lo0LIF9L6V1oRGELIwllTsaM4QEpm8LmH2CWYsylTiBHIRrgWg8gUcLB00jF?=
 =?us-ascii?q?YMiCUoZD445g2uBf8xcJDUCDC8BAQcCBw4DC4FokgABAQ?=
IronPort-Data: A9a23:3euqvak+XS4YiJ0UgAg/pcDo5gzWJ0RdPkR7XQ2eYbSJt1+Wr1Gzt
 xJLXWvTMqqMY2GkKYh3btiwoU9T75bQz9ZhSABsrHo9QltH+JHPbTi7wugcHM8zwunrFh8PA
 xA2M4GYRCwMZiaC4Errav6x9yQUOZigHtLUEPTDNj16WThqQSIgjQMLs+Mii+aEu/Dha++2k
 Y20+ZK31GONgWYubDtOs/jb83uDgdyr0N8mlg1mDRx0lAe2e0k9VPo3Oay3Jn3kdYhYdsbSb
 /rD1ryw4lTC9B4rDN6/+p6jGqHdauePVeQmoiM+t5mK2nCulARrukoIHKZ0hXNsttm8t4sZJ
 OOhGnCHYVxB0qXkwIzxWvTDes10FfUuFLTveRBTvSEPpqHLWyOE/hlgMK05FYZf8+gqMCZOz
 9NCbw8pYDaNnOXp0q3uH4GAhux7RCXqFIoSoDRkiDreF/tjGc+FSKTR7tge1zA17ixMNa+CO
 4xDNGYpM0iGOUUfUrsUIMpWcOOAjGP2YjZYtUi9rqss6G+Vxwt0uFToGISJI4TWGJwK9qqej
 j34onr+OE8XCOO8wiK5qi6wvPbehxquDer+E5X9rJaGmma7wXQeDhATX1a3rfS1z0KzRd9bA
 0gV4TY1668q+UqmS9PwUxG1rDiDpBF0ZjZLO+Q38kSJj6HT+QvcXjdCRT9aY9tgv8gzLdA36
 mK0cxrSLWQHmNWopbi1r994cRva1fApEFI/
IronPort-HdrOrdr: A9a23:vvYtSqO6Nd4zH8BcTu2jsMiBIKoaSvp037BN7TEUdfU7SKKlfq
 yV8cjzkCWE6wr5O0tQ/OxoRpPgfZq0z/cciuMs1PWZLWvbUQCTQ72Kg7GP/9SZIU3D398Y87
 t8eK5jD9C1J117gcHmpDScKb8bsb66GGTCv5am85+rJjsaDZ1d0w==
X-Talos-CUID: 9a23:wm2dvGFYhiJ4UJywqmJss0caR/FickfyljDvB0GeB31uF6+KHAo=
X-Talos-MUID: 9a23:6qNxCAb4vTqgmOBT6AGxmjZYaspU3IelEHxVzYk8otieDHkl
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,246,1787011200"; 
   d="scan'208";a="64104517"
Received: from aer-l-core-07.cisco.com ([144.254.74.208])
  by aer-iport-4.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 02 Dec 2026 13:16:57 +0000
Received: from sjc-ads-22316.cisco.com (sjc-ads-22316.cisco.com [171.70.24.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-07.cisco.com (Postfix) with ESMTPS id 6613618000227
	for <openembedded-devel@lists.openembedded.org>; Wed,  2 Dec 2026 13:16:57 +0000 (GMT)
Received: by sjc-ads-22316.cisco.com (Postfix, from userid 1893719)
	id 11EC7CC1289; Wed,  2 Dec 2026 05:16:56 -0800 (PST)
From: Bansi Raychura <braychur@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][master][PATCH 2/3] samba: Conditionally report CVE-2026-125633
Date: Wed,  2 Dec 2026 05:16:54 -0800
Message-Id: <20261202131655.4109912-2-braychur@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261202131655.4109912-1-braychur@cisco.com>
References: <20261202131655.4109912-1-braychur@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-22316.cisco.com [171.70.24.48];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.70.24.48, sjc-ads-22316.cisco.com
X-Outbound-Node: aer-l-core-07.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 13:17:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133837
Content-Type: text/plain; charset="utf-8"

Analysis:
- The vulnerability affects optional Samba AD DC functionality.
- Report unpatched when ad-dc is enabled; otherwise the recipe
  reports not-applicable-config because the AD DC is not built. [1]

Reference:
[1] https://access.redhat.com/security/cve/CVE-2026-125633
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-125633

Signed-off-by: Bansi Raychura <braychur@cisco.com>
---
 meta-networking/recipes-connectivity/samba/samba_4.25.1.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-networking/recipes-connectivity/samba/samba_4.25.1.bb b/meta-networking/recipes-connectivity/samba/samba_4.25.1.bb
index da308e0515..4e57b4543d 100644
--- a/meta-networking/recipes-connectivity/samba/samba_4.25.1.bb
+++ b/meta-networking/recipes-connectivity/samba/samba_4.25.1.bb
@@ -43,6 +43,7 @@ inherit systemd waf-samba cpan-base perlnative update-rc.d perl-version pkgconfi
 
 CVE_STATUS[CVE-2011-2411] = "not-applicable-platform: vulnerable only on HP NonStop Servers"
 CVE_STATUS[CVE-2026-125634] = "${@bb.utils.contains('PACKAGECONFIG', 'ad-dc', 'unpatched', 'not-applicable-config: AD DC is disabled and the affected feature is not built', d)}"
+CVE_STATUS[CVE-2026-125633] = "${@bb.utils.contains('PACKAGECONFIG', 'ad-dc', 'unpatched', 'not-applicable-config: AD DC is disabled and the affected feature is not built', d)}"
 
 # remove default added RDEPENDS on perl
 RDEPENDS:${PN}:remove = "perl"
-- 
2.35.6

