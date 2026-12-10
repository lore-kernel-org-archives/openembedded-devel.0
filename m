Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13815.1796875474345262592
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 20:04:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=w5X9zkWX;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386d1859e1cso467595eec.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 20:04:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875474; x=1797480274; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KrXaLGDup0pFGpU8MAp9QT7ow4a8VgEAvE0xpZC9ifc=;
        b=w5X9zkWXl57VLaKHEmxKXJDYtCTzsdP358lARmTexuwiNpU15Hxu6/PKuQ2vcfFfpz
         iTMkq0VgqVQ+D0zhh4IqCXLLvi0/t8ki32Ys7Hz7qB8IlIKR4cfFfB+xw+CvBPXLAlQY
         uWoaRZ+SKlbSYWjjhp9//g3QJ/9HeWkJtihIiosKxuq+9BgNQGb3gNrdhsrbAKaJQoku
         ocPNaUDACozLLdyrr+fE6P9u4dCISZgCy89eOY/Zf5kp42dLa3IucoN8Yglp/FQ5MSrP
         q1KGmG6BpvfOCg90YQxmSwt5i3H6UBlSS91vo5nSRLeAqs1Kul7xgbXEt289VrnPJuZ+
         eXXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875474; x=1797480274;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KrXaLGDup0pFGpU8MAp9QT7ow4a8VgEAvE0xpZC9ifc=;
        b=i46dZIB/+aQW0EY9fNNUoArUqJWMBsRd0bzv5ZKeOBsirsvf+T/rdzghjruU71edJh
         rFbcch4uHdrMT1fX2wrrvdOk6Krn92wvYbmRVO+5Jx8eZp4j/9j6HPf3gIposFfMPhXv
         8FhSLScrGAMVrfCXDSFBLme7BuQ7k1U2485L0+3/pQPDFH/M/nIo7nbj1iONgSWvW7oJ
         T7hMOwzYFprRTRlh9sudzFbgtOwnvuDysO+zEauN1GKbY+e0QmgQvrVG61Dyu2au/8Eh
         /qaNDSh4bgF+9njjTalPiKxchSMDiIwwJM5fV6yHMGkA0NuHGGYREYzR1yNSevOQBBGj
         qM8w==
X-Gm-Message-State: AB4q+uFd8YAL/ILPLfyA2azFfZou380TwsW6ZgWkahmclS/2fJVXzJAy
	Sn7MIv2oW4Tyz5O4NYW3i45OT5cegnPa0F/Zco6wi7HYeM1ZoLnoJ6meiClfbkfuHa6Wog==
X-Gm-Gg: AZFdTZelU/S+xESnrVODuSTzrFq0GWOUSekmfKztti0TyxOGo6FCXvoSvdeRK8IAVWZ
	yrdANjMckw5S8SzUFHAhjKoxolfC1jtTYwMOo9Imt4Tz8rZYSAY51i1SVF7kJgya/YmSy8/VlhT
	WwsNq1wMIH3zCug7b1ltcEqm6aW1lU5Qpwcw6Y32ao3liOkBQnz12ADULaFN6kdR/JVzjPIy08C
	lkzrYV4Pa2Jeb4Q8baVnME9AAl1JF5MmiDBgjLEjdFtMCH8ILulZxXf+TNw29UbBxULPocjfyi5
	z/Yjq4WAPzk321PP9iNXt7fXPW6pJuqGnV9PBV21KQZbJ8MPs2Z741f/bmiwPDeidvSHsGWW800
	JTm0hokynW4vqSiLk8HqiAKq6gu+NbePRoawxa9//OpXlEmKEtVAZk1pSj/BXpT0AFGbljyGp+n
	eH4aHxEwSE6Kax7590wjZoq0rqNmY4d3BVVh6GM2FNwcT7HD2GqFjA/lSHEOSr1JS8qJZ315Lij
	k93I/3+9q29gVtsiz+zNC5gDdtzye3lkEjsMA+FI8hrm5WlmM5/TAiQogPYiEDasQ3eONG05zJ8
	gop/Ubxlh1+Vrn8m0IHfa/jPuu9b9BP8phJwhV4u7xRBNiR12VSsqtkZ2XwbjOa6aoSxb/K+urF
	waxLf4CnUPX1+1gx1JLs9MIlLOnR/GOJBc+cKpDZhtXomx9u5VthRIRsFL3Lbsv+mRZzfyqCwJK
	rfscf8ZewXyQPacWVhoU3G8WKXvPxrbMDfrax3Z0e1qo7vS8ksfc0g6CyXLj0pSwL6lBo3va4dC
	1NJq+pyI16KoHRMAM2Z+c5nL1GIP5qpqE+maRLud63LjqQsJ400N13pWHEZEzyZY57en+y9b5bo
	q1xk
