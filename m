Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.36137.1796056334136371450
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:32:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=xOEemWd/;
 spf=pass (domain: gmail.com, ip: 74.125.82.45, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b563e32936so6248073c88.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056333; x=1796661133; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NN3F+b3FQbIFmMZwCvQXZsqdgbgE7K58lziLH9aZXto=;
        b=xOEemWd/1b9HYmYuEBGEPTnggo2CG36S5ZXbRGylYDnzLTXWsKGChrC29BMzDLB6aq
         Dc+suDomXZDunx/MgabJ3J2w5Cw5nG0kHSex4CeUbKovV4zCJzOJDw2hWbPB5IUOvgGs
         VapHLakL/kZzh/33WCP25+BCczJV1yDbhWYbZEpCaxHv4D0MNAxGsN8wnusUN/60QyzZ
         1wHcevYbcpoWQiWwWPpqDOYq5vacqoKaTsT0Le39yYlX6F3XRLXtbbRWFTY2yg1duJfl
         nxnCDdb39T0qIy6vVjRq6yMtu5MMjUawWgPeXhqsn1M3k2LrLT9sbLhil3tGHKAaF3jv
         YBMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056333; x=1796661133;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NN3F+b3FQbIFmMZwCvQXZsqdgbgE7K58lziLH9aZXto=;
        b=abQgLfAb0ya+aBah0leUc1qJuFyLEZ7kU3+ztk00NGAnG2z5NKnOYgTcb8veELfZsQ
         /LKIyI518yqmXYMimgIty5c4Yr/z69dwE+uufc+faGonOIS8Yj5C4TKCQi9CLi00kmfl
         W4ogzh9dilHmR5iZzW8Zg5zoZnqnl7306Y3EawPuiOZI7J/jlz90ATXZUQUEyyY9YTjW
         9jReND3C6ZadVRCcwkxLFj0mXIXIftLy1spKp6CDGP4lI8nYe3E8gs2MFBNEjGp0QztA
         0QR6m4GXwHJnPARBInjediXklKYISt3RPMe7YSoLApus9Dy5A8pI5v8i09Gi9UVkGDjq
         CphQ==
X-Gm-Message-State: APuU4Z/n8rEonYyB0/wR65d+bq9xYcnKEPtc531yrCXto2xu4clyokmH
	z8f1b0bWKZebgw2u4QbdyTJ+wRvA2QaPrrCNCRgNE7XGYypS+R/2CJ1mbJGqUWEg
X-Gm-Gg: AZFdTZcadhaR7klfqLaDIEcwQZ3VmDoPFcS4E52x5Nrl97qGAuMwjpbEwejmCVEPCt3
	gar4nGY4iYOcc/xIEVLgptt2pIoNLDopbviispqGSmI3pZZ6GUTkQSOQXaFaA4iRZCr8of0PgwF
	n+4hBTpq0REyLU3WaEhinezzEYY/qqPu8SDQ0ciRxSMA+nssREBG2FVqmjIirkCs1xi3m5O8JK5
	S93RrHbdVS+merVR9Zj2/nJk0cRc7ExXGtnnYH+lP+kJhPRWbP6fRUQvPfjVSSMZqti8LQpLEER
	bq+Dlh7iOpAu63qfCnfk91e3cJMqg8QJIoCGOa3W8mHuBMTdjoR0uOfEP8O4rD0L3l/+w5swmdw
	oQj/0Z72dC0B/Fn3OhSc210Dt+brtacw2pW6eSOW7H+Sj/ay5exk+LmUslJmb1q0VwNzySHgqUA
	xtUG9vE94mo9uRhCyb+MVA6IGu+dnttHJywxzh0Xj7mCNIWh4rFVr6zlSSyYMJVm6mzSZ6X/83t
	AcYilA/DIc+HM3QEkQkdWQq1iTmbQEHpo7912NV9nkSHCvC9gpBKWBHdGj/LLKtubY8HxJVtDDA
	ChKLhWf4aladY3DB1n+0LSCEkomyH4zHiUb6IveRs0hqkpQozg/Z4MXXkgGGQRqKyvIMQ8SgI1S
	dZOSu5ga19q/UANOzKLu/wGkCyFxdOEwvcO7ixj0m9Tq8SJ2UsyG7ZM7lnsWPjAiWGKbIlZPyeV
	+viuVxGpNPaBNRRFpkp/54Ove9CP93Gh/X1gIpeL/BHt3VS1OjzRj/ZBaNOfCp1ACp8Kb+lY/pp
	W+8Pk97oQYDaFkAvTzThMsd3M7R6II6kmUgUDLG75vlpPlVodUf5tGzw3wZLDGD6d0VoMSdr3Kk
	eYhJ
X-Received: by 2002:a05:7022:f516:b0:14c:8461:b3ef with SMTP id a92af1059eb24-1b5568fbf43mr28377849c88.24.1796056333374;
        Mon, 30 Nov 2026 08:32:13 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm79143312c88.12.2026.11.30.08.32.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:32:12 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 15/15] ot-daemon: upgrade 0.1+git -> 2026.11.0
