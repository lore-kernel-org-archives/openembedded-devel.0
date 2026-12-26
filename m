Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.39005.1798270084165168520
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 23:28:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=D7tfOWu3;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386bd881d39so5541922eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 23:28:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798270084; x=1798874884; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7td3bwSEr9sJ42h8zMdP7HKUuS1rLFA1hFqxpBw3jU0=;
        b=D7tfOWu3n63wjjcwz2/LmeLpVGvFmG2hCspgPLB+dQbdNGvhtbMg684Mxy7TOshOye
         Gs6o4jXmo50Y5BkItATjQwa7UrpcLKFAXaRCZDNezTeUV0632ko+i1jS8v/YVV8jGTdf
         aXuGY+vJ6s5N5kMg4zPYM5q2hiTf+AlDsWjNI4leM24X02SGCHcr1U6sKWvenneZK847
         QTAQTQyUPIRa2ANlpxsUEIAy78e8D8YWEj6jijaNoFrIiIvV+ygJA+Y4xur1dqnsjZmy
         IjEujWc3xDKh/3alNlo0LtY9ANvwa5SWuZRw0Bdmfps4qG37vV0xl/uaUYSaFjKunL9r
         x8Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270084; x=1798874884;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7td3bwSEr9sJ42h8zMdP7HKUuS1rLFA1hFqxpBw3jU0=;
        b=X00tIqFa5MWNiHpsoESoe8vqONoFejmk3fQxHKZP+uw03atYqgXwM1TKZpY55faTO8
         tgity3jt7DJV6WMcpbPXPzDg1ZXNxlp//wCeGwtgihBCxf99w3dcedJbrVpA+Am4a5pO
         dHodcJ8V/XwdPmbpMQAkpzB3hYQqmVDnYMER6sdExcdqN1XFnM8um+0n0mXbMpmRxYVS
         n+5NFZcYsp5M0SZv15oc1AR6jxSl+AHTrStcjVycRfsSzlYa+UeBTwx9NUkMbwwWr/61
         XwnB0jaycujixCtaWugAqcyxDryGjhGInVEXsSDSCuN/+a0lgX24kBIO4f2y9HMywE+C
         rsaQ==
X-Gm-Message-State: AB4q+uFeeGa+ErHACDhj5Fef9SHnCOcsAJLMOwkLnDvoe14N8ki1p9IU
	RrgHgGsRrnhTtcfoFJhFX75d9jdK7ShD5/LwwR/dmfxVB86oWWDdkGdauv8yT3GrUEA=
X-Gm-Gg: AZFdTZdlsXx6wWAuGUsV6KY9QW9hIKNaTQT+CQPHCME7N0Majp6tW2zIiPC9W5+lojm
	k3yyI60/cZwe3KlZQaQzuay5PQZkqwiuTsK74gyIrpmkgcTrlFPckrfYxG5Bw3nk51DOGAEMKY9
	RxPLH84UxrlyxjF+l2YiE6D3cHPKTDzVVwhdZtu9jlvWd+Ae9h0426dlwCk6VEbHqjZ34JJbdHQ
	kLr0O8RSlQcwVInjtI15GuKRGTElPb1SdtvW7TX6ifiEqMzqRYnYi0zHcCVQaoioByjkNvP5Kgj
	83H5BKZHcTQ+ZMOlHUN3ngMjDPzrT8fxQHpOCtYypKdYBNdcFEAOj7+BdYiLxw1+a3Q5jO6+feh
	s9DWR22IKdGcigVEOKnnyPZMWRv5NgLJk767HCI5C0e6uq+bSWEUR0/YUo/e9bZ7lZemzS/XyIj
	AYnQjubAOjCy9x3mNPtAL24ZdW6Bsu+7Ftmz/1jd6fHtBjX096wM6HAndITvvRJWnfDOFzFN9wA
	p/cXRLIv0MLf3fxr9LRdu6FZcs6jlm/hEzDNkwY/PYvdKUGC8NnbtLMogGKRtyWcVvej3XWWNf2
	lnTIhebs9Sh0Ya3NzAGOjK7MCXRUffFW/oisy4qjw5UFO9TGEwA1jmLOE4aSqH74q/luEYrj5R4
	AMSaObvWBvogDZkt11krGulA55HLVB8qU2aupr89d1FT1fb7Mm3GrYQJTUXSAJImTzKR61XMq0b
	3lIUiqEPzf0J1hjlxWTR6J7DZ+R8Q5yq+3+tqSj1hVrf4R6DnAwnpyHr/B8RAbYkcFOBPSErAUq
	hG8VokrFSCqtlGHkq+PYDOw2Hbxs0f4bDO0OuBYJj2cOx2IDY6QekkeGxc6mEIyyzzp7KSwcZFU
	j43Zymo/Z4wnYi6j/NDCbJv6Yn8=
