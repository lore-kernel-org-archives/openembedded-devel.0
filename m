Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.498.1796519036585654957
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 17:03:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=BUjYVDjV;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3282db206d3so1298537eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 17:03:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796519036; x=1797123836; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pDEVxq5v4mHBNKz0I4iibzjj3BsbaD4oPd/7PyWE1FI=;
        b=BUjYVDjVfCKM4MCcBQfADJ7Ec2a9MH/B/eWESalaqS7mz6LZw/XK0xCVqzFT3urdbR
         /OjrTAFxsaln/AlOhPt4oE0insHGfOXKTffh7GfkbL7ueFdFxrsfGan9q163wV7ZAehz
         kerYzGteePTsPiyjlXfvJXwMu+/J+bUnMbJ8DfR0ZQJY6BqA6/M9qRazjjA6znQVbqpz
         ddaIQeAq6ZDQITDJTHgT5i22llXrPElAmCVRQRlwAsOtgNOCm6vmY9XEdLo4Y1oc4tHb
         GOHGf4pPMikE2jg+7R/SHnaTGQL3riUAGQrDOEXWhh+YO4J0tBWQkjkfCB14T0JYjaw8
         CBag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796519036; x=1797123836;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pDEVxq5v4mHBNKz0I4iibzjj3BsbaD4oPd/7PyWE1FI=;
        b=KoIqVHY5ZHEw76vRsn8KxAvkPf1Rwqm+EdU9kkcfLOCvcCelW1Jl4JDTZY+MsrM9A0
         vFX/QkeLIn6/Gh4I+AUa386Xht13OOtPa85d82g1onl9WN46r85OtoYVAWW0yeavtBuQ
         9UcVVFSWXn523spY3Px03okVNvDmU2RwhVX9ZvBcB3X37JwI5LsYj349lRmfqYi1AlVO
         2HARu1t1HVFwoGSP8TSCM8HnyrRctbQ/1RWvTsJU4DwFaxAdykppVyBljz2QxxRjGZ22
         KxuYLat/1KzSdq97rNHUqzHf1wGKTWaCj/FXewHT4By6IxSjuvOvvsW3wZrmmeJ6WQBW
         va/w==
X-Gm-Message-State: AB4q+uEhWaQyxxCh565EmqbOvvpe78hCuFlqyTH+5/6QqtnSr1fXwfhO
	+4epGdrbMN2hj37+8OhgAGY+qJ/iNnRrtUlage89qkY29gTBDU2MPp6GAGEAmiNCbez9Jw==
X-Gm-Gg: AZFdTZeJkq85PN+I4ztAkAAPaQFK12UkFPilqGKJg2JPtr/OxtTbGpC/6qIGL9xovb7
	avXh3N1jjQyc6aT/cdEnpwkiJHTEpSBgIsltTVm1kEbAHtNASX1vLdLypu4Dy7hUib1OH9ZFZ16
	zYIMjkcusPPz8zmXBcYjiLynAzKRP/Aj8ZbVl1aQbQ1z0wq9CjpJmkwdResepDpOjZG28XnNm99
	qAopcf9fJwHxvfzKr06YphAfTeMjmUfmX3ncT6NZABvUeLC6anpDo07yYslMyOAESJpaKKxaU3L
	cB14rDCnOb4n9OALxrAhp1NlPbNhj3Jeedwv5B8R6tVQK6/j3oKbocmSnjzYqjB8TfIkqlnpbkU
	Dw1ApLyNWrJ3yTdaXCgu5ehnWJD+RS7ntn/6OkPqA8cxwGSE6uCPq/w2bMz2jfXSLVHqiouwN4X
	Q2OeRnpA+jRbsOhKNTlV8W5oxCp/qXSC7UtxCpB0u+ZcGU97cN8zhSCkHxOEBX/t2am7aikGGZb
	E5GTi7J0bEUzlGzMXOW/wN5T8bAi1v9/ShzDnLLj+ReeIX+HwsRSaZTgytftM249LvkLjchAm0+
	8KM0juX+1pSHo2UEWmt8OlrMBwQQUtSCe++uFZNkb+C7Yi2B1YDn1eso5QgY2InI0khjIKQ5NUp
	CC1KqBoxbaq6/wHuRs7xvXXBCnYUB4A+6HTuqLbg3vhUbNhJQumR9Ny/8zDt1rbQXTUR4peKW/B
	TaztEABnxqLnds45S5hJm7Mw57qs8Lc6Qw/6SV2U02x2q/a9h3zvxsXc0QPTTNDHr+hkiWTjp+S
	DlGO+CVGK/A21tCTQCQm7RPnhoaFJWOdNcKFBeWYbul8aY3hXzoK3fyiE/B2LUayLizBVHSfE20
	HdZp
X-Received: by 2002:a05:7300:8804:b0:386:8bd2:da2c with SMTP id 5a478bee46e88-38751fc5ff1mr7417523eec.2.1796519035574;
        Sat, 05 Dec 2026 17:03:55 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm27247724eec.11.2026.12.05.17.03.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:03:55 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 8/9] python3-virtualenv: Upgrade 21.15.14 -> 21.16.0
Date: Sat,  5 Dec 2026 17:03:44 -0800
Message-ID: <20261206010345.1254213-9-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206010345.1254213-1-khem.raj@oss.qualcomm.com>
References: <20261206010345.1254213-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 01:03:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134125
Content-Type: text/plain; charset="utf-8"

- Requires Python 3.10 or later, matching pip
- A second Ctrl+C during seeding exits right away
- Keep cached wheels usable offline when runs share app-data
- Report seed packages without a wheel as seed failures instead of
  crashing; skip wheels with invalid version in the file name
- Security: with --copies, only copy libpython from below the running
  prefix; harden handling of existing --venv-redirect targets

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...on3-virtualenv_21.15.14.bb => python3-virtualenv_21.16.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-virtualenv_21.15.14.bb => python3-virtualenv_21.16.0.bb} (88%)

diff --git a/meta-python/recipes-devtools/python/python3-virtualenv_21.15.14.bb b/meta-python/recipes-devtools/python/python3-virtualenv_21.16.0.bb
similarity index 88%
rename from meta-python/recipes-devtools/python/python3-virtualenv_21.15.14.bb
rename to meta-python/recipes-devtools/python/python3-virtualenv_21.16.0.bb
index 1fcd5ac806..f3835d9f2e 100644
--- a/meta-python/recipes-devtools/python/python3-virtualenv_21.15.14.bb
+++ b/meta-python/recipes-devtools/python/python3-virtualenv_21.16.0.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/pypa/virtualenv"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=36ef9437b761b314fa717c786c5ca460"
 
-SRC_URI[sha256sum] = "6c6e7aaf88064767c75c32a9df92eaa425cee5db4cc21caf031a78d89375d57f"
+SRC_URI[sha256sum] = "7a8d8b57159e6db1079a22a0e18fde320ff542a007dabe14737eb9e3d3d232fc"
 
 BBCLASSEXTEND = "native nativesdk"
 inherit pypi python_hatchling
