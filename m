Received: from aer-iport-6.cisco.com (aer-iport-6.cisco.com [173.38.203.68])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.35398.1796217828936317838
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 05:23:49 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=J8UUxYht;
 spf=pass (domain: cisco.com, ip: 173.38.203.68, mailfrom: braychur@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=1333; q=dns/txt;
  s=iport01; t=1796217829; x=1797427429;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=bmLzUiHYREJKtaMcZrGbOV+eJBf9lH7nFK7ewr4uEC8=;
  b=J8UUxYhtPvNaE+ghFZd+t2qxCPL6nD/bsSwwJcarPy/LW2D0aT6myMO0
   wMOEaqNZkf7FRlRMSCB+2ttI4WVjLcowE4YG3PyVCG9+ix0AUQtVab9iu
   cPErPi0kp29w17f15v2wPhU11JNG5sXteHBosLs7gYxGpeWfCpjvGUjRl
   yzzP5HawEIZ3oevSGUh5koM1tGhI4z+RNrjHi5BribjXOgRShqt9HgrJt
   CyuibWxKYrs/xv96s0B+AiWkrBIKjN3UqYl/JhBhLCO5ZZvqhNRCtQRy3
   eS1S7UewtLKwuWViE2MAsIUvleGHEXGXdT9fUXGWoFZWbBXILTzTCh7Mh
   Q==;
X-CSE-ConnectionGUID: bHktTCFqRsq7KytYsBUS5w==
X-CSE-MsgGUID: K5dosA6kRRukE8OirYjDLQ==
X-IPAS-Result: =?us-ascii?q?A0BYAgBYGhBr/9FK/pBaglmCV3VhQkkDlCmCIYt5kjSBf?=
 =?us-ascii?q?g8BAQEPPRQEAQGTKgImNAkOAQIEAwIDAQEBAQEBAQEBAQEBCgEBBQEBAQIBB?=
 =?us-ascii?q?wWBDhOGTw2QSwEYAYE5RIMCAYJ0AgERtk6CLIEBgykBPwJDUNlLgWgBCxQBg?=
 =?us-ascii?q?TiNZ3UBhH4nG4FJRIR/aRyBXAGCLoV5BIMugXKXS0iBHgNZLAFVEw0KCwcFg?=
 =?us-ascii?q?WgDNRIqFW4yHYEjOxeBBxsGBYEcgR6BEoEDW4ErJl4hgQaBdgKCUYIAAgFGQ?=
 =?us-ascii?q?Q4HRVMJJUMSRyQiCBIJARMaLAqBGjU8CSY/FQxnCxoFYQgCDQxyORAwHCQvB?=
 =?us-ascii?q?RcmPBsHgQwnHRsXDgIoBhUhC4EKGA1IESw3FRkEPm4HlEiDHlo0LIF9L6V1o?=
 =?us-ascii?q?RGELIwllTsaM4QEpm8LmH2CWYsylTiBHIRrgWg8gUcLB00jFYMiCUoZD445J?=
 =?us-ascii?q?4NEgX/MXCQ1AgwvAQEHAgcOAwuBaJIAAQE?=
IronPort-Data: A9a23:tvQ74aKyKRJ8sLoAFE+RhpQlxSXFcZb7ZxGr2PjKsXjdYENS1GZVm
 mMeCGvUPP2DYGqnKtF0PYSzpkoA6MTVmIVmTgUd+CA2RRqmiyZq6fd1j6vUF3nPRiEWZBs/t
 63yUvGZcoZpCCea9k3wWlTYhSEU/bmSQbbhA/LzNCl0RAt1IA8skhsLd9QR2uaEuvDnRVnS0
 T/Oi5eHYgH8gWYuajl8B5+r8XuDgtyj4Fv0gXRmDRx7lAe2v2UYCpsZOZawIxPQKqFIHvS3T
 vr017qw+GXU5X8FUrtJRZ6iLyXm6paLVeS/oiI+t5qK23CulQRuukoPD8fwXG8M49m/c3+d/
 /0W3XC4YV9B0qQhA43xWTEAe811FfUuFLMqvRFTvOTLp3AqfUcAzN1kLEIqAaY249xsGD5t5
 OApMxowVU2c0rfeLLKTEoGAh+wqIdOuOMYUvWttiGmJS/0nWpvEBa7N4Le03h9p2pwIR6uCI
 ZVFL2A3PXwsYDUXUrsTIJgklfajhmTlWzZZs1mS46Ew5gA/ySQvieS0b4eNJbRmQ+12w0qfv
 UuY/F7DHxI3ZPue0wuH3laV07qncSTTHdh6+KeD3vlyjVuew2YeBBEbWR63rOe0jma6WslDM
 AoT4icooK04+UCnQ9W7WAe3yENopTYVVsAVF6gx7xuAj/KEpQ2YHWMDCDVGbbTKqfMLeNDj7
 XfR9/uBONClmOT9pa61nltMkQ6PBA==
IronPort-HdrOrdr: A9a23:FllUDqrZRDOJ5L607L7EilAaV5obeYIsimQD101hICG9Ffbo9f
 xG88506faZslsssRIb6LO90de7IE80nKQdieJ6AV7IZmbbUQWTQL2KlbGD/xTQXwvj6+Vaya
 BsN4J6CNH2EBxGqPyS2njcLz7lq+P3l5xBQozlvhNQcT0=
X-Talos-CUID: =?us-ascii?q?9a23=3ALBx98WqPN0efC4d8KK3lYJjmUcoFcWHh51nJGVS?=
 =?us-ascii?q?hVkV4VIyOY2Krpbwxxg=3D=3D?=
X-Talos-MUID: 9a23:XBhSjAmjHZV/VkYT6hLLdnpBactv+I3wC3o3jJYr6+6FLx1yFxOk2WE=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,246,1787011200"; 
   d="scan'208";a="61417507"
Received: from aer-l-core-08.cisco.com ([144.254.74.209])
  by aer-iport-6.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 02 Dec 2026 13:23:47 +0000
Received: from sjc-ads-22316.cisco.com (sjc-ads-22316.cisco.com [171.70.24.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-08.cisco.com (Postfix) with ESMTPS id B4C3818000246
	for <openembedded-devel@lists.openembedded.org>; Wed,  2 Dec 2026 13:23:46 +0000 (GMT)
Received: by sjc-ads-22316.cisco.com (Postfix, from userid 1893719)
	id 5D4F2CC1288; Wed,  2 Dec 2026 05:23:45 -0800 (PST)
From: Bansi Raychura <braychur@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][wrynose][PATCH 1/3] samba: Conditionally report CVE-2026-125634
Date: Wed,  2 Dec 2026 05:23:42 -0800
Message-Id: <20261202132344.4124628-1-braychur@cisco.com>
X-Mailer: git-send-email 2.35.6
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-22316.cisco.com [171.70.24.48];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.70.24.48, sjc-ads-22316.cisco.com
X-Outbound-Node: aer-l-core-08.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 13:23:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133843
Content-Type: text/plain; charset="utf-8"

Analysis:
- The vulnerability affects optional Samba AD DC functionality.
- Report unpatched when ad-dc is enabled; otherwise the recipe
  reports not-applicable-config because AD DC is not built. [1]

Reference:
[1] https://access.redhat.com/security/cve/CVE-2026-125634
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-125634

Signed-off-by: Bansi Raychura <braychur@cisco.com>
---
 meta-networking/recipes-connectivity/samba/samba_4.23.11.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-networking/recipes-connectivity/samba/samba_4.23.11.bb b/meta-networking/recipes-connectivity/samba/samba_4.23.11.bb
index ea0a27dfd0..931bb9621d 100644
--- a/meta-networking/recipes-connectivity/samba/samba_4.23.11.bb
+++ b/meta-networking/recipes-connectivity/samba/samba_4.23.11.bb
@@ -46,6 +46,7 @@ UPSTREAM_CHECK_REGEX = "samba\-(?P<pver>4\.19(\.\d+)+).tar.gz"
 inherit systemd waf-samba cpan-base perlnative update-rc.d perl-version pkgconfig
 
 CVE_STATUS[CVE-2011-2411] = "not-applicable-platform: vulnerable only on HP NonStop Servers"
+CVE_STATUS[CVE-2026-125634] = "${@bb.utils.contains('PACKAGECONFIG', 'ad-dc', 'unpatched', 'not-applicable-config: AD DC is disabled and the affected feature is not built', d)}"
 
 # remove default added RDEPENDS on perl
 RDEPENDS:${PN}:remove = "perl"
-- 
2.35.6

