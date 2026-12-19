Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10324.1797657085077297786
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=iLRXYaB9;
 spf=pass (domain: gmail.com, ip: 74.125.82.52, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1c00498b978so396947c88.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657084; x=1798261884; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ogtdgfD2bEUbpudvGqcmc6vdr27Ilho86MCu4/26kzo=;
        b=iLRXYaB9rSKdxoojyrC9wC0goYpdEwUaOH43w9qupx3KeNg/sVPwPq+aU6nnjuJezV
         JYdtduHU4PibMC2Y0DAL8ZFNlu29bbDd5Ra/LBx6H7bqSXuRUAnou/1syBfwxetY8jFz
         3/J6ZaxgZZKr2y9hhitOyq9waI1mEmtH7H+Gh80Rf2+HZPxjqCLbhXnp2srLyuRwxKMu
         q1vO6kNTlrSEvB33A/BPMq1W4DfUD0eDFP7t/vNO+NCHytxMqayVe7V9fuSik7Bh67/g
         pyRKQl48pTLRi2b+ny+CoIgElO8YhImkBuOvNbhEMhceoHqCOHms/JAVj5eQrzuHksgT
         SBfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657084; x=1798261884;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ogtdgfD2bEUbpudvGqcmc6vdr27Ilho86MCu4/26kzo=;
        b=k2CDMuQ0UxQzBmb7HceI1ER2VkoQT4acCWkeenvxy46bguSDiwIVSl+2VF1vnDZ/j3
         K734AmdkMeF3RDXmt0jU4GOxX16QSX4FMweZHu4XyjYwKbhyos/ll8P3rgzS1IRAd8/p
         bMUUyIYL9DkOwG/VbfXZdHLNgPfs/RGvbSCRseM7QBZddh94kH6SkUiaBQiGB5+ND/Va
         yqXYZjx8TElpFwyoHCUzAAAJGi/qiH39LijJbnL75Qtqi7m9aNE3dyns4JnGJ7Wvofcv
         dBATrbo9KFKDr2i1pCcmi7p65WfekneqhxUfVC+P/6pOPRiYLluUtRbiB/vOcug3KPTk
         ICjg==
X-Gm-Message-State: AB4q+uGnqPHOL9kSJrhdkjsh4wFMphns/Nh0G0wg2DumiViYC6Q7281D
	M0aNAFNO3EHZZ/IYgVv07StApmdkraio7PssIYBhkUznjXigLAcxxDl26+2cz+WO0jU=
X-Gm-Gg: AZFdTZcdJ0rbrqygUGNO7SrrQUuqcfnNDiMoCF5Gbo8nMpn2h1O67OO9YIM84zmcUdf
	VMtOyZ5UR70SLGvMC89nnx17/D7ejNUeTMTVxuMaQr5wjCXNhx8i/A3eeGZEHGySUPIQxz4WDKn
	K3g+co5rGBCki9AaPl5tXVlFpOSmDoFEkgLFeg9400uEVDreg/pyJRWbOARhv0EoG8Bjn66b1o1
	pNlRBZNkkaEzqHCiYO89824+Q+21q3tAkwI7amz3rI1Zo4Fi3kMGiISNhRs3HuLfKGvzL0NjJh0
	GX04BUYY/DMrRczwdAxbjHa9BxZA3dwgLLrrNGqdCJ03tU7knNfZW9hx+OZjLW3352RQkkHNf+U
	378bmf+GVYdM+i4BQzNgnqu17KIW263vOtd7kMHhX4f7w57itKL+ey79tsjX1J3SnzyVFnJeDBS
	+MjFnxhd1kKqs/JTuKjHl+wvgflonSLub9ZkPKfmD4WT5dQ+jvvsV3GBnMwUPX/in5Dgxb80imY
	0/Nh8DrxJVmP/XC0M36vxZH/HWW6rsUeHIp3at8ycvM5jMDnNbFcQ1VOtt1KF8kBVsdMMb7rMw0
	X/77gebz2XFUeaIlsjV+HkmpQzsy29ueOnWwMWTOW8hqAKcG0yrPH0ly88KwhOeHrltgZLThIT2
	y0UzC3JsQiDDuTMbZLl7kvg21YnQAH6bnxo67+G9cwgH9rBlDW9x4+uOlgDcW5HkxAt2Jv7do/H
	zDHv8Qkn9fQj94Y832vjKiUkcz2CwXMc3D0VLbWqLFA6xMoQGT0/Maz4Vnx4ycb7C04dxx8uOM3
	p6hwMFsPdB7y/q+gilmvXIWBOn+Rcz4/VHk4SkCn5GziiVy/9J0Tcdvl3h/INFgpjJLb02EBsg2
	JcUOhLf7CoIzPcPfRew5A1zF0+e1FDtZe25s+dOOREPAk7Jx
X-Received: by 2002:a05:701a:815f:20b0:14a:a6dc:9cbf with SMTP id a92af1059eb24-1c14ecb385fmr974265c88.4.1797657084329;
        Fri, 18 Dec 2026 21:11:24 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm2692989c88.7.2026.12.18.21.11.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:23 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 4/9] mtr: Upgrade 0.96 -> 0.97
