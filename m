Received: from aer-iport-5.cisco.com (aer-iport-5.cisco.com [173.38.203.67])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4358.1796797232884543281
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 08 Dec 2026 22:20:33 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=k3ARMZgU;
 spf=pass (domain: cisco.com, ip: 173.38.203.67, mailfrom: braychur@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=1342; q=dns/txt;
  s=iport01; t=1796797233; x=1798006833;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Y3muLNH0qQpo/6CEa66n6yYjGMMPc0Ese8nijhR3k9s=;
  b=k3ARMZgUbwuqfm18RQcFCcY3d3IInBgg0Xl3TyMoGK01IXf9Y94W12vV
   Z3RIUfgzJ6G0EiDkRO9TCBOAEV07dI0EMSXroxi4jvmYeEtOESHlpacbv
   fRidq9z1BEFZCSUTszGNsy5FvHFnNtKz9JegQSkNsx8C2XXvjt6EVCFpP
   iPfUxvWsuJX2mknhUAIHqNgNKTbN+luF9f6icQTKRCxIAEl3vAOL3NlTm
   e/bC3AEKdP2NfRXFYk5IBM0OOhNvIIjuI6C9a958bpCL3fCNzIFMSXypf
   nSURgghj3tEbGXUr2U9ciPGtztWeNNFhUW676od2+ALGIBYh7APKRCHcQ
   w==;
X-CSE-ConnectionGUID: Ops/a6L7QjutOyWLfu76XA==
X-CSE-MsgGUID: 5xohIvcyQEyT3JxSCnuPuA==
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
IronPort-Data: A9a23:ajuPLa/PKdGu4hW7MPDEDrUD13+TJUtcMsCJ2f8bNWPcYEJGY0x3y
 DQXCjqFMq2ONjfwfYwnbom18UsPucSHzdU1TQs6pS1EQiMRo6IpJzg2wmQcns+2BpeeJK6yx
 5xGMrEsFOhtEDmB4E/rYuK8xZVF/fngbqLmD+LZMTxGSwZhSSMw4TpugOdRbrRA2bBVOCvT/
 4mjyyHjEAX9gWAtaDpFs/vrRC5H5ZwehhtJ5jTSWtgT1LPuvyF9JI4SI6i3M0z5TuF8dsamR
 /zOxa2O5WjQ+REgELuNyt4XpWVTH9Y+lSDX4pZnc/DKbipq/0Te4Y5nXBYoUnq7vh3S9zxHJ
 HqhgrTrIeshFvWkdO3wyHC0GQkmVUFN0OevzXRSLaV/wmWeG0YAzcmCA2kRJZZf87hTXlhM6
 OA/OQ8pYA3c2dKflefTpulE3qzPLeHiMZlavjRryivUSK53B5vCWK7No9Rf2V/chOgXQaqYP
 ZdFL2UzKk6ZO3WjOX9PYH46tO2yj2j0cyBCgFmUvqEwpWPUyWSd1ZCzaoqIJ43TGq25mG7Ft
 mXG3nryEyg3JeDE6yq+2XSxvvLmyHaTtIU6UefQGuRRqFqLy2oeDRcbWVe2rby1h1CzX/pbK
 lcI4WwptaU0+UmhQ9XxUhH+p2SL1iPwQPJZHvd/7ESGzbDZpl7IQGMFVTVGLtchsafaWAAX6
 7NApPuxbRQHjVFfYSv1Gmu8xd9qBRUoEA==
IronPort-HdrOrdr: A9a23:yLwgzaMPQ8ybAsBcTvGjsMiBIKoaSvp037BN7TESdfU7SKKlfq
 yV8cjztiWE6wr5JktApTnoAsDpKhnhHPVOjrX5U43PYOCfgguVBbAny5f+yDv9HCC73Otc2a
 B8N5VaMrTLfD1HZQKQ2njeLz7mq+P3lJyVuQ==
X-Talos-CUID: =?us-ascii?q?9a23=3A0tXFXWgpowQ3Q8Dtza+s5Mrh0DJuVWXGi36OBxC?=
 =?us-ascii?q?BC3t1b6yqbVGNp/1Uup87?=
X-Talos-MUID: 9a23:VbcQrQWsEsXznjXq/GL8gzFDKsx52om/NBsvga4tvdS8KAUlbg==
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,87,1794873600"; 
   d="scan'208";a="62855917"
Received: from aer-l-core-09.cisco.com ([144.254.74.210])
  by aer-iport-5.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 09 Dec 2026 06:20:29 +0000
Received: from sjc-ads-22316.cisco.com (sjc-ads-22316.cisco.com [171.70.24.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-09.cisco.com (Postfix) with ESMTPS id C800A1800012B
	for <openembedded-devel@lists.openembedded.org>; Wed,  9 Dec 2026 06:20:28 +0000 (GMT)
Received: by sjc-ads-22316.cisco.com (Postfix, from userid 1893719)
	id 69346CC1288; Tue,  8 Dec 2026 22:20:27 -0800 (PST)
From: Bansi Raychura <braychur@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][scarthgap][PATCH] open-vm-tools: Ignore CVE-2026-123918
Date: Tue,  8 Dec 2026 22:20:26 -0800
Message-Id: <20261209062026.1269097-1-braychur@cisco.com>
X-Mailer: git-send-email 2.35.6
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-22316.cisco.com [171.70.24.48];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.70.24.48, sjc-ads-22316.cisco.com
X-Outbound-Node: aer-l-core-09.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 06:20:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134247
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

diff --git a/meta-networking/recipes-support/open-vm-tools/open-vm-tools_12.3.5.bb b/meta-networking/recipes-support/open-vm-tools/open-vm-tools_12.3.5.bb
index 1bad8ea45b..8881581bca 100644
--- a/meta-networking/recipes-support/open-vm-tools/open-vm-tools_12.3.5.bb
+++ b/meta-networking/recipes-support/open-vm-tools/open-vm-tools_12.3.5.bb
@@ -122,5 +122,6 @@ python() {
 }
 
 CVE_PRODUCT = "open-vm-tools vmware:tools vmware:open_vm_tools"
+CVE_STATUS[CVE-2026-123918] = "not-applicable-config: VGAuth is disabled by --disable-vgauth and --without-pam"
 CVE_STATUS[CVE-2014-4199] = "fixed-version: No action required. The current version (12.3.5) is not affected by the CVE which affects version 10.0.3"
 CVE_STATUS[CVE-2014-4200] = "fixed-version: No action required. The current version (12.3.5) is not affected by the CVE which affects version 10.0.3"
