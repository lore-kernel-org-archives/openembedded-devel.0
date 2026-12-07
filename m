Received: from aer-iport-5.cisco.com (aer-iport-5.cisco.com [173.38.203.67])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11197.1796626353433227284
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 06 Dec 2026 22:52:34 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=DCfsgVaP;
 spf=pass (domain: cisco.com, ip: 173.38.203.67, mailfrom: devanshp@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=14271; q=dns/txt;
  s=iport01; t=1796626353; x=1797835953;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=J1lVN47dyB8UOtHWUqZI0RoK60i6KgG5v/llO8SDJiw=;
  b=DCfsgVaPTqTIyc3QHahpGkknOy4U9ZmUmjgDDUgl3LZgCwKykRwh18L7
   LigI2TqIQlZ7e7vEvxfTPKy4TAmrDm3YBWaQYCnvaIeP04tH0KpTZkscC
   nadPN0ZRvPcULItblgGVPSoBs4D1Fyd5BbjZm7sapRAaMbigAmN/+Irj8
   zSKdAISCWwZGLmtcRM61+9R2Aj+HKbjG/SYfD3kHQ18Ki9CLgBIHFyXFE
   eOeuNuuB55oxHg3qR1htfr0nBVYGN2K0mokRZlQb25z8yspYrowzay2tT
   dWEwX1YdniC9GcmHUK5kqRlc+WRT3bcVXKfm36SmR25QQcKPNmEkxHv9o
   w==;
X-CSE-ConnectionGUID: XJWi9nAKShWds/gsM98M+Q==
X-CSE-MsgGUID: mXl90ntBSHSS/iqznJoA/g==
X-IPAS-Result: =?us-ascii?q?A0BHAgBFVhZr/81K/pBaglmCV3VhQkmULIIhA54qgX4PA?=
 =?us-ascii?q?QEBD0QNBAEBhQUCjiQCJjQJDgECBAMCAwEBAQEBAQEBAQEBAQoBAQUBAQECA?=
 =?us-ascii?q?QcFgQ4Thk8NkBIBAgEDMgEYAT0cAwECLysjCBmDAgGCdAIBEbl3giyBAYMKH?=
 =?us-ascii?q?wE/AkNQ2zMBCxQBgTiFQognXRgBhH4nGxuBcoEUAYNqgQWBXAICGIFshiAEg?=
 =?us-ascii?q?iJ6EoFUGIx5AoFIiXJIgR4DWSwBVRMNCgsHBYFoAzUSKhVuMh2BIzsXgQcbB?=
 =?us-ascii?q?gWBHIEegRKBA1uBKyZeIYEGgXYCglGCAAIBRkEOB0VTCSVDEkckIggSCQETG?=
 =?us-ascii?q?iwKgRo1PAkmPxUMZwsaBWEIAg0McjkQMBwkLwUXJjwbB4EMJx0bFw4CKAYVI?=
 =?us-ascii?q?QuBCxoFB2YYDUgRLDcVGQQ+bgeVGniBNVIOEQEBMCIFIwQFCgErF2gGGy0NK?=
 =?us-ascii?q?jkNBJJvHRGSNoE1n1wKKIN7jCWVOxozhASUGpJVC5h9glmLMpVsaIRrgWg8g?=
 =?us-ascii?q?VlwFYMiCQpAGQ+OKw4Lg2CFE8lIJDUCCTIBAQcCBw4DC4FokAACJgQDcWABA?=
 =?us-ascii?q?Q?=
IronPort-Data: A9a23:tYZd+6xuDmPLTlKlSll6t+dgxyrEfRIJ4+MujC+fZmUNrF6WrkUCm
 zEZUD+Da66KM2XyeYtzbI22pB4EvMTQztQwGgNqq1hgHilAwSbn6Xt1DatR0we6dJCroJdPt
 p1GAjX4BJlqCCKa/lH9aOWJQUBUjcmgXqD7BPPPJhd/TAplTDZJoR94kobVuKYw6TSCK13L4
 4KaT/H3Ygf/hWcuaj1MsspvlTs21BjMkGJA1rABTagjUG/2zxE9EJ8ZLKetGHr0KqE8NvK6X
 evK0Iai9Wrf+Ro3Yvv9+losWhRXKlJ6FVHmZkt+A8BOsDAbzsAB+vpT2M4nVKtio27hc+adZ
 zl6ncfYpQ8BZsUgkQmGOvVSO3kW0aZuoNcrLZUj2CCe5xWuTpfi/xlhJHEUAoxJ/M9UOmFx+
 edfJysoP0CmxNvjldpXSsE07igiBMDmJsYb/3pn1zycVapgSpHYSKKM7thdtNsyrpkSQbCEO
 pZfNmYpNkydC/FMEg9/5JYWkOq2j3/kcyVwo1OOrq1x6G/WpOB0+Oa3a4WJJo3TLSlTtkOoo
 jOe+XjTOTEhD5ue0CiD0HWFweCayEsXX6pXTtVU7MVCh0WewGEWAhAaWVa35PW0lEO6c9ZeM
 FAPvC02oK4/8UamQtXwU1u/unHsg/IHc9NdCag+rQqK0KeRu1rfDWkfRTkHY9sj3CMreQEXO
 payt4uBLVRSXHe9EBpxKp/8QeuOBBUo
IronPort-HdrOrdr: A9a23:PqT+GavsqZThGFoXkrTqdYYp7skDWtV00zEX/kB9WHVpm6uj5q
 STdZsguyMc5Ax9ZJhko6HiBEDiewK4yXcK2+gs1N6ZNWGM0ldAbrsSj7cKqAeOJ8SRzIJgPN
 9bE5RWOZnXEUVwi9r87U2TFtYtx8TCzYWT7N2uqEuEiWpRGthdB8ATMHf8LnFL
X-Talos-CUID: 9a23:L4GCc226KYquJ/mL5I7lGrxfKuIacyzb5VTrI3C0EiFmU5jEGXrTwfYx
X-Talos-MUID: 9a23:H30lyAm/lr4sc+tFRR/qdnpnBMM5u6KyInstqq5ButCWMw53EnCS2WE=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,83,1794873600"; 
   d="scan'208";a="62374491"
Received: from aer-l-core-04.cisco.com ([144.254.74.205])
  by aer-iport-5.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 07 Dec 2026 06:52:29 +0000
Received: from sjc-ads-8099.cisco.com (sjc-ads-8099.cisco.com [171.68.208.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-04.cisco.com (Postfix) with ESMTPS id 61B5A180001D9
	for <openembedded-devel@lists.openembedded.org>; Mon,  7 Dec 2026 06:52:29 +0000 (GMT)
Received: by sjc-ads-8099.cisco.com (Postfix, from userid 1887503)
	id 17F24CBF204; Sun,  6 Dec 2026 22:52:28 -0800 (PST)
From: "Devansh Patel -X (devanshp - E INFOCHIPS PRIVATE LIMITED at Cisco)" <devanshp@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][scarthgap][PATCH 5/8] hdf5: fix CVE-2026-120754 and CVE-2026-120755
Date: Sun,  6 Dec 2026 22:52:24 -0800
Message-Id: <20261207065227.886355-5-devanshp@cisco.com>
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
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134169
Content-Type: text/plain; charset="utf-8"

From: Devansh Patel <devanshp@cisco.com>

Backport the HDF Group fix in [1] for the CVEs documented in [2] and
[3].

Keep the Scale-Offset and SZIP fixes together and bound their
reads by the valid stored chunk length. Carry the Scale-Offset
payload guards and error propagation required by 1.14.4-3.
The SZIP fix also protects builds that enable this option.

[1] https://github.com/HDFGroup/hdf5/commit/cdb13c4de9c7edbbae180f384e2e610a3b3cf185
[2] https://www.cve.org/CVERecord?id=CVE-2026-120754
[3] https://www.cve.org/CVERecord?id=CVE-2026-120755
[4] https://github.com/HDFGroup/hdf5/commit/7e2c2967e705b27dd0688c833881e484891da39a
[5] https://github.com/HDFGroup/hdf5/commit/400de1dc95dbf4819f52be6d8743d124420dfe91
[6] https://github.com/HDFGroup/hdf5/commit/3e59d7d223fde5b60e5bc193384bdffa9c9eadb0

Signed-off-by: Devansh Patel <devanshp@cisco.com>
---
 .../CVE-2026-120754_CVE-2026-120755.patch     | 266 ++++++++++++++++++
 meta-oe/recipes-support/hdf5/hdf5_1.14.4-3.bb |   1 +
 2 files changed, 267 insertions(+)
 create mode 100644 meta-oe/recipes-support/hdf5/files/CVE-2026-120754_CVE-2026-120755.patch

diff --git a/meta-oe/recipes-support/hdf5/files/CVE-2026-120754_CVE-2026-120755.patch b/meta-oe/recipes-support/hdf5/files/CVE-2026-120754_CVE-2026-120755.patch
new file mode 100644
index 0000000..2878056
--- /dev/null
+++ b/meta-oe/recipes-support/hdf5/files/CVE-2026-120754_CVE-2026-120755.patch
@@ -0,0 +1,266 @@
+From c18a6807a56dc774202746a4806dea0ee3f3ad71 Mon Sep 17 00:00:00 2001
+From: Matt L <124107509+mattjala@users.noreply.github.com>
+Date: Wed, 21 Oct 2026 13:52:39 -0500
+Subject: [PATCH] Bound filter header reads to the stored chunk length (#6585)
+
+* bound scaleoffset and fletcher32 reads to the chunk buffer
+
+* Bound filter header reads to the stored chunk length
+
+This PR is an expansion of #6579.
+
+The scaleoffset bounds checks measured against *buf_size, the size of the
+chunk buffer, rather than nbytes, the number of bytes the pipeline read from
+the file. H5D__chunk_lock() sizes a filtered chunk buffer to MAX(stored size,
+unfiltered size) so filters have room to expand into, and fills only the
+stored bytes, so the buffer is routinely longer than the data in it. A
+truncated chunk therefore passed the header check and decompressed out of the
+uninitialized remainder of the allocation, returning unrelated heap contents
+as dataset data. Because the reads stay inside the allocation, the address
+sanitizer does not see them.
+
+This PR switches every read-side check in H5Z__filter_scaleoffset()
+to bound against nbytes and pass the stored length to
+H5Z__scaleoffset_decompress().
+
+Similar short-chunk checks are added to szip and fletcher32.
+
+The direct chunk test has been extended to cover a chunk whose unfiltered size is
+larger than the bytes stored for it, and to cover szip.
+
+* Correct potential invalid pointer usage
+
+* update CHANGELOG
+
+* Update CHANGELOG comment
+
+* Guard scaleoffset output size against multiplication overflow
+
+---------
+
+CVE: CVE-2026-120754 CVE-2026-120755
+Upstream-Status: Backport [https://github.com/HDFGroup/hdf5/commit/cdb13c4de9c7edbbae180f384e2e610a3b3cf185]
+
+Backport Changes:
+- Folded header and payload bounds and the output-size overflow guard
+  from
+  7e2c2967e705b27dd0688c833881e484891da39a. The primary fix by itself
+  leaves Scale-Offset payload decode using the allocated capacity.
+- Folded Scale-Offset passthrough from
+  400de1dc95dbf4819f52be6d8743d124420dfe91 so the next filter receives
+  the valid byte count.
+- Folded the error-return lines from
+  3e59d7d223fde5b60e5bc193384bdffa9c9eadb0 so this version propagates
+  detected short reads. The existing precision guard excludes the
+  full-precision copy path covered by the upstream change.
+- Omit the upstream direct-chunk regression test in test/direct_chunk.c
+  and the changelog update. Backport the production filter changes.
+
+Co-authored-by: Nayyar <nayyar@bugqore.com>
+Co-authored-by: Larry Knox <lrknox@hdfgroup.org>
+Signed-off-by: Devansh Patel <devanshp@cisco.com>
+---
+ src/H5Zfletcher32.c  | 13 +++++++------
+ src/H5Zscaleoffset.c | 41 +++++++++++++++++++++++++++--------------
+ src/H5Zszip.c        | 18 ++++++++++++++----
+ 3 files changed, 48 insertions(+), 24 deletions(-)
+
+diff --git a/src/H5Zfletcher32.c b/src/H5Zfletcher32.c
+index 3eaa0e0..c80fe5a 100644
+--- a/src/H5Zfletcher32.c
++++ b/src/H5Zfletcher32.c
+@@ -62,13 +62,14 @@ H5Z__filter_fletcher32(unsigned flags, size_t H5_ATTR_UNUSED cd_nelmts,
+     assert(sizeof(uint32_t) >= 4);
+ 
+     if (flags & H5Z_FLAG_REVERSE) { /* Read */
+-        /* A Fletcher32-filtered buffer must contain at least the trailing
+-         * checksum.  Reject anything smaller to avoid a size_t underflow
+-         * when computing the data length.
++        /* The checksum is stored at the end of the chunk, so anything shorter
++         * than the checksum itself makes the length arithmetic below wrap.  A
++         * chunk of exactly FLETCHER_LEN bytes holds no data and would return a
++         * filtered size of zero, which the pipeline reports as a filter failure,
++         * so reject it here where the reason can be stated.
+          */
+-        if (nbytes < FLETCHER_LEN)
+-            HGOTO_ERROR(H5E_STORAGE, H5E_OVERFLOW, 0,
+-                        "fletcher32 filter input buffer too small to contain checksum");
++        if (nbytes <= FLETCHER_LEN)
++            HGOTO_ERROR(H5E_ARGS, H5E_BADVALUE, 0, "buffer too short");
+ 
+         /* Do checksum if it's enabled for read; otherwise skip it
+          * to save performance. */
+diff --git a/src/H5Zscaleoffset.c b/src/H5Zscaleoffset.c
+index 8355b13..fec09e9 100644
+--- a/src/H5Zscaleoffset.c
++++ b/src/H5Zscaleoffset.c
+@@ -1185,10 +1185,8 @@ H5Z__filter_scaleoffset(unsigned flags, size_t cd_nelmts, const unsigned cd_valu
+             HGOTO_ERROR(H5E_ARGS, H5E_BADVALUE, 0, "minimum number of bits exceeds maximum");
+ 
+         /* no need to process data */
+-        if (scale_factor == (int)(cd_values[H5Z_SCALEOFFSET_PARM_SIZE] * 8)) {
+-            ret_value = *buf_size;
+-            goto done;
+-        }
++        if (scale_factor == (int)(cd_values[H5Z_SCALEOFFSET_PARM_SIZE] * 8))
++            HGOTO_DONE(nbytes);
+         minbits = (uint32_t)scale_factor;
+     }
+ 
+@@ -1205,10 +1203,18 @@ H5Z__filter_scaleoffset(unsigned flags, size_t cd_nelmts, const unsigned cd_valu
+         unsigned long long minval_mask  = 0;
+         unsigned           minval_size  = 0;
+ 
+-        minbits = 0;
+-        if (H5_IS_BUFFER_OVERFLOW((unsigned char *)*buf, 5, (unsigned char *)*buf + *buf_size - 1))
++        /* Bound every read below by nbytes rather than *buf_size.  The caller may
++         * provide a buffer larger than the data it holds, so restrict the read
++         * to the valid nbytes.
++         */
++        /* The minbits and minval-size fields are the first five bytes of the
++         * stream, so validate that length before deriving an end-of-buffer
++         * pointer from nbytes
++         */
++        if (nbytes < 5)
+             HGOTO_ERROR(H5E_ARGS, H5E_BADVALUE, 0, "buffer too short");
+ 
++        minbits = 0;
+         for (i = 0; i < 4; i++) {
+             minbits_mask = ((unsigned char *)*buf)[i];
+             minbits_mask <<= i * 8;
+@@ -1224,8 +1230,7 @@ H5Z__filter_scaleoffset(unsigned flags, size_t cd_nelmts, const unsigned cd_valu
+         minval_size = sizeof(unsigned long long) <= ((unsigned char *)*buf)[4] ? sizeof(unsigned long long)
+                                                                                : ((unsigned char *)*buf)[4];
+         minval      = 0;
+-        if (H5_IS_BUFFER_OVERFLOW((unsigned char *)*buf, 5 + minval_size,
+-                                  (unsigned char *)*buf + *buf_size - 1))
++        if (H5_IS_BUFFER_OVERFLOW((unsigned char *)*buf, 5 + minval_size, (unsigned char *)*buf + nbytes - 1))
+             HGOTO_ERROR(H5E_ARGS, H5E_BADVALUE, 0, "buffer too short");
+         for (i = 0; i < minval_size; i++) {
+             minval_mask = ((unsigned char *)*buf)[5 + i];
+@@ -1236,6 +1241,14 @@ H5Z__filter_scaleoffset(unsigned flags, size_t cd_nelmts, const unsigned cd_valu
+         assert(minbits <= p.size * 8);
+         p.minbits = minbits;
+ 
++        /* the valid compressed data must at least cover the parameter header */
++        if (nbytes < buf_offset)
++            HGOTO_ERROR(H5E_ARGS, H5E_BADVALUE, 0, "chunk does not cover the scale-offset parameter header");
++
++        /* guard against overflow when computing the output buffer size */
++        if (p.size != 0 && d_nelmts > SIZE_MAX / p.size)
++            HGOTO_ERROR(H5E_ARGS, H5E_BADVALUE, 0, "invalid number of data elements");
++
+         /* calculate size of output buffer after decompression */
+         size_out = d_nelmts * (size_t)p.size;
+ 
+@@ -1264,7 +1277,7 @@ H5Z__filter_scaleoffset(unsigned flags, size_t cd_nelmts, const unsigned cd_valu
+         /* decompress the buffer if minbits not equal to zero */
+         if (minbits != 0) {
+             if (H5Z__scaleoffset_decompress(outbuf, d_nelmts, (unsigned char *)(*buf) + buf_offset,
+-                                            *buf_size - buf_offset, p))
++                                            nbytes - buf_offset, p))
+                 HGOTO_ERROR(H5E_PLINE, H5E_BADVALUE, 0, "Scaleoffset decompression failed");
+         }
+         else {
+@@ -1625,7 +1638,7 @@ H5Z__scaleoffset_decompress_one_byte(unsigned char *data, size_t data_offset, un
+     FUNC_ENTER_PACKAGE
+ 
+     if (*j >= buf_size)
+-        HGOTO_ERROR(H5E_PLINE, H5E_BADVALUE, 0, "Buffer too short");
++        HGOTO_ERROR(H5E_PLINE, H5E_BADVALUE, FAIL, "Buffer too short");
+ 
+     /* initialize value and bits of unsigned char to be copied */
+     val = buffer[*j];
+@@ -1647,7 +1660,7 @@ H5Z__scaleoffset_decompress_one_byte(unsigned char *data, size_t data_offset, un
+         if (bits_to_copy == 0)
+             goto done;
+         else if (*j >= buf_size)
+-            HGOTO_ERROR(H5E_PLINE, H5E_BADVALUE, 0, "Buffer too short");
++            HGOTO_ERROR(H5E_PLINE, H5E_BADVALUE, FAIL, "Buffer too short");
+ 
+         val = buffer[*j];
+         data[data_offset + k] |= (unsigned char)((unsigned)(val >> (*bits_to_fill - bits_to_copy)) &
+@@ -1681,7 +1694,7 @@ H5Z__scaleoffset_decompress_one_atomic(unsigned char *data, size_t data_offset,
+         for (k = (int)begin_i; k >= 0; k--)
+             if (H5Z__scaleoffset_decompress_one_byte(data, data_offset, (unsigned)k, begin_i, buffer,
+                                                      buf_size, j, bits_to_fill, p, dtype_len))
+-                HGOTO_ERROR(H5E_PLINE, H5E_BADVALUE, 0, "Atomic decompression failed");
++                HGOTO_ERROR(H5E_PLINE, H5E_BADVALUE, FAIL, "Atomic decompression failed");
+     }
+     else { /* big endian */
+         assert(p.mem_order == H5Z_SCALEOFFSET_ORDER_BE);
+@@ -1691,7 +1704,7 @@ H5Z__scaleoffset_decompress_one_atomic(unsigned char *data, size_t data_offset,
+         for (k = (int)begin_i; k <= (int)(p.size - 1); k++)
+             if (H5Z__scaleoffset_decompress_one_byte(data, data_offset, (unsigned)k, begin_i, buffer,
+                                                      buf_size, j, bits_to_fill, p, dtype_len))
+-                HGOTO_ERROR(H5E_PLINE, H5E_BADVALUE, 0, "Atomic decompression failed");
++                HGOTO_ERROR(H5E_PLINE, H5E_BADVALUE, FAIL, "Atomic decompression failed");
+     }
+ 
+ done:
+@@ -1721,7 +1734,7 @@ H5Z__scaleoffset_decompress(unsigned char *data, unsigned d_nelmts, unsigned cha
+     /* decompress */
+     for (i = 0; i < d_nelmts; i++)
+         if (H5Z__scaleoffset_decompress_one_atomic(data, i * p.size, buffer, buf_size, &j, &bits_to_fill, p))
+-            HGOTO_ERROR(H5E_PLINE, H5E_BADVALUE, 0, "Scaleoffset decompression failed");
++            HGOTO_ERROR(H5E_PLINE, H5E_BADVALUE, FAIL, "Scaleoffset decompression failed");
+ 
+ done:
+     FUNC_LEAVE_NOAPI(ret_value)
+diff --git a/src/H5Zszip.c b/src/H5Zszip.c
+index f75060e..d893261 100644
+--- a/src/H5Zszip.c
++++ b/src/H5Zszip.c
+@@ -28,6 +28,9 @@
+ #include "szlib.h"
+ #endif
+ 
++/* Size of the uncompressed-length header stored in front of the szip stream */
++#define SZIP_HEADER_LEN 4
++
+ /* Local function prototypes */
+ static htri_t H5Z__can_apply_szip(hid_t dcpl_id, hid_t type_id, hid_t space_id);
+ static herr_t H5Z__set_local_szip(hid_t dcpl_id, hid_t type_id, hid_t space_id);
+@@ -284,6 +287,13 @@ H5Z__filter_szip(unsigned flags, size_t cd_nelmts, const unsigned cd_values[], s
+         uint32_t stored_nalloc; /* Number of bytes the compressed block will expand into */
+         size_t   nalloc;        /* Number of bytes the compressed block will expand into */
+ 
++        /* The uncompressed length is stored in front of the compressed stream, so
++         * a chunk shorter than that header makes the length arithmetic below wrap.
++         * A chunk of exactly SZIP_HEADER_LEN bytes holds no compressed data.
++         */
++        if (nbytes <= SZIP_HEADER_LEN)
++            HGOTO_ERROR(H5E_ARGS, H5E_BADVALUE, 0, "buffer too short");
++
+         /* Get the size of the uncompressed buffer */
+         newbuf = (unsigned char *)(*buf);
+         UINT32DECODE(newbuf, stored_nalloc);
+@@ -295,7 +305,7 @@ H5Z__filter_szip(unsigned flags, size_t cd_nelmts, const unsigned cd_values[], s
+ 
+         /* Decompress the buffer */
+         size_out = nalloc;
+-        if (SZ_BufftoBuffDecompress(outbuf, &size_out, newbuf, nbytes - 4, &sz_param) != SZ_OK)
++        if (SZ_BufftoBuffDecompress(outbuf, &size_out, newbuf, nbytes - SZIP_HEADER_LEN, &sz_param) != SZ_OK)
+             HGOTO_ERROR(H5E_RESOURCE, H5E_NOSPACE, 0, "szip_filter: decompression failed");
+         assert(size_out == nalloc);
+ 
+@@ -313,7 +323,7 @@ H5Z__filter_szip(unsigned flags, size_t cd_nelmts, const unsigned cd_values[], s
+         unsigned char *dst = NULL; /* Temporary pointer to new output buffer */
+ 
+         /* Allocate space for the compressed buffer & header (assume data won't get bigger) */
+-        if (NULL == (dst = outbuf = (unsigned char *)H5MM_malloc(nbytes + 4)))
++        if (NULL == (dst = outbuf = (unsigned char *)H5MM_malloc(nbytes + SZIP_HEADER_LEN)))
+             HGOTO_ERROR(H5E_RESOURCE, H5E_NOSPACE, 0, "unable to allocate szip destination buffer");
+ 
+         /* Encode the uncompressed length */
+@@ -332,8 +342,8 @@ H5Z__filter_szip(unsigned flags, size_t cd_nelmts, const unsigned cd_values[], s
+         /* Set return values */
+         *buf      = outbuf;
+         outbuf    = NULL;
+-        *buf_size = nbytes + 4;
+-        ret_value = size_out + 4;
++        *buf_size = nbytes + SZIP_HEADER_LEN;
++        ret_value = size_out + SZIP_HEADER_LEN;
+     }
+ 
+ done:
diff --git a/meta-oe/recipes-support/hdf5/hdf5_1.14.4-3.bb b/meta-oe/recipes-support/hdf5/hdf5_1.14.4-3.bb
index e622ec0..2aa742a 100644
--- a/meta-oe/recipes-support/hdf5/hdf5_1.14.4-3.bb
+++ b/meta-oe/recipes-support/hdf5/hdf5_1.14.4-3.bb
@@ -39,6 +39,7 @@ SRC_URI = " \
     file://CVE-2026-19026_CVE-2026-19027_CVE-2026-19028.patch \
     file://CVE-2026-19023_CVE-2026-19024.patch \
     file://CVE-2026-120689.patch \
+    file://CVE-2026-120754_CVE-2026-120755.patch \
 "
 SRC_URI[sha256sum] = "019ac451d9e1cf89c0482ba2a06f07a46166caf23f60fea5ef3c37724a318e03"
 
-- 
2.35.6