X-Received: by 2002:a05:7300:bb04:b0:376:6530:248f with SMTP id 5a478bee46e88-38b278d5298mr19695723eec.24.1798270083466;
        Fri, 25 Dec 2026 23:28:03 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm20604021eec.7.2026.12.25.23.28.02
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:28:02 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 02/22] python3-py7zr: Fix the ptests and run them in CI
Date: Fri, 25 Dec 2026 23:27:39 -0800
Message-ID: <20261226072759.648047-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
References: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 26 Dec 2026 07:28:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135059
Content-Type: text/plain; charset="utf-8"

No test ran: conftest.py imports cpuinfo, and the benchmark tests need
pytest-benchmark. Add both, filecmp (python3-compile) and pytest-timeout,
which the tests use to limit their run time.

Five tests compress the liblzma binaries in tests/data/lib, which the
recipe deleted. Ship them in a tar archive that run-ptest unpacks, so
that they are not stripped, checked or taken as shared libraries.

Skip the remote_data test, it downloads large archives from several
sites. Add the recipe to the ptest package list.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../ptest-packagelists-meta-python.inc        |  1 +
 .../python/python3-py7zr/run-ptest            |  6 +++++
 .../python/python3-py7zr_1.1.5.bb             | 22 +++++++++++++------
 3 files changed, 22 insertions(+), 7 deletions(-)
 create mode 100755 meta-python/recipes-devtools/python/python3-py7zr/run-ptest

diff --git a/meta-python/conf/include/ptest-packagelists-meta-python.inc b/meta-python/conf/include/ptest-packagelists-meta-python.inc
index 7924d75862..e8f67df2a1 100644
--- a/meta-python/conf/include/ptest-packagelists-meta-python.inc
+++ b/meta-python/conf/include/ptest-packagelists-meta-python.inc
@@ -152,6 +152,7 @@ PTESTS_SLOW_META_PYTHON = "\
     python3-orjson \
     python3-pillow \
     python3-pint \
+    python3-py7zr \
     python3-pykickstart \
     python3-pyro5 \
     python3-pytest-localserver \
diff --git a/meta-python/recipes-devtools/python/python3-py7zr/run-ptest b/meta-python/recipes-devtools/python/python3-py7zr/run-ptest
new file mode 100755
index 0000000000..fccf83a3ca
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-py7zr/run-ptest
@@ -0,0 +1,6 @@
+#!/bin/sh
+
+[ -d tests/data/lib ] || tar -xf tests/data/lib.tar -C tests/data
+
+# the remote_data test downloads large archives from several sites
+pytest --automake -m "not remote_data"
diff --git a/meta-python/recipes-devtools/python/python3-py7zr_1.1.5.bb b/meta-python/recipes-devtools/python/python3-py7zr_1.1.5.bb
index 75f8f687f7..ca620f96eb 100644
--- a/meta-python/recipes-devtools/python/python3-py7zr_1.1.5.bb
+++ b/meta-python/recipes-devtools/python/python3-py7zr_1.1.5.bb
@@ -4,7 +4,9 @@ LICENSE = "LGPL-2.1-or-later"
 SECTION = "devel/python"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=4fbd65380cdd255951079008b364516c"
 
-SRC_URI = "git://github.com/miurahr/py7zr.git;branch=master;protocol=https;tag=v${PV}"
+SRC_URI = "git://github.com/miurahr/py7zr.git;branch=master;protocol=https;tag=v${PV} \
+           file://run-ptest \
+           "
 SRCREV = "a30cd1c90d91d76e03e27911ba96d907acf29747"
 
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
@@ -34,14 +36,20 @@ RDEPENDS:${PN} += "\
 "
 
 RDEPENDS:${PN}-ptest += "\
-    python3-texttable \
-    python3-requests \
-    python3-pytest-httpserver \
+    python3-compile \
     python3-psutil \
+    python3-py-cpuinfo \
+    python3-pytest-benchmark \
+    python3-pytest-httpserver \
+    python3-pytest-timeout \
+    python3-requests \
+    python3-texttable \
 "
 
 do_install_ptest:append() {
-    # Remove liblzma pre-stripped binaries because they are not
-    # neeed and to avoid the already-stripped QA errors
-    rm -rf ${D}${PTEST_PATH}/tests/data/lib
+    # The liblzma binaries of other architectures are only test input. Pack
+    # them so that they are not stripped, checked or taken as shared libraries.
+    tar -C ${D}${PTEST_PATH}/tests/data --sort=name --mtime=@${SOURCE_DATE_EPOCH} \
+        --owner=0 --group=0 --numeric-owner -cf ${D}${PTEST_PATH}/tests/data/lib.tar lib
+    rm -r ${D}${PTEST_PATH}/tests/data/lib
 }
