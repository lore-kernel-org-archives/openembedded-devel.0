Received: from aer-iport-8.cisco.com (aer-iport-8.cisco.com [173.38.203.70])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11194.1796626351758920080
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 06 Dec 2026 22:52:32 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=V24fzNlE;
 spf=pass (domain: cisco.com, ip: 173.38.203.70, mailfrom: devanshp@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=8173; q=dns/txt;
  s=iport01; t=1796626351; x=1797835951;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=IF92csGOsXXZPHzmYsLAC4kHsuRA9o2Ml0J8f7nX6rY=;
  b=V24fzNlEonHZgu6iH3Y9po9Inc0QZRKqDeW+Bf3sJN1dUs7YL/WUNmkQ
   yYEx125nhBYXipaWopLvrKyJciqkjT2AOwO0Kuu+GbdMcShYIzd9m9zR+
   CDhxkvJR8zXkAc7oa0x/oWr70b36MDqD92fB/bDj2DQWywcQIbfSQoZex
   0qls/m2wh4Qhq3kFGWZBGsHA6AaGpclz+bMDf5TpzD+PntxPlEInCWz2a
   rv0+ydZGW67HNEEEQP1eciSSsBPkdLqJ8UwBEafhscE+CUCjQLpM1sEHX
   XnGTXQFDlXAuaXVTMoWOWdbbFbtEtJZZcTzZ/MKjyZLPQJbTm/GZX0q5L
   Q==;
X-CSE-ConnectionGUID: d7V5RsRgTYGgkKnORJdHvg==
X-CSE-MsgGUID: llGlTy/STjmhal4k5/G2sA==
X-IPAS-Result: =?us-ascii?q?A0BIAgBFVhZr/9NK/pBaglmCV3VhQkmULIIhA54qgX4PA?=
 =?us-ascii?q?QEBD0QNBAEBhQUCjiQCJjQJDgECBAMCAwEBAQEBAQEBAQEBAQoBAQUBAQECA?=
 =?us-ascii?q?QcFgQ4Thk8NkBIBAgEDJwsBGAE9HAMBAi8rIwgZgwIBgjoDNwIBEbl3gXkzg?=
 =?us-ascii?q?QGDCh8BPwJDUNhMGoJNAQsUAYE4hUKIJ10YAYR+JxsbgXKBFYNqgQWBXAICG?=
 =?us-ascii?q?IgMBIINFXoSgVSDIIlxAoFIiXJIgR4DWSwBVRMNCgsHBYFoAzUSKhVuMh2BI?=
 =?us-ascii?q?zsXgQcbBgWBHIEegRKBA1uBKyZeIYEGgXYCglGCAAIBRkEOB0VTCSVDEkckI?=
 =?us-ascii?q?ggSCQETGiwKgRo1PAkmPxUMZwsaBWEIAg0McjkQMBwkLwUXJjwbB4EMJx0bF?=
 =?us-ascii?q?w4CKAYVIQuBCxoFB2YYDUgRLDcVGQQ+bgeVGniCFQsHATxRASsFgRs0ARhOA?=
 =?us-ascii?q?iIHknQRkjaBNZ9cCiiDe4wllTsaM4VbpRgLmH2OC5VraYRrgWg8gVlwFYMiC?=
 =?us-ascii?q?QpAGQ+OLgsLg2CEB4EMyUgkNQIJMgEBBwIHDgMLgWiRIGABAQ?=
IronPort-Data: A9a23:3HY76q33BSS0Bq6N/PbD5YRwkn2cJEfYwER7XKvMYLTBsI5bpzwPn
 WtOCG2BMv+MM2Knfdsnaojkp0wB65/SyoVjGQJo3Hw8FHgiRegpqji6wuYcGwvIc6UvmWo+t
 512huHodZ5yEzmE4Ef3b9ANlFEkvYmQXL3wFeXYDS54QA5gWU8JhAlq8wIDqtYAbeORXUXX6
 Lsen+WFYAX7gmQsbTpNg06+gEoHUMra6WtwUmMWPZinjHeG/1EJAZQWI72GLneQauF8Au6gS
 u/f+6qy92Xf8g1FIovNfmHTKxBirhb6ZGBiu1IOM0SQqkEqSh8ajs7XAMEhhXJ/0F1lqTzeJ
 OJl7vRcQS9xVkHFdX90vxNwS0mSNoUekFPLzOTWXcG7lyX7n3XQL/pGAB4IYLcDwOlLME5B9
 t8eDwovYjCdiLfjqF67YrEEasULJcTxeYdasXZ6wHSAVbAtQIvIROPB4towMDUY35wSW6yDO
 4xGNXw1NU2ojx5nYj/7DLoykfmhgGL/axVTqUmeouw85G27IAlZjuK2YYeFIIHiqcN9mkK3o
 l7XuF/FABQaPdjDymfC3Si3r7qa9c/8cMdIfFGizdZtmFCVy2kZBREaWFf+rfSnh0qWX9NEN
 1dS/TIjq6U3/kGnQtTxGRqirxa5UgU0UtdKVul/4waXx++Nu0CSB3MPSXhKb9lOWNIKeAHGH
 2Shx7vBbQGDepXMIZ5B3t94dQ+PBBU=
IronPort-HdrOrdr: A9a23:/UDYBaOhZEqR0MBcTu2jsMiBIKoaSvp037BN7TEUdfU7SKKlfq
 yV8cjzkCWE6wr5O0tQ/OxoRpPgfZq0z/cciuMs1PWZLWvbUQCTQ72Kg7GP/9SZIU3D398Y87
 t8eK5jD9C1J117gcHmpDScKb8bsb66GGTCv5am85+rJjsaDZ1d0w==
X-Talos-CUID: 9a23:zX6J72BOTG313n76EyU4yhMuAfoqTkzyw3TzJWiCK2pJVrLAHA==
X-Talos-MUID: 9a23:SwKIfQmcyNi6uPu0+v0udnpmMOhs37XpM3wPlJUPv5WHaGtfYSy02WE=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,83,1794873600"; 
   d="scan'208";a="62395825"
Received: from aer-l-core-10.cisco.com ([144.254.74.211])
  by aer-iport-8.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 07 Dec 2026 06:52:29 +0000
Received: from sjc-ads-8099.cisco.com (sjc-ads-8099.cisco.com [171.68.208.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-10.cisco.com (Postfix) with ESMTPS id 60D52180001F9
	for <openembedded-devel@lists.openembedded.org>; Mon,  7 Dec 2026 06:52:29 +0000 (GMT)
Received: by sjc-ads-8099.cisco.com (Postfix, from userid 1887503)
	id 13FB9CBF203; Sun,  6 Dec 2026 22:52:28 -0800 (PST)
From: "Devansh Patel -X (devanshp - E INFOCHIPS PRIVATE LIMITED at Cisco)" <devanshp@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][scarthgap][PATCH 4/8] hdf5: fix CVE-2026-120689
Date: Sun,  6 Dec 2026 22:52:23 -0800
Message-Id: <20261207065227.886355-4-devanshp@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261207065227.886355-1-devanshp@cisco.com>
References: <20261207065227.886355-1-devanshp@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-8099.cisco.com [171.68.208.137];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.68.208.137, sjc-ads-8099.cisco.com
X-Outbound-Node: aer-l-core-10.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 06:52:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134165
Content-Type: text/plain; charset="utf-8"

From: Devansh Patel <devanshp@cisco.com>

Backport the HDF Group fix in [1] for the CVE documented in [2].

Verify the expected child level when iterating a cached B-tree
node. Carry the expected-level plumbing needed by 1.14.4-3.

Initialize the expected level in the debug and verifier cache callers.
The level field and sentinel come from CVE-2025-6857.patch.

[1] https://github.com/HDFGroup/hdf5/commit/5933130b610c7bd6e66fe93c2798b97e3f3188c8
[2] https://www.cve.org/CVERecord?id=CVE-2026-120689
[3] https://github.com/HDFGroup/hdf5/commit/5bdd379a645c1a372ab0bd2e208a1cf960f25acc

Signed-off-by: Devansh Patel <devanshp@cisco.com>
---
 .../hdf5/files/CVE-2026-120689.patch          | 136 ++++++++++++++++++
 meta-oe/recipes-support/hdf5/hdf5_1.14.4-3.bb |   1 +
 2 files changed, 137 insertions(+)
 create mode 100644 meta-oe/recipes-support/hdf5/files/CVE-2026-120689.patch

diff --git a/meta-oe/recipes-support/hdf5/files/CVE-2026-120689.patch b/meta-oe/recipes-support/hdf5/files/CVE-2026-120689.patch
new file mode 100644
index 0000000..eec1d54
--- /dev/null
+++ b/meta-oe/recipes-support/hdf5/files/CVE-2026-120689.patch
@@ -0,0 +1,136 @@
+From 679f4455fb429dec38b9dbe794da7e84c7d85b18 Mon Sep 17 00:00:00 2001
+From: PGZXB <420254146@qq.com>
+Date: Fri, 9 Oct 2026 02:52:55 +0800
+Subject: [PATCH] Fix StackOverflow when calling `H5Gget_info` (#6685)
+
+Verify B-tree node level when an expected level value is provided
+
+CVE: CVE-2026-120689
+Upstream-Status: Backport [https://github.com/HDFGroup/hdf5/commit/5933130b610c7bd6e66fe93c2798b97e3f3188c8]
+
+Backport Changes:
+- The primary fix fails to compile because exp_level is undeclared.
+  Folded the iterator plumbing and cache-level checks from upstream
+  5bdd379a645c1a372ab0bd2e208a1cf960f25acc. The expected-level field and
+  sentinel come from CVE-2025-6857.patch.
+- Omitted release_docs/CHANGELOG.md.
+- Initialize the expected level in the debug and verifier cache callers.
+  Pass the known level for queued child nodes.
+
+Signed-off-by: Devansh Patel <devanshp@cisco.com>
+---
+ src/H5B.c      | 25 ++++++++++++++++++++-----
+ src/H5Bcache.c |  5 +++++
+ src/H5Bdbg.c   |  3 +++
+ 3 files changed, 28 insertions(+), 5 deletions(-)
+
+diff --git a/src/H5B.c b/src/H5B.c
+index 4efa679..50971be 100644
+--- a/src/H5B.c
++++ b/src/H5B.c
+@@ -1104,7 +1104,8 @@ done:
+  *-------------------------------------------------------------------------
+  */
+ static herr_t
+-H5B__iterate_helper(H5F_t *f, const H5B_class_t *type, haddr_t addr, H5B_operator_t op, void *udata)
++H5B__iterate_helper(H5F_t *f, const H5B_class_t *type, haddr_t addr, int exp_level, H5B_operator_t op,
++                    void *udata)
+ {
+     H5B_t         *bt = NULL;                /* Pointer to current B-tree node */
+     H5UC_t        *rc_shared;                /* Ref-counted shared info */
+@@ -1134,14 +1135,28 @@ H5B__iterate_helper(H5F_t *f, const H5B_class_t *type, haddr_t addr, H5B_operato
+     cache_udata.f         = f;
+     cache_udata.type      = type;
+     cache_udata.rc_shared = rc_shared;
+-    cache_udata.exp_level = H5B_UNKNOWN_NODELEVEL;
++    cache_udata.exp_level = exp_level;
+     if (NULL == (bt = (H5B_t *)H5AC_protect(f, H5AC_BT, addr, &cache_udata, H5AC__READ_ONLY_FLAG)))
+         HGOTO_ERROR(H5E_BTREE, H5E_CANTPROTECT, H5_ITER_ERROR, "unable to load B-tree node");
+ 
++    /* Check for a corrupted B-tree node.  If the caller has told us what
++     * level to expect, verify that the node we just protected actually has
++     * that level.  This check must be performed here rather than relying
++     * solely on the equivalent check in H5B__cache_deserialize, because
++     * that deserialize callback only runs when a node is first loaded into
++     * the metadata cache.  A corrupted B-tree whose child pointer revisits
++     * a node that is already cached (e.g. a node that points to itself)
++     * bypasses the deserialize callback entirely, so without this check the
++     * recursion below would never terminate and would overflow the stack.
++     */
++    if (exp_level != H5B_UNKNOWN_NODELEVEL && bt->level != (unsigned)exp_level)
++        HGOTO_ERROR(H5E_BTREE, H5E_BADVALUE, H5_ITER_ERROR,
++                    "B-tree node level is not as expected, possibly corrupted");
++
+     /* Iterate over node's children */
+     for (u = 0; u < bt->nchildren && ret_value == H5_ITER_CONT; u++) {
+         if (bt->level > 0)
+-            ret_value = H5B__iterate_helper(f, type, bt->child[u], op, udata);
++            ret_value = H5B__iterate_helper(f, type, bt->child[u], (int)(bt->level - 1), op, udata);
+         else
+             ret_value = (*op)(f, H5B_NKEY(bt, shared, u), bt->child[u], H5B_NKEY(bt, shared, u + 1), udata);
+         if (ret_value < 0)
+@@ -1182,7 +1197,7 @@ H5B_iterate(H5F_t *f, const H5B_class_t *type, haddr_t addr, H5B_operator_t op,
+     assert(udata);
+ 
+     /* Iterate over the B-tree records */
+-    if ((ret_value = H5B__iterate_helper(f, type, addr, op, udata)) < 0)
++    if ((ret_value = H5B__iterate_helper(f, type, addr, H5B_UNKNOWN_NODELEVEL, op, udata)) < 0)
+         HERROR(H5E_BTREE, H5E_BADITER, "B-tree iteration failed");
+ 
+     FUNC_LEAVE_NOAPI(ret_value)
+@@ -1938,7 +1953,7 @@ H5B_get_info(H5F_t *f, const H5B_class_t *type, haddr_t addr, H5B_info_t *bt_inf
+     /* Iterate over the B-tree records, making any "leaf" callbacks */
+     /* (Only if operator defined) */
+     if (op)
+-        if ((ret_value = H5B__iterate_helper(f, type, addr, op, udata)) < 0)
++        if ((ret_value = H5B__iterate_helper(f, type, addr, H5B_UNKNOWN_NODELEVEL, op, udata)) < 0)
+             HERROR(H5E_BTREE, H5E_BADITER, "B-tree iteration failed");
+ 
+ done:
+diff --git a/src/H5Bcache.c b/src/H5Bcache.c
+index 0079120..af1e194 100644
+--- a/src/H5Bcache.c
++++ b/src/H5Bcache.c
+@@ -170,6 +170,11 @@ H5B__cache_deserialize(const void *_image, size_t len, void *_udata, bool H5_ATT
+         HGOTO_ERROR(H5E_BTREE, H5E_CANTLOAD, NULL, "incorrect B-tree node type");
+     bt->level = *image++;
+ 
++    /* Check in case of level is corrupted, if expected level is known */
++    if (udata->exp_level != H5B_UNKNOWN_NODELEVEL)
++        if (bt->level != (unsigned)udata->exp_level)
++            HGOTO_ERROR(H5E_BTREE, H5E_BADVALUE, NULL, "level is not as expected, possibly corrupted");
++
+     /* Entries used */
+     if (H5_IS_BUFFER_OVERFLOW(image, 2, p_end))
+         HGOTO_ERROR(H5E_BTREE, H5E_OVERFLOW, NULL, "ran off end of input buffer while decoding");
+diff --git a/src/H5Bdbg.c b/src/H5Bdbg.c
+index 6bbda05..c71098a 100644
+--- a/src/H5Bdbg.c
++++ b/src/H5Bdbg.c
+@@ -76,6 +76,7 @@ H5B_debug(H5F_t *f, haddr_t addr, FILE *stream, int indent, int fwidth, const H5
+     cache_udata.f         = f;
+     cache_udata.type      = type;
+     cache_udata.rc_shared = rc_shared;
++    cache_udata.exp_level = H5B_UNKNOWN_NODELEVEL;
+     if (NULL == (bt = (H5B_t *)H5AC_protect(f, H5AC_BT, addr, &cache_udata, H5AC__READ_ONLY_FLAG)))
+         HGOTO_ERROR(H5E_BTREE, H5E_CANTPROTECT, FAIL, "unable to load B-tree node");
+ 
+@@ -163,6 +164,7 @@ H5B__verify_structure(H5F_t *f, haddr_t addr, const H5B_class_t *type, void *uda
+     cache_udata.f         = f;
+     cache_udata.type      = type;
+     cache_udata.rc_shared = rc_shared;
++    cache_udata.exp_level = H5B_UNKNOWN_NODELEVEL;
+ 
+     if (NULL == (bt = (H5B_t *)H5AC_protect(f, H5AC_BT, addr, &cache_udata, H5AC__READ_ONLY_FLAG)))
+         HGOTO_ERROR(H5E_BTREE, H5E_CANTPROTECT, FAIL, "can't protect B-tree node");
+@@ -188,6 +190,7 @@ H5B__verify_structure(H5F_t *f, haddr_t addr, const H5B_class_t *type, void *uda
+      * test.
+      */
+     while (cur) {
++        cache_udata.exp_level = (int)cur->level;
+         if (NULL == (bt = (H5B_t *)H5AC_protect(f, H5AC_BT, cur->addr, &cache_udata, H5AC__READ_ONLY_FLAG)))
+             HGOTO_ERROR(H5E_BTREE, H5E_CANTPROTECT, FAIL, "can't protect B-tree node");
+ 
+-- 
+2.35.6
+
diff --git a/meta-oe/recipes-support/hdf5/hdf5_1.14.4-3.bb b/meta-oe/recipes-support/hdf5/hdf5_1.14.4-3.bb
index 90d1aac..e622ec0 100644
--- a/meta-oe/recipes-support/hdf5/hdf5_1.14.4-3.bb
+++ b/meta-oe/recipes-support/hdf5/hdf5_1.14.4-3.bb
@@ -38,6 +38,7 @@ SRC_URI = " \
     file://CVE-2026-19025.patch \
     file://CVE-2026-19026_CVE-2026-19027_CVE-2026-19028.patch \
     file://CVE-2026-19023_CVE-2026-19024.patch \
+    file://CVE-2026-120689.patch \
 "
 SRC_URI[sha256sum] = "019ac451d9e1cf89c0482ba2a06f07a46166caf23f60fea5ef3c37724a318e03"
 
-- 
2.35.6

