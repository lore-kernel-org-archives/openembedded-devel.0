Received: from aer-iport-5.cisco.com (aer-iport-5.cisco.com [173.38.203.67])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9229.1796394560340077607
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 06:29:20 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=VgKvv1jX;
 spf=pass (domain: cisco.com, ip: 173.38.203.67, mailfrom: hthakar@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=2379; q=dns/txt;
  s=iport01; t=1796394560; x=1797604160;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=uhtT0YIMwshHY582FWRoYStpst65dp5hChxTan4bq+Y=;
  b=VgKvv1jX82LjYeoIUWB2Y/CuLrKk/FmJFrqHsa1n19YVLykiqtwlTlWA
   +HQIURrewnh5OPeNsasbIIOCRTb+WsoelwmBc9K8Z8PA6Bjxj4K6Bwq0C
   Jswcl6nu2brIFr3o8eG5+T7Uz0vodVu7oyzAVmg2ArvL8P8+yDAbkg7UJ
   KPwFAQ5JvA0fiZe2VJOTXrhgjXQV6gNJW0CGFJA+4MuJaH+JOkVo+j3l0
   noWk3AZhAnM2wF48d+k2mugeTtTbz6s2IVqduPsQhHWQzmOkOv2cuAVBl
   1o6fjBRz6vSflS76YeeQThy+Fgw4K+qdGb7rVzaYczpRNBPzDmE4BTHtM
   w==;
X-CSE-ConnectionGUID: j6POSIORQmmzTX11kQPudw==
X-CSE-MsgGUID: n625ekocReC99DP63Z+tYA==
X-IPAS-Result: =?us-ascii?q?A0BJDAC7zRJr/9BK/pBaHAEBATwBAQQEAQECAQEHAQGBZ?=
 =?us-ascii?q?QKDSmFCSZNcAU+CIZ4tgX4PAQEBDxQCJxQEAQGTKwImNAkOAQIEAwIDAQEBA?=
 =?us-ascii?q?QEBAQEBAQEBCgEBBQEBAQIBBwWBDhOGTw2QSwEYARtCXESDAgGCdAIBEbhKg?=
 =?us-ascii?q?iyBAYMpAYFU2z8VgTgBhUGIJ3aEficbG4FyhH+CYQQYghOFeQSCInoSglYJj?=
 =?us-ascii?q?AaBSolVSIEeA1ksAVUTDQoLBwWBaAM1EioVbjIdgSM7F4EHGwYFgRyBHoESg?=
 =?us-ascii?q?QNbgSsmXiGBBoF2AoJRggACAUZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJ?=
 =?us-ascii?q?j8VDGcLGgVhCAINDHI5EDAcJC8FFyY8GweBDCcdGxcOAigGFSELgQsaBQc0G?=
 =?us-ascii?q?A1IESw3FRkEPm4HlHqDH4EPK4FsFxAZMggUpSehEQoog3uMJZU7GjOqc5kIj?=
 =?us-ascii?q?guWVIRrgWg8gVlwFTuCZwlKGQ+XN8ZwJDUCOwIHAgcOAwuTaAEB?=
IronPort-Data: A9a23:6DXC8a+Qc8hLNuVnPPCoDrUD1H+TJUtcMsCJ2f8bNWPcYEJGY0x3m
 GtNCDyFOPbeYDCmc9kiYYm/pElXvpWAyd5rTVFsq3tEQiMRo6IpJzg2wmQcns+2BpeeJK6yx
 5xGMrEsFOhtEDmB4E/rYuK8xZVF/fngbqLmD+LZMTxGSwZhSSMw4TpugOdRbrRA2bBVOCvT/
 4mjyyHjEAX9gWAtaDpIs/vrRC5H5ZwehhtJ5jTSWtgT1LPuvyF9JI4SI6i3M0z5TuF8dsamR
 /zOxa2O5WjQ+REgELuNyt4XpWVTH9Y+lSDX4pZnc/DKbipq/0Te4Y5nXBYoUnq7vh3S9zxHJ
 HqhgrTrIeshFvWkdO3wyHC0GQkmVUFN0OevzXRSLaV/wmWeG0YAzcmCA2k0Y7U/wcdQO1hL8
 O4kGGlUbSm7mu6plefTpulE3qzPLeHiMZlavjRryivUSK55B5vCWK7No9Rf2V/chOgXQaqYP
 ZdFL2UzKk6YM3WjOX9PYH46tOe0hnD8eidwo1OOrq1x6G/WpOB0+Oa3aICKIo3XLSlTtkDG/
 D/L/GPyOBwxZY2z8WTewDGwt8aayEsXX6pXTtVU7MVCh0WewGEWAhAaWVa35PW0lEO6c9ZeM
 FAPvC02oK4/8UamQtXwU1u/unHsg/IHc9NdCag+rQqK0KeRu1nfDWkfRTkHY9sj3CMreQEXO
 payt4uBLVRSXHe9EBpxKp/8QeuOBBUo
IronPort-HdrOrdr: A9a23:0xovzKjgwji7L1JXEt6DoxZgdHBQXuoji2hC6mlwRA09TyX+rb
 HNoB1173HJYVoqNU3I+urwW5VoP0m8yXcd2+B4Vt2ftWLd11dAQrsP0WKb+V3dMhy70PJB3q
 F9dKU7ItjxAV9myfve2mCDYrMdKB3tytHOuQ8YpE0dKT1XVw==
X-Talos-CUID: 9a23:Fy1gI2PoCNTHc+5DWndf03U1Pfocd3jP8EeJekyBMXtlV+jA
X-Talos-MUID: 9a23:zTi0pQhgj/UEumvyBs45ZsMpMpkyvqmtD0s3nL5X6uW8a3dCeCuspWHi
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,78,1794873600"; 
   d="scan'208";a="62027095"
Received: from aer-l-core-07.cisco.com ([144.254.74.208])
  by aer-iport-5.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 04 Dec 2026 14:29:16 +0000
Received: from sjc-ads-2020.cisco.com (sjc-ads-2020.cisco.com [171.70.61.208])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (4096 bits) client-digest SHA256)
	(Client CN "ciscoit-managed-infra-smtp-auth.cisco.com", Issuer "Internal Private TLS SubCA" (verified OK))
	by aer-l-core-07.cisco.com (Postfix) with ESMTPS id A99281800021F
	for <openembedded-devel@lists.openembedded.org>; Fri,  4 Dec 2026 14:29:16 +0000 (GMT)
