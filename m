Received: from aer-iport-4.cisco.com (aer-iport-4.cisco.com [173.38.203.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11195.1796626353126520263
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 06 Dec 2026 22:52:33 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=fUk4yvtj;
 spf=pass (domain: cisco.com, ip: 173.38.203.54, mailfrom: devanshp@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=5851; q=dns/txt;
  s=iport01; t=1796626353; x=1797835953;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=x/rn9zlxip1QdgsAxLun2PsxNj9B2zrjmicAKGJ6q+Y=;
  b=fUk4yvtjLvhljwUGnaus054cjdOuIh6PrAqTVlvp42hy3alRzTbHrrzc
   qcDWvZnBIe1kfhgf2jP/PIGXHhFTuL1jBr5qCXlbExl1d5/DQkCe0vSSS
   cyPjjZa/Wlnjq/T33QqJZaCFGEnC2ACvgVf+qGjOmbfn+Fp8zcBWjCRN2
   nDebLWFr//BL+6kKDeRdsAYxqdtzJFbTT4/FwKkf7+IMvGXbm1ppeduXl
   41Uv+fSnRLO1db3AGPNU/U2l2I6CoumnrE2iaOf6tlkzk4FRh2EOpwW/D
   Bu4iI2k9oA2EZCSLcqc2if4HAhZD1/Reo0W6E+GlYSwx8jDCjsb/V3Fm/
   w==;
X-CSE-ConnectionGUID: HHjCnbpfR9mgFzI0Rjpx5g==
X-CSE-MsgGUID: fDSSi4DRTTyTZego1cWpyQ==
X-IPAS-Result: =?us-ascii?q?A0BFAgDrVhZr/85K/pBaglmCV3VhQkmULIIhni2Bfg8BA?=
 =?us-ascii?q?QEPRA0EAQGFBQKOJAImNAkOAQIEAwIDAQEBAQEBAQEBAQEBCgEBBQEBAQIBB?=
 =?us-ascii?q?wWBDhOGTw2QEgEtCwEYAVkDAQJaIyGDAgGCdAIBEbl3gXkzgQGDCh8BPwJDU?=
 =?us-ascii?q?NszAQsUAYE4hUKIJ10YAYR+JxsbgXKBFYNqgQWBXAICGIgMBIIiehKBVIECj?=
 =?us-ascii?q?A8CgUiJckiBHgNZLAFVEw0KCwcFgWgDNRIqFW4yHYEjOxeBBxsGBYEcgR6BE?=
 =?us-ascii?q?oEDW4ErJl4hgQaBdgKCUYIAAgFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBGjU8C?=
 =?us-ascii?q?SY/FQxnCxoFYQgCDQxyORAwHCQvBRcmPBsHgQwnHRsXDgIoBhUhC4ELGgUHZ?=
 =?us-ascii?q?hgNSBEsNxUZBD5uB5UaeIInAXoTARMYfxKBLA2TU5IEgTWfXAoog3uMJZU7G?=
 =?us-ascii?q?jOEBIFXkkOSVQuYfYJZizKWVIRrgWg8gVlwFYMiCQpAGQ+OOYNrhAeBDMlIJ?=
 =?us-ascii?q?DUCCTIBAQcCBw4DC4FokAItgVEBAQ?=
IronPort-Data: A9a23:Tb2Ye60+AMObsDGLlPbD5YRwkn2cJEfYwER7XKvMYLTBsI5bp2MGx
 zQZCG/SPareZTPwf41yOong9x8GuJOGzoUxHgRu3Hw8FHgiRegpqji6wuYcGwvIc6UvmWo+t
 512huHodZ5yEzmE4Ef3b9ANlFEkvYmQXL3wFeXYDS54QA5gWU8JhAlq8wIDqtYAbeORXUXX6
 Lsen+WFYAX7gmQsbTpNg06+gEoHUMra6WtwUmMWPZinjHeG/1EJAZQWI72GLneQauF8Au6gS
 u/f+6qy92Xf8g1FIovNfmHTKxBirhb6ZGBiu1IOM0SQqkEqSh8ajs7XAMEhhXJ/0F1lqTzeJ
 OJl7vRcQS9xVkHFdX90vxNwS0mSNoUekFPLzOTWXcG7lyX7n3XQL/pGLGE0FosS4uhNUGRB2
 +45cAoPdgDeiLfjqF67YrEEasULJcTxeYdasXZ6wHSBULAtQIvIROPB4towMDUY35wSW6yDO
 4xGNXw1NEqojx5nYj/7DLoykfmhgGL/axVTqUmeouw85G27IAlZjuS9YYSNK43iqcN9kGqjn
 WOa017FPgAmBtGQzmOOzWq9v7qa9c/8cMdIfFGizdZtmFCVy2kZBREaWFf+rfSnh0qWX9NEN
 1dS/TIjq6U3/kGnQtTxGRqirxa5UgU0UtdKVul/4waXx++MvkCSB3MPSXhKb9lOWNIKeAHGH
 2Shx7vBbQGDepXMIZ5B3t94dQ+PBBU=
IronPort-HdrOrdr: A9a23:GuZwW6GwK5uKdxjNpLqE2MeALOsnbusQ8zAXPidKOH5om6Oj+f
 xG8M536faWskdzZJhfo7G90cC7KBu2n6KdirN/AV7NZmXbUROTTL1K3M/F3yDqHTH4+6p20K
 dtdLU7NfjLZGIK6PoTJGKDYrEdKB7tytHNudvj
X-Talos-CUID: 9a23:FwavB2+ZuF0FZbuoiGyVv240GOsjeGXT9ibVLGGqKD5TSqWFFFDFrQ==
X-Talos-MUID: =?us-ascii?q?9a23=3A6UsemQ9jhNbakdA1vmFiGbSQf8lE2J+vVGw3rak?=
 =?us-ascii?q?Xh/uJOispMAiFnQ3iFw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,83,1794873600"; 
   d="scan'208";a="64896099"
Received: from aer-l-core-05.cisco.com ([144.254.74.206])
  by aer-iport-4.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 07 Dec 2026 06:52:29 +0000
Received: from sjc-ads-8099.cisco.com (sjc-ads-8099.cisco.com [171.68.208.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-05.cisco.com (Postfix) with ESMTPS id 55B5E18000230
	for <openembedded-devel@lists.openembedded.org>; Mon,  7 Dec 2026 06:52:29 +0000 (GMT)
Received: by sjc-ads-8099.cisco.com (Postfix, from userid 1887503)
	id 074E3CC1611; Sun,  6 Dec 2026 22:52:28 -0800 (PST)
From: "Devansh Patel -X (devanshp - E INFOCHIPS PRIVATE LIMITED at Cisco)" <devanshp@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][scarthgap][PATCH 1/8] hdf5: fix CVE-2026-19025
Date: Sun,  6 Dec 2026 22:52:20 -0800
Message-Id: <20261207065227.886355-1-devanshp@cisco.com>
X-Mailer: git-send-email 2.35.6
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-8099.cisco.com [171.68.208.137];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.68.208.137, sjc-ads-8099.cisco.com
X-Outbound-Node: aer-l-core-05.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 06:52:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134167
Content-Type: text/plain; charset="utf-8"

From: Devansh Patel <devanshp@cisco.com>

Backport the HDF Group fix in [1] for the CVE documented in [2].

Reject a stored chunk layout whose rank disagrees with the dataspace.

[1] https://github.com/HDFGroup/hdf5/commit/b7b85e7abf9aa9b1dd9693523defa35217684eb2
[2] https://www.cve.org/CVERecord?id=CVE-2026-19025

Signed-off-by: Devansh Patel <devanshp@cisco.com>
---
 .../hdf5/files/CVE-2026-19025.patch           | 115 ++++++++++++++++++
 meta-oe/recipes-support/hdf5/hdf5_1.14.4-3.bb |   1 +
 2 files changed, 116 insertions(+)
 create mode 100644 meta-oe/recipes-support/hdf5/files/CVE-2026-19025.patch

diff --git a/meta-oe/recipes-support/hdf5/files/CVE-2026-19025.patch b/meta-oe/recipes-support/hdf5/files/CVE-2026-19025.patch
new file mode 100644
index 0000000..eaadbed
--- /dev/null
+++ b/meta-oe/recipes-support/hdf5/files/CVE-2026-19025.patch
@@ -0,0 +1,115 @@
+From e9557adba8c05b612ee12ba0283e19fd38623ccb Mon Sep 17 00:00:00 2001
+From: Matt L <124107509+mattjala@users.noreply.github.com>
+Date: Fri, 28 Aug 2026 13:49:02 -0500
+Subject: [PATCH] Fix CVE-2026-19025 (Reject chunked datasets with mismatched
+ chunk/dspace rank at open time) (#6508)
+
+* Reject chunked datasets with mismatched chunk/dspace rank
+
+H5D__chunk_construct() validates that the chunk layout dimensionality
+matches the dataspace rank, but that runs only at dataset creation time.
+When an existing dataset is opened, H5D__chunk_init() didn't repeat the
+check, so a file whose stored chunk rank disagreed with its dataspace rank
+was accepted. During chunk I/O the memory-selection rank (from the
+dataspace) and the file-selection rank (chunk ndims - 1) then differ, which
+produces a zero stride that causes a divide-by-zero in
+H5S__hyper_iter_get_seq_list().
+
+H5D__chunk_init() now performs the same dimensionality check on open (the
+stored chunk rank includes the extra element-size dimension, so it must be
+exactly one greater than the dataspace rank) and rejects a mismatch with an
+error.
+
+Added test_chunk_dims_mismatch() as a regression test in test/dsets.c
+
+Fixes #6491
+
+* Fix typo
+
+Co-authored-by: Copilot Autofix powered by AI <175728472+Copilot@users.noreply.github.com>
+
+* Clarify element-vs-byte wording
+
+* Validate chunk/dataspace rank at layout decode time
+
+Move the stored-chunk-rank vs dataspace-rank consistency check out of
+H5D__chunk_init() and into H5O__layout_decode(), so a malformed chunked
+layout is rejected as the message is decoded (mirroring the fill/datatype
+size check in the fill message decode).
+
+* Update release_docs/CHANGELOG.md
+
+Co-authored-by: Larry Knox <lrknox@hdfgroup.org>
+
+* Update CHANGELOG
+
+* Pin format version bounds in bad chunk layout generator
+
+---------
+
+CVE: CVE-2026-19025
+Upstream-Status: Backport [https://github.com/HDFGroup/hdf5/commit/b7b85e7abf9aa9b1dd9693523defa35217684eb2]
+
+Backport Changes:
+- Omit the upstream binary regression fixture because Quilt's patch
+  backend rejects Git binary diffs during do_patch. Omit the dependent
+  test code, CMake registration, and fixture generator.
+- Omit the upstream changelog update.
+
+Co-authored-by: Copilot Autofix powered by AI <175728472+Copilot@users.noreply.github.com>
+Co-authored-by: Larry Knox <lrknox@hdfgroup.org>
+Signed-off-by: Devansh Patel <devanshp@cisco.com>
+---
+ src/H5Olayout.c | 32 ++++++++++++++++++++++++++++++++
+ 1 file changed, 32 insertions(+)
+
+diff --git a/src/H5Olayout.c b/src/H5Olayout.c
+index e5ffc38..1a38cd6 100644
+--- a/src/H5Olayout.c
++++ b/src/H5Olayout.c
+@@ -23,6 +23,7 @@
+ #include "H5FLprivate.h" /* Free Lists                               */
+ #include "H5MMprivate.h" /* Memory management                        */
+ #include "H5Opkg.h"      /* Object headers                           */
++#include "H5Sprivate.h"  /* Dataspaces                               */
+ 
+ /* Local macros */
+ 
+@@ -769,6 +770,37 @@ H5O__layout_decode(H5F_t *f, H5O_t H5_ATTR_UNUSED *open_oh, unsigned H5_ATTR_UNU
+         }
+     }
+ 
++    /* For a chunked layout, the stored dimensionality includes an extra
++     * element-size dimension, so it must be exactly one greater than the
++     * dataspace rank.  Validate that here
++     * to reject malformed files before the inconsistent
++     * ranks can cause problems during chunk I/O.
++     */
++    if (mesg->type == H5D_CHUNKED && open_oh != NULL) {
++        htri_t space_exists; /* Whether the dataspace message exists */
++
++        if ((space_exists = H5O_msg_exists_oh(open_oh, H5O_SDSPACE_ID)) < 0)
++            HGOTO_ERROR(H5E_OHDR, H5E_CANTGET, NULL, "can't check for dataspace message");
++        if (space_exists) {
++            H5S_extent_t *extent; /* Dataspace extent from the sibling message */
++            int           rank;   /* Dataspace rank */
++
++            if (NULL == (extent = (H5S_extent_t *)H5O_msg_read_oh(f, open_oh, H5O_SDSPACE_ID, NULL)))
++                HGOTO_ERROR(H5E_OHDR, H5E_CANTGET, NULL, "can't read dataspace message");
++
++            rank = H5S_extent_get_dims(extent, NULL, NULL);
++
++            /* Done with the sibling dataspace message */
++            H5O_msg_free(H5O_SDSPACE_ID, extent);
++
++            if (rank < 0)
++                HGOTO_ERROR(H5E_OHDR, H5E_CANTGET, NULL, "can't get dataspace rank");
++            if (mesg->u.chunk.ndims != (unsigned)rank + 1)
++                HGOTO_ERROR(H5E_OHDR, H5E_BADVALUE, NULL,
++                            "dimensionality of chunks doesn't match the dataspace");
++        }
++    }
++
+     /* Set return value */
+     ret_value = mesg;
+ 
diff --git a/meta-oe/recipes-support/hdf5/hdf5_1.14.4-3.bb b/meta-oe/recipes-support/hdf5/hdf5_1.14.4-3.bb
index 22e77bd..8e8ed26 100644
--- a/meta-oe/recipes-support/hdf5/hdf5_1.14.4-3.bb
+++ b/meta-oe/recipes-support/hdf5/hdf5_1.14.4-3.bb
@@ -35,6 +35,7 @@ SRC_URI = " \
     file://CVE-2026-17572.patch \
     file://CVE-2026-17573.patch \
     file://CVE-2026-17574.patch \
+    file://CVE-2026-19025.patch \
 "
 SRC_URI[sha256sum] = "019ac451d9e1cf89c0482ba2a06f07a46166caf23f60fea5ef3c37724a318e03"
 
-- 
2.35.6

