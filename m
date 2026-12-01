Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6990.1796114758668174446
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 00:45:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=NU7eRFk6;
 spf=pass (domain: gmail.com, ip: 209.85.214.171, mailfrom: raj.khem@gmail.com)
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f04e3bf46dso86057915ad.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 00:45:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796114758; x=1796719558; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PGjV0EKur/U6QFMCzF0eYHUrXP951OE+cJzhL3eZ0cU=;
        b=NU7eRFk6pAueb6dhqEzMFvIkSdvwEsY6dP9APsOhHY/fEnuymLzvvQ/SQDioRqZGwV
         Cb9VVBXRWhanI+bEb7iEDMJaNKp2olEs2KGuxoz57O2Usx6XelEPFFmeIpMASQwAOjTg
         LskKkXkDLWQ02xtEwO7VdJJ5nVa48RxhcAgmTRykvdAVBy0o0/rX3huFJsQpvCksRXNE
         nlU+Qctjy7ESTBKEH74Zl8GDhoBD2rviKV7nc1y+P6xOqQQ294n9iVPi8oXTWiLge/nG
         vcFfmACADEB9hK7Prt5V+XvRerSTnbYDw2r5I2S7rT3unhHizy4Efp4ffSAHEpvZOmFR
         oqmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114758; x=1796719558;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PGjV0EKur/U6QFMCzF0eYHUrXP951OE+cJzhL3eZ0cU=;
        b=emg209pvADm9RQGZONU25Rk3OcZeKaTYzEYbsdfEkjLQSqf7poDw4IfoBE/aEzSHbD
         exK878vqYKGxFJqlD2tFazwIS3/c2U21DomN8BZmdJmNFYXhtC1zY4SD82WA4rNCjXrw
         nCLQQVsBmIOwpKN44bY2/tIX2rJ4GagKSKaHWbh3Nff3FSevYSHla9x8PS81FFJVtn6j
         LLP986DHqssk4M+Y9DQwq+pg7QCgeG72M0bprHsiv+/hH+ncbn8vkFKHbkRKfCALI5Pi
         X6IaQ+g3WApOrg5IQQTMS+6GecgDn22ZfOwQh1F9AUd2N+GBGkuvg1nIXHOW6aNbnhFZ
         a/Tg==
X-Gm-Message-State: APuU4Z8BWQS4e7Er3EwjaYPsE6hLL32gGvbiSuaJhbmtsydBmYqrfeRc
	mhfagfgVjkK7DOp9RvouAn+9xOeyVuGOO1CydkQZgd2VQrwqq6zZEoWjSvXwYyWi
X-Gm-Gg: AZFdTZeQjtCToEXRAGt0q5Th+77uCpxxQYr6laHMlAuj+QyidF5M/m3D3ltP42OvVGZ
	NwqdnxwO5+Vl0uouB6SpiAAVtMb8ypUNU4V+RUfME3QCP6d88RiH/DTk6iofNbq4wWu8YCQgdgo
	YFYWJpNYwRf9646BHnGtWZmStm/4w5GGZ2/Yv8sIEOPffsRNxPAY9e0C8lV+f4f501ZaIfdM5A0
	XEmJJYbyI5XbvB45flC8kyh+eBdXCodY9/HRmTHTBws/k6D385npcdMyDVfaOWnUReXPwSjJeOY
	7PSxzoQ5HJUJW6hEOIcFFjZ2rICO2ntvAdFxWZ0oBHZTFmbY93PJ8awb2lyRmhSKq7EmyZNTg/I
	lkxsQ00yDxI74Stg0GUZy9kh6iCLN/B5QxWy4TFogkEFoUdDzvPaKufW0gWCDDp8l1aI514S5Xa
	FUtCipmE+4X1IQYidfNuJhQiRv30UBGmZG2ZTZrPgxjJiNPqBAsU3uA+HH2pncL6uhu7QGLXZsd
	R1bc/5gb061vSD0sUR6iYbSzejDV5xjQSMq7ax2FZxH2Mrd7z4++QlD8DiZgv6zRkdkpO6ZsIvV
	uPMWOqnklWr1a2nw8QdWp9edx28HOO2aPwuF9IWc6IDqWZO22468qdQuqWYKA2/Ac4VFFUNu9p5
	RLqvL/9lHblRPY/u+iT4IAYoX8vcWQBWNicyEl0tU5q6uH/iFbIJgANGtLDyRi6XWLHMJs+nkJK
	sH4il0UrczRHFO8eBOyJwX59gp3Ihw2SP8LNfjfXIMMH/i1hdzedvaHJaJ6rBuFA66OCeK53yRC
	0M3qxLDjMJMFxlxVfJvZTsWjbMxSZIl6htBP1iEeefywO5n0Rs+lZw+3uToxBlxdZ065qY1FYB9
	61j3
X-Received: by 2002:a17:903:19cb:b0:2e9:6333:fbb8 with SMTP id d9443c01a7336-2f03f1cf443mr396021335ad.12.1796114757859;
        Tue, 01 Dec 2026 00:45:57 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f07877d6afsm151314495ad.42.2026.12.01.00.45.57
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:45:57 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH] pcp: Fix parallel build race in vendored libvalkey
Date: Tue,  1 Dec 2026 00:45:56 -0800
Message-ID: <20261201084556.2108816-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 08:45:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133746
Content-Type: text/plain; charset="utf-8"

