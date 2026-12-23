Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4066.1797999972384264648
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:26:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=uVmY+e+a;
 spf=pass (domain: gmail.com, ip: 209.85.214.180, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f596345d15so8150435ad.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:26:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797999972; x=1798604772; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WyDWAv/t07/HZp8zmsSu6WmEu1aD05t0SztUhqOvH8w=;
        b=uVmY+e+aAAJBPcNGn40s6OgM7fGEhd6/4Xv1c5RTaaxRn5elZFRq8K6mWMlHGUhUdS
         Ss93KroRTzx6w10+YCoX5s5x/f4jBBdZPt2MqxkwLBjeD4wxyECjBtXwyCFDKpv+IfSB
         hDbelRlkzK3c9bUwu6vrGiCSN065YQaxd1vx7S59TBjD6lm8/jZ3KyiHXFE03xZ2M+ar
         mWWM39Mf6a2adjjkUd8zmIJ/VQBXzhkBqvkW9JDLAJEJ6KLuVooAYf83dxQTsyqSRs2b
         //aer6kqVWCV5/0sDtWv+SO9sgaJB+Jk/H0dVmoBAxJjdM3H2Pzp+tOxXMFQY07CzXNb
         o5fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797999972; x=1798604772;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WyDWAv/t07/HZp8zmsSu6WmEu1aD05t0SztUhqOvH8w=;
        b=ucjbPAQxNyRMBKgt7W09F8QOuUb41LgKZsYDkOFISkJnJo0h4Jiitt/0Q8iMtRwd5x
         QLzewhiLzvSNTSaHFxInzUwgpN2nt2Kk0qtBKV4aeFcr8gfu5w5eVNI5UwSVTi0b/LX5
         H3zqh/xDOB017kofAg5E7VO1OMdWksohtTzpdxX3gZD1P9u7HuQP2EG2SQM4C9UrOxFn
         eEB/c6sFujCy0hGu4GmIe2o/QI35qhuAZYKU52rnAuW7jd1Sgk9PyPhPmbXD1wuGV+Ko
         EtTgek2vlcHvEK1KLqZ7ZJW6seU6bDcj3YcsEzNIljf8tlz2Apni0JaAqzSXdNEOxIKD
         2O4Q==
X-Gm-Message-State: AB4q+uHP7bkeDVS4n1cldjMt0rz3+wY8sc7wCU2+MoUgwwcvGDIdGTP9
	y+4hxC5VFVOKvvn1/qWWCsqixplBMSF/5gB1uIkBYb31maQ3P1e3cFcV3hwTvA==
X-Gm-Gg: AZFdTZea6K0L9A8NltTOr08d+R+8hCCIB/LeU9iNA/M+q9lOLGW92FvxKac+3o5NUXV
	TapF5SKmnmdQpRIhdX4xSvCzzV1HoWyXehfqHE11KdfigijWFId87B4ZO4gWzyYSiAkSAgnLz/z
	odqDM69Q6zyZ0d4ohGdMnXgfLfjNLh9KAXsK4G0L4RXvqdz1mDgCS9ZPjkA4eOI71SKVKwyNugu
	9v1JExkplWGUJ2CLoMrqTXC8GvX3DPqAHinkK96F8RZt7FZ7KvhrEU4OprH1ov/Q+7KP/ubztzs
	h27WZ1HRRLCkss/B5x6cpdn2as42sYjvRo3mb7c9C/PZB++9kGEAUoZMMvnvX7gIYIV8IWNTteK
	JjDQ9RzxB1i1ai3yCpwsqguvW8hPwtmwRb2j8QJApLaq30wEXm/PzFiW3+dv32XX4FGYN5QOeKF
	CJRUPGN0oBwsFNKO6U2G/dt7cDqXfG/SQlwwLdQfzZMiKolIRAQqd7ixwYoDSyj1OFKPkBXimTt
	1d7YSISYEUYhFL+6QjG9o/3EFbkqsV8OphkRAtdrAVQBBD2NGUN+36B6NMyCMiNF4jyBzC07vt/
	/J00kS/BCT4wLB27wCR/ZHKmS4ug+p7eDell9VW4aiP2GfZX1b/4Xuy2iMzmwmrN08fUXbeEpCR
	nzywrogEI83q1gsI7Bxzg4yoKfp02m33EmNl8Cg6iqaYzUw==
X-Received: by 2002:a17:902:d510:b0:2f7:4a19:f485 with SMTP id d9443c01a7336-2f7723867a6mr42557585ad.62.1797999971716;
        Tue, 22 Dec 2026 20:26:11 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f749003e7fsm50843245ad.64.2026.12.22.20.26.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:26:11 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][PATCH 8/10] libcdio: patch CVE-2026-146825
