Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25853.1798440317086032820
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:45:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=F4IZF8vo;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38aa699ce1cso8430695eec.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:45:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440316; x=1799045116; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YYhSF/ql95kpmohvjvD9lIHSaWPPHIFPMK90diWBKTI=;
        b=F4IZF8vo/BKpHM1zOTZ9qItf0eqCw55QEJ9G5xXrkypEMcTxhBmEHswUFSRor1FAXz
         HbKRkzDnTuuVHyKjOfxEdUeTxCo9txyEogZZqei3+suyZkRWW7qgx4HNhQ7lsr1YLOW1
         HnrLQLuXdMNW7Tbpth+2Q6i+E3ZQZM/0OR0rIESDnlGWNshT2bY8kG07zzv6seQUvvOb
         mR3nRIApeXAllCUHwnD9cuRJQocjGDaZI+BiXlAfMltu9S+DyvAchzcgSpwrin5An/zS
         sPhGXVLJLRJE+5zhgqtZnkSu5hyqgUk/uOXWSSj3BspM7y7v7OCCOtVvI6TTXeMYsbDh
         yf9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440316; x=1799045116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YYhSF/ql95kpmohvjvD9lIHSaWPPHIFPMK90diWBKTI=;
        b=TyBh29IypMrqgxC44YV/9IM8EH90Y4dGLwdvYhRBxhOcUjZfR2R3oYHJekvuS+JlKf
         mTZAu95AYBa+fIumVrgsOcwX/vcd6cQWnb/OMHURrJ8BnQUW+8Jbp3HuoSzVgsgA5WsS
         QVtcfQJL8CBDmjR8k5rceSPgab20rgrbEGn51LUjwUWbkmLPNhHItF5z2il3R0CQFDuW
         8gOSuYApdH1SJ39X5ocNZxaJ2FBMRDd26183hYKSoC+7QdXg1B61mOeB9cItRxGm+FKf
         3R5B+DI8fs9W9NxoBFV80w14oYcThWmIqjxFcjx2Yalhrl0L4A2w8dmz0OMgjAgPkCNV
         f+Lw==
X-Gm-Message-State: AB4q+uEhP21o/hCPSJvwuzLfm5/llXxt7rj8pABX770se8TlhJ7pXUj9
	coHnUNrUb+acZByPN/r0zGbtQvtWEHbOeXDDg2lZRAfJZ89S3ITSfzoorN7bbTLoSvM=
X-Gm-Gg: AZFdTZfVwr7EqG7c6GaP/AqxF5hKrMN4C943vNqd5MN45sbdY5MPq/vbsDCNhaRUU9l
	t2wSbNrGe1V1v2vn5hQiqkXUv71oHlVQMDhuKDgYy1zTqWFAtGa/E2jh3hdu8gLtsfWYSVzGwam
	vqtvwW37C8Po6aAokU2laVuwZmUJhQ8SmEzOptWaFSsBqVq2GCr+M/yBgNQ4B9tnaJQDnUVJtaO
	8+krtAXmxdB5VTQVGvoObHDDzcC8kt5uovqJ7hxUMppUT4VSd9jptpxuEhAWz1q4Ar9uVjOk/Zs
	e+xp9UpIwXSf+0a6LDTBmwr7M9P/TfqORZBYbxh/EVq5t9LXxKBCXfS7IXNu89Ftn1pZR07xGwl
	e6zVC77eKxM6cfd6BcE2Bzyd8LhUandG4EbeMSpjmotUklI2+YEyw32V6QwkPkbiWN8z08giQBb
	Vg3NHUj0uwcqtQLYwrZBqDoN3hfxq5X7k6qq+PpHxbuNeecqUsCJVPWj+oFy2OXGvNDk9Fu2oy1
	bQkfbZrpjaMPIkMYH/t7OU0lZKpo+8cgaa5nakParaOAIazruoTDIoGEiKPL7FAuCWD/UrxRL0F
	k7og0N0OiwxomORlULRxHxk8Qd7/JZ2ky5E6Ycq0UW7XKQZCfTf/48SyanxQe08HO/fKdYLp8P+
	f72ThttbxGMD4xucfj4LpF9Oj564/vQtXfFG98Y8AG78rBohIuBAWhAR7Z+t8ltI9PnEFzDp0OY
	1Ferj1MHIs9huXIe7N10Y6aj/41yEDZlJ88gZBqX8lw+njeVRRXu9QO6D6YyZbdoDXVJKFkn7h+
	HTi1bkx1VUG+u9740tuGwhptXGYfvx3jVpD8e0JgXlkyMEBXKjSlzaAOsGHZvhevk3E+NXXkv3A
	C3oagDt0oPOB5umQ9IEG6Pww+Q==
X-Received: by 2002:a05:7300:dc11:b0:38a:3cd6:10f7 with SMTP id 5a478bee46e88-38b181e6befmr24610788eec.4.1798440316456;
        Sun, 27 Dec 2026 22:45:16 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm27869186eec.26.2026.12.27.22.45.15
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:45:15 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 4/6] python3-cmake: Upgrade 4.5.1 -> 4.5.2
Date: Sun, 27 Dec 2026 22:45:09 -0800
Message-ID: <20261228064511.1121146-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064511.1121146-1-khem.raj@oss.qualcomm.com>
References: <20261228064511.1121146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135116
Content-Type: text/plain; charset="utf-8"

The package now provides CMake 4.5.2, but the recipe uses the CMake from
OE-Core instead. The other changes are for the upstream wheel builds.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-cmake_4.5.1.bb => python3-cmake_4.5.2.bb}   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-cmake_4.5.1.bb => python3-cmake_4.5.2.bb} (91%)

diff --git a/meta-python/recipes-devtools/python/python3-cmake_4.5.1.bb b/meta-python/recipes-devtools/python/python3-cmake_4.5.2.bb
similarity index 91%
rename from meta-python/recipes-devtools/python/python3-cmake_4.5.1.bb
rename to meta-python/recipes-devtools/python/python3-cmake_4.5.2.bb
index 320c16efeb..4717c6338d 100644
--- a/meta-python/recipes-devtools/python/python3-cmake_4.5.1.bb
+++ b/meta-python/recipes-devtools/python/python3-cmake_4.5.2.bb
@@ -10,7 +10,7 @@ DEPENDS = "ninja-native cmake-native python3-scikit-build-native python3-scikit-
 PYPI_ARCHIVE_NAME_PREFIX = "pypi-"
 
 inherit pypi python_setuptools_build_meta
-SRC_URI[sha256sum] = "a6183dc25bcdf2a686caf49e81a7ec2edc92ba408070f1549a3e927a6e8fb5c7"
+SRC_URI[sha256sum] = "6b4515cbc8b51d587a55470c84b2780c91ea4026bdaf6d60cb9e52af767f7de7"
 
 SRC_URI += " \
 	file://CMakeLists.txt \
