Received: from aer-iport-8.cisco.com (aer-iport-8.cisco.com [173.38.203.70])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.31833.1796201392695231248
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 00:49:53 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=JM2OOK4g;
 spf=pass (domain: cisco.com, ip: 173.38.203.70, mailfrom: devanshp@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=4129; q=dns/txt;
  s=iport01; t=1796201392; x=1797410992;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=q7uOWMH6w0k+TEQcKqoQqjADgMiWNhYfkJzpNnbUkvE=;
  b=JM2OOK4goBFSFi0fhvDBAXMuMHo1RtpCJg/HXQ17gvrX4cCQ8D85dc1T
   APLhZu3leyvuTlORYzzDmS15+jCorK2hNDo3CIFiTseYsyFtOHslX0qaR
   28BGXGHkr+6wQVl1E9/XJjIBvNzNRAMMUQPre3M0ym6i7X5crp2wmGzTy
   k1+61AVLRTBr/vT2kqC0QRCVLY6L2lCVIQUALsu5Y7toPeUJjl7Krz1CC
   yvEJLD+gE0ZpPOt49Pkp0oCHKoM/KAEVbfggdIFrxn8Oa/e//4k5OeoL6
   up5R/Tj8oDBxWia+l1Jg6wfeSSIRdXk4wPWOeA0mLsV3tOOmpW13XlvEt
   w==;
X-CSE-ConnectionGUID: VQUkPUk3SOivGyFxqEhk3w==
X-CSE-MsgGUID: QwUKQq46RUekDoaY1JAG1Q==
X-IPAS-Result: =?us-ascii?q?A0BEAgDW2g9r/9FK/pBaglmCV3VgQ0mULIE1bJ4tgX4PA?=
 =?us-ascii?q?QEBD0QNBAEBkyoCJjQJDgECBAMCAwEBAQEBAQEBAQEBAQoBAQUBAQECAQcFg?=
 =?us-ascii?q?Q4Thk8NkBIBLQsBGAFZAwECWiMhgwIBgnQDEbcHgXkzgQGDKQE/AkNQ2zMBC?=
 =?us-ascii?q?xQBgTiFQoglXRgBhH4nGxuBcoR/gQWBXAICGIEuhl4EgiKBDIFUHoxzAoFIi?=
 =?us-ascii?q?Q5IgR4DWSwBVRMNCgsHBYFoAzUSKhVuMh2BIzsXgQcbBgWBHIEegRKBA1uBK?=
 =?us-ascii?q?yZeIYEGgXYCglGCAAIBRkEOB0VTCSVDEkckIggSCQETGiwKgRo1PAkmPxUMZ?=
 =?us-ascii?q?wsaBWEIAg0McjkQMBwkLwUXJjwbB4EMJx0bFw4CKAYVIQuBChgNSBEsNxUZB?=
 =?us-ascii?q?D5uB5RIgn4gAXMaASuBaAQRk0CSZKERCiiDeowllTsaM4VbpRgLmH2LOIJTl?=
 =?us-ascii?q?WwYUIRrgWg8gVlwFYMiCUoZD44rBAoLg2CFE8lIJzILMgEBBwIHDgMLgWiQA?=
 =?us-ascii?q?i2BUQEB?=
IronPort-Data: A9a23:9jog0qIB1HKoynmvFE+RhpQlxSXFcZb7ZxGr2PjKsXjdYENS1mMDz
 jYXXDiAOPbZYzagf9Ega4y0pk0G6p/cxodhSAYd+CA2RRqmiyZq6fd1j6vUF3nPRiEWZBs/t
 63yUvGZcoZpCCea9k3wWlTYhSEU/bmSQbbhA/LzNCl0RAt1IA8skhsLd9QR2uaEuvDnRVnS0
 T/Oi5eHYgH8gWYuajt8B5+r8XuDgtyj4Fv0gXRmDRx7lAe2v2UYCpsZOZawIxPQKqFIHvS3T
 vr017qw+GXU5X8FUrtJRZ6iLyXm6paLVeS/oiI+t5qK23CulQRuukoPD8fwXG8M49m/c3+d/
 /0W3XC4YV9B0qQhA43xWTEAe811FfUuFLMqvRFTvOTLp3AqfUcAzN1QNXw1BbAbod1QAH9h5
 NIIMR0NbUuc0rfeLLKTEoGAh+wqIdOuOMYUvWttiGmJS/0nWpvEBa7N4Le03h9p2pwIR6uCI
 ZVFL2A3PXwsYDUXUrsTIJ4zgu6unXnnWzZZs1mS46Ew5gA/ySQvieWxaoqEK7RmQ+1sgXu7n
 3uaoV7EDxI2M9WukBis3SuV07qncSTTHdh6+KeD3vlyjVuew2YeBBEbWR63rOe0jma6WslDM
 AoT4icooK04+UCnQ9W7WAe3yENopTYVVsAVF6gx7xuAj/KEpQ2YHWMDCDVGbbTKqfMLeNDj7
 XfR9/uBONClmOT9pa61nltMkQ6PBA==
IronPort-HdrOrdr: A9a23:/iO3d6vtrHwd8LQqQ3m5LrHa7skDRtV00zEX/kB9WHVpm6uj5q
 KTdZsguyMc5Ax9ZJhCo6HiBED/exLhHPdOiOF7V4tKNzOIhILHFu1fBPPZowHIKmnZ6vNX07
 tmfuxVDd39CkU/sOPBiTPIdurJBLK8gceVbSC09QYIcT1X
X-Talos-CUID: 9a23:qbswFmGr7Bjj5nShqmJZzXMXIv0mKUb6zWn/MmGoEEtpS+aKHAo=
X-Talos-MUID: 9a23:pQbKBQRA+RIUTsctRXTVmwxBDd40vZ6TBUMhlpw34uutGnVJbmI=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,246,1787011200"; 
   d="scan'208";a="61542899"
Received: from aer-l-core-08.cisco.com ([144.254.74.209])
  by aer-iport-8.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 02 Dec 2026 08:49:48 +0000
Received: from sjc-ads-4935.cisco.com (sjc-ads-4935.cisco.com [10.28.39.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (4096 bits) client-digest SHA256)
	(Client CN "ciscoit-managed-infra-smtp-auth.cisco.com", Issuer "Internal Private TLS SubCA" (verified OK))
	by aer-l-core-08.cisco.com (Postfix) with ESMTPS id 902E8180001B9
	for <openembedded-devel@lists.openembedded.org>; Wed,  2 Dec 2026 08:49:48 +0000 (GMT)
Received: by sjc-ads-4935.cisco.com (Postfix, from userid 1887503)
	id 3A854CC2EF3; Wed,  2 Dec 2026 00:49:47 -0800 (PST)
From: "Devansh Patel -X (devanshp - E INFOCHIPS PRIVATE LIMITED at Cisco)" <devanshp@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][wrynose][PATCH] iperf3: fix CVE-2026-102253
Date: Wed,  2 Dec 2026 00:49:47 -0800
Message-Id: <20261202084947.3900968-1-devanshp@cisco.com>
X-Mailer: git-send-email 2.35.6
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: VERIFIED;sjc-ads-4935.cisco.com [10.28.39.199];TLSv1.3;TLS_AES_256_GCM_SHA384;256;ciscoit-managed-infra-smtp-auth.cisco.com
X-Outbound-SMTP-Client: 10.28.39.199, sjc-ads-4935.cisco.com
X-Outbound-Node: aer-l-core-08.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 08:49:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133824
Content-Type: text/plain; charset="utf-8"

From: Devansh Patel <devanshp@cisco.com>

This patch applies the upstream 3.22 backport for CVE-2026-102253.
The upstream fix commit is referenced in [1], the public CVE advisory
is referenced in [2], and the CVE record is referenced in [3].

[1] https://github.com/esnet/iperf/commit/a25378f8cbbaa7b3db5674ca3dcc19658ae65da3
[2] https://www.vulncheck.com/advisories/iperf3-udp-receive-worker-infinite-loop-dos
[3] https://www.cve.org/CVERecord?id=CVE-2026-102253

Signed-off-by: Devansh Patel <devanshp@cisco.com>
---
 .../iperf3/iperf3/CVE-2026-102253.patch       | 63 +++++++++++++++++++
 .../recipes-benchmark/iperf3/iperf3_3.21.bb   |  1 +
 2 files changed, 64 insertions(+)
 create mode 100644 meta-oe/recipes-benchmark/iperf3/iperf3/CVE-2026-102253.patch

diff --git a/meta-oe/recipes-benchmark/iperf3/iperf3/CVE-2026-102253.patch b/meta-oe/recipes-benchmark/iperf3/iperf3/CVE-2026-102253.patch
new file mode 100644
index 0000000..8c7b432
--- /dev/null
+++ b/meta-oe/recipes-benchmark/iperf3/iperf3/CVE-2026-102253.patch
@@ -0,0 +1,63 @@
+From ffae74ef46894cb0a15ccb0dbd75422dc5c42e83 Mon Sep 17 00:00:00 2001
+From: swlars <swlarsen@es.net>
+Date: Tue, 4 Aug 2026 19:38:16 +0000
+Subject: [PATCH] For UDP, check that blksize and dgram_size are greater than 0
+ to avoid a loop.
+
+Reported by Ravindu Lakmina Munaweera (Github: @Ravi-lk)
+
+(CVE-2026-102253)
+
+CVE: CVE-2026-102253
+Upstream-Status: Backport [https://github.com/esnet/iperf/commit/a25378f8cbbaa7b3db5674ca3dcc19658ae65da3]
+
+Backport Changes:
+- The unchanged upstream cherry-pick conflicts in get_parameters():
+  iperf3 3.21 lacks the validation block introduced by prerequisite
+  494dd377eca4689672becdf06a85158557db1586:
+  https://github.com/esnet/iperf/commit/494dd377eca4689672becdf06a85158557db1586
+  Fold only its UDP block-size validation, with the CVE correction,
+  after cJSON_Delete(j). Keep the upstream added lines unchanged.
+  Omit the unrelated JSON validation, TCP checks and GSO recalculation
+  from the prerequisite. No files from the CVE fix are omitted.
+
+Signed-off-by: Devansh Patel <devanshp@cisco.com>
+---
+ src/iperf_api.c | 7 +++++++
+ src/iperf_udp.c | 5 +++++
+ 2 files changed, 12 insertions(+)
+
+diff --git a/src/iperf_api.c b/src/iperf_api.c
+index fb4273f..c5a922c 100644
+--- a/src/iperf_api.c
++++ b/src/iperf_api.c
+@@ -2662,6 +2662,13 @@ get_parameters(struct iperf_test *test)
+ 	    cJSON_AddNumberToObject(test->json_start, "target_bitrate", test->settings->rate);
+ 	cJSON_Delete(j);
+ 
++        // Check that UDP blksize > Min && < Max
++        if (test->protocol->id == Pudp &&
++                (test->settings->blksize < MIN_UDP_BLOCKSIZE || test->settings->blksize > MAX_UDP_BLOCKSIZE)) {
++            i_errno = IEUDPBLOCKSIZE;
++            return -1;
++        }
++
+     /* Ensure that the client does not request to run longer than the server's configured max */
+     if ((test->max_server_duration > 0) && (((test->duration + test->omit) > test->max_server_duration) || (test->duration == 0))) {
+         i_errno = IEMAXSERVERTESTDURATIONEXCEEDED;
+diff --git a/src/iperf_udp.c b/src/iperf_udp.c
+index 393836c..eae3850 100644
+--- a/src/iperf_udp.c
++++ b/src/iperf_udp.c
+@@ -104,6 +104,11 @@ iperf_udp_recv(struct iperf_stream *sp)
+     if (r <= 0)
+         return r;
+ 
++    // Check dgram_sz is greater than 0
++    if (dgram_sz <= 0){
++        return -1;
++    }
++
+     /* Only count bytes received while we're in the correct state. */
+     if (test->state == TEST_RUNNING) {
+ 
diff --git a/meta-oe/recipes-benchmark/iperf3/iperf3_3.21.bb b/meta-oe/recipes-benchmark/iperf3/iperf3_3.21.bb
index de26655..1abe6d7 100644
--- a/meta-oe/recipes-benchmark/iperf3/iperf3_3.21.bb
+++ b/meta-oe/recipes-benchmark/iperf3/iperf3_3.21.bb
@@ -15,6 +15,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=f2eb355b6d3b9d63b6b7a861cdc62440"
 SRC_URI = "git://github.com/esnet/iperf.git;branch=master;protocol=https;tag=${PV} \
            file://0002-Remove-pg-from-profile_CFLAGS.patch \
            file://0001-configure.ac-check-for-CPP-prog.patch \
+           file://CVE-2026-102253.patch \
           "
 
 SRCREV = "d39cf41526626b4e5a130f115d931cd6cbdffc19"
-- 
2.35.6