Date: Wed, 23 Dec 2026 17:25:42 +1300
Message-ID: <20261223042544.906635-8-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223042544.906635-1-ankur.tyagi85@gmail.com>
References: <20261223042544.906635-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:26:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134940
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Details:
https://nvd.nist.gov/vuln/detail/cve-2026-146825

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../libcdio/libcdio/CVE-2026-146825.patch     | 32 +++++++++++++++++++
 .../libcdio/libcdio_2.4.0.bb                  |  4 ++-
 2 files changed, 35 insertions(+), 1 deletion(-)
 create mode 100644 meta-oe/recipes-multimedia/libcdio/libcdio/CVE-2026-146825.patch

diff --git a/meta-oe/recipes-multimedia/libcdio/libcdio/CVE-2026-146825.patch b/meta-oe/recipes-multimedia/libcdio/libcdio/CVE-2026-146825.patch
new file mode 100644
index 0000000000..111311e81e
--- /dev/null
+++ b/meta-oe/recipes-multimedia/libcdio/libcdio/CVE-2026-146825.patch
@@ -0,0 +1,32 @@
+From 024bbd76507b9ba5548a90e32713b7a2532c2b04 Mon Sep 17 00:00:00 2001
+From: rocky <rb@dustyfeet.com>
+Date: Tue, 24 Nov 2026 08:38:17 -0500
+Subject: [PATCH] Guard against using a NULL udf_dirent psz_name
+
+Problem and fix supplied by Try2take.
+
+(cherry picked from commit cfe052866b0b012126e716ef15a6c0e4d0510516)
+
+CVE: CVE-2026-146825
+Upstream-Status: Backport [https://github.com/libcdio/libcdio-C/commit/cfe052866b0b012126e716ef15a6c0e4d0510516]
+
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
+---
+ lib/udf/udf_fs.c | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/lib/udf/udf_fs.c b/lib/udf/udf_fs.c
+index bb5551a6..c8a39f9f 100644
+--- a/lib/udf/udf_fs.c
++++ b/lib/udf/udf_fs.c
+@@ -846,6 +846,10 @@ udf_readdir(udf_dirent_t *p_udf_dirent)
+        p = (uint8_t*)p_udf_dirent->fid->u.imp_use.data
+          + uint16_from_le(p_udf_dirent->fid->u.i_imp_use);
+        p_udf_dirent->psz_name = unicode16_decode(p, u_len);
++       if (p_udf_dirent->psz_name == NULL) {
++         udf_dirent_free(p_udf_dirent);
++         return NULL;
++       }
+       }
+       return p_udf_dirent;
+     }
diff --git a/meta-oe/recipes-multimedia/libcdio/libcdio_2.4.0.bb b/meta-oe/recipes-multimedia/libcdio/libcdio_2.4.0.bb
index 7d345e2455..19761ed241 100644
--- a/meta-oe/recipes-multimedia/libcdio/libcdio_2.4.0.bb
+++ b/meta-oe/recipes-multimedia/libcdio/libcdio_2.4.0.bb
@@ -4,7 +4,9 @@ SECTION = "libs"
 LICENSE = "GPL-3.0-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=d32239bcb673463ab874e80d47fae504"
 
-SRC_URI = "${GITHUB_BASE_URI}/download/${PV}/${BP}.tar.bz2"
+SRC_URI = "${GITHUB_BASE_URI}/download/${PV}/${BP}.tar.bz2 \
+           file://CVE-2026-146825.patch \
+"
 
 SRC_URI[sha256sum] = "8e6a305f81e45a78b41ce696d34497cc208d97075469d7304c11a6d44bf006ac"
 