src/libvalkey symlinks the libvalkey sources into deps/ and orders the
objects after them with a pattern rule that has no recipe, which GNU
make ignores. With parallel make an object can be compiled before its
headers are linked:

  deps/libvalkey/src/adlist.c:30:10: fatal error: adlist.h: No such file or directory

Make $(OBJECTS) depend on the linked files instead. libpcp_web does the
same for the vendored inih, so fix it there too.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-support/pcp/pcp.inc           |  1 +
 ...red-objects-depend-on-their-symlinke.patch | 53 +++++++++++++++++++
 2 files changed, 54 insertions(+)
 create mode 100644 meta-oe/recipes-support/pcp/pcp/0001-build-Make-vendored-objects-depend-on-their-symlinke.patch

diff --git a/meta-oe/recipes-support/pcp/pcp.inc b/meta-oe/recipes-support/pcp/pcp.inc
index d25f717148..5efe58bc07 100644
--- a/meta-oe/recipes-support/pcp/pcp.inc
+++ b/meta-oe/recipes-support/pcp/pcp.inc
@@ -10,6 +10,7 @@ COMPATIBLE_HOST:libc-musl = "null"
 SRC_URI = "git://github.com/performancecopilot/pcp;branch=main;protocol=https;tag=${PV} \
            file://0001-configure-Limit-the-header-search-to-sysroot.patch \
            file://0001-htop-Change-dependency-order-of-header-and-sourcefil.patch \
+           file://0001-build-Make-vendored-objects-depend-on-their-symlinke.patch \
            file://config.linux \
 	   "
 
diff --git a/meta-oe/recipes-support/pcp/pcp/0001-build-Make-vendored-objects-depend-on-their-symlinke.patch b/meta-oe/recipes-support/pcp/pcp/0001-build-Make-vendored-objects-depend-on-their-symlinke.patch
new file mode 100644
index 0000000000..e12e4dd1c6
--- /dev/null
+++ b/meta-oe/recipes-support/pcp/pcp/0001-build-Make-vendored-objects-depend-on-their-symlinke.patch
@@ -0,0 +1,53 @@
+From 80c93b77f2abba2fd63f04ee8902754d00cdfe39 Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Mon, 30 Nov 2026 23:28:21 -0800
+Subject: [PATCH] build: Make vendored objects depend on their symlinked
+ sources
+
+libvalkey and libpcp_web symlink the vendored libvalkey and inih sources
+into deps/ and add the dependency with
+
+  %.o: $(LIBVALKEY_XFILES)
+
+A pattern rule without a recipe is ignored by GNU make, so the objects
+only depend on their .c file through the built-in rule. With parallel
+make an object can be compiled before the headers are linked:
+
+  deps/libvalkey/src/adlist.c:30:10: fatal error: adlist.h: No such file or directory
+  make[3]: *** [<builtin>: deps/libvalkey/src/adlist.o] Error 1
+
+Make $(OBJECTS) depend on the linked files instead.
+
+Upstream-Status: Pending
+Signed-off-by: Khem Raj <raj.khem@gmail.com>
+---
+ src/libpcp_web/src/GNUmakefile | 2 +-
+ src/libvalkey/src/GNUmakefile  | 2 +-
+ 2 files changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/src/libpcp_web/src/GNUmakefile b/src/libpcp_web/src/GNUmakefile
+index 759c372..20b00d3 100644
+--- a/src/libpcp_web/src/GNUmakefile
++++ b/src/libpcp_web/src/GNUmakefile
+@@ -164,7 +164,7 @@ $(LIBTARGET): $(VERSION_SCRIPT) $(XFILES) $(INIH_XFILES) \
+ 		$(TOPDIR)/src/libvalkey/src/libvalkey.a
+ endif
+ 
+-%.o: $(INIH_XFILES)
++$(OBJECTS): $(INIH_XFILES)
+ 
+ jsmn.o:		jsmn.c jsmn.h
+ discover.o:	discover.h discover.c
+diff --git a/src/libvalkey/src/GNUmakefile b/src/libvalkey/src/GNUmakefile
+index c1608bb..03270c7 100644
+--- a/src/libvalkey/src/GNUmakefile
++++ b/src/libvalkey/src/GNUmakefile
+@@ -48,7 +48,7 @@ deps/libvalkey/include/valkey/adapters deps/libvalkey/include/valkey deps/libval
+ $(LIBVALKEY_XFILES): | deps/libvalkey/include/valkey/adapters deps/libvalkey/include/valkey deps/libvalkey/src
+ 	$(LN_S) -f $(realpath $(TOPDIR))/vendor/github.com/valkey-io/$(@:deps/%=%) $@
+ 
+-%.o: $(LIBVALKEY_XFILES)
++$(OBJECTS): $(LIBVALKEY_XFILES)
+ 
+ install: default
+ 	$(INSTALL) -m 755 $(STATICLIBTARGET) $(PCP_LIB_DIR)/$(STATICLIBTARGET)
