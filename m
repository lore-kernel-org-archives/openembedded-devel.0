Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28549.1796028438798705840
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DsiQpZwF;
 spf=pass (domain: gmail.com, ip: 209.85.210.182, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b58d6f67a5so4913099b3a.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028438; x=1796633238; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8QMu1CGy+zTwSX48Fm0vejAV+V8kp7sJ8ZgG9Zq6EMA=;
        b=DsiQpZwF7NZkGwtpcQmnt3Rl3+sJznVd7tcxBvEkLyp90g76ufhP/r2Wukit/RcUOf
         Qu8iadlaTd7tacf0uFMcwZuRVj3X/N4ef6fxW9qxSKcdR0+XH/yu3h/M7DmhF7GHGxLY
         L14FWZlLIwpoPdqFRDS5DtT+XXiafzA6g+0hM+xkdHFBn05ShAd1oUapoqwObcOibl7u
         V62Tk6843nkKLsAFknA2If02YDDdNq2T9M0GKmQIePfK8W/qGKywayD0Qy6MMxYywric
         LY1ZMnQTyqFczOwyke0TNMr5CbALsqbslE6ItThp0j9ffOWU/e576Hw4evDEaEN+R+lE
         2YXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028438; x=1796633238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8QMu1CGy+zTwSX48Fm0vejAV+V8kp7sJ8ZgG9Zq6EMA=;
        b=aCfs5+XgXdrB06D+nnucPeIQwXjcSXFibNgB+dQE8tlmtg0jVWZzvc2qn6Za1I3XnZ
         X5SflcAkB36lYzfeEG7m/CDxR+ffd4ePl5+boktLdTfPjNX5EYYF+tgMBnYYjmFVxgJh
         i5ZGqcNa/a0REV6aEFt9FcLArld4F8o5MWEE2CQwfISCWDolLCfP0UD3bXvfQixTpJiv
         PuRpnGBT1u58CgQW3HTSh8h8vVGiAczNTgrwH2UHgr6h4bTjnklpYE4r9Wh91nEwbqRQ
         edtzhiakHrqLZvmAVnxpIUwG/VcyNDRDOTt/XiNiekkvFI6nL+KKNCRvijtjqdqYD8ff
         NW3Q==
X-Gm-Message-State: APuU4Z+CMOeMbZhRNIquff+/CLw0YxRSdspMTiDWVgZmuQb2OpWHpP8b
	w6dAC2CMv/x1v+4txqa2W3CEJFDwqHxMCt/nM4iFOKOW4XFJi3Zy36NTzxpnHznH
X-Gm-Gg: AZFdTZcN3cgQG6KVqga6ZcXNGSF7WJfIWlqfGOzBRcXKnZvhUqRsGMqtnJHe9Qbc60j
	qthy/RaEk2UBYKJQGJilMWKK6Kl9DHI+UPQt0yhkDcuLFtT3mqkgvdMt4eNTxDqxH5IYYvKKXS2
	tmRhmF+KFNpR2tubE54D1YlDr5hIEisZyBcdkmvi6C+IYcvFaMFE64yLFE3xAuWkO+IM9+ypcc2
	eoJ+lwdG11Bb8G9bCLtDNHNFcNairHVnO45cZaOPgPEfLTHD9BeUAgmamph7BWjsj7/L2fsV8Q9
	lds2dBBeAKYQ2Pr1YH00cHM7eL9hLdF9nQg0pZ3pAokax1G6ts7Q8xRDkdqhTsel9nDruBXs8Z7
	UrIIZ9A+IqN9sc9Fcq1Wy4+uK3PJCDTmgGJheiC9tuZM5PEar7dt52QpbQboTV9EOLprwcLp865
	ZwR/S3qOyXEeKlanyHXy/33ShosXALLPg33vwTkESlmRrJ3xW6XGADCk62ifb7pk4Vaon9EweRN
	NXMSI1DPOcTUD8yDf7O0Q/0Qcnc/hikAEnXy4RzR/xlaDPEvonxInXNE5VG7w/A/r9SToYCLJwr
	xPHb2zf7Lp8Poe5G65IAT0xZXVgNaq25NUooPmPOMDIYupbWfln/bBcc0F3kAIT/L/HGoP5rBYG
	Ys+kUN/+e6jPJck1hUAGHofj/cNlKxTdMc4Cbl/Lg/tz/fnydDIn2fxRC2qC5W8nLuVeSeJEudi
	p9mcoxmEKilMwfdyjBjZC3ixYE/N6+Rn/qYYlxLYrJwnbuu9StNgA7sILwY3GqqrJvC3whN5ggn
	rwlE1Fc9guaS6LSjbKEaALaPCiMfkqWw3InKcomig8nfFBrfcT+zJGUwcZaxSAV2Lxu8ehYBugt
	DPbI/0dRpCmiLTxRvMqC1Movcg==
X-Received: by 2002:a05:6a00:23d6:b0:89e:8242:f35f with SMTP id d2e1a72fcca58-8c87bdb52cemr35238793b3a.13.1796028438069;
        Mon, 30 Nov 2026 00:47:18 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:17 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 32/72] mce-test: Update to latest tip on master
