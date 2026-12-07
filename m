Received: from aer-iport-8.cisco.com (aer-iport-8.cisco.com [173.38.203.70])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11194.1796626351758920080
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 06 Dec 2026 22:52:33 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=YxXTRp9B;
 spf=pass (domain: cisco.com, ip: 173.38.203.70, mailfrom: devanshp@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=1104; q=dns/txt;
  s=iport01; t=1796626352; x=1797835952;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=MKx2lcCByAKWPiDggQe9Hl+5+j63DbxLJaJkLV6mU6U=;
  b=YxXTRp9BT0ETPeq0QAi2e3GUssn2ru7R/a4RU+rLH9QRczVvx2OQ76Sb
   1SWo4NXDKltyj0c5J71R80FhWNJPeJxERghCruehwLTawrAlGx2zCd3ap
   PedkCsOl5sYS12M113XtJtgHgDr7IyZXvO2FPhKcklEfK8YlLcqI6yyoS
   cGdAPIzU4HL9y10s4QATx5icus/eExr59sTHePCZ+Ud/hZVCJ1+q0/Ux0
   IUlE7B8GITogxJYSatmKgcEqjRfUF4D57WQDYsgPmhnulWPUuRpKqf5oN
   NSe6CdAgucG0C/fLWLmWvI/pFjCfwA01+K6X8PI8cmPPDxkobRgtk7cO2
   g==;
X-CSE-ConnectionGUID: Xsw3os+PTc+hxJ1lHfnCOw==
X-CSE-MsgGUID: cQeyxdpGQ3+wgblP0w1uDw==
X-IPAS-Result: =?us-ascii?q?A0BFAgBFVhZr/81K/pBaglmCV3VhQkmULIIhA54qgX4PA?=
 =?us-ascii?q?QEBD0QNBAEBhQUCjiQCJjQJDgECBAMCAwEBAQEBAQEBAQEBAQoBAQUBAQECA?=
 =?us-ascii?q?QcFgQ4Thk8NkBMCAQMyARgBPSAxKysZgwIBgnQCARG5d4IsgQGDCh8BPwJDU?=
 =?us-ascii?q?NszAQsUAYE4hUKIJ3aEficbG4FyhH+BBYFcAgIYghOFeQSCIoEMgXKMc4s8S?=
 =?us-ascii?q?IEeA1ksAVUTDQoLBwWBaAM1EioVbjIdgSM7F4EHGwYFgRyBHoESgQNbgSsmX?=
 =?us-ascii?q?iGBBoF2AoJRggACAUZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJj8VDGcLG?=
 =?us-ascii?q?gVhCAINDHI5EDAcJC8FFyY8GweBDCcdGxcOAigGFSELgQsaBQdmGA1IESw3F?=
 =?us-ascii?q?RkEPm4HlRp4gicBFXgBK4I9pWShEQoog3uMJZU7GjOqc5kIjguWVIRrgWg8g?=
 =?us-ascii?q?VlwFYMiCUoZD445g2uFE8lIJDUCCTIBAQcCBw4DC4FokgABAQ?=
IronPort-Data: A9a23:DAyC46KcfjOrg5QcFE+RhpQlxSXFcZb7ZxGr2PjKsXjdYENSgT0Gy
 zRJDT+CO66Ja2X8f98iao6w8BhQv5DWnd4xTlMd+CA2RRqmiyZq6fd1j6vUF3nPRiEWZBs/t
 63yUvGZcoZpCCea9k3wWlTYhSEU/bmSQbbhA/LzNCl0RAt1IA8skhsLd9QR2uaEuvDnRVnc0
 T/Oi5eHYgH8gWYrajt8B5+r8XuDgtyj4Fv0gXRmDRx7lAe2v2UYCpsZOZawIxPQKqFIHvS3T
 vr017qw+GXU5X8FUrtJRZ6iLyXm6paLVeS/oiI+t5qK23CulQRuukoPD8fwXG8M49m/c3+d/
 /0W3XC4YV9B0qQhA43xWTEAe811FfUuFLMqvRFTvOTLp3AqfUcAzN1eF15tOpZbwtp8QmFe1
 6UcCD4LRTec0rfeLLKTEoGAh+wqIdOuOMYUvWttiGmFS/0nWpvEBa7N4Le03h9p2pwIR6uCI
 ZVFL2A3MXwsYDUXUrsTIJ4zgu6unXnnWzZZs1mS46Ew5gA/ySQviuO8bYqPK7RmQ+1ep0uJt
 m7e0F2iQQ4VPtinkSXc716z07qncSTTHdh6+KeD3vlyjVuew2YeBBEbWR63rOe0jma6WslDM
 AoT4icooK04+UCnQ9W7WAe3yENopTYVVsAVF6gx7xuAj/KIpQ2YHWMDCDVGbbTKqfMLeNDj7
 XfR9/uBONClmOT9pa61nltMkQ6PBA==
IronPort-HdrOrdr: A9a23:DjRif69sluSk3hbu4QVuk+D0I+orL9Y04lQ7vn2ZLiYlFvBw+P
 rBoB1273LJYXMqKRIdcLO7Scy9qA3nlKKdiLN5VdzJYOClghrLEGgI1+TfKlPbdxEWjtQ86Y
 5QN45jFdb3EV92yez+4AW+DpIc5ePvytHOuQ8bpE0dND2DrMpbnmFENjo=
X-Talos-CUID: 9a23:4R2mH2zFQrWW8B285FhHBgUkAd9+dWae9EvbYE+oKz9taLOTYniPrfY=
X-Talos-MUID: 9a23:A6WAigRGqr2j3NIoRXTnvTxzJMtwzJ31S18Cm5E+49bdKABvbmI=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,83,1794873600"; 
   d="scan'208";a="62395829"
Received: from aer-l-core-04.cisco.com ([144.254.74.205])
  by aer-iport-8.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 07 Dec 2026 06:52:31 +0000
Received: from sjc-ads-8099.cisco.com (sjc-ads-8099.cisco.com [171.68.208.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-04.cisco.com (Postfix) with ESMTPS id E35C2180001EC
	for <openembedded-devel@lists.openembedded.org>; Mon,  7 Dec 2026 06:52:30 +0000 (GMT)
Received: by sjc-ads-8099.cisco.com (Postfix, from userid 1887503)
	id 1B74ECBF21E; Sun,  6 Dec 2026 22:52:28 -0800 (PST)
From: "Devansh Patel -X (devanshp - E INFOCHIPS PRIVATE LIMITED at Cisco)" <devanshp@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][scarthgap][PATCH 6/8] hdf5: mark CVE-2026-120756 fixed in this version
Date: Sun,  6 Dec 2026 22:52:25 -0800
Message-Id: <20261207065227.886355-6-devanshp@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261207065227.886355-1-devanshp@cisco.com>
References: <20261207065227.886355-1-devanshp@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-8099.cisco.com [171.68.208.137];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.68.208.137, sjc-ads-8099.cisco.com
X-Outbound-Node: aer-l-core-04.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 06:52:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134166
Content-Type: text/plain; charset="utf-8"

From: Devansh Patel <devanshp@cisco.com>

HDF5 1.14.4-3 checks message body bounds after it reads every
header field. Mark the recipe fixed because its existing bounds
check already has the ordering enforced by the upstream fix.

[1] https://github.com/HDFGroup/hdf5/commit/10f1af5528168c5a71a58eba0b486e0677f3aaa3
[2] https://www.cve.org/CVERecord?id=CVE-2026-120756

Signed-off-by: Devansh Patel <devanshp@cisco.com>
---
 meta-oe/recipes-support/hdf5/hdf5_1.14.4-3.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-oe/recipes-support/hdf5/hdf5_1.14.4-3.bb b/meta-oe/recipes-support/hdf5/hdf5_1.14.4-3.bb
index 2aa742a..f967d14 100644
--- a/meta-oe/recipes-support/hdf5/hdf5_1.14.4-3.bb
+++ b/meta-oe/recipes-support/hdf5/hdf5_1.14.4-3.bb
@@ -43,6 +43,8 @@ SRC_URI = " \
 "
 SRC_URI[sha256sum] = "019ac451d9e1cf89c0482ba2a06f07a46166caf23f60fea5ef3c37724a318e03"
 
+CVE_STATUS[CVE-2026-120756] = "fixed-version: Message bounds checked after decoding the complete header"
+
 FILES:${PN} += "${libdir}/libhdf5.settings ${datadir}/*"
 
 EXTRA_OECMAKE = " \
-- 
2.35.6

