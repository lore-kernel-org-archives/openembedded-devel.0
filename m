Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.21409.1796157792276227514
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 12:43:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=mqNAJZ/E;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38431138772so16711529eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 12:43:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796157792; x=1796762592; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DMz3x8nVXQ7ve2LwZLK1o12Kz/n7Ys3wWi/1Q7HhYXc=;
        b=mqNAJZ/EJMXa2uopIc+PXD5Vyu9zVqmHR6En5LKpS7ErgGo2anOoN+gQDfVSur5+1E
         p06jmKxX4xP+UttQhU/f4gnT7uwH2Rdi9uFDJ+F5gjMkpu2Jk9bPPX/8K27Bhls/HKsF
         btqpdWNTSXRr0Ff0YQw92/pw2aAg4PneSdRB3bqmDIPLEI9afDG6FC/rUnM3IqTS5ngs
         eIXkRWxNyygNV8MfQRJ83fOKtwlxy76ujhfXXkItLJ3v1k9Mz0Gw2O154HI3sRNqsaGJ
         hjjzuTHzH910WDoZhscfXxG8wgJSxcI1e/xSo2p5/vwhld61HirZ3fjzhxjidAngBjuG
         hqhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157792; x=1796762592;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DMz3x8nVXQ7ve2LwZLK1o12Kz/n7Ys3wWi/1Q7HhYXc=;
        b=ouxIs0CmVnU4OeBnuFX72RLN7vdLrPnn3SuTMeSkFUXTiazUITGVDjs22/H8dE3u1z
         lFA0KUbpWMOoGYiKN5ZIX7X7KbxBgRzbYaLn7XhHLvlIq4mpAeJ0yUTbdihesr0sP+L+
         DhaWOu5l56oFy3UcMn/3DufR7EKnDQyLqcV+QIVyseMfk/CbkEyiIlOv83aYxzaA0zJ2
         PMvD0Je0BNhpqmNd+ootqdjmZtHF//3ZUeNZvGDy6P5vO5YtSJKacgws8w9Z3MXcIE+i
         mYs2Z/4kBuUvTz3pCiAvSm352DbNol/nI9n1eVmzR6SomBKnn7LGZ46MFWzggCcXdIJs
         Itkg==
X-Gm-Message-State: APuU4Z/SNPp3HFJENsN2CCBgMaoT34/Dsqsd1VpOsViNIgyHH+uiK0ZV
	g/ksprCRHDoaM9kojopP9bBw7jYDq5vHvm/xSe9zVxFauq7H1hrtqWzQFFPwy12C
X-Gm-Gg: AZFdTZfXycyXtq0j2KtCrVdeRN5VD8KSl5uIL+pXiiGbqFjI3yILF5abqbJuAYnMm3U
	LgGVX+w6J5oE1bMMsRbsEvqq1Ox1UGm3+4+aVefL7ejbS9C0kJorKgIQ9rVqZ7TrJTMiKe3SU/x
	QSz8eHAHdh3rteJU6CVYKAIkRMDVXdJntbzrCsYc5p1dlvajQUJGmurNXbppS4CrM+lGkTxHHZW
	lX7maLHOYFQEXAtaUBtpWJ8vgQ78IdSpsVDaQhs4sEc6TRQ7xh8gDX33oZkXj26aJsqzGdduUOS
	jZvH53iRM/8FVmN8jP5iabkmjqesjYMecOHvzJE5xURorA8IOKRBVgO2mlTnZTIVl3Pi9RdVG7X
	78tyJkNFLR/lnd4Izegxl2FOtru55/6mSn6Ox+s8oP1msS19utoQFevEHQN1e4oXk57+sC6/D2t
	8OWdBrCoLISnPO13SBekiygtunFpc7uNPsMtr6RFAb3kDrxI8JxN18LFAIs/84GPXPDuzVnqfoH
	SvK5Gtxnv1auFzW65teDwzYyfWf0bMzgOlCUHg01fsl3li2yRXsPBAYqcOL912rkcpRYcR5RDjS
	0KGxrL6Ln+gUGimkWf4biQUGInUAwUBHLO3JvIOrQVqY9HW7zHAIHa/6x5VMFtp44ZvLSq7bppt
	q++knpVqBX9itNK2nVySe+kYZf33YAnY/k95kmmpuR+w4uVvT8McSN0BNplYUcBq36M7PwvqwQ7
	1Mk7Xp/5zlnNMgBv1lrsXhRaRbu4GoX2vF4hGzdmTn0HWaO90cmPNvai4YYwkMhp3f5Mx+RepyV
	a25/QzkPNUd+pBZwhVsu77G5Pz9mxmDcTka9ldAkaIhkosRLJiECT5ybV66YdGUjT2CmEBel4EC
	Nff7
X-Received: by 2002:a05:693c:4143:10b0:36a:1f4f:3e9 with SMTP id 5a478bee46e88-386b1067bf5mr32256491eec.20.1796157791399;
        Tue, 01 Dec 2026 12:43:11 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38730405b61sm269930eec.24.2026.12.01.12.43.10
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:43:10 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][PATCH] python3-scapy: Fix NetBSD 11.0 read_routes6() ptest on musl
Date: Tue,  1 Dec 2026 12:43:09 -0800
Message-ID: <20261201204309.161146-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 20:43:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133782
Content-Type: text/plain; charset="utf-8"

