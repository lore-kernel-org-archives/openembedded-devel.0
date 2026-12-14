Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.70273.1797233328528110945
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 13 Dec 2026 23:28:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PPzogl9v;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso7968584eec.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 23:28:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797233328; x=1797838128; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uwr/qXj/td4pcBdURC4uB9PE6PzmW4ZJ07n96lKn0gA=;
        b=PPzogl9vTKY/IFqsmt2eiFwm6rCmg5SYlJxc/IfWvsvCL9yxmiA10N0Xw9koKi7gfJ
         5uETqAAGZpUGdQ6Zcwyq1grVKq3c+xZW7+vGw5KUhpcoV/HgQDJh/P7qtQxf81h2YdeG
         OuaWmzMPGrjSrIhoQYNVoIVC1UA4mAZBg41qeFDqlZMl3C5dBdc5TaTR7dVGmEm4nj/N
         GROvYbB+RursHPMgV+SxLW2oyjbV/6KD5duw/NFZaBbccWEWtzX4WymSLg6yK6DkbgiU
         0ZqoSIj0ZG2uTOyZrxS9khiWrqCxp83YNkY3H+boF9vm5eYsfLx06WgOzt5eNy256ZQQ
         XLDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233328; x=1797838128;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uwr/qXj/td4pcBdURC4uB9PE6PzmW4ZJ07n96lKn0gA=;
        b=vIjCS7xDiY3ch3Fi/Hcf2SEsN1AfJXMPpoQ4ns0SA2VoJesRJbJl6bRiz4/OG/QV6o
         a7VYZ1iH3wjSQjEY2zH9kqgWgmjRKb6NjHg+60ZN/aGQaWhNJvLJ+cMyhEio5yVuDkN5
         ZU3blxsGJFACsJYBhLRjKtaI5GhWLrLAni40HVm/kHJLAmmC7uiw8Nw0lvejOaeqs0hQ
         evVrXc/+0vwCIkfC+Lm7uf8SyNM9KcODBThbHAS82/SOJuEIRqMZedneymZI4NOq6uYB
         In6Tq5MG8T86qORtNUmBB0BoKeHwCQFxfefr/qPxd7sOfdfpVwSuaxsWPWGa9XaU8bQ1
         0nag==
X-Gm-Message-State: AB4q+uEnatnw1plBz12PQiifRu3uqpSMh7eVE9bCrhVQVGlFkwcxfxHb
	LfqQHIpDfNhkjpqeo8WNqF/5uEi4hIR59KVnFCeasBDu0F4pEGLMTT1vrjHaljb8GilWre6/
X-Gm-Gg: AZFdTZf5I+8UcCOLDYLx1ma+0ImjB8kh1R6DyBWCutgtYKFSXv9/UY6fHFX0TuRGvi2
	rJZSjelutqhcflpNAs25AKE6JCnzsbitq2g4OESZkAcrOBZwiSTK4cjlIdq3qnqC0rQk7jUSjrT
	bGl6EA6Mhth30kUkyevB7V0I4gqY1m+46zQIRIFJqEddi1rCIGw7p6XI1mvI0WsoSHt/7JMJik2
	Xew+2dxoyDHydE3ie71kPSyIt117RKUnA2P63nwORosvfjvhuPi9jikBRQ3NKNPx3EOXrRXgQow
	nDoCEdzTr9wSif3p4+dGSQibM/hT7wrqJA89lGG2kMMF7okuZaZAVKVs8tVQdwud5DNclcX9b0B
	a1YA9mIGMxcPWVMU8JPcTwjn+edOE3fE7RlGzliqzoocVbeAFG8/XFzH4utPwc+n9LEpFXhMlsJ
	nRctCJXRc1M/orSQ2Z1F2DklHoN15yZVcYKExRdK4knbZ8K7TOXEGkzyJnZPPYoPBbtgVTWkZxt
	W6kHTuUx9tO4d/652WEueNKmZrzorAv9kpX2M2RVyKCD7p6D11CHN0uOxI0pWQD1Phs7WHTcIbb
	5wiEOeoI+jMq03AGwRFo1SPBo0VO9VRl/LZyXnrwAACRq8oItfeGMUPE4N+vEl5NKglXiN+Qpkm
	09GoZT4OJArmpMNlsrI8jwtIrHokxhETPkU+T0iDDckwsKjJnqsuyQizqX0Pc9JlTlZxxyIw5O1
	KU/55M4IMydC06XEx9qB41B84R2dScBBjR01f0RLfkiMX4IdboCUE9oMypk3VRyXpi5nMCvIhMu
	jgqeSkNBCfHK6FRb7dy0Aq+7InotwJ5MpQhDhchw8+8zv6Ct9jYBnRrpSrPeSemWvIoYpnuLajQ
	aQj8GW3NHYLRowyYRFIASbFxmw==
X-Received: by 2002:a05:7301:1689:b0:386:9b72:274 with SMTP id 5a478bee46e88-389fc98f6c4mr6826452eec.39.1797233327735;
        Sun, 13 Dec 2026 23:28:47 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7d6sm23687889eec.5.2026.12.13.23.28.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:28:47 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 09/10] python3-virtualenv: Upgrade 21.17.4 -> 21.17.5
Date: Sun, 13 Dec 2026 23:28:36 -0800
Message-ID: <20261214072837.1844204-10-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214072837.1844204-1-khem.raj@oss.qualcomm.com>
References: <20261214072837.1844204-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 07:28:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134425
Content-Type: text/plain; charset="utf-8"

Fix --creator venv when no builtin creator recognizes the interpreter,
and csh/tcsh activation fixes for VIRTUAL_ENV_DISABLE_PROMPT and
newlines in PKG_CONFIG_PATH.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...hon3-virtualenv_21.17.4.bb => python3-virtualenv_21.17.5.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-virtualenv_21.17.4.bb => python3-virtualenv_21.17.5.bb} (88%)

diff --git a/meta-python/recipes-devtools/python/python3-virtualenv_21.17.4.bb b/meta-python/recipes-devtools/python/python3-virtualenv_21.17.5.bb
similarity index 88%
rename from meta-python/recipes-devtools/python/python3-virtualenv_21.17.4.bb
rename to meta-python/recipes-devtools/python/python3-virtualenv_21.17.5.bb
index 345f7f7a3d..639993ada0 100644
--- a/meta-python/recipes-devtools/python/python3-virtualenv_21.17.4.bb
+++ b/meta-python/recipes-devtools/python/python3-virtualenv_21.17.5.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/pypa/virtualenv"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=36ef9437b761b314fa717c786c5ca460"
 
-SRC_URI[sha256sum] = "85c4373f108e9bca4e7e4f4e02de9fc1cf03aedfbc848c5b741a59914451c6a6"
+SRC_URI[sha256sum] = "b72bad7321b6ef64c933d54c6249b6f1b33b5e69739a70426046f01dcc102622"
 
 BBCLASSEXTEND = "native nativesdk"
 inherit pypi python_hatchling