Date: Fri, 18 Dec 2026 21:11:13 -0800
Message-ID: <20261219051118.75060-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051118.75060-1-khem.raj@oss.qualcomm.com>
References: <20261219051118.75060-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:11:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134648
Content-Type: text/plain; charset="utf-8"

- TCP and UDP probe replies must now match the probe (ports and
  addresses are checked), short ICMP replies are handled safely.
- The packet helper drops capabilities permanently.
- curses: compact and scale controls, host and protocol in the title,
  report snapshot on exit; loss is shown with two decimals.
- Support comments in host files, multiple ipinfo fields.
- Port requires a protocol to be set.

Drop CVE-2026-14461.patch, it is part of this release.
Add UPSTREAM_CHECK_GITTAGREGEX for the vX.Y tags.

Fix the build with musl. The new braille display calls addwstr()
when libncursesw is found.
ncurses declares the wide-character functions only when
_XOPEN_SOURCE_EXTENDED is defined or _XOPEN_SOURCE is 500 or more. With
glibc, _GNU_SOURCE (from AC_USE_SYSTEM_EXTENSIONS) makes <features.h>
define _XOPEN_SOURCE 700, so glibc builds work; musl's _GNU_SOURCE does
not, and clang fails with:

  ui/curses.c:763:5: error: call to undeclared function 'addwstr'; ISO C99
  and later do not support implicit function declarations

Define _XOPEN_SOURCE_EXTENDED in ui/curses.c before the curses header
when the braille display is built. Submitted upstream as
https://github.com/traviscross/mtr/pull/669.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...are-wide-character-functions-on-musl.patch | 46 +++++++++++++++++++
 .../mtr/mtr/CVE-2026-14461.patch              | 32 -------------
 .../mtr/{mtr_0.96.bb => mtr_0.97.bb}          |  5 +-
 3 files changed, 49 insertions(+), 34 deletions(-)
 create mode 100644 meta-networking/recipes-support/mtr/mtr/0001-curses-declare-wide-character-functions-on-musl.patch
 delete mode 100644 meta-networking/recipes-support/mtr/mtr/CVE-2026-14461.patch
 rename meta-networking/recipes-support/mtr/{mtr_0.96.bb => mtr_0.97.bb} (81%)

