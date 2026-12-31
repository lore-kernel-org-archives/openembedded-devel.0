Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.33565.1798716678622934770
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 03:31:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PfcdyKvv;
 spf=pass (domain: gmail.com, ip: 209.85.214.173, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f738ca2b60so42673775ad.2
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 03:31:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798716678; x=1799321478; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lww6MwpNb1wYp3WcMVjXmqcTTYub9Oyojcn5D1+WsZc=;
        b=PfcdyKvvl4FywkrP3eDAvGgBM73rnB3gTWvi/ENJ1rg0STnK+UK86yOEcyHwde8H07
         Es41SaWCT0BVn9nCOWD32ZO5dGc0z10oWAQh+2QogzCuC5Zlk/invejQt2BtyUMess5a
         PJBq5ZW2terjPWpfp8LnZWUhYiTBDQXUR+0QgrKZQGf6+mWdPiDB7mUqB0ixINPiIPzG
         wo3HPdAys5cCpCiWLVvE1trm5TwnDfdUq81ILZ9kcMyEWpEnUFA20sp5MfDTcqDB9thp
         ePCRy83wwVVzLS9SokZy7XKxz020fWkKE2cwLwVQZEuh+o+MKOGDAjM7OwEr8fWVXUXZ
         DcMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798716678; x=1799321478;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lww6MwpNb1wYp3WcMVjXmqcTTYub9Oyojcn5D1+WsZc=;
        b=Iwvz4auW1El4ErAqXsVeH+naonoOMD5roMZoywWhUu+zt4cS+GX32SVsf1W22JMbYv
         9oZppF5HxCkhztNIbkghvkbP9qypmNXoG7jExb3QBTwcO1/jgmQHVaPDSJd0RwzOjWqE
         5PQwkICWRaZOLxZkzwV9hZk1145ZbALbmYptJrMlDJKK5Fbl1yUFL4CWgOz/dSQyQQIP
         TBhXHRrOTsJLCTUEBKVLXc2iqfCuRyqPba2SjYhrBwPxenueLs3qyr+k8EUewVPxuUIW
         +cm1SWnoCYKBzvlObwRHiPSy5S8xHIC88/3vfzm0k++RMhh/t07gKwpxb/+/nkYQHMgH
         ++GQ==
X-Gm-Message-State: AB4q+uF0byH9xzWV99swwLFu2H8iNggk1MMzZq3BeplqnqD4MpbeAYGw
	Sv/mnVeqMxhY/howWbyb5S+wN8YE1Yuaqt6BLPPs29/sb0ny3ayRYcb+MORNLA==
X-Gm-Gg: AZFdTZfaziUQAWPiOh+i3Z5V8N6YBtyQC5Me+KfzUmyRRZ5Jr6LURGz7rX3sAknpwde
	9bNwwyL5x1zehgM2Z2nlVTGH0nTptezov59tOpLUWqtfNW2UTBjAcyNHBC3w1htLLQLoliVW53i
	mWLS0Jyw3FkFYV59wprwxedLwsV57J7dZRcLQzmmKdywj5iqHy3kTh5roTSH7CAHhasnyOlpBun
	HvvO7nCLs3cFs6QtdLHWaPyyIxnHxwlddo6PZ53kSWCzaTLPQsn9xvs7/GRfgolJTupzStzLFJm
	kHIwR9wyNL0dOyQbLaSmUdtcKqo9URsTKxn94p31Atwz08Pk/XbwjL0eab0AEXWbVOris58Z/Ra
	agFlsrAg2+u2qbTQfMcnRZhjN/rLEmIWDDV/ZDooK0++mZAXJ/4nYFOCKW+hQj6eYcLTPRZwy5K
	7K69fTT2tD0DZP6zrWYJgheem0WrktDxY8ST/E1iiYqeydt8q+O8yFYhzElnl1l4WZv6jCyEYfy
	Kz9sBscktH2y4P3V7ctGO06A7EWbh0SmrG+/Qc4FdgpEAwbrKaZvcz81YLkfzKMTxftUVC+pGtr
	te6b4/sCm5OUk5opctvSAnNl9sT5ZJ+FUqsarbZmP9vsRda0QFWBnHsK+hdl6bWgQMnLFBv16D/
	VedoJP4u4FyNDzgW07F7mSIYqxBSfpNNYBQGkiPRo56sNmCjlnmXJd24PtJLFAHAi7g==
X-Received: by 2002:a17:903:46c3:b0:2f7:1b8d:5775 with SMTP id d9443c01a7336-2f7721105a8mr218811225ad.6.1798716677854;
        Thu, 31 Dec 2026 03:31:17 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f73c617507sm219994235ad.76.2026.12.31.03.31.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 03:31:17 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-filesystems][PATCH 1/2] yaffs2-utils: update to latest git rev
