Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11815.1796296541556136465
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:15:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=CPqiFDk7;
 spf=pass (domain: gmail.com, ip: 209.85.216.51, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so4528117a91.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296541; x=1796901341; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bYm6xOZPEF7jKMV/T/9Jur5C6VfJRpLsbq7GzW+Sog8=;
        b=CPqiFDk70YfODRUPDrhQnf5/JsO8zqrsj3g1RrZud77NF9DmNAX3GhI1fBQ+OSEel0
         CYknRFJJS7r+qOwmUx0MpPSuupIBo9E6ihYdP7RZrDt+QfhJwJjW+wblPOfvXQ1Hhp9O
         C6ELRJ1EvgKSrlfOLD9Eaq2h6+UkECdjd5Kb4Sf7eXzJgAcaBOTtoIr7+AhUXIBUyJ4k
         rTxOdKU7R1h7NEynMN1KrLvq1aTSQ/pBZbrsdSUUDiSH3stLpaBt7tXLehcFI/LvK0Hy
         aP2KPiGShWhi4AyC+GCsOEDqdRkkj5prm5lzwrOpGXMLzshD4zH+f3oCf8O/iy+e/um7
         l3Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296541; x=1796901341;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bYm6xOZPEF7jKMV/T/9Jur5C6VfJRpLsbq7GzW+Sog8=;
        b=u2XtJTpRjQi4nytIIyno8XHe1scL97diLHkB8+lpVO59eFwf9bpjcnrSgj6vaw5vaf
         AxsXPI+kV8hCurD02VjXZ6wJNuCSbsu6k20I1Be4rdXDUS98Y4eQnmS9fOt3PS755fLI
         F1y27EDGCk6rFaj8bFf+W9OJnHWk9ec+fWkXrK73seWnnSTP3sRuWvgE8fBrXYu+j2ua
         CMa3NwtrU8yLSr25MOxjqBi6chw2v2C9Hn4XSx64pnqbAEWLaT8KY7XW2MTQ4mTiOz93
         vkCaUQGl7UgUth5TSy4uHTu9oBsptJ/pShXZmne96YdBg/rJf05Yt1qNqqWSCwtng5bv
         qm0Q==
X-Gm-Message-State: APuU4Z9yP5Tf9WfvqKogH+utcczWt/+z1mZCmnmJcxrTZz9PrIPPV0ol
	9jKMEJ23KVCdpgwhu0S0bnHllVIf+PkNXNt9YY4SA0SNRCJEm4M60WQTpfEkSJVU
X-Gm-Gg: AZFdTZewXbN2P+eY/q2vzGFYyTS6ZGw9rMA1T1DL0A1zx0uweepGs3bj4Y1dcEIPU3b
	gXdGywb//8Jg5akGK2qU8HlsYgln9ZsaGLqB0P6XIrEoUOuEgSgFdvKPFP8qq3lN8tEzZsh+ZMv
	3y+HQ7Tt1fcq2HdW9T1i+u3qtHAGubup5ENVL8oL8v57BE1p23rPl24c/ZyZFnHPUNZf6nTMXt7
	2NcgJNx/1Ei9ttFTGa/copVn6CJdYd/IEHtotufdjaX49nOFH+XPm+qwlhujwHZVNXlWnFqW68D
	2QkEaiCh2PXqHMT4HwI/b5xfBIsaTSfSO0zfeJhWTbnceDv69etM3Dbx3G0yD/hauH6AdW0tWMH
	R3f727IvMb2JkF1FW/UEfzWARMS6j0E9CY31gA8uU25exSgw510ojwjc9vhhAy+k8s1KQpqBy9f
	6Msv8Wa6q2/E2vnijQS6CawhhOWbFGuMbzy6IHPXCtCu19qDNCPKObJqbOTAbgRvNz0DnHgG9gS
	Yx5Xs9DzG/WIAnHf5KT3GxlV3boi6bb26qs/pey3veKpOwDFLFI3iKoXdagDYYw8xNOuVIkyZTg
	PF5iqTmTh0JFLrS7YuGlZBuDihN5kXMqD+Sbe2bGJmlt0MMMGuX2m0DjnMqHx7PYmA/H2hmSgru
	64NznWCF4GA5NuaUUiznzgsrr
X-Received: by 2002:a17:90b:5287:b0:3b4:d22:8601 with SMTP id 98e67ed59e1d1-3b41c8fa9c8mr41639516a91.23.1796296540798;
        Thu, 03 Dec 2026 03:15:40 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.15.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:15:40 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 27/95] ipmiutil: Upgrade 3.2.2 -> 3.2.3
Date: Fri,  4 Dec 2026 00:12:58 +1300
Message-ID: <20261203111406.4182597-27-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:15:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133917
Content-Type: text/plain; charset="utf-8"