scapy 2.8.0 added a NetBSD 11.0 i386 read_routes6() test with the same
IPv4-compatible routes (::127.0.0.0, ::224.0.0.0, ::255.0.0.0) as the
NetBSD 10.0 one. musl's inet_ntop() prints these as ::7f00:0 etc., so
the new test fails on musl while the 10.0 one is already covered by
0004-test-don-t-depend-on-libc-formatting-of-IPv4-compati.patch.
Extend that patch to normalise the expected values in both tests.

Checked in a musl qemux86-64 rootfs and on glibc: all 15 mocked BSD
route tests pass.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...d-on-libc-formatting-of-IPv4-compati.patch | 29 ++++++++++++++-----
 1 file changed, 21 insertions(+), 8 deletions(-)

diff --git a/meta-networking/recipes-devtools/python/python3-scapy/0004-test-don-t-depend-on-libc-formatting-of-IPv4-compati.patch b/meta-networking/recipes-devtools/python/python3-scapy/0004-test-don-t-depend-on-libc-formatting-of-IPv4-compati.patch
index cc238fbd12..36cd9c36b5 100644
--- a/meta-networking/recipes-devtools/python/python3-scapy/0004-test-don-t-depend-on-libc-formatting-of-IPv4-compati.patch
+++ b/meta-networking/recipes-devtools/python/python3-scapy/0004-test-don-t-depend-on-libc-formatting-of-IPv4-compati.patch
@@ -1,28 +1,28 @@
-From 7602260f82f54cf9b179549c5b03866ec16f68d5 Mon Sep 17 00:00:00 2001
+From 6c1fcc77d11ca1a36a999cb4c0426e8c032c7972 Mon Sep 17 00:00:00 2001
 From: Khem Raj <khem.raj@oss.qualcomm.com>
 Date: Sun, 27 Sep 2026 15:54:57 -0700
-Subject: [PATCH 4/4] test: don't depend on libc formatting of IPv4-compatible
+Subject: [PATCH] test: don't depend on libc formatting of IPv4-compatible
  addresses
 
-The NetBSD read_routes6() test compares route prefixes such as
+The NetBSD read_routes6() tests compare route prefixes such as
 ::127.0.0.0 as strings, but scapy formats them with the libc's
 inet_ntop(). glibc prints IPv4-compatible addresses in dotted form,
 while musl only does so for IPv4-mapped (::ffff:a.b.c.d) addresses and
-prints ::7f00:0, ::e000:0 and ::ff00:0, so the test fails on musl.
+prints ::7f00:0, ::e000:0 and ::ff00:0, so the tests fail on musl.
 Both forms denote the same address; normalise the expected values with
 in6_ptop() so they match whatever the libc produces.
 
 Upstream-Status: Pending
 Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
 ---
- test/regression.uts | 6 +++---
- 1 file changed, 3 insertions(+), 3 deletions(-)
+ test/regression.uts | 12 ++++++------
+ 1 file changed, 6 insertions(+), 6 deletions(-)
 
 diff --git a/test/regression.uts b/test/regression.uts
-index 4c972fa1..b6bb9d6e 100644
+index 1807df6..7786f36 100644
 --- a/test/regression.uts
 +++ b/test/regression.uts
-@@ -3134,9 +3134,9 @@ assert routes == [
+@@ -3595,9 +3595,9 @@ assert routes == [
      ('::', 104, '::1', 'lo0', ['::1'], 1),
      ('::', 96, '::1', 'lo0', ['::1'], 1),
      ('::1', 128, '::', 'lo0', ['::1'], 1),
@@ -35,3 +35,16 @@ index 4c972fa1..b6bb9d6e 100644
      ('::ffff:0.0.0.0', 96, '::1', 'lo0', ['::1'], 1),
      ('2001:db8::', 32, '::1', 'lo0', ['::1'], 1),
      ('2002::', 24, '::1', 'lo0', ['::1'], 1),
+@@ -3660,9 +3660,9 @@ assert routes == [
+    ('::', 96, '::1', 'lo0', ['::1'], 1),
+    ('::', 0, 'fe80::2', 'wm0', ['fe80::a00:27ff:feed:60bb'], 1),
+    ('::1', 128, '::', 'lo0', ['::1'], 1),
+-   ('::127.0.0.0', 104, '::1', 'lo0', ['::1'], 1),
+-   ('::224.0.0.0', 100, '::1', 'lo0', ['::1'], 1),
+-   ('::255.0.0.0', 104, '::1', 'lo0', ['::1'], 1),
++   (in6_ptop('::127.0.0.0'), 104, '::1', 'lo0', ['::1'], 1),
++   (in6_ptop('::224.0.0.0'), 100, '::1', 'lo0', ['::1'], 1),
++   (in6_ptop('::255.0.0.0'), 104, '::1', 'lo0', ['::1'], 1),
+    ('::ffff:0.0.0.0', 96, '::1', 'lo0', ['::1'], 1),
+    ('2001:db8::', 32, '::1', 'lo0', ['::1'], 1),
+    ('2002::', 24, '::1', 'lo0', ['::1'], 1),
