Received: from aer-iport-2.cisco.com (aer-iport-2.cisco.com [173.38.203.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11196.1796626353252114981
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 06 Dec 2026 22:52:33 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=ecOvw6+j;
 spf=pass (domain: cisco.com, ip: 173.38.203.52, mailfrom: devanshp@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=9279; q=dns/txt;
  s=iport01; t=1796626353; x=1797835953;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=8qEMMlzuQSM76bSHutdsR9u4OudAzVQ++boeuxV8E7w=;
  b=ecOvw6+jIVKJSF+1+0HQ7DexD/2KSVWeknNEyjZKo04GT6R6v/tYwj8u
   3i7jmJVctsONwz+ONr9g2z02PsKCQz6RIH+jPBQRpGaI9OOkNXK0pXAhF
   xD44PQuocR93TU7KyKs/3hMIaVLaljFhFG8pwbzGQVO+HjBiDNZdW5nCk
   XsV9bECt6VNOzHN3qvFV2cBLWfmbibnygknAejCf2oybG4tAPPyxYAN+L
   mprqHipj0qAPfcT3wvMtOItswE9rC24OqLKAdS9XuFGmH93RRmeMjXsZw
   Bwa+4JI7nzoaClfG/V9/iHr0PrHx/WcQ9U8B2++9b/2Z4/ifZRUwsETSX
   g==;
X-CSE-ConnectionGUID: QIPMc5I5Qt6+Ky38+TPdmw==
X-CSE-MsgGUID: Ue2YPMkWRTSSjqXJFJWj0A==
X-IPAS-Result: =?us-ascii?q?A0BJAgBFVhZr/9FK/pBaglmCV3VhQkmULIIhA4ETkD6MW?=
 =?us-ascii?q?YF+DwEBAQ9EDQQBAYUFAo4kAiY0CQ4BAgQDAgMBAQEBAQEBAQEBAQEKAQEFA?=
 =?us-ascii?q?QEBAgEHBYEOE4ZPDZASAQIBAycLARgBPRwDAQIvKyMIGYMCAYJ0AgERuXeBe?=
 =?us-ascii?q?TOBAYMKHwE/AkNQ2zMBCxQBgTiFQognXRgBhH4nGxuBcoEVgnR2gQWBXAICG?=
 =?us-ascii?q?IgMBIIiehKBVIECjA8CgUiJckiBHgNZLAFVEw0KCwcFgWgDNRIqFW4yHYEjO?=
 =?us-ascii?q?xeBBxsGBYEcgR6BEoEDW4ErJl4hgQaBdgKCUYIAAgFGQQ4HRVMJJUMSRyQiC?=
 =?us-ascii?q?BIJARMaLAqBGjU8CSY/FQxnCxoFYQgCDQxyORAwHCQvBRcmPBsHgQwnHRsXD?=
 =?us-ascii?q?gIoBhUhC4ELGgUHZhgNSBEsNxUZBD5uB5UaeIIgB3sTASsgAl0hFFsuDRQck?=
 =?us-ascii?q?mAIkB6CIYE1n1wKKIN7jCWPQ4V4GjOEBIFXkkOSVQuYfYJZizKVbAtdhGuBa?=
 =?us-ascii?q?DyBWXAVO4JnCQpAGQ+OKwMLC4NghAeBDMlIJDUCCTIBAQcCBw4DC4FokgABA?=
 =?us-ascii?q?Q?=
IronPort-Data: A9a23:u/5ANqgP9w3DtUJ0z9/hVVZ7X161NxEKZh0ujC45NGQN5FlHY01je
 htvUTzSOPqPNGL3ct9zOojn/E9XvcCHz4VnTAJkris0Qi5jpJueD7x1DKtf0wB+jyHnZBg6h
 ynLQoCYdKjYdleF+FHwdOCn/SMhvU2xbuKUIPbePSxsThNTRi4kiBZy88Y0mYcAbeKRW2thg
 vus5ZeOULOZ82QsaDxNsfrc8EoHUMna4Vv0gHRvPZing3eG/5UlJMp3Db28KXL+Xr5VEoaSL
 87fzKu093/u5BwkDNWoiN7TKiXmlZaLYGBiIlIPM0STqkAqSh4ai87XB9JAAatjsAhlqvgqo
 Dl7WTNcfi9yVkHEsLx1vxC1iEiSN4UekFPMCSDXXcB+UyQqflO0q8iCAn3aMqUh295SCjxvq
 MUEdnMuf0vTxN6OzLekH7wEasQLdKEHPasWt2slyXTSCuwrBMiTBa7L/tRfmjw3g6iiH96HO
 5ZfM2czKkucJUcXaz/7C7pm9AusrnXybTRes1KNjaE2+GPUigd21dABNfKLJo3VGZ4Mwy50o
 Er78j7IOjQZC+aj8gGH60KOqM3wn3vSDdd6+LqQs6QCbEeo7msLBRsbUFG2rfW0hguyVsxSL
 2QQ+zEytu417EGtQ9z3UhG0rXLCuQQTM+e8CMUz5RvIzu/f5ByUQzBUCDVAc9ch8sQxQFTGy
 2O0oj8gPhQ32JX9dJ5X3u78Qe+aUcTNEVI/WA==
IronPort-HdrOrdr: A9a23:SebwHqjCf/SGsJkReroeRyjhGHBQXvYji2hC6mlwRA09TyX+rb
 HLoB1173HJYVoqNU3I3OrwW5VoIkmskKKdn7NxAV7KZmCP0wGVxcNZnOnfKlbbdBEWmNQw6U
 4ZSchDIey1K0RmhsDn5wT9OdMhzN6btJ2Mv47lvhBQpcUAUdAY0++/YTzrdHFLeA==
X-Talos-CUID: 9a23:83CT9GD6bSTARzj6ExBGzGsfR+F4S2GDj1TBeB/7NV5lTaLAHA==
X-Talos-MUID: =?us-ascii?q?9a23=3ABzTrigy5YEAr9lE/KKmg0u7ho8WaqJmjUnE1tJY?=
 =?us-ascii?q?5gfW/Di5pCxWzrgu1GqZyfw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,83,1794873600"; 
   d="scan'208";a="64974315"
Received: from aer-l-core-08.cisco.com ([144.254.74.209])
  by aer-iport-2.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 07 Dec 2026 06:52:29 +0000
Received: from sjc-ads-8099.cisco.com (sjc-ads-8099.cisco.com [171.68.208.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-08.cisco.com (Postfix) with ESMTPS id 5C4551800018D
	for <openembedded-devel@lists.openembedded.org>; Mon,  7 Dec 2026 06:52:29 +0000 (GMT)
Received: by sjc-ads-8099.cisco.com (Postfix, from userid 1887503)
	id 0EDFBCBF202; Sun,  6 Dec 2026 22:52:28 -0800 (PST)
From: "Devansh Patel -X (devanshp - E INFOCHIPS PRIVATE LIMITED at Cisco)" <devanshp@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][scarthgap][PATCH 3/8] hdf5: fix CVE-2026-19023 and CVE-2026-19024
Date: Sun,  6 Dec 2026 22:52:22 -0800
Message-Id: <20261207065227.886355-3-devanshp@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261207065227.886355-1-devanshp@cisco.com>
References: <20261207065227.886355-1-devanshp@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-8099.cisco.com [171.68.208.137];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.68.208.137, sjc-ads-8099.cisco.com
X-Outbound-Node: aer-l-core-08.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 06:52:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134168
Content-Type: text/plain; charset="utf-8"

From: Devansh Patel <devanshp@cisco.com>

Backport the HDF Group fix in [1] for the CVEs documented in [2] and
[3].

Keep the upstream binary string and fill-value fixes together.
Use the correct variable-length string stride and return an error
for fill values missing a datatype.

[1] https://github.com/HDFGroup/hdf5/commit/cfcd7fe7421cc94e0527d043f2d1b271986e7b09
[2] https://www.cve.org/CVERecord?id=CVE-2026-19023
[3] https://www.cve.org/CVERecord?id=CVE-2026-19024

Signed-off-by: Devansh Patel <devanshp@cisco.com>
---
 .../files/CVE-2026-19023_CVE-2026-19024.patch | 181 ++++++++++++++++++
 meta-oe/recipes-support/hdf5/hdf5_1.14.4-3.bb |   1 +
 2 files changed, 182 insertions(+)
 create mode 100644 meta-oe/recipes-support/hdf5/files/CVE-2026-19023_CVE-2026-19024.patch

diff --git a/meta-oe/recipes-support/hdf5/files/CVE-2026-19023_CVE-2026-19024.patch b/meta-oe/recipes-support/hdf5/files/CVE-2026-19023_CVE-2026-19024.patch
new file mode 100644
index 0000000..2681c64
--- /dev/null
+++ b/meta-oe/recipes-support/hdf5/files/CVE-2026-19023_CVE-2026-19024.patch
@@ -0,0 +1,181 @@
+From ec24a57facba3856bc6cc6f37efcb80a09c3e8fc Mon Sep 17 00:00:00 2001
+From: Matt L <124107509+mattjala@users.noreply.github.com>
+Date: Wed, 7 Oct 2026 11:03:55 -0500
+Subject: [PATCH] Fix CVEs related to vlen binary output and malformed fill
+ values in h5dump (#6507)
+
+* Fix h5dump SIGSEGVs on vlen binary output and malformed fill value
+
+Fixes two crafted-file crashes in h5dump (GitHub issues #6486 and #6487).
+A third report (#6488) is the Fletcher32 checksum-length underflow already
+fixed for h5ls in PR #6497, so it is not addressed again here.
+
+Issue #6486 (tools) - render_bin_output() SIGSEGV with "-b" on a
+variable-length string dataset. The H5T_STRING branch reused the local
+"size" variable both as the per-element stride and as the string length
+returned by strlen(), so after the first element the stride became that
+string's length and subsequent elements were read from misaligned
+addresses, dereferencing a garbage pointer. This affected any multi-element
+vlen-string dataset, not just crafted files. A separate str_len variable is
+now used for the write length so "size" stays the datatype stride. As this
+is a tools bug, the regression test is a tools test: tools/test/h5dump adds
+the tbinvlstr case (binary dump of a vlen-string dataset, file
+tbinvlstr.h5, generated by h5dumpgentest.c/gent_binvlstr), which crashes on
+develop and passes with the fix.
+
+Issue #6487 (library) - H5Pget_fill_value() SIGSEGV via H5T_path_find().
+A crafted version-1/2 fill value message can have "fill defined" set with a
+negative size field; H5O_fill_old_decode() leaves fill.size negative and
+fill.buf/type NULL instead of normalizing to the "undefined" sentinel.
+That value is neither 0 nor -1, so H5P_get_fill_value() fell through to
+H5T_path_find() with a NULL source type and crashed. H5P_get_fill_value()
+now rejects a NULL fill datatype and returns an error, keeping the dataset
+itself readable. h5dump's XML fill-value renderer (xml_dump_fill_value) is
+also hardened: it checks the buffer allocation and the H5Pget_fill_value()
+return value and emits an empty fill value element instead of dereferencing
+an unallocated or unretrievable buffer.
+
+Regression test (library): test/fillval.c test_bad_fill_value() reads a
+crafted file (generated by test/gen_bad_fill.c, committed as
+test/testfiles/bad_fill_value.h5) and verifies that the dataset data is
+still readable while H5Pget_fill_value() fails cleanly instead of crashing.
+
+Verified: both PoCs exit cleanly with the fix (SIGSEGV without it); the
+committed fixtures crash the pre-fix library/tools and pass post-fix; the
+fillval suite, the new tbinvlstr h5dump test, and the non-XML h5dump suite
+pass.
+
+Co-Authored-By: Claude Opus 4.8 <noreply@anthropic.com>
+
+* Update CHANGELOG to list CVEs/GH issues
+
+* Renumber tbinvlstr.h5 generator macro to FILE114
+
+---------
+
+Co-authored-by: Claude Opus 4.8 <noreply@anthropic.com>
+Co-authored-by: Larry Knox <lrknox@hdfgroup.org>
+
+CVE: CVE-2026-19023 CVE-2026-19024
+Upstream-Status: Backport [https://github.com/HDFGroup/hdf5/commit/cfcd7fe7421cc94e0527d043f2d1b271986e7b09]
+
+Backport Changes:
+- The upstream XML hunk uses n_type, a local variable absent in
+  1.14.4-3. Use this version's existing type argument.
+- Omitted release_docs/CHANGELOG.md and the regression harness and
+  fixtures under test/ and tools/test/.
+  This keeps the 1.14.4-3 backport scoped to production fixes.
+
+Signed-off-by: Devansh Patel <devanshp@cisco.com>
+---
+ src/H5Pdcpl.c                 |  7 +++++++
+ tools/lib/h5tools.c           |  9 ++++++---
+ tools/src/h5dump/h5dump_xml.c | 33 ++++++++++++++++++++++++++++-----
+ 3 files changed, 41 insertions(+), 8 deletions(-)
+
+diff --git a/src/H5Pdcpl.c b/src/H5Pdcpl.c
+index 8f0ba04..c861daa 100644
+--- a/src/H5Pdcpl.c
++++ b/src/H5Pdcpl.c
+@@ -3106,6 +3106,13 @@ H5P_get_fill_value(H5P_genplist_t *plist, const H5T_t *type, void *value /*out*/
+         HGOTO_DONE(SUCCEED);
+     } /* end if */
+ 
++    /*
++     * A fill value with a nonzero size must have an associated datatype in
++     * order to be converted to the destination type.
++     */
++    if (NULL == fill.type)
++        HGOTO_ERROR(H5E_PLIST, H5E_CANTGET, FAIL, "fill value has no datatype");
++
+     /*
+      * Can we convert between the source and destination datatypes?
+      */
+diff --git a/tools/lib/h5tools.c b/tools/lib/h5tools.c
+index 16253b1..442a2f6 100644
+--- a/tools/lib/h5tools.c
++++ b/tools/lib/h5tools.c
+@@ -1823,24 +1823,27 @@ render_bin_output(FILE *stream, hid_t container, hid_t tid, void *_mem, hsize_t
+             H5T_str_t     pad;
+             char         *s = NULL;
+             unsigned char tempuchar;
++            size_t        str_len; /* # of bytes to write for this element */
+ 
+             H5TOOLS_DEBUG("H5T_STRING");
+             pad = H5Tget_strpad(tid);
+ 
+             for (block_index = 0; block_index < block_nelmts; block_index++) {
++                /* Advance by the datatype size */
+                 mem = ((unsigned char *)_mem) + block_index * size;
+ 
+                 if (H5Tis_variable_str(tid)) {
+                     s = *(char **)((void *)mem);
+                     if (s != NULL)
+-                        size = strlen(s);
++                        str_len = strlen(s);
+                     else
+                         H5TOOLS_THROW((-1), "NULL string");
+                 }
+                 else {
+-                    s = (char *)mem;
++                    s       = (char *)mem;
++                    str_len = size;
+                 }
+-                for (i = 0; i < size && (s[i] || pad != H5T_STR_NULLTERM); i++) {
++                for (i = 0; i < str_len && (s[i] || pad != H5T_STR_NULLTERM); i++) {
+                     memcpy(&tempuchar, &s[i], sizeof(unsigned char));
+                     if (1 != fwrite(&tempuchar, sizeof(unsigned char), 1, stream))
+                         H5TOOLS_THROW((-1), "fwrite failed");
+diff --git a/tools/src/h5dump/h5dump_xml.c b/tools/src/h5dump/h5dump_xml.c
+index 93fc3b0..5260fc3 100644
+--- a/tools/src/h5dump/h5dump_xml.c
++++ b/tools/src/h5dump/h5dump_xml.c
+@@ -3403,8 +3403,9 @@ xml_dump_fill_value(hid_t dcpl, hid_t type)
+     hsize_t           space;
+     void             *buf;
+     char             *name;
+-    h5tools_str_t     buffer; /* string into which to render   */
+-    h5tools_context_t ctx;    /* print context  */
++    herr_t            fill_ret = FAIL; /* status of retrieving the fill value */
++    h5tools_str_t     buffer;          /* string into which to render   */
++    h5tools_context_t ctx;             /* print context  */
+     h5tool_format_t  *outputformat = &xml_dataformat;
+     h5tool_format_t   string_dataformat;
+     hsize_t           curr_pos = 0; /* total data element position   */
+@@ -3447,11 +3448,33 @@ xml_dump_fill_value(hid_t dcpl, hid_t type)
+     dump_indent += COL;
+ 
+     space = H5Tget_size(type);
+-    buf   = malloc((size_t)space);
++    /* Zero-initialize so a partially-filled buffer never contains
++     * uninitialized memory for the rendering code below. */
++    buf = calloc((size_t)space, 1);
++
++    /* Retrieve the fill value.  This can fail on a corrupted or crafted file
++     * whose fill value has no datatype. Any errors are suppressed and handled
++     * later. */
++    if (buf != NULL) {
++        H5E_BEGIN_TRY
++        {
++            fill_ret = H5Pget_fill_value(dcpl, type, buf);
++        }
++        H5E_END_TRY
++    }
+ 
+-    H5Pget_fill_value(dcpl, type, buf);
++    if (buf == NULL || fill_ret < 0) {
++        /* No usable fill value: emit an empty element rather than
++         * dereferencing an unallocated or unretrievable buffer. */
++        ctx.need_prefix = true;
+ 
+-    if (H5Tget_class(type) == H5T_REFERENCE) {
++        /* Render the element */
++        h5tools_str_reset(&buffer);
++        h5tools_str_append(&buffer, "<%sNoData />", xmlnsprefix);
++        h5tools_render_element(rawoutstream, outputformat, &ctx, &buffer, &curr_pos,
++                               (size_t)outputformat->line_ncols, (hsize_t)0, (hsize_t)0);
++    }
++    else if (H5Tget_class(type) == H5T_REFERENCE) {
+         const char *path = lookup_ref_path(*(H5R_ref_t *)buf);
+ 
+         ctx.need_prefix = true;
diff --git a/meta-oe/recipes-support/hdf5/hdf5_1.14.4-3.bb b/meta-oe/recipes-support/hdf5/hdf5_1.14.4-3.bb
index e737ba4..90d1aac 100644
--- a/meta-oe/recipes-support/hdf5/hdf5_1.14.4-3.bb
+++ b/meta-oe/recipes-support/hdf5/hdf5_1.14.4-3.bb
@@ -37,6 +37,7 @@ SRC_URI = " \
     file://CVE-2026-17574.patch \
     file://CVE-2026-19025.patch \
     file://CVE-2026-19026_CVE-2026-19027_CVE-2026-19028.patch \
+    file://CVE-2026-19023_CVE-2026-19024.patch \
 "
 SRC_URI[sha256sum] = "019ac451d9e1cf89c0482ba2a06f07a46166caf23f60fea5ef3c37724a318e03"
 
-- 
2.35.6