From: Leon Anavi <leon.anavi@konsulko.com>

Upgrade to release 3.2.3:

- configure.ac: add 0800-openssl-4.patch from Brent Kirby
- util/ipmiutil.c: set ver 3.23

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 1b422e3bc4b232406e9224ebfc95d7b2788dec3a)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...lib.h-for-malloc-free-atoi-functions.patch |  5 +---
 ...configure-enable-SSL11-for-OpenSSL-4.patch | 25 -------------------
 .../ipmiutil/ipmiutil/fix_systemd_path.patch  | 23 ++++++++++++-----
 .../{ipmiutil_3.2.2.bb => ipmiutil_3.2.3.bb}  |  5 ++--
 4 files changed, 20 insertions(+), 38 deletions(-)
 delete mode 100644 meta-oe/recipes-kernel/ipmiutil/ipmiutil/0002-configure-enable-SSL11-for-OpenSSL-4.patch
 rename meta-oe/recipes-kernel/ipmiutil/{ipmiutil_3.2.2.bb => ipmiutil_3.2.3.bb} (92%)

diff --git a/meta-oe/recipes-kernel/ipmiutil/ipmiutil/0001-ihpm-Include-stdlib.h-for-malloc-free-atoi-functions.patch b/meta-oe/recipes-kernel/ipmiutil/ipmiutil/0001-ihpm-Include-stdlib.h-for-malloc-free-atoi-functions.patch
index 1ed6472f6d..acd9de5f57 100644
--- a/meta-oe/recipes-kernel/ipmiutil/ipmiutil/0001-ihpm-Include-stdlib.h-for-malloc-free-atoi-functions.patch
+++ b/meta-oe/recipes-kernel/ipmiutil/ipmiutil/0001-ihpm-Include-stdlib.h-for-malloc-free-atoi-functions.patch
@@ -1,4 +1,4 @@
-From 097e108b81f2571c4c51871044adf409b6954649 Mon Sep 17 00:00:00 2001
+From a43ea47f1a1011ea9e9a365e4fb3612c7703f15e Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Sat, 3 Sep 2022 00:44:52 -0700
 Subject: [PATCH] ihpm: Include stdlib.h for malloc/free/atoi functions
@@ -21,6 +21,3 @@ index 740ab74..5ad9ef6 100644
  #include <string.h>
  #include <time.h>
  
