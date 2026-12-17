Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17788.1797503805514007052
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=h288+aCK;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3874cf7625cso758516eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503805; x=1798108605; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ML8sZfFBgkH4DL5WumdwvGXCYEnxuVDOH1vRJPBWtmE=;
        b=h288+aCKkB6eL8kwSUOqVi/L4yGnytO/UFenekcjT9qTT+sLFHau+7EQsXeKxyD6Sg
         pFFSRJDxJlZUkygj04w/VbekgglWqNsucdcjk8nX06dTtCKgIGxXobJUvxy6AGtC7UrM
         Fw0uKlEzArxYfjzzX5L9c2dsOfb1zQ01KgiQyHYuXYpyVJJCN/S7R5tv2ViqUKExdSCv
         0G24MXjGC3Z9IsQ2Q4u1VpQ67Nw9F2C49ldSvxiJ8zjCl1kTCEiSVW3ZbKIf4v8DJ1BI
         wD7z1DUWr2R03Y4koHQF4MbTY+d6WL9yq1jYJ8rZLHTjdZjsJ8L1NY6CZcWF+08tLATo
         ALjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503805; x=1798108605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ML8sZfFBgkH4DL5WumdwvGXCYEnxuVDOH1vRJPBWtmE=;
        b=hnybaP1Y+eWR40Y4YA4+zQCeGkxL6XdxkM5hoINAiBAtqEp87mICr3EG7Yv2/8qVK1
         6GvcpZI/GmQcILvKpDVSZw4Fz1b84wRPZ+fLytH5Pl1UYlNjF0NxDLFONk8LPo3QZ9MU
         Qan6cCZOtyANppS1kBrwHVpwoVfyxKPDM5j67RarK2NQ645mLJLtGE41xU0FkHSuRIkH
         0281JA3sNmTcQEfg2AmiUuW+49kh6BINbTxb0Hot5DVlC48LCE8rG0R44mN2seBrwMyn
         WPUAMXNg9vhXLCMQRx7+y6wFJ2MeMN7d3hBS4u80hWTWnrZn7R4KwNMipsUF89GA3g7L
         xtcg==
X-Gm-Message-State: AB4q+uGGOf1QhX+4Ff/B8xr5eXnZW//ETKi36CqvQg7HvHQ2vmRE0Z+a
	JuG9Kh3jebPnICswzntAYCsaiQQk3Wr1r58s7rlZx/qVQJ5wJUZNaphMzEUqdmBu+mw=
X-Gm-Gg: AZFdTZfyHxf8yefkvpQep4I4/UlxfVKmRTwmINGv8TktnNkcov+CmFTKGof1AN6oFmN
	jBGPQQ8B+VgVrmqhnKY+MS3UaRiY9j2Sw4hFVKu2FEl+avQcq5ActHDObEmo+7nl2weCHMFc56G
	aeXxRPPflCjuuS3/q73N1QoN40i0V3WDOT1dnLE/JaR/f1Cee9EZgCATVPl62Uzwrr5AYLJlNpu
	8KVJjIPunDEDrIaE9PI9r8EaaDNkvc5ZOFXZVMUtB12XBltCI6aRLH8OxtsJARywpPxDSJpUQfX
	uw/GPRC0weOWhZQ0ahwRKICYbPqFmkL4ZdSwoUGdCEFzjgGE+KNQMkysrLtbG4i/ssMPfGLpUgz
	P9vwReDW5UfqXG7i0NOdYkY5+ck5qdkp5hJU1CjbBlODAcsgbj/WmnPM1FBB1tg1omGy0Knr3x4
	1h8LS5tA9G/SoqQET7X5U8YWWC7jRevGBOjb7m5eKFb/pV+8I73gW1tm3ZmLp3W3O7jjUfoTMCP
	kiu2Dd1Oqk5Tr9JshBrNdT3Uhws3SjvOkXEK28HLUDY0G4VJnLS1PanhHKfbBUXSdNqSoQksmAa
	TfhuSx83/jMGwqUHx9J265Uj3/jWr4SC49+xTq5VjPrKf7E+8tnYdRuHa3cGU5oQdoB6BWPHmVm
	UaDRbY1Ah2SJNouiy+SkNnQtIhTgA+qnxLjM+/i4ilMRiuEgipVXHLQYfTayyC4L0QhyeJCen6d
	auO4J6e6IC25jTK7yFHs+AxJF6GfC7pyNPlhVk8o713nJjY0d+VQ/1064PrXMehw53P9KagRe7u
	2F88SGrhJ4Hi7cdUSa4eff2BK4Cyvg7/SOw7lcCWe/zmf/QNEo78Jatkh2Pdpxbyhnzi+XCXVta
	XpO/Qt0YIMYqTcf+Nwb4BWquFw==
