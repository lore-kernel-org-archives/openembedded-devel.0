Received: from aer-iport-3.cisco.com (aer-iport-3.cisco.com [173.38.203.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4397.1796797411929978788
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 08 Dec 2026 22:23:32 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=CdWJIN1T;
 spf=pass (domain: cisco.com, ip: 173.38.203.53, mailfrom: braychur@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=1346; q=dns/txt;
  s=iport01; t=1796797412; x=1798007012;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=VuIEnWCtLfCl23rhHFV+DqavGVfKKUC82H0MfoS1Uao=;
  b=CdWJIN1Thuxk5WdyZDFkEreOHilKlisV1ud+3gsLRsx+1gvuXfHPhEtx
   Ms6MjlqaCGantIXQiomFIEv40iuDELqHnAXXsKHp7gzuFJAdLbYrIKFuu
   ygGat/vOBWgIk0qotYHZ5lcV72NTVsivtCTD8lxy+WTFsJYmlOm5E13Bg
   xUy/pL4RZ+1/bhWaPbInIsfJY5wvq0Fk0FGwTytb+8hEjKdXJ8Ym3ffJx
   8nxJM46b6eJvOvh1Qh3FbRvw2TWRYxePAaqa05GF90HqdTwrC5Ubh7vaj
   wRBO9AxxGQ3VmPNQ+unFNr62FQJk7LaY0uT/BMTpp+ikKVI8TbRAkg7XW
   A==;
X-CSE-ConnectionGUID: UP12okBCT9qKcyNT+VmzVg==
X-CSE-MsgGUID: /WEuxy32TWObQCOCg/tMyg==
X-IPAS-Result: =?us-ascii?q?A0BYAgDU8hhr/9JK/pBaHgEBCxIMggULgld1YUJJA5Qpg?=
 =?us-ascii?q?iGLeZIzgX4PAQEBD0oHBAEBhD+ObAImNAkOAQIEAwIDAQEBAQEBAQEBAQEBC?=
 =?us-ascii?q?gEBBQEBAQIBBwWBDhOGTw2QSwEYAYE5RIMCAYJ0AgERu0CCLIEBgykBPwJDU?=
 =?us-ascii?q?NlLgWgBCxQBgTiNaXUBhH4nG4FJRIEVg2qBBYFQDAGCLoV5BF+BQ4EMmi9Ig?=
 =?us-ascii?q?R4DWSwBVRMNCgsHBYFoAzUSKhVuMh2BIzsXgQcbBgWBHIEegRKBA1uBKyZeI?=
 =?us-ascii?q?YEGgXYCglCCAAIBRkEOB0VTCSVDEkckIggSCQETGiwKgRo1PAkmPxUMZwsaB?=
 =?us-ascii?q?WEIAg0McjkQMBwkLwUXJjwbB4EMJx0bFw4CKAYVIQuBCxoFB20HExgNSBEsN?=
 =?us-ascii?q?xUZBD5uB5UsgiSBORwBYASBDQppOZM4kiyhEYQtjCWVOxozqnMLmH2OC5V7W?=
 =?us-ascii?q?YRrgWg8gSgcAwsHTSMVgyIJShkPjjmDa4F/zFwkNQIMLwEBBwIHDgMLgWiSA?=
 =?us-ascii?q?AEB?=
IronPort-Data: A9a23:DwFzfaJgQhdNoGFSFE+RhpQlxSXFcZb7ZxGr2PjKsXjdYENS12QGy
 WpJCmmHOvmONGCjfttzO97kpBkOu5HRzoA2HFAd+CA2RRqmiyZq6fd1j6vUF3nPRiEWZBs/t
 63yUvGZcoZpCCea9k3wWlTYhSEU/bmSQbbhA/LzNCl0RAt1IA8skhsLd9QR2uaEuvDnRVnc0
 T/Oi5eHYgH8gWYlajt8B5+r8XuDgtyj4Fv0gXRmDRx7lAe2v2UYCpsZOZawIxPQKqFIHvS3T
 vr017qw+GXU5X8FUrtJRZ6iLyXm6paLVeS/oiI+t5qK23CulQRuukoPD8fwXG8M49m/c3+d/
 /0W3XC4YV9B0qQhA43xWTEAe811FfUuFLMqvRFTvOTLp3AqfUcAzN1TNBhsOo4y0domGEJF5
 Nokaw4IfC6M0rfeLLKTEoGAh+wqIdOuOMYUvWttiGmIS/0nWpvEBa7N4Le03h9p2pwIR6uCI
 ZVFL2A2NHwsYDUXUrsTIJgklfajhmTlWzZZs1mS46Ew5gA/ySQvi+C9YYeMJLRmQ+0SoWuFt
 nOdpVjGJRsjH/u0xn2Z12Oj07qncSTTHdh6+KeD3vlyjVuew2YeBBEbWR63rOe0jma6WslDM
 AoT4icooK04+UCnQ9W7WAe3yENopTYVVsAVF6gx7xuAj/KFpQ2YHWMDCDVGbbTKqfMLeNDj7
 XfR9/uBONClmOT9pa61nltMkQ6PBA==
IronPort-HdrOrdr: A9a23:IA8WkKButzdYInflHemc55DYdb4zR+YMi2TDsHoBKyC9Hfb3qy
 nDppkmPHzP+VUssQ8b+OxoUZPoKRi3yXcf2+Ys1NmZMDUOwFHJEKhSqa3/3jbnByryssRZ1a
 tmbuxCLeeYNykesS4/izPIdOrJB7K8gcSVuds=
X-Talos-CUID: =?us-ascii?q?9a23=3AjdjeEWujA7fKXJ/E+tmXA+YG6IsYSiSHy3T6CHP?=
 =?us-ascii?q?pEEViWZupCmGV6p1rxp8=3D?=
X-Talos-MUID: =?us-ascii?q?9a23=3ANxd7qQzK6qln+l8ZyjoVFC2oH4eaqOORJV0dgM5?=
 =?us-ascii?q?ch/ajPxVbHBySyyiSU4Byfw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,87,1794873600"; 
   d="scan'208";a="63089516"
Received: from aer-l-core-09.cisco.com ([144.254.74.210])
  by aer-iport-3.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 09 Dec 2026 06:23:28 +0000
Received: from sjc-ads-22316.cisco.com (sjc-ads-22316.cisco.com [171.70.24.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-09.cisco.com (Postfix) with ESMTPS id 0D4C51800012B
	for <openembedded-devel@lists.openembedded.org>; Wed,  9 Dec 2026 06:23:28 +0000 (GMT)
Received: by sjc-ads-22316.cisco.com (Postfix, from userid 1893719)
	id ACFCDCC1288; Tue,  8 Dec 2026 22:23:26 -0800 (PST)
From: Bansi Raychura <braychur@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][blacksail][PATCH] open-vm-tools: Ignore CVE-2026-123918
Date: Tue,  8 Dec 2026 22:23:25 -0800
Message-Id: <20261209062325.1272599-1-braychur@cisco.com>
X-Mailer: git-send-email 2.35.6
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-22316.cisco.com [171.70.24.48];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.70.24.48, sjc-ads-22316.cisco.com
X-Outbound-Node: aer-l-core-09.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 06:23:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134249
Content-Type: text/plain; charset="utf-8"

Analysis:
- CVE-2026-123918 affects the VGAuth service. [1]
- The default recipe disables VGAuth using --disable-vgauth and
  --without-pam.
- Report not-applicable-config for the default package configuration.

Reference:
[1] https://support.broadcom.com/web/ecx/support-content-notification/-/external/content/SecurityAdvisories/0/39626 (VMSA-2026-0011)
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-123918

Signed-off-by: Bansi Raychura <braychur@cisco.com>

diff --git a/meta-networking/recipes-support/open-vm-tools/open-vm-tools_13.0.10.bb b/meta-networking/recipes-support/open-vm-tools/open-vm-tools_13.0.10.bb
index 088494c91b..4ab9e94a91 100644
--- a/meta-networking/recipes-support/open-vm-tools/open-vm-tools_13.0.10.bb
+++ b/meta-networking/recipes-support/open-vm-tools/open-vm-tools_13.0.10.bb
@@ -122,5 +122,6 @@ python() {
 }
 
 CVE_PRODUCT = "open-vm-tools vmware:tools vmware:open_vm_tools"
+CVE_STATUS[CVE-2026-123918] = "not-applicable-config: VGAuth is disabled by --disable-vgauth and --without-pam"
 CVE_STATUS[CVE-2014-4199] = "fixed-version: No action required. The current version (12.3.5) is not affected by the CVE which affects version 10.0.3"
 CVE_STATUS[CVE-2014-4200] = "fixed-version: No action required. The current version (12.3.5) is not affected by the CVE which affects version 10.0.3"
