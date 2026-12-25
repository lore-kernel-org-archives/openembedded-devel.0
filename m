Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.33407.1798233564575472923
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 13:19:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=c0/bAENJ;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33fb4680717so5240272eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 13:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798233564; x=1798838364; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SX6Oa1fwt7pQ4hA6SD1x3nNGT/E6PeIScvOBH6ZMza0=;
        b=c0/bAENJXx6viHpbHETmNskYkp2adIGAtkSgILT2jOVEC02w0rVXcOK+VB3rs0bz7F
         jTauJ9zviRWZgNngUGb9TXJ7C4/6aSUZEHnwkoQFodbkKVpjXeeH2ocmvas1iuPm6779
         37ev9Cjow2w2IjJOdvse0hJinVml2ebvtFzkWjq0EGS+4zYbOSt6QDgsAjAe6RnbgidM
         0dFJsHnvwuaJerbwV0DSDTvKfNB0aevRfYPiEViDbPUBFTJqOmnS4q/2Y0Oaiktl9+9k
         /ACumudES1Q3utOpW2LXN4S9YbfoCiLOyScFfAKfcBpBCs77Z0sAkGSavmXxHTsgZfp5
         iI0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798233564; x=1798838364;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SX6Oa1fwt7pQ4hA6SD1x3nNGT/E6PeIScvOBH6ZMza0=;
        b=rpRSN3GwpPpclNfkuKYPdAm6guH6qXum0p4dX6lOA7s9LbpSTxIb9ja9NDta3j4d/e
         F8BNf0UlXzoSTZOwrGBvc0isVOOSpf/HjQixmIYQ/vu5KbmOlcbFqsKcoH6bS7E1+RBU
         L0tMQVx0nVSAm7L0h1sCH41oVe1nVv3neGCgoLldymdtdBYechC83ZkBhlclNHUJAOsj
         hXSu+K+m4yVnsY42drcU4GRigCHts5mJVKnQ8SfXycIlxxUvc9tscdo6qGj0MIqzloyF
         I0l8nCkpV6czRPJEYwdWDi1Ycwy1Gwf0Cr5NI/wr8omCK1t+apOXQYqH8L1RCOrdAuZ6
         yLfw==
X-Gm-Message-State: AB4q+uFX5N6w0ipjgSzv4mJgjS2DjKiMxWNRx43tekGXDMqo7C2/vMJL
	9IoWaezIhM8Vyqt8R25/WIrTQLUcPoIel0/a7gkqjrT3DFzw6SjzE9zn1KsIzfSIG04=
X-Gm-Gg: AZFdTZdEZapmiCWVzGYoYESofW/oGaYvVcZUJa+yydwTcDAabjGYRM5e4dHGuHAdDlt
	oeozjGj++T4Jdjfpd7Mz5FtfjduInmx6jG4q/Y1wp2BKkY5YAe3rjr3lZE8tHAvTucGBLvRTl6r
	RVfhYLlFn3VHRfZQOHQSrZxdA2iLxC3HVZpTmGH4m1ESoq+DYutPZGdEfreepBJblmuMBve+7HR
	Tli3HjVvuSg8WRAbJPVcWMwabt925xw1/5EP0BnOE6hjB9STnf4UooJgyQG69cQdDwZnXoSRwop
	14lZJ42QmsxKw/5lyGmqTuNnbVyYzk8UKJpZJyXKw7EiHwTs8SJy/qcFW4k/I8H4RORCBlO/WWO
	XFPsvrCi0XtpU5yzf+FwW7uFOKmHeDsZcGlBNAdnzy5neFK0kLnedV/nr/QsI10CAsAk0n1Edb+
	l8AKpUSZmfndDFAz87w3wsWdmnp0jwjAXV8/V/KxqoZFci2zjQPDuJikmzBCpJvjqNIfkB/5p/e
	8TkV+EhssE0SK8gmFS6YyayikXTl64Guxoo0rwWjYJM+7rk9GbVYvE6uHuIdDNbqAYEY8L0uejm
	j+CjiRagyGwaDQ+uIoI9U+vJgUpm77Q8mBQCRIq851KgWHT8rMcUkX+BBLCoYGJACyydhikYeam
	bSNGL6VYQY9hKIAfCNSyRpxT4s8BAgMVZ58aYEDUzaH6RtJBuuToxmbOh1mutoQSntn1o3zuabU
	GZX8oK0T56rseeb8R3q1qG4UHn18jrXrIF0631+t/KTkVg7BS6Mo7bdrqJuNZN+GLR/HQkOQhki
	XE3cPmbduYDXvEf2RwdvrwK24x9E8nFSC+z7CztriOJRlnpNzPy8iDiapUIXnfn+QlMUcZlKC4F
	wP8WLNY+iLQbbRTk0u3RqA0zcdk=