X-Received: by 2002:a05:7300:6d15:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-38a726168f2mr1690822eec.22.1797503804857;
        Thu, 17 Dec 2026 02:36:44 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18801033eec.11.2026.12.17.02.36.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:44 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 29/30] python3-virtualenv: Upgrade 21.17.5 -> 21.18.1
Date: Thu, 17 Dec 2026 02:36:09 -0800
Message-ID: <20261217103610.603544-30-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
References: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134595
Content-Type: text/plain; charset="utf-8"

21.18.0:
- A leading ~ in --app-data and --extra-search-dir expands to the home
  directory; --reset-app-data refuses to delete home or its parents.
- --read-only-app-data is respected even when the cache is writable
  (needs python-discovery >= 1.9.2).
- Nested with blocks can reuse the same ReentrantFileLock.
- Wheels with unreadable metadata in --extra-search-dir are skipped.
- Embedded pip 26.3 -> 26.3.1.
21.18.1:
- --symlink-app-data recreation replaces broken links instead of raising
  FileExistsError.
- Build backend is now python_sbom_backend:hatchling (the custom
  hatch_build.py hook is gone); PYTHON_SBOM_DISABLE=1 builds without
  python-sbom.

Add python3-python-sbom-backend-native to DEPENDS, and python3-discovery
and python3-packaging to RDEPENDS (both are Requires-Dist).

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...virtualenv_21.17.5.bb => python3-virtualenv_21.18.1.bb} | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-virtualenv_21.17.5.bb => python3-virtualenv_21.18.1.bb} (75%)

diff --git a/meta-python/recipes-devtools/python/python3-virtualenv_21.17.5.bb b/meta-python/recipes-devtools/python/python3-virtualenv_21.18.1.bb
similarity index 75%
rename from meta-python/recipes-devtools/python/python3-virtualenv_21.17.5.bb
rename to meta-python/recipes-devtools/python/python3-virtualenv_21.18.1.bb
index 639993ada0..997b5da59a 100644
--- a/meta-python/recipes-devtools/python/python3-virtualenv_21.17.5.bb
+++ b/meta-python/recipes-devtools/python/python3-virtualenv_21.18.1.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/pypa/virtualenv"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=36ef9437b761b314fa717c786c5ca460"
 
-SRC_URI[sha256sum] = "b72bad7321b6ef64c933d54c6249b6f1b33b5e69739a70426046f01dcc102622"
+SRC_URI[sha256sum] = "a7bd065c3ac0c1d22f541065acfe4eb9ca047adac454d2585e8db0a77d4ce116"
 
 BBCLASSEXTEND = "native nativesdk"
 inherit pypi python_hatchling
@@ -12,16 +12,19 @@ inherit pypi python_hatchling
 DEPENDS += "\
     python3-hatch-fancy-pypi-readme-native \
     python3-hatch-vcs-native \
+    python3-python-sbom-backend-native \
     python3-python-sbom-native \
 "
 
 RDEPENDS:${PN} += " \
-    python3-compression  \
+    python3-compression \
+    python3-discovery \
     python3-distlib \
     python3-filelock \
     python3-json \
     python3-misc \
     python3-modules \
+    python3-packaging \
     python3-platformdirs \
 "
 
