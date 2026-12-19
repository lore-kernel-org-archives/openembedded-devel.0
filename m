Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10354.1797657133111250597
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:12:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Pv1qO+Z0;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-389abda70cbso3849756eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:12:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657132; x=1798261932; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a2GOaei7KDWyJyw3JPUd41n/RY/In8e5bPqdyl5RUks=;
        b=Pv1qO+Z0jBd+15Aw6aD6sZLpBUpG2+q83FkELies28rAxEmq7LK29x5EUDKivuZCFF
         37FZ1sa0d7/rGTL+fPXs00LCa8tGqwbld8fv8bwoBGLHYJyEpF/zVG2pZADiflciy5Mk
         vBnsJy9pGRI7Dki1E1LNtl/AfA99piBEsZDl1bpKC4aUUxb6wsbGZBIP6JuSjA/Cq2e+
         agSC1rWcjPyIdZcPc+fj18idA0z3AKAXAeUbtuF0ST3UtyZauTcooqvnYvcSJZClcc5X
         39TOntP83/tC6rytEzSU+/JOjaiFPwl46fArQeI2+muYPYnzbJe1IC8UoFMQekFlOg2c
         qyHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657132; x=1798261932;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a2GOaei7KDWyJyw3JPUd41n/RY/In8e5bPqdyl5RUks=;
        b=CSJA4JE6qOPqrvOuAsD440hIM3iN9BXantaojTDFWAQEwNcHdg/QaCsk5GfYpeVqn+
         mzBH0mEjg9iZyrI+3EZCmo9wadzlQiyAZcPYe/liu7Er6Jtzmmck5hZrwrgxy/YJjzwU
         Jb3Qijr5Fvd2tYR9XTSGUkihQcYp65LwyhQxAFYxWyamHFyhv+iPIhzCosv6EhlesTZD
         IpPiYFF2PQtGjw95D67+iMfqP+qNGcbunkYbbouOKO5ByCQ3QxwlgcAe+oMsrBw3BPgH
         ySYH3e9V8ju8Qi932hlyGoRX8WGShftRrkY3ReYZfTBh0fEKA4zVYgYctf+wj8zz5cPJ
         O6Gg==
X-Gm-Message-State: AB4q+uGVrIFouoyOR+l4Q+KRXfboEfiuKnH2XgXBF8elxK5C8vwUobn8
	fHIHHxiMyYZpCA+LecOq3DbpwS+utcNYi/C8KiHpT6gq07H/0NAz6OrYIhC95gByLxc=
X-Gm-Gg: AZFdTZd+sZDrGUR/3tONK9Pz84Mw3HPouoYvyoIfvo6uvtW6s9ZUTgZv96/Jk6/t3D5
	bcyb+WdzxNbZ1fCNfmQCEhqt6F2/+CV+n5H2yIUEVAC6ecNzMIn63pxxW4fA5wKFNKB5OhDQG0o
	fR+cN3FPySsOR3piO/DI3yphzsIFK5tAsw6rXZFeVAX8tqIpmfw1AKAbpt7epmpwqIgQA0kqdOE
	SUHz6PtKEXXP15q8MrKc9wQqihBlhVrXEBSehBmYDP+BBh36RJizvAD5WU1rjkZAAqsx48n4jKf
	M4x7U/iDOc4X5kTtI0gKfj0c0kCBl4kB24XpdlgjCURZ/1XP60YGIVzNPkZWbwvjwjDFDw2LXr7
	wlVQI1ytfrCKo8A5iEVoCMOAE7nzLLlTVsdNYx04E6AZ0NEIOO03PxKVmYugOYrqYmkF3xFVpiG
	5sAGm0JokKyb5GkWkyZvZEcdNTQObCz6NexnyBloMxN/VV4SBCEltbwO5DKj09rfU+R7dyuovQk
	BknuvGFk6tiv6T5Je8VwtuPco/KeLhM42eOo7CWJP6TSXr8kSGhx5W3SCxy13KARinFJelzKS0z
	pV5ZaGofNFQUR0DvlkHsUc1jYc0CGFb1+sxbBA0FIvXvXoL2EZWjB6nkpxwl6HQCQs7IsEMPM+x
	JACX6P30QXn40NtG96ESOBhCg8DL7YDm0Da96h/KyRzxIIoYzpqWyslxWAV74NGev24ehGT+rDP
	RC21wLE4DKViei7PoVdMir5JXcXkoDpLamg476Ssj1ma4zZIQ3LWTBKcLTxyUPcod7m/1DKGnIc
	OAUuv8xlIYYpfC723nxw3ItMavEShnaxqx05YdAppag7WRY8m5wT79vm5iYEckC2U6AZbulteps
	wtWi3h//GgioK28GtJRfWxNiWQ==
X-Received: by 2002:a05:7300:324e:b0:38a:7c33:acb0 with SMTP id 5a478bee46e88-38a9a345e8dmr1175656eec.6.1797657132476;
        Fri, 18 Dec 2026 21:12:12 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.12.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:12:12 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 26/32] python3-pytest-env: Upgrade 1.11.1 -> 1.11.2
Date: Fri, 18 Dec 2026 21:11:38 -0800
Message-ID: <20261219051144.75146-27-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
References: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:12:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134693
Content-Type: text/plain; charset="utf-8"

With merge_nested = true, scan each target directory once.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...ython3-pytest-env_1.11.1.bb => python3-pytest-env_1.11.2.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pytest-env_1.11.1.bb => python3-pytest-env_1.11.2.bb} (88%)

diff --git a/meta-python/recipes-devtools/python/python3-pytest-env_1.11.1.bb b/meta-python/recipes-devtools/python/python3-pytest-env_1.11.2.bb
similarity index 88%
rename from meta-python/recipes-devtools/python/python3-pytest-env_1.11.1.bb
rename to meta-python/recipes-devtools/python/python3-pytest-env_1.11.2.bb
index bdeff9dd7c..329cfce26a 100644
--- a/meta-python/recipes-devtools/python/python3-pytest-env_1.11.1.bb
+++ b/meta-python/recipes-devtools/python/python3-pytest-env_1.11.2.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=b70ef84b3d8d608b13b0287ed49df651"
 RECIPE_MAINTAINER = "Tom Geelen <t.f.g.geelen@gmail.com>"
 
 DEPENDS = "python3-hatch-fancy-pypi-readme-native python3-hatch-vcs-native python3-hatchling-native python3-python-sbom-backend-native python3-python-sbom-native"
-SRC_URI[sha256sum] = "265186129e8dca177d4a0a61807431f8f838316058912dad84fa1bdc60e8bebb"
+SRC_URI[sha256sum] = "c5f77ab5512351059ab8d49e163e13207ca31bb36355a07ae590cc813fdbe0ba"
 
 inherit pypi python_hatchling ptest-python-pytest
 