Date: Mon, 30 Nov 2026 00:46:03 -0800
Message-ID: <20261130084643.1500716-33-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133469
Content-Type: text/plain; charset="utf-8"

Move SRCREV from 9d11fc3e05ea (2023-06-01) to 32b92b80362f (2026-06-08), 8 =
commits.

Fixes the thugetlb getopt_long() handling and random_offline on AArch64,
lets the APEI/EINJ tests check the EDAC log, and supports dynamic
removal of EDAC driver modules. Drop
0001-gcov_merge.py-scov_merge.py-switch-to-python3.patch and
0001-ltp-pan-fix-wait_handler-declaration.patch, which are now upstream.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...e.py-scov_merge.py-switch-to-python3.patch | 110 ------------------
 ...ltp-pan-fix-wait_handler-declaration.patch |  47 --------
 .../recipes-support/mcelog/mce-test_git.bb    |   4 +-
 3 files changed, 1 insertion(+), 160 deletions(-)
 delete mode 100644 meta-oe/recipes-support/mcelog/mce-test/0001-gcov_merge=
.py-scov_merge.py-switch-to-python3.patch
 delete mode 100644 meta-oe/recipes-support/mcelog/mce-test/0001-ltp-pan-fi=
x-wait_handler-declaration.patch

diff --git a/meta-oe/recipes-support/mcelog/mce-test/0001-gcov_merge.py-sco=
v_merge.py-switch-to-python3.patch b/meta-oe/recipes-support/mcelog/mce-tes=
t/0001-gcov_merge.py-scov_merge.py-switch-to-python3.patch
deleted file mode 100644
index 80b9ae23b3..0000000000
--- a/meta-oe/recipes-support/mcelog/mce-test/0001-gcov_merge.py-scov_merge=
.py-switch-to-python3.patch
+++ /dev/null
@@ -1,110 +0,0 @@
-From 430982376a544bbccaef5006fab94bbc2f1d1711 Mon Sep 17 00:00:00 2001
-From: Mingli Yu <mingli.yu@windriver.com>
-Date: Mon, 13 Apr 2020 07:12:44 +0000
-Subject: [PATCH] gcov_merge.py/scov_merge.py: switch to python3
-
-Make gcov_merge.py and scov_merge.py port to python3.
-
-Upstream-Status: Submitted [https://github.com/andikleen/mce-test/pull/8]
-
-Signed-off-by: Mingli Yu <mingli.yu@windriver.com>
----
- tools/scripts/gcov_merge.py | 12 ++++++------
- tools/scripts/scov_merge.py | 12 ++++++------
- 2 files changed, 12 insertions(+), 12 deletions(-)
-
-diff --git a/tools/scripts/gcov_merge.py b/tools/scripts/gcov_merge.py
-index 0ac9bed..9f1cb8c 100644
---- a/tools/scripts/gcov_merge.py
-+++ b/tools/scripts/gcov_merge.py
-@@ -1,4 +1,4 @@
--#!/usr/bin/env python
-+#!/usr/bin/env python3
- #
- # Merge gcov graph from several test cases. This can be used to check
- # the coverage of several test cases.
-@@ -11,7 +11,7 @@
- import sys
-=20
- def die(str):
--    print str
-+    print(str)
-     sys.exit(-1)
-=20
- def die_on(cond, str):
-@@ -55,11 +55,11 @@ def merge(gcls1, gcls2):
-         gcl1.merge(gcl2)
-=20
- def gcov_merge(fns, of):
--    f =3D file(fns[0])
-+    f =3D open(fns[0])
-     gcls_base =3D parse(f)
-=20
-     for fn in fns[1:]:
--        f =3D file(fn)
-+        f =3D open(fn)
-         gcls =3D parse(f)
-         merge(gcls_base, gcls)
-=20
-@@ -67,10 +67,10 @@ def gcov_merge(fns, of):
-         gcl.write(of)
-=20
- def usage():
--    print 'Usage: %s <gcov graph files>' % (sys.argv[0])
-+    print('Usage: %s <gcov graph files>' % (sys.argv[0]))
-=20
- if __name__ =3D=3D '__main__':
-     if len(sys.argv) <=3D 1:
-         usage()
--        exit -1
-+        sys.exit(-1)
-     gcov_merge(sys.argv[1:], sys.stdout)
-diff --git a/tools/scripts/scov_merge.py b/tools/scripts/scov_merge.py
-index f83b922..bbcf760 100644
---- a/tools/scripts/scov_merge.py
-+++ b/tools/scripts/scov_merge.py
-@@ -1,4 +1,4 @@
--#!/usr/bin/env python
-+#!/usr/bin/env python3
- #
- # Merge mce serverity coverage file from several test cases. This can
- # be used to check the coverage of several test cases.
-@@ -11,7 +11,7 @@
- import sys
-=20
- def die(str):
--    print str
-+    print(str)
-     sys.exit(-1)
-=20
- def die_on(cond, str):
-@@ -47,11 +47,11 @@ def merge(gcls1, gcls2):
-         gcl1.merge(gcl2)
-=20
- def scov_merge(fns, of):
--    f =3D file(fns[0])
-+    f =3D open(fns[0])
-     gcls_base =3D parse(f)
-=20
-     for fn in fns[1:]:
--        f =3D file(fn)
-+        f =3D open(fn)
-         gcls =3D parse(f)
-         merge(gcls_base, gcls)
-=20
-@@ -59,10 +59,10 @@ def scov_merge(fns, of):
-         gcl.write(of)
-=20
- def usage():
--    print 'Usage: %s <severities coverage files>' % (sys.argv[0])
-+    print('Usage: %s <severities coverage files>' % (sys.argv[0]))
-=20
- if __name__ =3D=3D '__main__':
-     if len(sys.argv) <=3D 1:
-         usage()
--        exit -1
-+        sys.exit(-1)
-     scov_merge(sys.argv[1:], sys.stdout)
---=20
-2.24.1
-
diff --git a/meta-oe/recipes-support/mcelog/mce-test/0001-ltp-pan-fix-wait_=
handler-declaration.patch b/meta-oe/recipes-support/mcelog/mce-test/0001-lt=
p-pan-fix-wait_handler-declaration.patch
deleted file mode 100644
index 3b2e9502ae..0000000000
--- a/meta-oe/recipes-support/mcelog/mce-test/0001-ltp-pan-fix-wait_handler=
-declaration.patch
+++ /dev/null
@@ -1,47 +0,0 @@
-From 3f1f2d143a1e365bb0451609d08194756951099a Mon Sep 17 00:00:00 2001
-From: Martin Jansa <martin.jansa@gmail.com>
-Date: Tue, 22 Apr 2025 18:03:24 +0000
-Subject: [PATCH] ltp-pan: fix wait_handler declaration
-
-to match definition in:
-tools/ltp-pan/ltp-pan.c:wait_handler( int sig )
-
-* fixes build with gcc-15:
-  http://errors.yoctoproject.org/Errors/Details/852857/
-
-ltp-pan.c: In function 'main':
-ltp-pan.c:459:19: error: assignment to '__sighandler_t' {aka 'void (*)(int=
)'} from incompatible pointer type 'void (*)(void)' [-Wincompatible-pointer=
-types]
-  459 |     sa.sa_handler =3D wait_handler;
-      |                   ^
-In file included from ltp-pan.c:67:
-zoolib.h:52:6: note: 'wait_handler' declared here
-   52 | void wait_handler();
-      |      ^~~~~~~~~~~~
-In file included from TOPDIR/tmp/work/core2-64-oe-linux/mce-test/20230601+=
git/recipe-sysroot/usr/include/sys/param.h:28,
-                 from ltp-pan.c:56:
-TOPDIR/tmp/work/core2-64-oe-linux/mce-test/20230601+git/recipe-sysroot/usr=
/include/signal.h:72:16: note: '__sighandler_t' declared here
-   72 | typedef void (*__sighandler_t) (int);
-      |                ^~~~~~~~~~~~~~
-ltp-pan.c:489:17: error: too many arguments to function 'wait_handler'; ex=
pected 0, have 1
-  489 |                 wait_handler(SIGINT);
-      |                 ^~~~~~~~~~~~ ~~~~~~
-
-Upstream-Status: Submitted [https://github.com/andikleen/mce-test/pull/9]
-Signed-off-by: Martin Jansa <martin.jansa@gmail.com>
----
- tools/ltp-pan/zoolib.h | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/tools/ltp-pan/zoolib.h b/tools/ltp-pan/zoolib.h
-index 8b4049e..34ce76f 100644
---- a/tools/ltp-pan/zoolib.h
-+++ b/tools/ltp-pan/zoolib.h
-@@ -49,7 +49,7 @@ extern char zoo_error[ZELEN];
- int lock_file( FILE *fp, short ltype, char **errmsg );
- /* FILE *open_file( char *file, char *mode, char **errmsg ); */
-=20
--void wait_handler();
-+void wait_handler(int sig);
-=20
- /*  char *zoo_active( void ); */
- /* zoo_getname(): create a filename to use for the zoo
diff --git a/meta-oe/recipes-support/mcelog/mce-test_git.bb b/meta-oe/recip=
es-support/mcelog/mce-test_git.bb
index 4a7a4664e0..a9946ec524 100644
--- a/meta-oe/recipes-support/mcelog/mce-test_git.bb
+++ b/meta-oe/recipes-support/mcelog/mce-test_git.bb
@@ -12,10 +12,8 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D0636e73ff0215=
e8d672dc4c32c317bb3"
=20
 SRC_URI =3D "git://git.kernel.org/pub/scm/utils/cpu/mce/mce-test.git;proto=
col=3Dgit;branch=3Dmaster \
     file://makefile-remove-ldflags.patch \
-    file://0001-gcov_merge.py-scov_merge.py-switch-to-python3.patch \
-    file://0001-ltp-pan-fix-wait_handler-declaration.patch \
 "
-SRCREV =3D "9d11fc3e05eae7b454efeb5941beded56f80445b"
+SRCREV =3D "32b92b80362f41fef065730500c139914f3a29cf"
 PV =3D "20230601+git"
=20
 # Upstream has a single ancient tag (v1.0) which is older than the snapshot
