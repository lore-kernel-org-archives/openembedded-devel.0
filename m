Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12332.1798908055496205586
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 02 Jan 2027 08:40:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=GUF/M648;
 spf=pass (domain: gmail.com, ip: 74.125.82.52, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1aefd1bf74aso9037418c88.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 08:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798908055; x=1799512855; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xgwHtU5Mer2OqPP3wW4ilbot7bm57wEEHu8SfWDiQeo=;
        b=GUF/M648b63ONdcSs5MRER/mVjxFQGHUlRLkjhBL05lEH6y7c2oKKFp957bR6qgI7u
         xShC0auZVG2tw0Wj3DQFaoJx82hYnh+YPrHtbzU+ZlJD0y7tFSOvAvXNudApVqjyqMVl
         Z1Rh04Y/06rUJ5ucO9k1R0/+W+QT/irp+vtbGpkkx0EeMGKKXUN3o2KgA4D47j4ndW0n
         j3YDuWbpYX6CwumQtO0VQGfiOFUOCxYKk09b8AjKhMc96a3tDwNyh/A8zVY6z5CRWJ4K
         HxLXXB+0eFHijfpOOlQGj91uVw7A7r/3UfdziqKiGQ5OhkSAc1GqEO6Tzaaatq4wmoH2
         cF3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798908055; x=1799512855;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xgwHtU5Mer2OqPP3wW4ilbot7bm57wEEHu8SfWDiQeo=;
        b=XmZzXNwm4DZTtSI6ZPF4/YU3znG4NJkofYPPqwyGAg5Hs8H/AzblyH9G3eaaRCl2Wh
         zs3KxZ/RMF1LN98v9nKcDH9uZzU+l8OoMwQvQ+ASPNDmHvLS3oUuJIiu+ISN6KK2yW5Z
         xduUuHePxyvz4WsP70N4Zs3eAuEKrgv6S6fDY3EuD+Af2RSK23jmH+SC9HLBCTaIKPpJ
         hVV8N3GmYVluGNAlcmkjm3L64Cono7eiRjEqwP8I4IvWujtfzo3vE7BAr3K7XpWEGS+k
         bH3u0nSrE3SSuMQhzniTNzzY8ldv+OeJz/H7Z5n9FABCORSlqEuIGkxoCzqqoolkbd0x
         qilQ==
X-Gm-Message-State: AB4q+uE9hcyNHmkEqvU5+J96CwpNPRF0ROglFUiyOvYuemw88VL09B28
	J40rkBOVUbp6MiN6K6WQG39yxpCu/oc8EZ5Z3XpgMDmDqBRqPW0/rOPsLZbxCE0wxvE=
X-Gm-Gg: AZFdTZdjYnT5/pas+CTiF1iMCClwAso30PGKOupVZVZJMqp7xa/yelmEy7OhNaiCyxz
	FUmeS/WxH3cOyeWoi/suU3xMDAP7yCc216pT6hPBK8WIlu0R5llv9+p6GtwEKOX2NypWpLN5zaN
	R7Sp4DNqnl2KZO6s7sovsCvba7JhImQ4O2ghsSyW+MTCw7QT/DsuulUbfE6q+FnmFnrgvHcqxDC
	fEGjkqQ2DMZlvJeSg8rL0+jJSUo+ZzhQhi4XBXQHtn0HN6VCwyex95GTg5Noy4uxNfyaksSmOUT
	iRfMBceGIffDGj/k9AiZFOhhSgXmBKjtl1TJQbcH6MOvHvRPrmgEJbqnAUrwVOjCFjQSHiXvvQQ
	4J7PJtZT58EWQ2YSDWOiK85bi3HY/Z7uG3e5HgvSPsvVU0sOw2+zTUOoSwSgkGHQDWmdhwgEW+r
	E2S0vHBIpuwJpxOx/OWRGvriV0SfJmpk6pusF5i37SZxl15vfAG3SnCMv9KpZYRV6cMv6tiRKDG
	2xFSgf6cS3O26491hpQnzh27q3rvwwUWJ334/nFEEUHJ69BXp3ifRoDJRFfhdO6TZYCRYmmvqAz
	QRWmI6uFJ0/KCX/dFhtm0Z2ix2AgbNTeHYrLw0XU1sa1BxKHOupQcc0fHYuygDWvwp7qRfs+TAH
	mZ8O7a6Q8yauZ9/BfdF5GcVC4JzAXLRnrjO3L++t4+vLypPywuKwWX0C8jFTjIcImABrLbzTNtH
	wR/6vpG+LdjWi7dd5FTD+wgDUdds5Lb3w0gbZmZCTIt56yj0sdpI6T3PU3bhU6T1J8oO6b28LdY
	N6j9/AcKqg2YPMTquX30+VdUpBYTpQeXu5DQKoqJRPa+lXwat+EblFcPm4YST0xSUBPUNygvH/W
	mIq7Aq2V8dsv8bY88+FEICCo4w==
X-Received: by 2002:a05:701a:cb8a:10b0:13c:f65c:d5b5 with SMTP id a92af1059eb24-1c8b5463043mr35583600c88.3.1798908054747;
        Sat, 02 Jan 2027 08:40:54 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm125714029c88.1.2027.01.02.08.40.53
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 08:40:54 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 2/6] tree-sitter-cmake: Upgrade 0.7.7 -> 0.7.8
Date: Sat,  2 Jan 2027 08:40:47 -0800
Message-ID: <20270102164051.3684371-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102164051.3684371-1-khem.raj@oss.qualcomm.com>
References: <20270102164051.3684371-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 16:41:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135265
Content-Type: text/plain; charset="utf-8"

Fixes the scanner state, so that the parser can recover from errors.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{tree-sitter-cmake_0.7.7.bb => tree-sitter-cmake_0.7.8.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/tree-sitter/{tree-sitter-cmake_0.7.7.bb => tree-sitter-cmake_0.7.8.bb} (80%)

diff --git a/meta-oe/recipes-devtools/tree-sitter/tree-sitter-cmake_0.7.7.bb b/meta-oe/recipes-devtools/tree-sitter/tree-sitter-cmake_0.7.8.bb
similarity index 80%
rename from meta-oe/recipes-devtools/tree-sitter/tree-sitter-cmake_0.7.7.bb
rename to meta-oe/recipes-devtools/tree-sitter/tree-sitter-cmake_0.7.8.bb
index a55a095807..ed3732b344 100644
--- a/meta-oe/recipes-devtools/tree-sitter/tree-sitter-cmake_0.7.7.bb
+++ b/meta-oe/recipes-devtools/tree-sitter/tree-sitter-cmake_0.7.8.bb
@@ -4,4 +4,4 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=890ca54f377bbd88baa2280077889dae"
 
 SRC_URI = "git://github.com/uyha/tree-sitter-cmake.git;protocol=https;branch=master;tag=v${PV}"
-SRCREV = "5e38efc070e1c18c494b372cbca3472fc2595d7c"
+SRCREV = "9581ae9e2a9424e037937c1cbc2b8c7141073815"