X-Received: by 2002:a05:693c:87c9:10b0:389:bbe0:312e with SMTP id 5a478bee46e88-389ccbb5938mr1303974eec.10.1796875473542;
        Wed, 09 Dec 2026 20:04:33 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc8e83sm12572333eec.26.2026.12.09.20.04.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:04:33 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 1/2] libtdb: Upgrade 1.4.15 -> 1.4.16
Date: Wed,  9 Dec 2026 20:04:29 -0800
Message-ID: <20261210040430.1701595-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210040430.1701595-1-khem.raj@oss.qualcomm.com>
References: <20261210040430.1701595-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 04:04:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134269
Content-Type: text/plain; charset="utf-8"

Released with the current samba series; tdb itself only has build system
(waf/buildtools) updates.

Refresh 0001-tdb-Add-configure-options-for-packages.patch for the
moved lib/replace/wscript context.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...b-Add-configure-options-for-packages.patch | 29 +++++++------------
 .../{libtdb_1.4.15.bb => libtdb_1.4.16.bb}    |  2 +-
 2 files changed, 11 insertions(+), 20 deletions(-)
 rename meta-networking/recipes-support/libtdb/{libtdb_1.4.15.bb => libtdb_1.4.16.bb} (96%)

diff --git a/meta-networking/recipes-support/libtdb/libtdb/0001-tdb-Add-configure-options-for-packages.patch b/meta-networking/recipes-support/libtdb/libtdb/0001-tdb-Add-configure-options-for-packages.patch
index 5c811c4686..2b90473223 100644
--- a/meta-networking/recipes-support/libtdb/libtdb/0001-tdb-Add-configure-options-for-packages.patch
+++ b/meta-networking/recipes-support/libtdb/libtdb/0001-tdb-Add-configure-options-for-packages.patch
@@ -28,12 +28,9 @@ Signed-off-by: Wang Mingyu <wangmy@fujitsu.com>
  lib/replace/wscript | 101 ++++++++++++++++++++++++++++++--------------
  wscript             |   6 +++
  2 files changed, 76 insertions(+), 31 deletions(-)
-
-diff --git a/lib/replace/wscript b/lib/replace/wscript
-index 77e655b..e6d50b3 100644
 --- a/lib/replace/wscript
 +++ b/lib/replace/wscript
-@@ -25,6 +25,34 @@ def options(opt):
+@@ -25,6 +25,34 @@
      opt.PRIVATE_EXTENSION_DEFAULT('')
      opt.RECURSE('buildtools/wafsamba')
  
@@ -68,9 +65,9 @@ index 77e655b..e6d50b3 100644
  @Utils.run_once
  def configure(conf):
      conf.RECURSE('buildtools/wafsamba')
-@@ -38,12 +66,21 @@ def configure(conf):
-     conf.DEFINE('HAVE_LIBREPLACE', 1)
-     conf.DEFINE('LIBREPLACE_NETWORK_CHECKS', 1)
+@@ -59,12 +87,21 @@
+                     strict=True, # -Werror
+                     msg='Checking for _Static_assert')
  
 -    conf.CHECK_HEADERS('linux/types.h crypt.h locale.h acl/libacl.h compat.h')
 -    conf.CHECK_HEADERS('acl/libacl.h attr/xattr.h compat.h ctype.h dustat.h')
@@ -94,7 +91,7 @@ index 77e655b..e6d50b3 100644
      conf.CHECK_HEADERS('sys/fcntl.h sys/filio.h sys/filsys.h sys/fs/s5param.h')
      conf.CHECK_HEADERS('sys/id.h sys/ioctl.h sys/ipc.h sys/mman.h sys/mode.h sys/ndir.h sys/priv.h')
      conf.CHECK_HEADERS('sys/resource.h sys/security.h sys/shm.h sys/statfs.h sys/statvfs.h sys/termio.h')