Date: Fri,  1 Jan 2027 00:31:06 +1300
Message-ID: <20261231113107.2427016-1-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 11:31:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135204
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Dropped patch merged in the upstream.

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...04-utils-Makefile-fix-symbolic-links.patch | 34 -------------------
 .../yaffs2/yaffs2-utils_git.bb                |  5 ++-
 2 files changed, 2 insertions(+), 37 deletions(-)
 delete mode 100644 meta-filesystems/recipes-filesystems/yaffs2/yaffs2-utils/0004-utils-Makefile-fix-symbolic-links.patch

diff --git a/meta-filesystems/recipes-filesystems/yaffs2/yaffs2-utils/0004-utils-Makefile-fix-symbolic-links.patch b/meta-filesystems/recipes-filesystems/yaffs2/yaffs2-utils/0004-utils-Makefile-fix-symbolic-links.patch
deleted file mode 100644
index 987652afce..0000000000
--- a/meta-filesystems/recipes-filesystems/yaffs2/yaffs2-utils/0004-utils-Makefile-fix-symbolic-links.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-From 8349d121e3595ac4d935169150984260f8b697b9 Mon Sep 17 00:00:00 2001
-From: Yi Zhao <yi.zhao@windriver.com>
-Date: Fri, 20 Jun 2025 15:20:05 +0800
-Subject: [PATCH] utils/Makefile: fix symbolic links
-
-Create correct symlinks to fix the following error:
-
-mkyaffsimage.c:29:10: fatal error: yaffs_ecc.h: No such file or directory
-   29 | #include "yaffs_ecc.h"
-      |          ^~~~~~~~~~~~~
-
-Upstream-Status: Submitted [https://github.com/Aleph-One-Ltd/yaffs2/pull/13]
-
-Signed-off-by: Yi Zhao <yi.zhao@windriver.com>
----
- utils/Makefile | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/utils/Makefile b/utils/Makefile
-index a00fa13..22c2fdb 100644
---- a/utils/Makefile
-+++ b/utils/Makefile
-@@ -45,7 +45,7 @@ ALL_LINKS = $(BASE_LINKS) $(DIRECT_LINKS)
- all: mkyaffsimage mkyaffs2image
- 
- $(BASE_LINKS):
--	ln -s ../$@ $@
-+	ln -s ../core/$@ $@
- 
- $(DIRECT_LINKS):
- 	ln -s ../direct/$@ $@
--- 
-2.34.1
-
diff --git a/meta-filesystems/recipes-filesystems/yaffs2/yaffs2-utils_git.bb b/meta-filesystems/recipes-filesystems/yaffs2/yaffs2-utils_git.bb
index 838efa6b91..7e76ef7f72 100644
--- a/meta-filesystems/recipes-filesystems/yaffs2/yaffs2-utils_git.bb
+++ b/meta-filesystems/recipes-filesystems/yaffs2/yaffs2-utils_git.bb
@@ -10,7 +10,7 @@ LIC_FILES_CHKSUM = "file://utils/mkyaffs2image.c;beginline=11;endline=13;md5=5f5
                     "
 
 # The commit date of SRCREV
-PV = "20260629"
+PV = "20261215"
 
 DEPENDS = "mtd-utils"
 
@@ -18,10 +18,9 @@ SRC_URI = "git://github.com/Aleph-One-Ltd/yaffs2;protocol=https;branch=master \
            file://0001-Makefile-add-LDFLAGS.patch \
            file://0002-define-loff_t-if-not-already-defined.patch \
            file://0003-yaffs_guts.h-define-YTIME_T-if-not-already-defined.patch \
-           file://0004-utils-Makefile-fix-symbolic-links.patch \
            "
 
-SRCREV = "474b3acb927d27b2305618aaf24456b9d33fe91b"
+SRCREV = "5355cd66f6cfc2905d9527848af6661c851d77bf"
 
 UPSTREAM_CHECK_COMMITS = True
 
