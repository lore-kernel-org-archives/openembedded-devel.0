Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.99084.1797338455661925221
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 04:40:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=Fy9vb4BO;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.53, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd81927addso6663595e9.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 04:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797338454; x=1797943254; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jhhs0WsZl3f4iam8iHo+KD+DDHGedoQ2HhjJ9AtCJxk=;
        b=Fy9vb4BOkVmgtqro3j2TpVEt15xxvNtk2OFaWVRBqgVgaItnDSzd2uDM/7xlTHAeyu
         0qFWZnHS0Hm4/OXXql5ndmN2c/x2bnS1fW/mdNibK+T7Z7mz5+QLgkThtj5CLbJUnO+L
         wRh1pOqimkhJO+A9PLTVenGOsbwafX4FLrKqY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338454; x=1797943254;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jhhs0WsZl3f4iam8iHo+KD+DDHGedoQ2HhjJ9AtCJxk=;
        b=xw3P7OwkFWEaH18u4M8z7tOEHA2WjN1rvrLhU0Bt7pOWYoAfF1PDReR7yXZVqyOQZ5
         Q6WFTArDE8dXW3cHCaVEyo/NAC0VLg6QcOqHqAOl3f8okO/yr92Sb3brUOBFtuzL9ylI
         VhdXPy/+gfudCMs3SN2HmK4VXiYYIOPKkygNlOAb9gHrz/aZOdQ3S2Sez6TCFZ8DYiQu
         27ixnGUG0jmWUJ8tQRAmK9NQfjSLqCD64VGbPBy2wbnh7Jd1CjNyu6GvUz0ewSo7xqpv
         S2Iu/2JmPJDJ1CW8ial0372ZSMkF5GwiHLRynuWCtvaMegMl37xDpzRmLynCm4PpCHa/
         HCOg==
X-Gm-Message-State: AB4q+uFkp2DrwtEe1Tk8JexXdKXALTgPGQE7S6WtVg6/3huw3RzzuF38
	6tOhCZ9eN1zUaq7WqBd78VWr/J95vnnbrhOIt2d484Xy+nygN+Q1QhA+B3FTrnGsdG+A4b5a2na
	llnwU0J8=
X-Gm-Gg: AZFdTZdCuKC74QkjCL1gQN7FwKvTk0h46xS5pjO8lehsODz/cETP6Klxw8QdR2ieuYP
	Pf7QWjeqAyDEtnyVUf4vDkUrvAuL0PKhy1lkOD0Gt/KF9QFU+5+fvQ87XBA8+/cPQ0ciZE06pS3
	biwFjxFewaC/+Yq4Ol838zO6eEUUb3UymmQSXziN3gW3twOocLHPVRolW2duOgc4DygG43ypCqc
	/t8oUI4ewcP2bGpclMVyILtwvhGydxcPmTbqRM0pLOu2gLi7YDwDdtFbTxfLz8QrFpq7t5UXv+5
	gs5IFwo+W5pxp+7u1UjLO+x94IPXzgk70G6GO4TJzzXJrpZlPAaVgpoabkA3f/N4wGGGP44LTWG
	Ux/JVOUSChvBf7nkmTSqNjNTFDdOEfHtmQ+8OXk4z4VjLn8PPfpQSAZmk1AixgE+GJkKI/+MJZy
	nfRULrHjiOegWDSndG47s6CIx7yEbEWGpj+8aCdzOvGZPI6YermylBCSGT28Ei2fGWmubtp0NV+
	tpkQrqjVR3DZ9xWCCftxqDnDMxP1XT345YImfB92yzCCSqbsT443xc/2pxA/DJMp1/w4T9WKEQ5
	eiOHm8PX011waOapgQEqSQ4dNbz/TZVTkzcutYLBoOknnYJDRxLTF0QC
X-Received: by 2002:a05:600c:a04:b0:4bc:3a6a:9578 with SMTP id 5b1f17b1804b1-4bd8c507b4emr35740555e9.33.1797338453673;
        Tue, 15 Dec 2026 04:40:53 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:bee:5c92:494d:deb6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88446966sm75898515e9.0.2026.12.15.04.40.52
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:40:53 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 1/9] meta-filesystems: Use booleans for more variables
Date: Tue, 15 Dec 2026 12:40:42 +0000
Message-ID: <20261215124050.260560-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 12:40:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134458
Content-Type: text/plain; charset="utf-8"

