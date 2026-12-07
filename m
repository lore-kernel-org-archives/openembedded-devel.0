Received: from aer-iport-5.cisco.com (aer-iport-5.cisco.com [173.38.203.67])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11197.1796626353433227284
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 06 Dec 2026 22:52:34 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=f7Pr2n0X;
 spf=pass (domain: cisco.com, ip: 173.38.203.67, mailfrom: devanshp@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=4475; q=dns/txt;
  s=iport01; t=1796626354; x=1797835954;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=uyP4I/EtkDS2cU/fbFQOtYgxnstdh5x0zJ1LRvJ6dKI=;
  b=f7Pr2n0XcsKBfhwylRivyr/N+b70n2fmBod5yrr/MTnjW+ds7skOouox
   3gelj2rOhHvI4NseolQfXlV6UXi5XbxPAD2Ft1bOX3E4fB4dlBqATY+dD
   8ELZfqLvr8SLmgWEJKrHEsSSl//kQeD7bH4bRAYQDO5uxMeftEuiTU4NX
   c3Zgje1bAVEloEWNrVQK32nd/yrWD2BHJ2d41zp29sw8dZOAhcc5HZVe3
   19CtDErylqyUaaK6/ye3D/RUDVsjNZ9ukkD9/GnPnaA6smB66nSYErQoV
   lZU5BF4NwuRFO031XmdplML+nkeAPg5bkVPR+U9sxdNQDbqfacyZhNu4O
   w==;
X-CSE-ConnectionGUID: VA5IWrfVR4KKD78gpWn9kQ==
X-CSE-MsgGUID: uqKKI964T2GueN8WLbne7A==
X-IPAS-Result: =?us-ascii?q?A0BIAgBFVhZr/89K/pBaglmCV3VhQkmULIIhA4ETnReBf?=
 =?us-ascii?q?g8BAQEPRA0EAQGFBQKOJAImNAkOAQIEAwIDAQEBAQEBAQEBAQEBCgEBBQEBA?=
 =?us-ascii?q?QIBBwWBDhOGTw2QEgECAQMyARgBPRwDAQIvKyMIGYMCAYJ0AgERuXeCLIEBg?=
 =?us-ascii?q?wofAT8CQ1DbMwELFAGBOIVCiCddGAGEficbG4FygRWCdHaBBYFcAgIYiAwEg?=
 =?us-ascii?q?iJ6EoFUgQKMDwKBSIlySIEeA1ksAVUTDQoLBwWBaAM1EioVbjIdgSM7F4EHG?=
 =?us-ascii?q?wYFgRyBHoESgQNbgSsmXiGBBoF2AoJRggACAUZBDgdFUwklQxJHJCIIEgkBE?=
 =?us-ascii?q?xosCoEaNTwJJj8VDGcLGgVhCAINDHI5EDAcJC8FFyY8GweBDCcdGxcOAigGF?=
 =?us-ascii?q?SELgQsaBQdmGA1IESw3FRkEPm4HlRp4gicBgQ0BK1A1gTgLoziCIaERCiiDe?=
 =?us-ascii?q?4wllTsaM4QElBqSVQuYfYJZizKWEkKEa4FoPIFZcBU7gmcJShkPji4LC4Ngh?=
 =?us-ascii?q?RPJSCQ1AgkyAQEHAgcOAwuBaJACLYFRAQE?=
IronPort-Data: A9a23:nICHTKCP+dyuBhVW/37iw5YqxClBgxIJ4kV8jS/XYbTApDgh1zICy
 WJMUG2FPqyOZjajKYwkat+xpxlTuJeHyIA3OVdlrnsFo1CmBibm6XV1Cm+qYkt+++WaFBoPA
 /02M4eGcYZsCC+G+39BC5C5xVFkz6aEW7HgP+DNPyF1VGdMRTwo4f5Zs7ZRbrVA357jUmthh
 fuo+5eBYQX9hGYtWo4pw/vrRC1H7ayaVAww5jTSVdgT1HfCmn8cCo4oJK3ZBxPQXolOE+emc
 P3Ixbe/83mx109F5gSNy+uTnuUiG9Y+DCDW4pZkc/HKbitq+kTe5p0G2M80Mi+7vdkmc+dZk
 72hvbToIesg0zaldO41C3G0GAkmVUFKFSOuzXWX6aSuI0P6n3TE/dwzLX4sM7MipsVULT4e+
 uQnLmEOV0XW7w626OrTpuhEj8k5ac2uN4QFtzQ4k3fSDO0tRtbIRKCiCd1whWtswJoTQbCBO
 4xDMWUHgBfoO3WjPn8bBYw3mvyonlH0ciZTrxSeoq9fD237klYqj+SxYYe9ltqiWNx2vWfJ+
 D76pUvkDzdKC/iVzzfa2yf57gPItWahMG4IL5W/7vNsjViZy2AfBRFTWValrP2Rjk+lR8kZL
 FQZ/Ccrp6U++EGnCN7nUHWFTGWstxMGHt4VGOog5UTVlOzf4h2SAS4PSTsphMEaifLajAcCj
 jeh9+4FzxQ12FFJYRpxLoupkA4=
IronPort-HdrOrdr: A9a23:EB10za7Y3tyTRFp3dAPXwOTXdLJyesId70hD6qkXc20wTiX2ra
 6TdZgguCMczQxhO03I+urwXZVoP0m8yXcd2+B4Vt2ftUvdyQmVxepZgrcKrQeNJ8SHzI5g/J
 YlVbRiA9vtClU/p8P77A6kV+sE+rC8gceVbSO09QYVcemsAJsQiTtENg==
X-Talos-CUID: 9a23:xFCIM2HMjo7N+Z6HqmJZ3RM1JdorTEeB71T8fB+3EVlvGb6sHAo=
X-Talos-MUID: =?us-ascii?q?9a23=3AnR1+/g0WIfFijU/04NdL6FGQbTUj/r2NK2Fcz8k?=
 =?us-ascii?q?64eaZOAogBBOXijnoa9py?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,83,1794873600"; 
   d="scan'208";a="62374495"
Received: from aer-l-core-06.cisco.com ([144.254.74.207])
  by aer-iport-5.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 07 Dec 2026 06:52:31 +0000
Received: from sjc-ads-8099.cisco.com (sjc-ads-8099.cisco.com [171.68.208.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-06.cisco.com (Postfix) with ESMTPS id EBF28180001C6
	for <openembedded-devel@lists.openembedded.org>; Mon,  7 Dec 2026 06:52:30 +0000 (GMT)
Received: by sjc-ads-8099.cisco.com (Postfix, from userid 1887503)
	id 1FD31CBF234; Sun,  6 Dec 2026 22:52:28 -0800 (PST)
From: "Devansh Patel -X (devanshp - E INFOCHIPS PRIVATE LIMITED at Cisco)" <devanshp@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][scarthgap][PATCH 7/8] hdf5: fix CVE-2026-120757
Date: Sun,  6 Dec 2026 22:52:26 -0800
Message-Id: <20261207065227.886355-7-devanshp@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261207065227.886355-1-devanshp@cisco.com>
References: <20261207065227.886355-1-devanshp@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-8099.cisco.com [171.68.208.137];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.68.208.137, sjc-ads-8099.cisco.com
X-Outbound-Node: aer-l-core-06.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 06:52:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134171
Content-Type: text/plain; charset="utf-8"

From: Devansh Patel <devanshp@cisco.com>

Backport the HDF Group fix in [1] for the CVE documented in [2].

Validate the external-link data length and string terminators
before reading the target file name and object path.

[1] https://github.com/HDFGroup/hdf5/commit/8117f4c75fdfb5e759ad73ce62d7ef4584130acd
[2] https://www.cve.org/CVERecord?id=CVE-2026-120757

Signed-off-by: Devansh Patel <devanshp@cisco.com>
---
 .../hdf5/files/CVE-2026-120757.patch          | 63 +++++++++++++++++++
 meta-oe/recipes-support/hdf5/hdf5_1.14.4-3.bb |  1 +
 2 files changed, 64 insertions(+)
 create mode 100644 meta-oe/recipes-support/hdf5/files/CVE-2026-120757.patch

diff --git a/meta-oe/recipes-support/hdf5/files/CVE-2026-120757.patch b/meta-oe/recipes-support/hdf5/files/CVE-2026-120757.patch
new file mode 100644
index 0000000..c5bdb6d
--- /dev/null
+++ b/meta-oe/recipes-support/hdf5/files/CVE-2026-120757.patch
@@ -0,0 +1,63 @@
+From f6677cd1201b9023150f6d961f574303dc3b037f Mon Sep 17 00:00:00 2001
+From: Nayyar <nayyar@bugqore.com>
+Date: Thu, 8 Oct 2026 18:57:14 +0530
+Subject: [PATCH] reject malformed external link data in H5L__extern_traverse
+ (#6708)
+
+* validate external link data before parsing in traversal
+
+CVE: CVE-2026-120757
+Upstream-Status: Backport [https://github.com/HDFGroup/hdf5/commit/8117f4c75fdfb5e759ad73ce62d7ef4584130acd]
+
+Backport Changes:
+- Omit the upstream external-link regression test in test/links.c and
+  the changelog update. Backport the library-side parser fix.
+
+Signed-off-by: Devansh Patel <devanshp@cisco.com>
+---
+ src/H5Lexternal.c | 18 ++++++++++++++++--
+ 1 file changed, 16 insertions(+), 2 deletions(-)
+
+diff --git a/src/H5Lexternal.c b/src/H5Lexternal.c
+index 89484ea..2d41eb2 100644
+--- a/src/H5Lexternal.c
++++ b/src/H5Lexternal.c
+@@ -93,7 +93,7 @@ static const H5L_class_t H5L_EXTERN_LINK_CLASS[1] = {{
+  */
+ static hid_t
+ H5L__extern_traverse(const char H5_ATTR_UNUSED *link_name, hid_t cur_group, const void *_udata,
+-                     size_t H5_ATTR_UNUSED udata_size, hid_t lapl_id, hid_t H5_ATTR_UNUSED dxpl_id)
++                     size_t udata_size, hid_t lapl_id, hid_t H5_ATTR_UNUSED dxpl_id)
+ {
+     H5P_genplist_t    *plist;                              /* Property list pointer */
+     H5G_loc_t          root_loc;                           /* Location of root group in external file */
+@@ -121,6 +121,18 @@ H5L__extern_traverse(const char H5_ATTR_UNUSED *link_name, hid_t cur_group, cons
+     /* Sanity checks */
+     assert(p);
+ 
++    /* The udata holds a version/flags byte followed by two NULL-terminated
++     * strings (file name and object path).  The strings are located below with
++     * strlen(), so validate the buffer against udata_size first: it must have
++     * room for both strings and end on a NULL terminator.  A malformed link
++     * from a corrupted file would otherwise read past the udata buffer.  This
++     * matches the checks in H5Lunpack_elink_val().
++     */
++    if (udata_size <= 2)
++        HGOTO_ERROR(H5E_LINK, H5E_CANTDECODE, H5I_INVALID_HID, "external link data too small");
++    if (p[udata_size - 1] != '\0')
++        HGOTO_ERROR(H5E_LINK, H5E_CANTDECODE, H5I_INVALID_HID, "external link data is not NULL-terminated");
++
+     /* Check external link version & flags */
+     if (((*p >> 4) & 0x0F) > H5L_EXT_VERSION)
+         HGOTO_ERROR(H5E_LINK, H5E_CANTDECODE, H5I_INVALID_HID, "bad version number for external link");
+@@ -131,7 +143,9 @@ H5L__extern_traverse(const char H5_ATTR_UNUSED *link_name, hid_t cur_group, cons
+     /* Gather some information from the external link's user data */
+     file_name = (const char *)p;
+     fname_len = strlen(file_name);
+-    obj_name  = (const char *)p + fname_len + 1;
++    if ((fname_len + 1) >= (udata_size - 1))
++        HGOTO_ERROR(H5E_LINK, H5E_CANTDECODE, H5I_INVALID_HID, "external link data has no object path");
++    obj_name = (const char *)p + fname_len + 1;
+ 
+     /* Get the plist structure */
+     if (NULL == (plist = H5P_object_verify(lapl_id, H5P_LINK_ACCESS)))
diff --git a/meta-oe/recipes-support/hdf5/hdf5_1.14.4-3.bb b/meta-oe/recipes-support/hdf5/hdf5_1.14.4-3.bb
index f967d14..dd65163 100644
--- a/meta-oe/recipes-support/hdf5/hdf5_1.14.4-3.bb
+++ b/meta-oe/recipes-support/hdf5/hdf5_1.14.4-3.bb
@@ -40,6 +40,7 @@ SRC_URI = " \
     file://CVE-2026-19023_CVE-2026-19024.patch \
     file://CVE-2026-120689.patch \
     file://CVE-2026-120754_CVE-2026-120755.patch \
+    file://CVE-2026-120757.patch \
 "
 SRC_URI[sha256sum] = "019ac451d9e1cf89c0482ba2a06f07a46166caf23f60fea5ef3c37724a318e03"
 
-- 
2.35.6

