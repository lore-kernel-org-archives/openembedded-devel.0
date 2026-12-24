Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4813.1798097503257562933
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=mlpR93tH;
 spf=pass (domain: gmail.com, ip: 74.125.82.45, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1cd844d8719so488334c88.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097503; x=1798702303; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YD2mZNnjfr+K8Lj5p4P9wIT5Tbx1PRPFYFJ7tHekkiM=;
        b=mlpR93tH0//woSLxvivd74Ypt2WFb0W6q8N0xE6jbEd38oK57Wn3x8sR6IHocSU7c6
         CptATeoYdumtnvAydgphyCV7l2aEpaZxMGwRigb/WaTe0w9hT/X8mijYjeMHvIA3imHr
         IueE2CyP94oVLM67bpZ6gy1jQFzYVAkrs5Ia1qi4Q8VoUc61SrxwmD1EF93HBStr4zRB
         z4ZKI2t7cUz8YSB0cZBBDD2cyPRIeHYwmW+VGJTgRZDHswKKmaP/qWOpPGNfVvN644WR
         pC4HivuC2lWpXF/d/kYHAMdXoGxvkEl+y2Ie15j4lid+TBmJGejimSjXX54iEhrgibjD
         cY3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097503; x=1798702303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YD2mZNnjfr+K8Lj5p4P9wIT5Tbx1PRPFYFJ7tHekkiM=;
        b=fGNGT/cZT+OjS3KbSU38DFFtSS+0xvMLgLzN6JyewSnAS2IL7AXfTkbWOHgWvqYJIk
         c+TZhvZ7CQWkpQE5rRWU1d9aG5kqKDiraJIo/WyRDO/MKO1c4kcqexpsqRBoMW9XtVRQ
         Lw5Pwf7p7d0kP+E6iNt/DFPgPJD0TuTIdexfZR3yjw8G5dn+NzWwTbmv3ul5mzXXAaHJ
         HK0tTSVoX8ZIWORxO0q+XTE6bKlAgUUsUgLM2rUXjjvDZkWmkbD4BZhaYck4/8fMYOWW
         SdDuDItKgYtn8/MsS7NIoGpVktn188R/rO4vO8rUqhhMBHQx/3AkE1eee24kFRaZC+wz
         HAyg==
X-Gm-Message-State: AB4q+uFIMV64rculEz4N+c02yYVvN8+twFQFqILs/HGJagNOanSvXbRu
	lHSPcoshVkqXS7AjTIHiGzFPIuxd5EQz1wiS2BMtJ2Au7kVi5Kxn06AmTHlP2gJFk++dqBW3
X-Gm-Gg: AZFdTZd/p2qkGpnqZ0xG4z9NfDMLmEmF4xrlvUFbIBcceRYjU9QGAlgFQo/Unzmnlfe
	9wah8Lp6/zDnU6GlVG2/COvesuMeAbChzhsQLnCTSYfKfaora/InrfykBogUyI1P0TA6RuxBN+K
	L9BEV0ZHSezL9bMSe4V2iAw6giIWDqUK37JZbIL9d/JEOAJR7vIfuXMKx15cFA8LCDBtAulai68
	+7VzJltzNkUx8W9RZq2JiYRlP4Dd1w0xhoR75IWIuCxF/MIVnn20sJtd9VqH30ioAlYTmE7xygj
	oBMOxy7vt2199xmmB9DQpyyCBSkdpSLndF81j5jPubce1YHUspuFhJ/jPqkMde6fdjhifseY8k+
	TrdaO9YfUi193QPKRc6xCb6PCAvz1bUGWxEFsXyvWTRWlW2BJzbs6dMpa63dueGQ54kjKweDIWE
	+/+B+wTY92NlJyVNDzrqVxQOsjKq3jno76CqrPq7pAEp6pVm8lS4hQQNCtvLl2TjgEV3JpRn5JD
	0s46huBi+fyeDf1vwenqAcKTVWdk9voaudvnZLOuzzq04gk8WOqxhr6ZxBs9erf23zy4Z6/lHPi
	MQ9WGFew/150ykySKObN1qJzMZlHFh4W465ltLR/rW3mPLKXLw/9VPSrotK6ho8HXoCsiQvZWe7
	mTYuyLwFiyAoSOblOV8FzRmCQ8B471puMghvS4Z2A7m3H7zRkhhHJWggUeOK8qJ/8R+vLi5XGqX
	hJvKxaNRNncd1NqF7ZUaQiFUl1gMAdenOvxq48diLWCPB5H9VYx9hPX0vhMiiMrOCsAbwYWYpo9
	yLowj2M78n3DCSw2gQRfQ5YhXeIm1RysqDyA1OrSAUGSHb2lGCvII9BC9+2PH0F1Zx689i+Bhz/
	xe9PVeYbQBn0hgVi1kf4b7wjkA==
X-Received: by 2002:a05:7022:798:b0:1c4:a969:1554 with SMTP id a92af1059eb24-1c9b7db106dmr10417378c88.30.1798097502586;
        Wed, 23 Dec 2026 23:31:42 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm52540166c88.8.2026.12.23.23.31.41
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:42 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 11/17] opencl-clhpp: Upgrade 2026.05.29 -> 2026.12.21
Date: Wed, 23 Dec 2026 23:31:16 -0800
Message-ID: <20261224073122.706848-12-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
References: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135012
Content-Type: text/plain; charset="utf-8"

- support cl_arm_memory_controls 0.2
- fix the bindings for OpenCL 1.0 and 1.1
- fix the type of CL_DEVICE_SUPPORTED_REGISTER_ALLOCATIONS_ARM and
  zero-as-null-pointer-constant warnings

Add the release tag to SRC_URI and UPSTREAM_CHECK_GITTAGREGEX.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...opencl-clhpp_2026.05.29.bb => opencl-clhpp_2026.12.21.bb} | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)
 rename meta-oe/recipes-core/opencl/{opencl-clhpp_2026.05.29.bb => opencl-clhpp_2026.12.21.bb} (79%)

diff --git a/meta-oe/recipes-core/opencl/opencl-clhpp_2026.05.29.bb b/meta-oe/recipes-core/opencl/opencl-clhpp_2026.12.21.bb
similarity index 79%
rename from meta-oe/recipes-core/opencl/opencl-clhpp_2026.05.29.bb
rename to meta-oe/recipes-core/opencl/opencl-clhpp_2026.12.21.bb
index 299cb30e48..bac13e7cb1 100644
--- a/meta-oe/recipes-core/opencl/opencl-clhpp_2026.05.29.bb
+++ b/meta-oe/recipes-core/opencl/opencl-clhpp_2026.12.21.bb
@@ -6,9 +6,10 @@ LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=3b83ef96387f14655fc854ddc3c6bd57"
 
 DEPENDS = "opencl-headers"
 
-SRCREV = "5661a0efc215b1e05d3b90315c64f670101fdbde"
+SRCREV = "fc7924e93c2e6e0673c1cb4e49fadd29e47c2a8b"
 
-SRC_URI = "git://github.com/KhronosGroup/OpenCL-CLHPP.git;protocol=https;branch=main"
+SRC_URI = "git://github.com/KhronosGroup/OpenCL-CLHPP.git;protocol=https;branch=main;tag=v${PV}"
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 
 inherit cmake