Date: Mon, 30 Nov 2026 08:31:51 -0800
Message-ID: <20261130163151.1629071-16-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130163151.1629071-1-khem.raj@oss.qualcomm.com>
References: <20261130163151.1629071-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 16:32:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133555
Content-Type: text/plain; charset="utf-8"

Upstream now makes monthly date releases; build the v2026.11.0 tag.

mbedtls is now a git submodule of openthread instead of vendored code.
Fetch it (v3.6.5) and its mbedtls-framework submodule as pinned git
entries; mbedtls' CMake refuses to configure without the framework.

Backport-carry the ot-br-posix backtrace fix: sCrashCallback appeared in
this range and is set but unused on musl, which clang's
-Wunused-but-set-global turns into an error.

Notable openthread changes since 9f88ca028865 (about 1600 commits):
- monthly date-based releases from v2026.06.0
- mDNS: rate limiting of QU queries, name compression rework
- mesh-forwarder message eviction rework, SubMac ListenScheduler
- new APIs: otThreadGetNeighborInfoByRloc16(), radio availability,
  CSL period in otChildInfo, sniffer capability, diag radio address and
  promiscuous mode commands
- posix: TREL socket bound to the interface, BSD routing socket support,
  otPlatGetInfraIfLinkLayerAddress

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...-Reference-sCrashCallback-on-non-gli.patch | 34 +++++++++++++++++++
 ...t-daemon_git.bb =3D> ot-daemon_2026.11.0.bb} | 15 +++++---
 2 files changed, 45 insertions(+), 4 deletions(-)
 create mode 100644 meta-networking/recipes-connectivity/openthread/ot-daem=
on/0001-posix-backtrace-Reference-sCrashCallback-on-non-gli.patch
 rename meta-networking/recipes-connectivity/openthread/{ot-daemon_git.bb =
=3D> ot-daemon_2026.11.0.bb} (56%)