X-Received: by 2002:a05:693c:62db:b0:38d:2baa:fd4d with SMTP id 5a478bee46e88-38d2bab0088mr4425716eec.22.1798233563821;
        Fri, 25 Dec 2026 13:19:23 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm18896281eec.20.2026.12.25.13.19.22
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:19:23 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 7/7] python3-yappi: Upgrade 1.7.7 -> 1.7.8
Date: Fri, 25 Dec 2026 13:19:14 -0800
Message-ID: <20261225211914.3868265-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225211914.3868265-1-khem.raj@oss.qualcomm.com>
References: <20261225211914.3868265-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 21:19:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135053
Content-Type: text/plain; charset="utf-8"

- fix detection of suspended coroutines on Python 3.15
- fix reference leaks of function names, module names, thread IDs and code
  objects
- speed up wall-clock profiling of concurrent coroutines
- get_func_stats() honors tag=0 and ctx_id=0, and no longer changes the
  counters of running calls
- fix recursive call counts in pstat exports and child function averages
- run profiled scripts in their own __main__ module

Drop 0003-Detect-suspended-coroutines-on-Python-3.15-and-newer.patch and
0004-tests-Look-up-thread-stats-by-thread-id.patch, both are merged
upstream.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...-coroutines-on-Python-3.15-and-newer.patch | 44 -----------------
 ...ts-Look-up-thread-stats-by-thread-id.patch | 49 -------------------
 ...-yappi_1.7.7.bb => python3-yappi_1.7.8.bb} |  6 +--
 3 files changed, 2 insertions(+), 97 deletions(-)
 delete mode 100644 meta-python/recipes-devtools/python/python3-yappi/0003-Detect-suspended-coroutines-on-Python-3.15-and-newer.patch
 delete mode 100644 meta-python/recipes-devtools/python/python3-yappi/0004-tests-Look-up-thread-stats-by-thread-id.patch
 rename meta-python/recipes-devtools/python/{python3-yappi_1.7.7.bb => python3-yappi_1.7.8.bb} (75%)

