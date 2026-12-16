Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4978.1797401951642876960
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 22:19:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=JuOv4rwj;
 spf=pass (domain: gmail.com, ip: 74.125.82.49, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b6202bd026so783622c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 22:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797401951; x=1798006751; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wFmFFxaTpYHCgAxfg55UTf89SD6orgxO4xPlQHeKLMM=;
        b=JuOv4rwjht+k1rRYBSKgLQ6jON7fmpKEWWl3+UYJF6+Xs+BWgw9h+Gi2Zj6bHdS9oW
         JVAOUxPEjhw3tN99drEJKM/8pem134A9pluzJ90fdWaqotGXjg8uLPt6r/fpP/ELNHiF
         rFpDpWtM5IQOCxoByFOW4OCr1uunESOkc7Lla984BUIvUk7KaqBrXJP5rPrmSy37cCss
         X2fH9P64SAfrcc9GjpE3R6Ezc3/dBtM2DKpMri2fUt7372ykla7DIzmYEsWriRxVCmrO
         +OKMYvLCkLGOCAFLy4SxnZCc9uhFrh725nIvow0slp+PbF3OyB3nrCmY7Pvmu0IJZh+M
         gm6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401951; x=1798006751;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wFmFFxaTpYHCgAxfg55UTf89SD6orgxO4xPlQHeKLMM=;
        b=eday4fQGoCby/WFcCivawYfZ2C64ixfELKz3H6s0rOQgUoS0w3ru7SsNhgSrbcCF0U
         5asq/+E0ObFBnXXT/Yl8s/FajTD7KlEqcMD2wrQudUbmuZ2XgIXPAW36EwkI8itRueea
         QbOAI9M6H5pHXgO/4AlAHhXTB+CB5y8YjDigYzztPkx2TzddXEfffs31fy2VHHPxriTD
         pcWC1xMx6zS8Qcd/LEJrhHjo/2eLUCbl2MiIfdb4XPqbgarMP71bya8CrZbL7/FIaD2q
         RRQ0vk47FlICqukIrW2zZ7Ky3cmcO/H0wAuRsEYbAc4OOLynvZdeL8F2SrM/528daicK
         zv2Q==
X-Gm-Message-State: AB4q+uFk2BsS1PNnxCH3p0r7nAqWYPUool1uuqXpJG0hQcyBr1rJIZYH
	HWBQh9cvEiq+igD6v5bIohe6Ns2oO7RFhiZeQVWmRsNhC5nSgh/jj13savRWQSWP7mo=
X-Gm-Gg: AZFdTZfyWH1fsB4cKZ8+zrFv5ST7QCkeZ9K9+YqK6e3u5gMgQqjzxS3s8kTRbEfvd72
	QpjtHJhwlD5ioEDjBRXZcz0aFeA7GnuG20IEFqcHuem2KcID4dP4Vn3XWLL5lMpqBP3E2cJbXIp
	INs7SHyaLnsG9bfOc+PJkAYyfUDJXEJC+Cy59rWHjc6WBuUUQA6B/p+FH6A2OgpX65gmOhP6z8W
	w0mMHLcIof1/xGVy3uHDKPwsFDwdtOIPua6G+KfoxhmFGuMpLK0Php+L5CXjs1WvDUtuqv5H7Uc
	sVeHuS0yTT6sozvyawIyMH754TDMG4MzGT9jTnOtt8Uozu9z/T7ekoeXu4eoLzk58JFOa8s7c+K
	40qBiVK0G3d0vRs+Sysbc9sOIHNNMPLHevqxkgew2Pq72IlkLUK8OWIYTVp2ruOUCeCFeyi4QsF
	Rq1we0ru48BIiIKHFL0qoeKfVdkDF/xjNIqYGqkMuv2wJUxbm2I99QimysB0X17LeGI+YnlvZHr
	xe8OSKoSu5/NPfP9DXkrT+I0jdI7xSJOMk1lDduuNouWw+pfRIyEZuH7CSQ8lYBTCMFZaGd4M8b
	/fRZnjHt4PA9fTIJuRufGbUoHnMAvyBxYUFyHOvSPb3HsWyXdQ+9rhr+zl1aSk9owSWXHwpiIFE
	yFh2lJPF4IzTXeBUKbf34CFsP2t5EvLiB/n3mBxTY+yv+Nx1uKFImpYha2IO+tQBxf/bO7RMwzn
	xt4QvlBX/RWC9hegleEeR1KZCKW+7LHVTSr2PvetjsCovv3LFXszSp+7yWXFcO8UE5i3lkda7h+
	FitTXd3aLDy45SiwKOdwEE/GjeGmE3j+0CKh76ihLnbVgEkM3nuslvlbtDOijnRCz+X+utsPjkC
	JTgOW8tWi6xdOjvehea6R+sldrA=
X-Received: by 2002:a05:701a:cc06:10b0:1b7:721e:ec17 with SMTP id a92af1059eb24-1b8ed826e1dmr1183775c88.7.1797401950860;
        Tue, 15 Dec 2026 22:19:10 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841bdb5csm8706429c88.9.2026.12.15.22.19.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:19:10 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 1/2] python3-py7zr: Use pycryptodome instead of pycryptodomex
