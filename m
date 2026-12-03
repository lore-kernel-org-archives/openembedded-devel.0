Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9404.1796284357932117848
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:52:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=kpmyMsp+;
 spf=pass (domain: gmail.com, ip: 209.85.210.182, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b5c3288e6cso5607303b3a.3
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284357; x=1796889157; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rrPwF6P22iCO40Aim+1/ujEWy4CECo5on0aGndc5/j8=;
        b=kpmyMsp+fCcD3E/nUcCuZUAiSQdO0gAIwiVvclb2+LguGGlk78yqHqn6to7a7JbQGH
         ik/p9bYQ7gwDFSLBRrJRFOOnFnu+H637g5lDmY8YHuKmDi8ZapjWDzFsTl4W2T9MugL2
         oPnHW6ThKtRhkLksB7awU7SfZ9xPGY3qt/XYWGFg/brQadUj512Uhb1p1pXMw4nzzskU
         v2D6xXIyfria52EvZ/iG5xhnPw/+aD44u6kKvm6z+kH4Nmiq3awsbppKBvlKy4PdsztV
         WM4C/ijuwnG3GBF5YCbbzy6EgkN5s0JnjWYh3LwaV5JPVoNGkDlKOiII4w2C6ZsrqAwb
         fo4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284357; x=1796889157;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rrPwF6P22iCO40Aim+1/ujEWy4CECo5on0aGndc5/j8=;
        b=GYaIV8XmHYam55Q12CO3CG4/ZEK0vG/IB2PoB6/1XzM4oWXS62ti24vE11pbvAO+Uc
         s5sbA9KSQnpLmGMmWHiSdOG6avJRkoJlji3ZBHcWLB4ipUQnpka6y5nca/sSuHkSppys
         ztTZOUAiBmPfWo8UhQnHrOUQG0q7oBJhzu0KGlGibq7wrllZMw5awFvKFMMdmwmcur9q
         1w721IVFUNOq1e9dq5xkvg+9Ni3LSYMePV048nlnGH8LY7QftZP4eSEjmT1JRU1wXDcZ
         Da6NepVxDcZBMcEV3XurxpZqAQDmw+++PkmG4SbZEQKLTebTwla19KdavUfJAZwJieTF
         t1CA==
X-Gm-Message-State: APuU4Z8nZdVn88aEQ89/XQNLVtn9EM8SvFMaxI8k3A904wxWNzEM0Gmq
	+5o78VlW7By/TZeeBlMX8+XI+BBjehBzk4L/HP2hpE6XsVUcNYErmllO0MITwAUw
X-Gm-Gg: AZFdTZdXpxcAWpJm8ZlImUFnfWnLmFmmooEQzVPKl6zFHFhX4h9xUG6jAz2jI7NFka1
	iiemD9mZJyGgbFqRCIcp4xfX7octPIjXcEI0gsKkk0SkSm3ZWrYdCgmcoBpqbe76rVSttfgm+b/
	BgOz2MzUfa6acjFf0b8C73kMe1v9APAjus3Fv7hHn5oLMVFBy5s4svMeOWmbkn05EoT/1g5Spx6
	3n+0njUfm/5X83jYFUpIcTbphQuUDNBLsuIU1l+HlNkUwxCdfSla2V+lhVvEXion0SMjnn86IRc
	pomUex4JEy9O7r5sZpBbIyb6TNSKge0RCk0AbAGxte/kWhnVkWTZDmRU9sHFd3dK3pcHzIER/Qn
	A0wUjyVz4XQ/b6k/Do5Xi4FPZepyHKssyxkQF4NUweduqtTzJlwZNI9zy6bUm/uwl/SXoGqJr/D
	+f5tn58KVK7/8ICLpbU9/fTtjiPjlXSn36ClHoF3/btWdbBRj0L+ZZoSaypbOozkXsW3X2mSecU
	8yIJCbDJUnkgrSx8BlN4PZnTjEKGcay7v4PSnKIc5y+d4P0uRZoNF57GGVgDC4QSkad7xjSNjYF
	PajaZ7P2lSKA5nwln/6KLOXsM+ARFjkT9SARBdkKmxyQ4VDzG4W/9T+lI0NZfgEorLkFAx56XYB
	i6SLgsJWso3AtcXfZwCfpHD+8Cf4+s5mwVlAziP718T5pFShKkmnzvTRrlGvg6V/VI+J8MgBCrT
	Ch4TcKZliOM93GmZCIlZJtSkqlbiYzku1MmgOpgUvsK92l6ENDIuPg7KfEGjjhDZKIBrtofXy6L
	apvlxNvZcbIza6+dZJw3Ef8stCUUNOTRuDEJDjY5cDYYPqlrane+2LA64IWc3jd23QyUQ0Jzj0q
	m8LKIn/Cxh3ZJ7HdUv6SFVctyQ==
X-Received: by 2002:a05:6a00:14cd:b0:851:8bde:7873 with SMTP id d2e1a72fcca58-8c8794b8795mr40686952b3a.8.1796284357328;
        Wed, 02 Dec 2026 23:52:37 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c908a56acfsm22345730b3a.23.2026.12.02.23.52.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:52:36 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-filesystems][PATCH] ufs-utils: Upgrade 8.14.12 -> 8.14.13
Date: Wed,  2 Dec 2026 23:52:35 -0800
Message-ID: <20261203075235.3405761-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:52:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133890
Content-Type: text/plain; charset="utf-8"

- ufs_rpmb/ufs_arpmb: Mask out the Write Counter Status bits when
  checking RPMB operation results (UFS 5.0), so a write counter
  warning is no longer reported as a failed operation.

Add UPSTREAM_CHECK_GITTAGREGEX to match only the vX.Y.Z release tags.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../ufs-utils/{ufs-utils_8.14.12.bb => ufs-utils_8.14.13.bb}  | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)
 rename meta-filesystems/recipes-utils/ufs-utils/{ufs-utils_8.14.12.bb => ufs-utils_8.14.13.bb} (85%)

diff --git a/meta-filesystems/recipes-utils/ufs-utils/ufs-utils_8.14.12.bb b/meta-filesystems/recipes-utils/ufs-utils/ufs-utils_8.14.13.bb
similarity index 85%
rename from meta-filesystems/recipes-utils/ufs-utils/ufs-utils_8.14.12.bb
rename to meta-filesystems/recipes-utils/ufs-utils/ufs-utils_8.14.13.bb
index 216236acab..d239a3cf92 100644
--- a/meta-filesystems/recipes-utils/ufs-utils/ufs-utils_8.14.12.bb
+++ b/meta-filesystems/recipes-utils/ufs-utils/ufs-utils_8.14.13.bb
@@ -4,10 +4,12 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=59530bdf33659b29e73d4adb9f9f6552"
 
 BRANCH ?= "dev"
 
-SRCREV = "82157bb4f4e8f7934bf5ce13cdd7775616151e65"
+SRCREV = "adedddfa13a099e12f9bd9768fa7d6bb15fe511b"
 
 SRC_URI = "git://github.com/SanDisk-Open-Source/ufs-utils.git;protocol=https;branch=${BRANCH};tag=v${PV}"
 
+UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
+
 EXTRA_OEMAKE = "CROSS_COMPILE=${TARGET_PREFIX} CC="${CC}" CFLAGS="${CFLAGS}""
 
 CFLAGS:append = " -D_GNU_SOURCE"
