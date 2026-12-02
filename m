Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.30234.1796191576290267990
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 22:06:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=R27c4v2f;
 spf=pass (domain: gmail.com, ip: 74.125.82.42, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b546061d58so4795144c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 22:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796191576; x=1796796376; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4xw+LdOt66T6UVdJpMG7GDpoVklQ6DajKD/naSdqhCQ=;
        b=R27c4v2fiMHMm4/sUfHgULcp4H8HadNK9Dx508L/aLRjpfjg02bQpUk3brPepGOpOc
         J9XXJcShk1F2V7OAYStuX1v6UVg6Vg8CiPPL2yqkVqdIJaPwOCQrrQuvJe+LAe0KwNIY
         JOXgWPOXs+NWJ4tHPsB2Y/uYWCEV/JMQBBAGL+cknsnnpjAnI5ASpMCWYBCFVAVU3NRZ
         opWq1B1trG28DkgPZ/xibb5Rlc3SmHuTHACF45nVqueTKv4kxC8BWzlyBM7jynJL5dVZ
         EUDEUJI3XVWUvX2RzPYgSJ7fzneyq73/uqZIjbouCcM2md5SSiEJzu70/NtERttWmJwm
         lNIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191576; x=1796796376;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4xw+LdOt66T6UVdJpMG7GDpoVklQ6DajKD/naSdqhCQ=;
        b=HOJ9WDX4BSbi+25UHBumTRnpBcdQwPGiVF9gCKVeQ9J3MVJToNHScjhgra6TslvX/z
         N5+tgusME5tkjvZ8wgbWeKyKhAVs2Ze3Ig8HLe8k9hmwNVJURa7RF2bSP1h082fGomG6
         kmUn5QXdYN0iWONPl/TnVL3RkixFhRLFF2MevcVAgCq1lsJBOcBzBBfDbE4pTLOk8jt3
         gISk09lm8PXtp2GLSMmIuz4sx1RsZ0NeIibPDSq5XlsmQ7LPHH2oLxbxyZPwhGhwfasl
         h1CIqJWb6hJS0tNe3t19DXlbJ34WPeMVPYukPdOHXMUxjl0rgMFiZJTg7ZztnYGxm8Zr
         QdxA==
X-Gm-Message-State: APuU4Z9YICnaonYvwA83qJUsJtgtwmdMuPrK0Nb7xjZFz6/mR0/4dAQi
	XzgEUCWRxV2ULMDm9pqYw9T/wuGHifkkxnuQEMC7Z9U376Afd88qM9Ar+M9C00SJ
X-Gm-Gg: AZFdTZeNXLRUM0T4ajlnsbYWHxsFdkx4iRueqJbcKFLWFmvy5FVJO9Dkhl/cOJ9GD9j
	5lAR/K5tDuzhFLzC91HxGLUIqLbIcXqFr8Pbv5f0zmC0QKvdsBFiXYBDTp/1NHhnLa5XZUSCT4e
	j4PmZUShjwlVPFr/Ih4MC3zKLTYe4Cf+MK68F8S2tTGOC/LluAdqWjJr8UKZpKGIc6jVZpXHszK
	NxEdYWDI7a2p+9GD3eVyZbdlsV6fUdBTZNTi1pYnwnuqkAdrPJq9fMoOnxt1lXsfLTEjE/heo+L
	R2siQh1btdypLBt8tQhsh5dMZA053z1uyZeF3lB1k2saDQIEAKmzuf8ckEJIsrvdrQ54VqQT9MB
	rQUTD8tGG2nTwMxKulUK9VJqC5s/3yiDRB+1NuKOfC2aTPoR3QfvDMJGjjEXntctG0NEECOXcYN
	oNNyKwndThS7BsFZPuQNxGtwdfyt1/4Jfa1Reak8qgxgvlredBgRqwrR15lFLxsMKL4X23PPzwK
	0xbplPWDImhyxK2MJeNzLXTdzyVT3m0Pqb2ivwDm93EhGBLtE0KQALhGQMefk0vzj3ENbvopM0N
	xpPzKjg/lDBSiIDhs61QNDlNudcvfpstPxI6XHc4e0Gg4kudPq7MLUWlCgG1yixvLmA1kfbLcyV
	w9fiP8NmowNphJNdiZtTFDoriUKopdbdM03HMGLVgzbvH9cb/hmzuAXUfBMOp6SdpI4YYotvcbx
	ePxe5vWg98FyOhE0n2lbclobxhJKArGxf/pJ8ZoSi9wUII/AD0CsO1JnSHAk74L0lQ1W9mFp+GQ
	kntY9w8+ivBC//FdJGrprJBvxLW0zM5+xJ9BvgqfifJoBbbTTyFYkryLKGsYGqubvI90SbnKIPW
	gWoI4w==
X-Received: by 2002:a05:701a:cc88:10b0:1b2:60ab:1e9d with SMTP id a92af1059eb24-1b55690cf1bmr39197506c88.37.1796191575587;
        Tue, 01 Dec 2026 22:06:15 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm90498541c88.8.2026.12.01.22.06.14
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:06:15 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 02/12] spdm-utils: Track master commits in the upstream check
Date: Tue,  1 Dec 2026 22:06:02 -0800
Message-ID: <20261202060612.3378528-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202060612.3378528-1-khem.raj@oss.qualcomm.com>
References: <20261202060612.3378528-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 06:06:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133812
Content-Type: text/plain; charset="utf-8"

PV 0.7.2 is a snapshot after the v0.7.1 tag, so the tag check could
only ever find a lower version and the recipe was declared
UPSTREAM_VERSION_UNKNOWN. Check for new commits on master instead.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-devtools/spdm-utils/spdm-utils_0.7.2.bb | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/meta-oe/recipes-devtools/spdm-utils/spdm-utils_0.7.2.bb b/meta-oe/recipes-devtools/spdm-utils/spdm-utils_0.7.2.bb
index 40e1608d4f..4dbcb00f63 100644
--- a/meta-oe/recipes-devtools/spdm-utils/spdm-utils_0.7.2.bb
+++ b/meta-oe/recipes-devtools/spdm-utils/spdm-utils_0.7.2.bb
@@ -16,10 +16,8 @@ SRC_URI += "git://github.com/westerndigitalcorporation/spdm-utils.git;protocol=h
 include spdm-utils-crates.inc
 
 SRCREV = "8805327c9ac0d354c6ef891ccdd0527bbecf80e0"
-# Tags are "vX.Y.Z"; PV 0.7.2 is a post-v0.7.1 snapshot, so the newest tag stays
-# below PV until v0.7.2 is cut. Regex is correct for that point.
-UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
-UPSTREAM_VERSION_UNKNOWN = "1"
+# PV 0.7.2 is a snapshot after v0.7.1 on master; track master commits
+UPSTREAM_CHECK_COMMITS = "1"
 
 PV .= "+git"
 
