Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.39004.1798270083141584698
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 23:28:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=QIATjbxr;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38431138772so4730328eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 23:28:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798270082; x=1798874882; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KtVfwFfZzHJfZcbKoyYM9U2Aee/ahlLgEv+E1ccMQ2s=;
        b=QIATjbxrLsZY/IJP80apXkeEYrmbwBRjYkR4VWmcnhR2nPKXaR9rxl+LLULb7Io4IY
         lNbx+zx2CpG6Grxs96rd6MB7wTJcZXggeI6tuSj/l5AW2prsPA408ifqD4lmi0xL0F95
         6epgsbW1hCkvoi6sedpVGKkbb2QPtdJbgHlgiQj2zZgwj0LEHjxhBLIcKw9FbnVjQGui
         aKcwwhsycAcmaqTz9O9ZJ8bJ6qvBH3xmd1Dzt9RWP9kJMVikFKJEWmAbKDFBacQf7gxb
         DD0NbCk/5+Mji8qbnz4JaC7QiqO6h26/b6JF1/1/Wd7EQznCFxNNGQXpzUwCWXusfiFJ
         dD+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270082; x=1798874882;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=KtVfwFfZzHJfZcbKoyYM9U2Aee/ahlLgEv+E1ccMQ2s=;
        b=vVb6EVn75B2MDXC2+eYJ1InGI3/ZWdWkW2C0/zW+SN1L2zg6vUgMahdIu/rALujo19
         QGrCMo5eg9YYLkrT/FFdn+FHUte0r5k/NfVab5kghA0Tkxzf2qxf7cqJCleF8fuXYBZt
         1SAQj64Fg9Dl+4fEpSUBk0f8eoOywuFAzuR3RDkB5EZgyy4XwOoHUyshIGsg0d1yLjzN
         VxkFLDQe2N2Txxy1N87lbaZ8uaqe2sO8fFMbkDOS1GaY+uNPYQJirn6JpDuEzrQx1rlW
         m9E9seJvDD4Flzct8QG4bPRUkq9YmVm7UB0c3yfBZPxdewHCQWAVJr5VcW3ymAmwn6PY
         VypQ==
X-Gm-Message-State: AB4q+uG9iUAAxbr1hOT4uHs6aECJYPywt0mxdaaazlFr66HxnYwHx80y
	yCwF57NYdbi/lBnlMymzM5q9QmycEQsdNWi5BVZNugl3qwzlLvxwSQOcvfrEnupRkcY=
X-Gm-Gg: AZFdTZcQXWBb7yfYlnAWLu9EBGAxB90GrX+L1zyUOnVOMX8tLJl1sOLac2tby9UJozi
	9XH4KBIMlRITzZzBef9uH7BDaQEEcTCcXbRf4lcUVD0sdja21FisQXmLU267JXR9IVK6lkNBLA0
	NW+X1wrxZ4poWR6F1kZKvOf436ls1YmjdC6b4JGqPOV9nTjd8NxyLKuq81GBWzOaTbpd92hwmxi
	U23fYqg6yqNn5eBL9qg/kQKHbsyeQTyJCWvkxHHD5R2TWH4edvqi1h195vR2dMMdxR58grv1akW
	ys+ibXVtYMqKZxkoLlGi4HnSUeQlp0I6xr7jpZySuLWqxnJL1o0TF8JylVRHUa8+NJRB9n2na6f
	cyOj2FhT9WUmWJA9QUerWycCJ/uefruVcwAam/asKcTZrn4EcOK2yi1/NsvS0wi4JjATecNCCRg
	etxqmJULZ6iwaPOcAMKaauPhc9XdZaR6+hIzfkgo0Ex6hV2ONtePHHg3MiPnpIVoFitb1p7koDp
	W5YdGBvWuAvoosuYw7WzbOFSEJX6P83vUzfRLTjQbPypt7xfLdS6265La1K2xTW0Pxdu0YK6Inz
	JkCt/x4DwpOw5M3+YdAzdtuRiF2ZlUSyufxUoBABXx6UvK/cH9SuXmHwduaO7ceMAlvVOyBvVh3
	ESETgj/T4dQ6rRO2KDzNxxp4MhB/RC2I/53FYImk0lVIDbzdm/kTw3R6auA69z2/A5DTdxc7Mhp
	XnW8kQxW5MmGqfxCzgtIiGlqILExmmx4twx716uzKzymPvbl4TQH2Bg0HDwE8WlHvoirKIz/Y4p
	vzb+4dGcl/20zCvTd9eOBVIGAOar1YC5escbmXeqHeIT61KoMKmaG5F18jF09agxS/DIgK3MW52
	SZ5MHuWRa6YDdz8CgS5DVU1uHakhtreHm9SV0FMHjWXZ9E0=
X-Received: by 2002:a05:693c:881a:20b0:38d:2f4f:52a6 with SMTP id 5a478bee46e88-38d2f4f56e0mr3760071eec.31.1798270082399;
        Fri, 25 Dec 2026 23:28:02 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm20604021eec.7.2026.12.25.23.28.01
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:28:01 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 01/22] python3-py7zr: Upgrade 1.1.4 -> 1.1.5
Date: Fri, 25 Dec 2026 23:27:38 -0800
Message-ID: <20261226072759.648047-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
References: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 26 Dec 2026 07:28:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135058
Content-Type: text/plain; charset="utf-8"