diff --git a/meta-python/recipes-devtools/python/python3-yappi/0003-Detect-suspended-coroutines-on-Python-3.15-and-newer.patch b/meta-python/recipes-devtools/python/python3-yappi/0003-Detect-suspended-coroutines-on-Python-3.15-and-newer.patch
deleted file mode 100644
index af8a3d40c8..0000000000
--- a/meta-python/recipes-devtools/python/python3-yappi/0003-Detect-suspended-coroutines-on-Python-3.15-and-newer.patch
+++ /dev/null
@@ -1,44 +0,0 @@
-From fd1c436878b1ce7743ca921fd0cc3e52ef829859 Mon Sep 17 00:00:00 2001
-From: Khem Raj <khem.raj@oss.qualcomm.com>
-Date: Tue, 24 Nov 2026 22:09:38 -0800
-Subject: [PATCH] fix: detect suspended coroutines on Python 3.15+
-
-IS_SUSPENDED() checks the current instruction for YIELD_VALUE only when
-the minor version is exactly 14. On Python 3.15 it falls through to the
-gi_frame_state check meant for Python < 3.13, which never reports the
-frame as suspended, so every resume of a coroutine is counted as a new
-call and the asyncio tests fail, e.g.:
-
-  test_asyncio.SingleThreadTests.test_issue58
-  AssertionError: 2 != 4 : async_sleep 2 0 4.005451 2.002725
-
-Use the instruction check for 3.14 and later, and switch these guards
-to PY_VERSION_HEX like the rest of the file.
-
-Tested with Python 3.15.2 (test_asyncio and test_asyncio_context_vars
-went from 6 failures to passing) and Python 3.14.
-
-Upstream-Status: Submitted [https://github.com/sumerc/yappi/pull/223]
-AI-Generated: Uses Claude Code
-Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
----
- yappi/_yappi.c | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/yappi/_yappi.c b/yappi/_yappi.c
-index 1dbb72e..e599c9e 100644
---- a/yappi/_yappi.c
-+++ b/yappi/_yappi.c
-@@ -229,10 +229,10 @@ IS_SUSPENDED(PyFrameObject *frame) {
-     if (gen == NULL) {
-         return 0;
-     }
--#if PY_MAJOR_VERSION >= 3 && PY_MINOR_VERSION == 14
-+#if PY_VERSION_HEX >= 0x030E0000  // Python 3.14+
-     unsigned char curr_op_code = (*frame->f_frame->instr_ptr).op.code;
-     suspended = curr_op_code == YIELD_VALUE || curr_op_code == INSTRUMENTED_YIELD_VALUE;
--#elif PY_MAJOR_VERSION >= 3 && PY_MINOR_VERSION == 13
-+#elif PY_VERSION_HEX >= 0x030D0000  // Python 3.13
-     suspended = FRAME_STATE_SUSPENDED(gen->gi_frame_state);
- #else
-     suspended = gen->gi_frame_state == FRAME_SUSPENDED;
diff --git a/meta-python/recipes-devtools/python/python3-yappi/0004-tests-Look-up-thread-stats-by-thread-id.patch b/meta-python/recipes-devtools/python/python3-yappi/0004-tests-Look-up-thread-stats-by-thread-id.patch
deleted file mode 100644
index bd2ef59ecd..0000000000
--- a/meta-python/recipes-devtools/python/python3-yappi/0004-tests-Look-up-thread-stats-by-thread-id.patch
+++ /dev/null
@@ -1,49 +0,0 @@
-From 11b7485d904da0fe2c5f3dc9bc71285a99b57f05 Mon Sep 17 00:00:00 2001
-From: Khem Raj <khem.raj@oss.qualcomm.com>
-Date: Fri, 4 Dec 2026 18:30:56 -0800
-Subject: [PATCH] tests: Look up thread stats by thread id in
- test_context_cbks_reset_to_default
-
-The test assumed ThreadA, which burns 50ms of CPU, sorts before the main
-thread by ttot. The main thread also accumulates CPU time while gevent
-creates its hub for the greenlet, and on a slow or loaded machine (e.g.
-a QEMU guest) that can exceed 50ms, swapping the order:
-
-  AssertionError: 140529029749696 != 140528074962624
-
-Match the stats to threads by tid instead of relying on the sort order.
-
-Upstream-Status: Submitted [https://github.com/sumerc/yappi/pull/224]
-
-Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
----
- tests/test_gevent.py | 13 +++++++++----
- 1 file changed, 9 insertions(+), 4 deletions(-)
-
-diff --git a/tests/test_gevent.py b/tests/test_gevent.py
-index ed9e6ae..882d51a 100644
---- a/tests/test_gevent.py
-+++ b/tests/test_gevent.py
-@@ -151,13 +151,18 @@ class TestAPI(GeventTest):
-             len(tstats), 2, "Incorrect number of contexts captured"
-         )
- 
--        # First stat should be of threadA since it is sorted by ttot
--        statsA = tstats[0]
-+        # Look the stats up by thread id: the main thread can use more CPU
-+        # than threadA (e.g. while gevent creates its hub), so the ttot
-+        # order is not fixed.
-+        stats = {s.tid: s for s in tstats}
-+        main_thread = threading.current_thread()
-+        self.assertEqual(set(stats), {t.ident, main_thread.ident})
-+
-+        statsA = stats[t.ident]
-         self.assertEqual(statsA.tid, t.ident)
-         self.assertEqual(statsA.name, t.__class__.__name__)
- 
--        statsMain = tstats[1]
--        main_thread = threading.current_thread()
-+        statsMain = stats[main_thread.ident]
-         self.assertEqual(statsMain.tid, main_thread.ident)
-         self.assertEqual(statsMain.name, main_thread.__class__.__name__)
- 
diff --git a/meta-python/recipes-devtools/python/python3-yappi_1.7.7.bb b/meta-python/recipes-devtools/python/python3-yappi_1.7.8.bb
similarity index 75%
rename from meta-python/recipes-devtools/python/python3-yappi_1.7.7.bb
rename to meta-python/recipes-devtools/python/python3-yappi_1.7.8.bb
index 8c4546fe76..1129aa3668 100644
--- a/meta-python/recipes-devtools/python/python3-yappi_1.7.7.bb
+++ b/meta-python/recipes-devtools/python/python3-yappi_1.7.8.bb
@@ -4,13 +4,11 @@ HOMEPAGE = "https://github.com/sumerc/yappi"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=71c208c9a4fd864385eb69ad4caa3bee"
 
-# 1.7.7 is tagged on GitHub but was never uploaded to PyPI
+# From git: 1.7.7 was tagged on GitHub but never uploaded to PyPI
 SRC_URI = "git://github.com/sumerc/yappi.git;protocol=https;branch=master;tag=v${PV} \
            file://0002-Fix-import-of-tests.utils-to-enable-pytest.patch \
-           file://0003-Detect-suspended-coroutines-on-Python-3.15-and-newer.patch \
-           file://0004-tests-Look-up-thread-stats-by-thread-id.patch \
            "
-SRCREV = "d6593ea0bce0a13c65bd44511c3cee858b5985e8"
+SRCREV = "e28dbb4c2f462abdc96ef24f9dba0dc7be78dbbf"
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 inherit python_setuptools_build_meta ptest-python-pytest