Convert EXCLUDE_FROM_WORLD, CLEANBROKEN and UPSTREAM_CHECK_COMMITS to
boolean values to match OE-Core/Bitbake changes.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 .../images/meta-filesystems-image-ptest-all.bb                | 2 +-
 .../packagegroups/packagegroup-meta-filesystems.bb            | 2 +-
 .../recipes-filesystems/yaffs2/yaffs2-utils_git.bb            | 4 ++--
 meta-filesystems/recipes-utils/aufs-util/aufs-util_git.bb     | 2 +-
 4 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/meta-filesystems/recipes-filesystems/images/meta-filesystems-image-ptest-all.bb b/meta-filesystems/recipes-filesystems/images/meta-filesystems-image-ptest-all.bb
index 63ea4a4fca..7aeb33ea9f 100644
--- a/meta-filesystems/recipes-filesystems/images/meta-filesystems-image-ptest-all.bb
+++ b/meta-filesystems/recipes-filesystems/images/meta-filesystems-image-ptest-all.bb
@@ -17,7 +17,7 @@ do_testimage[depends] = "${@' '.join(['meta-filesystems-image-ptest-'+x+':do_tes
 do_build[depends] = "${@' '.join(['meta-filesystems-image-ptest-'+x+':do_build' for x in d.getVar('PTESTS_META_FILESYSTEMS').split()])}"
 
 # normally image.bbclass would do this
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 python () {
     if bb.utils.contains('IMAGE_CLASSES', 'testimage', True, False, d):
diff --git a/meta-filesystems/recipes-filesystems/packagegroups/packagegroup-meta-filesystems.bb b/meta-filesystems/recipes-filesystems/packagegroups/packagegroup-meta-filesystems.bb
index 7d9919149e..80bd430cc2 100644
--- a/meta-filesystems/recipes-filesystems/packagegroups/packagegroup-meta-filesystems.bb
+++ b/meta-filesystems/recipes-filesystems/packagegroups/packagegroup-meta-filesystems.bb
@@ -53,4 +53,4 @@ RDEPENDS:packagegroup-meta-filesystems-utils = "\
     xorriso \
 "
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
diff --git a/meta-filesystems/recipes-filesystems/yaffs2/yaffs2-utils_git.bb b/meta-filesystems/recipes-filesystems/yaffs2/yaffs2-utils_git.bb
index 38165387f4..838efa6b91 100644
--- a/meta-filesystems/recipes-filesystems/yaffs2/yaffs2-utils_git.bb
+++ b/meta-filesystems/recipes-filesystems/yaffs2/yaffs2-utils_git.bb
@@ -23,7 +23,7 @@ SRC_URI = "git://github.com/Aleph-One-Ltd/yaffs2;protocol=https;branch=master \
 
 SRCREV = "474b3acb927d27b2305618aaf24456b9d33fe91b"
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 CFLAGS:append = " -I.. -DCONFIG_YAFFS_UTIL -DCONFIG_YAFFS_DEFINES_TYPES"
@@ -49,4 +49,4 @@ BBCLASSEXTEND = "native"
 #make -C /lib/modules/4.4.0-112-generic/build M=<snip>
 #make: *** /lib/modules/4.4.0-112-generic/build: No such file or directory.  Stop.
 #make: *** [clean] Error 2
-CLEANBROKEN = "1"
+CLEANBROKEN = True
diff --git a/meta-filesystems/recipes-utils/aufs-util/aufs-util_git.bb b/meta-filesystems/recipes-utils/aufs-util/aufs-util_git.bb
index 181105fbdc..3d47efef73 100644
--- a/meta-filesystems/recipes-utils/aufs-util/aufs-util_git.bb
+++ b/meta-filesystems/recipes-utils/aufs-util/aufs-util_git.bb
@@ -17,7 +17,7 @@ SRC_URI = "git://git.code.sf.net/p/aufs/aufs-util;protocol=https;branch=aufs4.9
 SRC_URI[aufs_type.md5sum] = "b37129ef0703de72a852db7e48bdedc6"
 SRC_URI[aufs_type.sha256sum] = "7ff6566adb9c7a3b6862cdc85a690ab546f1d0bc81ddd595fd663c0a69031683"
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 PV = "4.9+git"
 
