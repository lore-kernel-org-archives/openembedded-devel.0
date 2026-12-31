Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.29953.1798694633957719610
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 30 Dec 2026 21:23:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=T/av5bFS;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33fb4680717so15718508eec.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 21:23:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798694633; x=1799299433; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yApEPbHdXT1mXMKuf5et4Ns1vOQDlIFqmuSKSS7mI4o=;
        b=T/av5bFSFsJXYqBSWoWskiWhiLvDLgEsupG2rHkNMuwo+V3A5U1Y4h3ws/GLJLSfHG
         NiaezZ1R9TgfOCzgFJ8Yh/AeRc4aN26ewodM2B/hb06oYjiON2vXtI3QGjMOIa/bxQA7
         Sn5C8sLetuLMW+BcmXgmTUlhX27lsdD6MHttgXDDJQ6alTIGCjK7xUIgTHDmII6RWNkB
         1WXPsXm+hfHR7Y2ucRMeY0NNoJirx1m3YTfft8u4be01+YO3dblBqw8y25a30/ocxiD6
         hXXgbzf5H1oEGJAtSvxCK94X9DM2TmU/JTmdnmVYunEVAKNeLZ6B8gDvgsJD/uCA3SsI
         icwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798694633; x=1799299433;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yApEPbHdXT1mXMKuf5et4Ns1vOQDlIFqmuSKSS7mI4o=;
        b=mOL7m9s7AXa49xTQK7FBXEGAFq3MR3lV3YD0FMAv8dbj+QMsxHgtRwEbVCAvwGXjb4
         2XcggOc+ZSU34fg0JION/zsGbzrOJvUvNQMq70FH4U1bWocX6jINj5WAubTCDdiV3U6C
         2pNd4h7kpmF0dSNg7Ujz0MKzPdn+B91nHqOr79V6We2wK7VZIHBdFH8empB8og48uBzB
         PiCFWXrOSXFukNJfU4UqTv2BU+b2fN2ZaLr/rLDUX/QwSSOZNA5P/ylF+2MTxVv2A6lO
         IULFBf8A8FjOaK4QG0Y6O7X4hm/sUT73hUfetpWy05FiINKgUhZwqSea75PuZ/P47p4c
         wYBA==
X-Gm-Message-State: AB4q+uFaSfr335dXXXbVO8P4ByswXD5flzOAguK3DsRS8OCBu7ludyol
	4CspxKPCYYUGIj4PJZXLdlG2VUGMuXJOZdB38vs+Tru8RWsttfTO4y4CYBrWx2ol2uE=
X-Gm-Gg: AZFdTZeWmxRWP/2Rc08R9T2sS7ZeVNTdgdMozPg1iHKvoXCXFGa9vDHCx45P2Kt+Y2W
	Xnrp2mjvy5x416wH+4/lxs1+Iw9s3M/wTN9OqQ4ozXiHS5cqKNbw9UIqiSKOfFrNxJsuH8CsxkZ
	u55z3M3xwzMhvDj1GbYrwKFlnoxES45HBCPmXvHZAoly7tlmUJIbLS1iYP4iHX/jbXiLvkH9Loj
	LuhbJ1LwXChF/O2XEcawaSicS52Pf+2cUeGhdmt8jV2+wRKc0VuFrjyCkqfDzPincjQYz8Mu39X
	HL2+bGYUdycs1tu9Rk+w/GTMbgcOTBW50hsbjImR6f/ofeZybuptj9QivpAVCqr5Tmo6A+/vrVd
	DiDkILYuB07ivC4aeHNK3FF4vifDWti0Sg24n7BLJxf6C8J2vq3VdRyYO2Aia76j2VibGmJwTB/
	bSVLs5Sm/nmt24/k768hecdtkIIbvC+fEGeSmXzNOrz/nNFISId293otk278J3niGv9pveYPw7y
	ZhPaIFUknCSbQGXykQ443MnPKmB9lXMt30WfyHuukORUIiJ47BCVS0mW0SgBrD8OFZlW+5aK61K
	L9lFcdFuxA0v3hikuojd+P5RDJi19URIsS4UGIKyR57/Q30itCstvzmPGiLtBguqCL31ry5HgBO
	nxRpKQz7a6aLA9xJbUzV2+u6fxBi1nVwBiCtM8bW+Tt74tMlstA2ad/+frPZVduJ/4YAP30FOKS
	kY6NaWST9W5u9Gqc+DqY5e2SiEpI+dQwZk9IWL1qOf4CKG07lfwyQtEDukSWX4zYzlfZVdrY5Lv
	90nTkPjwSeS9ZtzCG8YsZ589V3Dl2J9rSP1ZPdv9UT5W77SA54kqZzLTFkuKu2fKOIdzZvf5SSq
	qGIITnp2jHLWrsTIgFs36X1qYyiXlWK98ioTvo5cgjk8+BbE
X-Received: by 2002:a05:7300:1345:b0:38a:c470:1ed7 with SMTP id 5a478bee46e88-38d7240d5e3mr9299177eec.1.1798694633381;
        Wed, 30 Dec 2026 21:23:53 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm72198650eec.23.2026.12.30.21.23.52
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:23:52 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-perl][PATCH 1/2] adduser: Add missing perl modules to RDEPENDS
Date: Wed, 30 Dec 2026 21:23:49 -0800
Message-ID: <20261231052350.1581545-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231052350.1581545-1-khem.raj@oss.qualcomm.com>
References: <20261231052350.1581545-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 05:23:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135191
Content-Type: text/plain; charset="utf-8"

adduser and deluser put an :encoding layer on their output, which needs
PerlIO and PerlIO::encoding. In an image without them, neither starts:

  Can't locate PerlIO.pm in @INC [...] at /usr/sbin/adduser line 96.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-perl/recipes-perl/adduser/adduser_3.161.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-perl/recipes-perl/adduser/adduser_3.161.bb b/meta-perl/recipes-perl/adduser/adduser_3.161.bb
index 0041d87d53..3f400f8900 100644
--- a/meta-perl/recipes-perl/adduser/adduser_3.161.bb
+++ b/meta-perl/recipes-perl/adduser/adduser_3.161.bb
@@ -50,6 +50,8 @@ RDEPENDS:${PN} += "\
     perl-module-getopt-long \
     perl-module-i18n-langinfo \
     perl-module-parent \
+    perl-module-perlio \
+    perl-module-perlio-encoding \
     perl-module-posix \
     perl-module-utf8 \
     perl-module-version \