Security fixes:
- excessive CPU use in the 7zAES key derivation (GHSA-v7rv-29hq-cmgw)
- quadratic-time parsing of folder bind pairs (GHSA-mhmq-gpmw-5w7g)
- testzip() ignored max_extract_size (GHSA-xjxc-8p8p-5f4q)

Other changes:
- progress callbacks and a dereference argument for write() and writeall()
- recursive extraction no longer matches siblings with the same name prefix
- memory use is bounded by the output size for LZMA2

Drop the pycryptodome patch, it is part of this release. Add the tag to
SRC_URI and an upstream version check that only accepts release tags.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...lace-pycryptodomex-with-pycryptodome.patch | 58 -------------------
 ...-py7zr_1.1.4.bb => python3-py7zr_1.1.5.bb} |  8 +--
 2 files changed, 4 insertions(+), 62 deletions(-)
 delete mode 100644 meta-python/recipes-devtools/python/python3-py7zr/0001-chore-replace-pycryptodomex-with-pycryptodome.patch
 rename meta-python/recipes-devtools/python/{python3-py7zr_1.1.4.bb => python3-py7zr_1.1.5.bb} (87%)

diff --git a/meta-python/recipes-devtools/python/python3-py7zr/0001-chore-replace-pycryptodomex-with-pycryptodome.patch b/meta-python/recipes-devtools/python/python3-py7zr/0001-chore-replace-pycryptodomex-with-pycryptodome.patch
deleted file mode 100644
index fd13624d76..0000000000
--- a/meta-python/recipes-devtools/python/python3-py7zr/0001-chore-replace-pycryptodomex-with-pycryptodome.patch
+++ /dev/null
@@ -1,58 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Hiroshi Miura <miurahr@linux.com>
-Date: Thu, 29 Oct 2026 10:42:01 +0900
-Subject: [PATCH] chore: replace `pycryptodomex` with `pycryptodome`
-
-- Updated dependency in `pyproject.toml` to `pycryptodome`.
-- cryptodomex package is no longer released from the pycryptodome project, so migrate to the main package.
-- Replaced imports from `Cryptodome` to `Crypto` in relevant modules and tests to align with the new library.
-
-Upstream-Status: Backport [https://github.com/miurahr/py7zr/commit/a03eb532b36a9742d0e9a2f999d3d76a61a99778]
-Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
----
- py7zr/compressor.py        | 4 ++--
- pyproject.toml             | 2 +-
- tests/test_extra_codecs.py | 2 +-
- 3 files changed, 4 insertions(+), 4 deletions(-)
-
-diff --git a/py7zr/compressor.py b/py7zr/compressor.py
-index 0f367fbe..09ed8383 100644
---- a/py7zr/compressor.py
-+++ b/py7zr/compressor.py
-@@ -33,8 +33,8 @@
- import bcj
- import inflate64
- import pyppmd
--from Cryptodome.Cipher import AES
--from Cryptodome.Random import get_random_bytes
-+from Crypto.Cipher import AES
-+from Crypto.Random import get_random_bytes
- 
- from py7zr.exceptions import PasswordRequired, UnsupportedCompressionMethodError
- from py7zr.helpers import calculate_crc32, calculate_key
-diff --git a/pyproject.toml b/pyproject.toml
-index 01ee2281..3b749655 100644
---- a/pyproject.toml
-+++ b/pyproject.toml
-@@ -27,7 +27,7 @@ classifiers = [
- ]
- dependencies = [
-       "texttable",
--      "pycryptodomex>=3.20.0",
-+      "pycryptodome>=3.20.0",
-       'brotli>=1.2.0;platform_python_implementation=="CPython"',
-       'brotlicffi>=1.2.0.0;platform_python_implementation=="PyPy"',
-       'psutil;sys_platform!="cygwin"',
-diff --git a/tests/test_extra_codecs.py b/tests/test_extra_codecs.py
-index 6138b4eb..66b5ffab 100644
---- a/tests/test_extra_codecs.py
-+++ b/tests/test_extra_codecs.py
-@@ -7,7 +7,7 @@
- import zlib
- 
- import pytest
--from Cryptodome.Cipher import AES
-+from Crypto.Cipher import AES
- 
- import py7zr
- import py7zr.compressor
diff --git a/meta-python/recipes-devtools/python/python3-py7zr_1.1.4.bb b/meta-python/recipes-devtools/python/python3-py7zr_1.1.5.bb
similarity index 87%
rename from meta-python/recipes-devtools/python/python3-py7zr_1.1.4.bb
rename to meta-python/recipes-devtools/python/python3-py7zr_1.1.5.bb
index 3d763a0a7d..75f8f687f7 100644
--- a/meta-python/recipes-devtools/python/python3-py7zr_1.1.4.bb
+++ b/meta-python/recipes-devtools/python/python3-py7zr_1.1.5.bb
@@ -4,10 +4,10 @@ LICENSE = "LGPL-2.1-or-later"
 SECTION = "devel/python"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=4fbd65380cdd255951079008b364516c"
 
-SRC_URI = "git://github.com/miurahr/py7zr.git;branch=master;protocol=https \
-           file://0001-chore-replace-pycryptodomex-with-pycryptodome.patch \
-           "
-SRCREV = "c717d21171bdc66b6370040dc95a6ce9036f4d40"
+SRC_URI = "git://github.com/miurahr/py7zr.git;branch=master;protocol=https;tag=v${PV}"
+SRCREV = "a30cd1c90d91d76e03e27911ba96d907acf29747"
+
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 CVE_PRODUCT = "py7zr"
 