--- 
-2.37.3
-
diff --git a/meta-oe/recipes-kernel/ipmiutil/ipmiutil/0002-configure-enable-SSL11-for-OpenSSL-4.patch b/meta-oe/recipes-kernel/ipmiutil/ipmiutil/0002-configure-enable-SSL11-for-OpenSSL-4.patch
deleted file mode 100644
index ae790f1909..0000000000
--- a/meta-oe/recipes-kernel/ipmiutil/ipmiutil/0002-configure-enable-SSL11-for-OpenSSL-4.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From: Alper Ak <alperyasinak1@gmail.com>
-Date: Wed, 9 Sep 2026 23:00:00 +0300
-Subject: [PATCH] configure: enable SSL11 for OpenSSL 4
-
-OpenSSL 4 keeps EVP_CIPHER_CTX opaque, so it cannot go on the stack.
-The heap path behind SSL11 is already there, configure just does not
-turn it on for major version 4.
-
-Upstream-Status: Submitted [https://sourceforge.net/p/ipmiutil/feature-requests/13/]
-Signed-off-by: Alper Ak <alperyasinak1@gmail.com>
----
- configure.ac | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
---- a/configure.ac
-+++ b/configure.ac
-@@ -443,7 +443,7 @@
- 		MD2_CFLAGS="-DSKIP_MD2 -DSSL11"
- 		sslnew=1
- 	fi
--	if test "$sslrel" = "3"; then
-+	if test "$sslrel" = "3" -o "$sslrel" = "4"; then
- 		echo "Detected openssl-$sslver" 
- 		MD2_CFLAGS="-DSKIP_MD2 -DSSL11"
- 		sslnew=1
diff --git a/meta-oe/recipes-kernel/ipmiutil/ipmiutil/fix_systemd_path.patch b/meta-oe/recipes-kernel/ipmiutil/ipmiutil/fix_systemd_path.patch
index c094b13507..bf0f01c44b 100644
--- a/meta-oe/recipes-kernel/ipmiutil/ipmiutil/fix_systemd_path.patch
+++ b/meta-oe/recipes-kernel/ipmiutil/ipmiutil/fix_systemd_path.patch
@@ -1,11 +1,20 @@
-allow systemd path to be defined by configure option.
+From 4e40e47ff5e128a0763e648180fe8ad01027f7c4 Mon Sep 17 00:00:00 2001
+From: Armin Kuster <akuster@mvista.com>
+Date: Sun, 16 Aug 2015 15:02:20 -0700
+Subject: [PATCH] allow systemd path to be defined by configure option.
 
 The configure probes the host for systemd path information.
 
 Upstream-Status: Inappropriate [Embedded]
 
 Signed-off-by: Armin Kuster <akuster@mvista.com>
+---
+ configure.ac        | 60 +++++++++++++++++++++++++++------------------
+ scripts/Makefile.am | 14 +++++++----
+ 2 files changed, 45 insertions(+), 29 deletions(-)
 
+diff --git a/configure.ac b/configure.ac
+index aaab77e..b540fdd 100644
 --- a/configure.ac
 +++ b/configure.ac
 @@ -151,7 +151,6 @@ CROSS_LFLAGS=""
@@ -13,11 +22,11 @@ Signed-off-by: Armin Kuster <akuster@mvista.com>
  LIBSENSORS=""
  SAM2OBJ="isensor2.o ievents2.o"
 -SYSTEMD_DIR=/usr/share/ipmiutil
-
+ 
  AC_ARG_ENABLE([useflags],
      [  --enable-useflags    include environment CFLAGS and LDFLAGS.],
 @@ -211,29 +210,42 @@ AC_ARG_ENABLE([gpl],
-
+ 
  dnl Does this Linux have systemd enabled?  Otherwise use sysv init.
  AC_ARG_ENABLE([systemd],
 -    [  --enable-systemd       enable systemd service type=notify support and %_unitdir [[default=disabled]]],)
@@ -79,7 +88,7 @@ Signed-off-by: Armin Kuster <akuster@mvista.com>
 +	fi
 +fi
  fi
-
+ 
  dnl start main logic
 @@ -563,7 +575,7 @@ AC_SUBST(INS_LIB)
  AC_SUBST(SUBDIR_S)
@@ -89,7 +98,9 @@ Signed-off-by: Armin Kuster <akuster@mvista.com>
 +AC_SUBST(systemddir)
  AC_SUBST(SHR_LINK)
  AC_SUBST(pkgconfigdir)
-
+ 
+diff --git a/scripts/Makefile.am b/scripts/Makefile.am
+index 9a89e3b..fbc074a 100755
 --- a/scripts/Makefile.am
 +++ b/scripts/Makefile.am
 @@ -17,7 +17,8 @@ cronto = ${DESTDIR}${etcdir}/cron.daily
@@ -101,7 +112,7 @@ Signed-off-by: Armin Kuster <akuster@mvista.com>
 +systemddir = @systemddir@
  sysvinit = ${datato}
  sbinfls = ialarms ihealth ifru igetevent ireset icmd isol ilan isensor isel iserial iwdt iconfig ipicmg ifirewall ifwum ihpm iuser
-
+ 
 @@ -47,10 +48,13 @@ install:
  	${INSTALL_SCRIPT_SH} ipmi_port.sh ${sysvinit}/ipmi_port
  	${INSTALL_SCRIPT_SH} ipmi_info    ${sysvinit}/ipmi_info
diff --git a/meta-oe/recipes-kernel/ipmiutil/ipmiutil_3.2.2.bb b/meta-oe/recipes-kernel/ipmiutil/ipmiutil_3.2.3.bb
similarity index 92%
rename from meta-oe/recipes-kernel/ipmiutil/ipmiutil_3.2.2.bb
rename to meta-oe/recipes-kernel/ipmiutil/ipmiutil_3.2.3.bb
index 4bcf627672..944966ef5e 100644
--- a/meta-oe/recipes-kernel/ipmiutil/ipmiutil_3.2.2.bb
+++ b/meta-oe/recipes-kernel/ipmiutil/ipmiutil_3.2.3.bb
@@ -22,9 +22,8 @@ PARALLEL_MAKE = ""
 SRC_URI = "${SOURCEFORGE_MIRROR}/ipmiutil/ipmiutil-${PV}.tar.gz \
            file://fix_systemd_path.patch \
            file://0001-ihpm-Include-stdlib.h-for-malloc-free-atoi-functions.patch \
-           file://0002-configure-enable-SSL11-for-OpenSSL-4.patch \
-          "
-SRC_URI[sha256sum] = "37f9bc8e6b18c1155e4d5ea38c87b83908b7acc7a44fbc5e3af493f26ef8b767"
+           "
+SRC_URI[sha256sum] = "d26cae7318f12ab1098ec6c8ef2f017722659dda26eb81ebc6b50edc0453867a"
 
 UPSTREAM_CHECK_URI = "https://sourceforge.net/projects/ipmiutil/files/"
 UPSTREAM_CHECK_REGEX = "ipmiutil-(?P<pver>\d+(\.\d+)+)\.tar\.gz"