diff --git a/meta-networking/recipes-support/mtr/mtr/0001-curses-declare-wide-character-functions-on-musl.patch b/meta-networking/recipes-support/mtr/mtr/0001-curses-declare-wide-character-functions-on-musl.patch
new file mode 100644
index 0000000000..13f1da404a
--- /dev/null
+++ b/meta-networking/recipes-support/mtr/mtr/0001-curses-declare-wide-character-functions-on-musl.patch
@@ -0,0 +1,46 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Thu, 17 Dec 2026 20:00:48 -0800
+Subject: [PATCH] curses: declare wide-character functions on musl
+
+The braille display calls addwstr(), which X/Open Curses (and ncurses)
+declares only when _XOPEN_SOURCE_EXTENDED is defined or _XOPEN_SOURCE is
+500 or more. With glibc, AC_USE_SYSTEM_EXTENSIONS' _GNU_SOURCE makes
+<features.h> define _XOPEN_SOURCE 700, so this works by accident. musl's
+_GNU_SOURCE does not define _XOPEN_SOURCE, so the build fails when
+libncursesw is found:
+
+  ui/curses.c:763:5: error: call to undeclared function 'addwstr'; ISO C99
+  and later do not support implicit function declarations
+
+Define _XOPEN_SOURCE_EXTENDED before including the curses header when the
+braille display is built (HAVE_CURSESW and ENABLE_BRAILLE, the same
+condition display.h uses for WITH_BRAILLE_DISPLAY).
+
+Upstream-Status: Submitted [https://github.com/traviscross/mtr/pull/669]
+AI-Generated: Uses Claude Code
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ ui/curses.c | 9 +++++++++
+ 1 file changed, 9 insertions(+)
+
+diff --git a/ui/curses.c b/ui/curses.c
+index bc2498e..864dbf3 100644
+--- a/ui/curses.c
++++ b/ui/curses.c
+@@ -44,6 +44,15 @@
+ #include <netinet/in.h>
+ #include <arpa/inet.h>
+ 
++/* The braille display uses wide-character curses functions (addwstr).
++   X/Open Curses declares them only when _XOPEN_SOURCE_EXTENDED (or
++   _XOPEN_SOURCE >= 500) is defined. glibc's _GNU_SOURCE implies the
++   latter, but musl's does not, so request them explicitly. */
++#if defined(HAVE_CURSESW) && defined(ENABLE_BRAILLE) && \
++    !defined(_XOPEN_SOURCE_EXTENDED)
++#define _XOPEN_SOURCE_EXTENDED 1
++#endif
++
+ /* On Cygwin, <ncurses.h> is the non-wide variant and lacks addwstr/add_wch.
+    Include <ncursesw/ncurses.h> directly when the braille display is built. */
+ #if defined(__CYGWIN__) && defined(WITH_BRAILLE_DISPLAY)
diff --git a/meta-networking/recipes-support/mtr/mtr/CVE-2026-14461.patch b/meta-networking/recipes-support/mtr/mtr/CVE-2026-14461.patch
deleted file mode 100644
index 6628d9d7be..0000000000
--- a/meta-networking/recipes-support/mtr/mtr/CVE-2026-14461.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-From 4c75fae93d9515f3ecdfecc966b8c6471efb7ea5 Mon Sep 17 00:00:00 2001
-From: "R.E. Wolff" <R.E.Wolff@BitWizard.nl>
-Date: Tue, 16 Jun 2026 11:03:39 +0200
-Subject: [PATCH] =?UTF-8?q?Fixed=20possible=20buffer=20overrun=20in=20asn?=
- =?UTF-8?q?=20code--=20Micha=C5=82=20Majchrowicz?=
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-(cherry picked from commit 48e1794414d338ce47abc0f27c25ade8788af9c3)
-
-CVE: CVE-2026-14461
-Upstream-Status: Backport [https://github.com/traviscross/mtr/commit/48e1794414d338ce47abc0f27c25ade8788af9c3]
-
-Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
----
- ui/asn.c | 2 ++
- 1 file changed, 2 insertions(+)
-
-diff --git a/ui/asn.c b/ui/asn.c
-index 111c394..487d9e8 100644
---- a/ui/asn.c
-+++ b/ui/asn.c
-@@ -94,6 +94,8 @@ static char *ipinfo_lookup(
-             DEB_syslog(LOG_INFO, "Malloc-txt: %s", UNKN);
-         return xstrdup(UNKN);
-     }
-+    // Clip len to PACKETSZ. -- Michał Majchrowicz
-+    if (len > PACKETSZ) len = PACKETSZ;
- 
-     pt = answer + sizeof(HEADER);
- 
diff --git a/meta-networking/recipes-support/mtr/mtr_0.96.bb b/meta-networking/recipes-support/mtr/mtr_0.97.bb
similarity index 81%
rename from meta-networking/recipes-support/mtr/mtr_0.96.bb
rename to meta-networking/recipes-support/mtr/mtr_0.97.bb
index 2716ca92aa..77b6d0e525 100644
--- a/meta-networking/recipes-support/mtr/mtr_0.96.bb
+++ b/meta-networking/recipes-support/mtr/mtr_0.97.bb
@@ -8,11 +8,12 @@ LICENSE = "GPL-2.0-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=b234ee4d69f5fce4486a80fdaf4a4263 \
                     file://ui/mtr.c;beginline=5;endline=16;md5=00a894a39d53726a27386534d1c4e468"
 
-SRCREV = "f392168771570b0fdc104c38dea6bbc2ce585710"
+SRCREV = "46bad4f9bc0428f4790c77a901ee50e69c4ac436"
 SRC_URI = "git://github.com/traviscross/mtr;branch=master;protocol=https;tag=v${PV} \
-           file://CVE-2026-14461.patch \
+           file://0001-curses-declare-wide-character-functions-on-musl.patch \
 "
 
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 inherit autotools pkgconfig
 