-@@ -113,8 +150,9 @@ def configure(conf):
+@@ -134,8 +171,9 @@
      conf.CHECK_HEADERS('sys/fileio.h sys/filesys.h sys/dustat.h sys/sysmacros.h')
      conf.CHECK_HEADERS('xfs/libxfs.h netgroup.h')
  
@@ -106,7 +103,7 @@ index 77e655b..e6d50b3 100644
      conf.CHECK_HEADERS('nss_common.h nsswitch.h ns_api.h')
      conf.CHECK_HEADERS('sys/extattr.h sys/ea.h sys/proplist.h sys/cdefs.h')
      conf.CHECK_HEADERS('utmp.h utmpx.h lastlog.h')
-@@ -443,31 +481,32 @@ def configure(conf):
+@@ -464,31 +502,32 @@
  
      strlcpy_in_bsd = False
  
@@ -132,9 +129,6 @@ index 77e655b..e6d50b3 100644
 -        conf.CHECK_FUNCS_IN('setproctitle', 'bsd', headers='sys/types.h bsd/unistd.h')
 -    if not conf.CHECK_FUNCS('setproctitle_init'):
 -        conf.CHECK_FUNCS_IN('setproctitle_init', 'bsd', headers='sys/types.h bsd/unistd.h')
--
--    if not conf.CHECK_FUNCS('closefrom'):
--        conf.CHECK_FUNCS_IN('closefrom', 'bsd', headers='bsd/unistd.h')
 +    if Options.options.enable_libbsd:
 +        # libbsd on some platforms provides strlcpy and strlcat
 +        if not conf.CHECK_FUNCS('strlcpy strlcat'):
@@ -158,17 +152,17 @@ index 77e655b..e6d50b3 100644
 +            conf.CHECK_FUNCS_IN('setproctitle', 'bsd', headers='sys/types.h bsd/unistd.h')
 +        if not conf.CHECK_FUNCS('setproctitle_init'):
 +            conf.CHECK_FUNCS_IN('setproctitle_init', 'bsd', headers='sys/types.h bsd/unistd.h')
-+
+ 
+-    if not conf.CHECK_FUNCS('closefrom'):
+-        conf.CHECK_FUNCS_IN('closefrom', 'bsd', headers='bsd/unistd.h')
 +        if not conf.CHECK_FUNCS('closefrom'):
 +            conf.CHECK_FUNCS_IN('closefrom', 'bsd', headers='bsd/unistd.h')
  
      conf.CHECK_CODE('''
                  struct ucred cred;
-diff --git a/wscript b/wscript
-index 2c587fb..b2164b2 100644
 --- a/wscript
 +++ b/wscript
-@@ -69,6 +69,12 @@ def options(opt):
+@@ -70,6 +70,12 @@
                     action="store_true", dest='disable_tdb_mutex_locking',
                     default=False)
  
@@ -181,6 +175,3 @@ index 2c587fb..b2164b2 100644
  
  def configure(conf):
      conf.env.disable_tdb_mutex_locking = getattr(Options.options,
--- 
-2.34.1
-
diff --git a/meta-networking/recipes-support/libtdb/libtdb_1.4.15.bb b/meta-networking/recipes-support/libtdb/libtdb_1.4.16.bb
similarity index 96%
rename from meta-networking/recipes-support/libtdb/libtdb_1.4.15.bb
rename to meta-networking/recipes-support/libtdb/libtdb_1.4.16.bb
index b21eb4a217..cf43840a85 100644
--- a/meta-networking/recipes-support/libtdb/libtdb_1.4.15.bb
+++ b/meta-networking/recipes-support/libtdb/libtdb_1.4.16.bb
@@ -15,7 +15,7 @@ SRC_URI = "https://samba.org/ftp/tdb/tdb-${PV}.tar.gz \
            file://run-ptest \
 "
 
-SRC_URI[sha256sum] = "fba09d8df1f1b9072aeae8e78b2bd43c5afef20b2f6deefa633aa14a377a8dd2"
+SRC_URI[sha256sum] = "2e0482c4c8578f0b740bff6b849dbe8a0c79e601edbf4f8fe25f2bee58b98ec8"
 
 PACKAGECONFIG ??= "\
     ${@bb.utils.filter('DISTRO_FEATURES', 'acl', d)} \