Date: Tue, 15 Dec 2026 22:19:06 -0800
Message-ID: <20261216061907.144465-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216061907.144465-1-khem.raj@oss.qualcomm.com>
References: <20261216061907.144465-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 16 Dec 2026 06:19:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134512
Content-Type: text/plain; charset="utf-8"

oe-core dropped python3-pycryptodomex with the pycryptodome 4.x
upgrade; pycryptodome no longer releases the pycryptodomex variant
(Cryptodome namespace). py7zr then fails to build world with:

  ERROR: Nothing RPROVIDES 'python3-pycryptodomex'

Backport the upstream change that imports from the Crypto namespace,
and depend on python3-pycryptodome.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...lace-pycryptodomex-with-pycryptodome.patch | 58 +++++++++++++++++++
 .../python/python3-py7zr_1.1.4.bb             |  6 +-
 2 files changed, 62 insertions(+), 2 deletions(-)
 create mode 100644 meta-python/recipes-devtools/python/python3-py7zr/0001-chore-replace-pycryptodomex-with-pycryptodome.patch

diff --git a/meta-python/recipes-devtools/python/python3-py7zr/0001-chore-replace-pycryptodomex-with-pycryptodome.patch b/meta-python/recipes-devtools/python/python3-py7zr/0001-chore-replace-pycryptodomex-with-pycryptodome.patch
new file mode 100644
index 0000000000..fd13624d76
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-py7zr/0001-chore-replace-pycryptodomex-with-pycryptodome.patch
@@ -0,0 +1,58 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Hiroshi Miura <miurahr@linux.com>
+Date: Thu, 29 Oct 2026 10:42:01 +0900
+Subject: [PATCH] chore: replace `pycryptodomex` with `pycryptodome`
+
+- Updated dependency in `pyproject.toml` to `pycryptodome`.
+- cryptodomex package is no longer released from the pycryptodome project, so migrate to the main package.
+- Replaced imports from `Cryptodome` to `Crypto` in relevant modules and tests to align with the new library.
+
+Upstream-Status: Backport [https://github.com/miurahr/py7zr/commit/a03eb532b36a9742d0e9a2f999d3d76a61a99778]
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ py7zr/compressor.py        | 4 ++--
+ pyproject.toml             | 2 +-
+ tests/test_extra_codecs.py | 2 +-
+ 3 files changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/py7zr/compressor.py b/py7zr/compressor.py
+index 0f367fbe..09ed8383 100644
+--- a/py7zr/compressor.py
++++ b/py7zr/compressor.py
+@@ -33,8 +33,8 @@
+ import bcj
+ import inflate64
+ import pyppmd
+-from Cryptodome.Cipher import AES
+-from Cryptodome.Random import get_random_bytes
++from Crypto.Cipher import AES
++from Crypto.Random import get_random_bytes
+ 
+ from py7zr.exceptions import PasswordRequired, UnsupportedCompressionMethodError
+ from py7zr.helpers import calculate_crc32, calculate_key
+diff --git a/pyproject.toml b/pyproject.toml
+index 01ee2281..3b749655 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -27,7 +27,7 @@ classifiers = [
+ ]
+ dependencies = [
+       "texttable",
+-      "pycryptodomex>=3.20.0",
++      "pycryptodome>=3.20.0",
+       'brotli>=1.2.0;platform_python_implementation=="CPython"',
+       'brotlicffi>=1.2.0.0;platform_python_implementation=="PyPy"',
+       'psutil;sys_platform!="cygwin"',
+diff --git a/tests/test_extra_codecs.py b/tests/test_extra_codecs.py
+index 6138b4eb..66b5ffab 100644
+--- a/tests/test_extra_codecs.py
++++ b/tests/test_extra_codecs.py
+@@ -7,7 +7,7 @@
+ import zlib
+ 
+ import pytest
+-from Cryptodome.Cipher import AES
++from Crypto.Cipher import AES
+ 
+ import py7zr
+ import py7zr.compressor
diff --git a/meta-python/recipes-devtools/python/python3-py7zr_1.1.4.bb b/meta-python/recipes-devtools/python/python3-py7zr_1.1.4.bb
index 102d4964eb..3d763a0a7d 100644
--- a/meta-python/recipes-devtools/python/python3-py7zr_1.1.4.bb
+++ b/meta-python/recipes-devtools/python/python3-py7zr_1.1.4.bb
@@ -4,7 +4,9 @@ LICENSE = "LGPL-2.1-or-later"
 SECTION = "devel/python"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=4fbd65380cdd255951079008b364516c"
 
-SRC_URI = "git://github.com/miurahr/py7zr.git;branch=master;protocol=https"
+SRC_URI = "git://github.com/miurahr/py7zr.git;branch=master;protocol=https \
+           file://0001-chore-replace-pycryptodomex-with-pycryptodome.patch \
+           "
 SRCREV = "c717d21171bdc66b6370040dc95a6ce9036f4d40"
 
 CVE_PRODUCT = "py7zr"
@@ -19,7 +21,7 @@ DEPENDS += "\
 "
 
 RDEPENDS:${PN} += "\
-    python3-pycryptodomex \
+    python3-pycryptodome \
     python3-multivolumefile \
     python3-pybcj \
     python3-inflate64 \