Received: by sjc-ads-2020.cisco.com (Postfix, from userid 1887505)
	id 59203CC124B; Fri,  4 Dec 2026 06:29:15 -0800 (PST)
From: "Hetvi Thakar -X (hthakar - E INFOCHIPS PRIVATE LIMITED at Cisco)" <hthakar@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][scarthgap][PATCH 0/3] python3-virtualenv: Security fixes
Date: Fri,  4 Dec 2026 06:29:12 -0800
Message-Id: <20261204142915.2633237-1-hthakar@cisco.com>
X-Mailer: git-send-email 2.35.6
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: VERIFIED;sjc-ads-2020.cisco.com [171.70.61.208];TLSv1.3;TLS_AES_256_GCM_SHA384;256;ciscoit-managed-infra-smtp-auth.cisco.com
X-Outbound-SMTP-Client: 171.70.61.208, sjc-ads-2020.cisco.com
X-Outbound-Node: aer-l-core-07.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 14:29:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134034
Content-Type: text/plain; charset="utf-8"

From: Hetvi Thakar <hthakar@cisco.com>

This three-patch series addresses five virtualenv CVEs in the
Scarthgap python3-virtualenv 20.25.3 recipe.

The series is based on the earlier 12-patch Scarthgap series
currently under review:

  https://patchwork.yoctoproject.org/project/oe/list/?series=53782

Apply the earlier series first. The CVE-2026-102938 and
CVE-2026-102930 backports use the write_file helper introduced
by the CVE-2026-113721 fix. The digest backport also uses the
seed RECORD exclusive-write fix carried in patch 12.

The three commits backport fixes for CVE-2026-102938,
CVE-2026-113713, and CVE-2026-102930. The CVE-2026-102930
commit carries the main digest fix and five supporting source
patches. The private wheel staging patch also addresses
CVE-2026-113714 and CVE-2026-113717.

Hetvi Thakar (3):
  python3-virtualenv: fix CVE-2026-102938
  python3-virtualenv: fix CVE-2026-113713
  python3-virtualenv: fix CVE-2026-102930

 .../python3-virtualenv/CVE-2026-102930.patch  | 285 ++++++++++++++
 .../python3-virtualenv/CVE-2026-102938.patch  |  59 +++
 .../python3-virtualenv/CVE-2026-113713.patch  |  36 ++
 .../seed-isolate-pip-install.patch            | 104 +++++
 .../seed-isolate-wheel-cache.patch            | 287 ++++++++++++++
 .../seed-pypi-verified-https.patch            | 178 +++++++++
 .../seed-require-wheel-digests.patch          | 205 ++++++++++
 .../seed-verify-wheels-before-caching.patch   | 359 ++++++++++++++++++
 .../python/python3-virtualenv_20.25.3.bb      |   9 +
 9 files changed, 1522 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-102930.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-102938.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-113713.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/seed-isolate-pip-install.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/seed-isolate-wheel-cache.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/seed-pypi-verified-https.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/seed-require-wheel-digests.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/seed-verify-wheels-before-caching.patch

-- 
2.35.6