diff --git a/meta-networking/recipes-connectivity/openthread/ot-daemon/0001=
-posix-backtrace-Reference-sCrashCallback-on-non-gli.patch b/meta-networkin=
g/recipes-connectivity/openthread/ot-daemon/0001-posix-backtrace-Reference-=
sCrashCallback-on-non-gli.patch
new file mode 100644
index 0000000000..88c3b67314
--- /dev/null
+++ b/meta-networking/recipes-connectivity/openthread/ot-daemon/0001-posix-=
backtrace-Reference-sCrashCallback-on-non-gli.patch
@@ -0,0 +1,34 @@
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Tue, 29 Sep 2026 01:57:51 +0000
+Subject: [PATCH] posix/backtrace: Reference sCrashCallback on non-glibc,
+ non-Android builds
+
+sCrashCallback is set unconditionally by otSysRegisterCrashCallback()
+whenever OPENTHREAD_POSIX_CONFIG_BACKTRACE_ENABLE is set, but it is
+only read from signalCritical(), which is compiled solely under the
+`OPENTHREAD_POSIX_CONFIG_ANDROID_ENABLE || defined(__GLIBC__)` branch.
+On musl (neither Android nor glibc) that branch is replaced by an
+empty platformBacktraceInit() stub, so the variable is set but never
+used, which clang's -Wunused-but-set-global (promoted to -Werror)
+turns into a hard build failure. Use the existing OT_UNUSED_VARIABLE()
+idiom already used elsewhere in this file (e.g. in signalCritical())
+to acknowledge the variable on this code path too.
+
+Upstream-Status: Pending
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ src/posix/platform/backtrace.cpp | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/posix/platform/backtrace.cpp b/src/posix/platform/backtra=
ce.cpp
+index 1111111..2222222 100644
+--- a/src/posix/platform/backtrace.cpp
++++ b/src/posix/platform/backtrace.cpp
+@@ -185,6 +185,6 @@ void platformBacktraceInit(void)
+     }
+ }
+ #else  // OPENTHREAD_POSIX_CONFIG_ANDROID_ENABLE || defined(__GLIBC__)
+-void platformBacktraceInit(void) {}
++void platformBacktraceInit(void) { OT_UNUSED_VARIABLE(sCrashCallback); }
+ #endif // OPENTHREAD_POSIX_CONFIG_ANDROID_ENABLE || defined(__GLIBC__)
+ #endif // OPENTHREAD_POSIX_CONFIG_BACKTRACE_ENABLE
diff --git a/meta-networking/recipes-connectivity/openthread/ot-daemon_git.=
bb b/meta-networking/recipes-connectivity/openthread/ot-daemon_2026.11.0.bb
similarity index 56%
rename from meta-networking/recipes-connectivity/openthread/ot-daemon_git.bb
rename to meta-networking/recipes-connectivity/openthread/ot-daemon_2026.11=
.0.bb
index 0557eddf1e..7c8ead6474 100644
--- a/meta-networking/recipes-connectivity/openthread/ot-daemon_git.bb
+++ b/meta-networking/recipes-connectivity/openthread/ot-daemon_2026.11.0.bb
@@ -8,12 +8,19 @@ LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D543b6fe90ec590=
1a683320a36390c65f \
                     file://third_party/mbedtls/repo/LICENSE;md5=3D379d5819=
937a6c2f1ef1630d341e026d \
                     "
 DEPENDS =3D "readline"
-SRCREV =3D "9f88ca02886595b5aad2b60007865812fd78aa98"
-PV =3D "0.1+git"
-
-SRC_URI =3D "git://github.com/openthread/openthread.git;protocol=3Dhttps;b=
ranch=3Dmain \
+SRC_URI =3D "git://github.com/openthread/openthread.git;protocol=3Dhttps;b=
ranch=3Dmain;tag=3Dv${PV};name=3Dopenthread \
+           git://github.com/Mbed-TLS/mbedtls.git;protocol=3Dhttps;branch=
=3Dmbedtls-3.6;name=3Dmbedtls;destsuffix=3D${BB_GIT_DEFAULT_DESTSUFFIX}/thi=
rd_party/mbedtls/repo \
+           git://github.com/Mbed-TLS/mbedtls-framework.git;protocol=3Dhttp=
s;branch=3Dmain;name=3Dmbedtlsfw;destsuffix=3D${BB_GIT_DEFAULT_DESTSUFFIX}/=
third_party/mbedtls/repo/framework \
+           file://0001-posix-backtrace-Reference-sCrashCallback-on-non-gli=
.patch \
            "
=20
+# Submodules (recursively) listed in .gitmodules, at the revisions v${PV} =
pins
+SRCREV_openthread =3D "c6872259f4194fb76c7d333bda209343e8c88e71"
+# v3.6.5
+SRCREV_mbedtls =3D "e185d7fd85499c8ce5ca2a54f5cf8fe7dbe3f8df"
+SRCREV_mbedtlsfw =3D "457996474728cb8e968ed21953b72f74d2f536b2"
+SRCREV_FORMAT =3D "openthread"
+
 UPSTREAM_CHECK_GITTAGREGEX =3D "^v(?P<pver>\d+(\.\d+)+)$"
=20
 inherit cmake
