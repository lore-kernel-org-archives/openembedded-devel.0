Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11669.1796296693886951810
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:18:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Ov2DTFhf;
 spf=pass (domain: gmail.com, ip: 209.85.215.170, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so7160634a12.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:18:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296693; x=1796901493; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lXu492K1W3uTAwwiB9n3HC0fewTdko+Aw5MmfuUjxQ0=;
        b=Ov2DTFhfVipav90xEdD3yJqpRVhJaTOUFnCygVj2baF6eTV1k4Fvy427Lk3eZbPYE3
         uvE0dj2sJpGwXJYZiDbzvD9AH0M8Pt34//ib/3awHhawactXIDmEw8EsvvIW2QMDuZHg
         w8chYjYKN/c2I4jYLocjGMqtlkP+t5GNh/tHpTaaJ0fY21fEJKyWjFX8ymXoeDoW7hbA
         2FDpcWpfBJIDplEHaOg6Q7PSgkIzuvT6Q43kg2cX7gMtjbFfDGLX09LkKxjxmAWdfO8j
         pw/gP5wmVKgCHZ220RxR7B5hXGf7WJ6x44cpmoJu+UtgnpxZjVeRRXgq3841pqhXNK/Y
         7yKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296693; x=1796901493;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lXu492K1W3uTAwwiB9n3HC0fewTdko+Aw5MmfuUjxQ0=;
        b=AV9+JILSpddpoiyQ8dZezNXVdmPt4r3MxkeGrgFrC9yP4cTYCEEaaUyRrkOL4V8tMa
         Nzobsk+PlU5LnqlOpaoRtggF2wpNe/cHwbAS5fB9IadWeJWt6+kDdbQBjIBRNLjQINkt
         JBGktiHg2RGVJoadZrNv+/jBBtf+3KyN5TQXUSm2m2hBglSt4+YN6934xrkQ3Tyd2eLK
         xvFaUr+DKFPPeXguFEy7b4nUGQ+1ogAZ033XlRpyVzgtmi6S/dJO0l81hSeKuXiLOfQv
         L1Yd+8RmTl2qOu4luH4kgovAPm2ZefFE9tiVNbB9ZL8FqqAz59hLODtjL1JU4+rPsm3u
         1xYA==
X-Gm-Message-State: APuU4Z9me65IRmROX+RV+9zt8aiE3XXZuyghg7QOkmLbUCtobbJ9CmR5
	AMIyl7iMmNCUyx9WfRu4FnKQYVA+wJn0W3lQj137Eqt9tx2K7N1895LrLOpUbBr2
X-Gm-Gg: AZFdTZd+c/Bwxrp7uinfHMiKKkXhXATYIFf0XQla9RVAoDO9ROWXtCXbC7tztzKtsf/
	0jPLgzGhOpBXlarbOebf5bywKN/6lkwWyHJCeR7eXv3/zAjMrUwC8Xx2MBdjIPs3d5AhANwT4/U
	em7eF31a7n8JVT+I75XRWqaqxewEMiB2cf9XJQJLYjnthja3LFqzBA/yYBAHNVcGY1vVM5+Qqjf
	Mx47vRQFjXktjCaamxa3SQj09ceIMjUldrOdqBfhKty2ob9iH+KQUTXcAfloGKENcjRNEOmIOwN
	xn8PLTHsuVC9eZpq9ZxuREAA4aJ6BXu7ZYW+VFV9cldlW6EdSWCMAtCx8sSoeDT7Xn7S90W6m8z
	LQY+93qiY5hKKCiJBNQUsgR4RhhkOOTT+nNuhIU37Xe/H1WmwEoqjvmTkjLFZf2T3SEPXvL3y9O
	2Hsc3pPEfyWqSeMqxfUK4epiTbfLpmJH3FNR4qJskOLXoce8kn6c/SEuaFSifxkSTaIdon50QBV
	VP3sRQCiDkYFSepnis2U8oqb1XVI6rtYHnqzlIOL4TKd5wVNt+gfzXO88TZuMnJJTFMESIdCW1M
	+a3lwWkNkpbhRPOLJxLSuXFmiv7NTQtJHMscdLqVI6MrkEQgn0GWPLiELAqNQoR1Mg99JYR1LCP
	VUVbqzCUoYQ2M8k0tx8rkKA==
X-Received: by 2002:a17:90b:17cd:b0:3ac:9599:a689 with SMTP id 98e67ed59e1d1-3b41c9d3111mr38064933a91.34.1796296693231;
        Thu, 03 Dec 2026 03:18:13 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.18.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:18:12 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 73/95] cryptsetup: upgrade 2.8.8 -> 2.8.9
Date: Fri,  4 Dec 2026 00:13:44 +1300
Message-ID: <20261203111406.4182597-73-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:18:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133963
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Security bug-fix release (fixes found by the OSS Scanner project):
- LUKS2 OPAL segment digest is now authenticated (new devices use OPAL
  requirement version 2 and cannot be opened by older cryptsetup).
- Validate that the PBKDF2 digest in LUKS2 metadata is complete, which
  partially reintroduced CVE-2021-4122.
- Accept keyring keys only if owned by the calling user.
- Harden null cipher detection, minimum key sizes, BITLK key entries
  and LUKS metadata (segments, cipher specification) validation.

Add UPSTREAM_CHECK_URI/REGEX using the gitlab tag list, since the
kernel.org listing is split into per-series directories.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 22393fcb92bae38e45e5cef2807c3818324e76c3)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../cryptsetup/{cryptsetup_2.8.8.bb => cryptsetup_2.8.9.bb}  | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-crypto/cryptsetup/{cryptsetup_2.8.8.bb => cryptsetup_2.8.9.bb} (96%)

diff --git a/meta-oe/recipes-crypto/cryptsetup/cryptsetup_2.8.8.bb b/meta-oe/recipes-crypto/cryptsetup/cryptsetup_2.8.9.bb
similarity index 96%
rename from meta-oe/recipes-crypto/cryptsetup/cryptsetup_2.8.8.bb
rename to meta-oe/recipes-crypto/cryptsetup/cryptsetup_2.8.9.bb
index 5400e63c87..010f00823c 100644
--- a/meta-oe/recipes-crypto/cryptsetup/cryptsetup_2.8.8.bb
+++ b/meta-oe/recipes-crypto/cryptsetup/cryptsetup_2.8.9.bb
@@ -24,7 +24,10 @@ DEPENDS:append:libc-musl = " argp-standalone"
 LDFLAGS:append:libc-musl = " -largp"
 
 SRC_URI = "${KERNELORG_MIRROR}/linux/utils/${BPN}/v${@d.getVar('PV').split('.')[0]}.${@d.getVar('PV').split('.')[1]}/${BP}.tar.xz"
-SRC_URI[sha256sum] = "3acfa685f2dd7fcc832e0b77bc7093aa7da554a51ce8dafbb4138eaa854eee35"
+SRC_URI[sha256sum] = "8667085a4f59174928948b501b4a2a68f7f1cce1cfe46170b8f40fa6534742b3"
+
+UPSTREAM_CHECK_URI = "https://gitlab.com/cryptsetup/cryptsetup/-/tags"
+UPSTREAM_CHECK_REGEX = "/-/tags/v(?P<pver>\d+(\.\d+)+)$"
 
 inherit autotools gettext pkgconfig
 
