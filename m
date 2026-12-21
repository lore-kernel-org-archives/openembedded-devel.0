Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.51532.1797864974014500060
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:56:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=H3ECDwl4;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3282db206d3so10705495eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 06:56:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864973; x=1798469773; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fQSdQLzztuMVIki1WLfwENu6KAP8ZWxV7am6YXSN8II=;
        b=H3ECDwl4JmUBGgVefv0F9MdSG9OVvaZ8AdNRPw4tXIXUlfI/xJNYCEwQz4epCK2Ceg
         cS+mp2DHIRwj3w7ALdSzgzvjER5MX37L2I5+SKQDyCHpQ8gZHfvi5PP+6fHqDbs/z1zU
         bgCwyAnEYL6ofGLq/ZVEOwjCIOA9MpYrRd8e7yHIf8J0cJwUUMrWlQgAOGAn00Usbh1E
         zthlarnfB+q4rX/JSQf4DziPjOZN1a4FXOL0qEmutAz8n5I3argCm9ddfWWqIW/BnEUP
         3zxjaXe7dk97IDSje7nWWb/3bppUkRLJw0VxlFRI6Io6x29FHzH56d3XpWShgsE2F6kX
         LoRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864973; x=1798469773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fQSdQLzztuMVIki1WLfwENu6KAP8ZWxV7am6YXSN8II=;
        b=xsyer7TljIOC0ezk05h8IZDKAjli3T/Ol8qcy+g6SNTaCNOXCyElPUQeaizes6+q0Z
         +yH8gYw1uz760lMmkQ5ThiIb5BAB2hnwpz93bXz5WM8kmJnX23ROAU9Chpv+i2/52OUx
         JBtkrDUwxmKvg1sWJRxJtVNy8kXepvHZkOTc+zh1lyeQ/2MZVrRNWREV7G71GMppzHlI
         VfmnfWiGiHf0rFprKfBLiWs60OdKjNTkgFhr3E1ccgI+B5ewkXnuuEVgVVLymHnPV7u/
         kyHln0QcGhnch5icWXD81GUuuM4ly/Qluzbk/wC7R9E+EHJVO0jT29oHqOkRDcIZkLJN
         mBZw==
X-Gm-Message-State: AB4q+uFe+tZFZELNDvaF4YqMzyDHaG+tra++17prVyeG2fwkkDDYOpaa
	0F5alkJVVEmJPB9VqmUg/JJR4JHi2x/5wa8UHIvh4SKvkOaZGpGXvU399pJl5zpuQyEjPOla
X-Gm-Gg: AZFdTZemM36UmOvwp7gMyfiBs5vXfA2a8MXZCPYkwt/H9IxOH3Q/ayleY27h4JlRePa
	SZS2hKtg/xGkjEgziAW+GZ5DpjLz527QMsjvPuMMYEKg5V80iuSacxnUIDYZqRxU9iGaY9Fju1L
	6EJROvhIse86VxWU6hznf7R1HyIHl3+Mc9jbPEpVAH74VniYZJriYXSK5BKvJ3N4boWAMplf2cy
	u3gDf0hPS6V96JHRmqIYg5jwJuR4UcOPd8BliepHjHA/DsC/HVrod30l74gjSS+9LsE8wU65ssY
	oZsRbIJ9JhcVBTdZ4K0gtUwMPsplynUrm6yL9tpC24xshf6q+63caRDKo3oP3luL83pwqQ8FwJG
	FAE/Zc6WGkxDFlqTSbjGWdyKk2PDIWdu39NSGaJTnnMQ6OhE3BiW5g5PzsY0VknjmCnNDQPH0Bt
	I2qTJK4TE3hQX/Ye1eVCLc6Vu6ghn4QykX4zftYKuCE4ihg0wDjlQP7IvMHYDnJUVW/7c+62/30
	1PoV2qOLHDcsxysrN9PvkN09D/rJj5JoEWe14TR0c8EyoXYifdXy7hfLWJaWh9gdo6hAL9LGbFH
	5kkQfSz/pmIJvkZToQ1FUk0Km321hd8Xh+HWlNLGfsdelJM+hdbDI8ae0q5yMNAx8QxiftlB1+X
	LbKYps8QwuPVfxzLu8zjtUL8b349DN6NEAwogYI6sn7vSFdTCdnO2kF6AdY4HOpMAXi0Fxg17Ek
	qC9pWqiKXULij2QnyE2DRGkTM6e2wqLaf71fbSR7wuOgU6t2hGSoahGyHo7xl66WTDC+jR+FoDB
	iVaIWOdutAZURLpIXcMBpXSCkgXM9WuSNOcInAR4FDmE5QJiEoovEIi9VFh1L7bukyT0Jp4enZW
	A1wuDJAujXaZCpCTOSZpmDWYxg==
X-Received: by 2002:a05:7300:220a:b0:386:ad3b:a48a with SMTP id 5a478bee46e88-38a9a33f097mr11716575eec.5.1797864973362;
        Mon, 21 Dec 2026 06:56:13 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c46ccsm24918177eec.28.2026.12.21.06.56.12
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:56:12 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 1/3] python3-astroid: Upgrade 4.4.1 -> 4.4.2
Date: Mon, 21 Dec 2026 06:56:08 -0800
Message-ID: <20261221145610.4042781-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221145610.4042781-1-khem.raj@oss.qualcomm.com>
References: <20261221145610.4042781-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 14:56:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134779
Content-Type: text/plain; charset="utf-8"

Inference bug fixes:
- async with targets are inferred from __aenter__ (AsyncExitStack,
  asynccontextmanager)
- Resolving distutils submodules no longer goes through the setuptools
  distutils shim, which executed a setuptools package found next to the
  analysed sources
- Dict inference with ** unpacking, operand order for reflected binary
  operations, numpy.generic.__getitem__, case-sensitive module name
  matching on case-insensitive filesystems

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-astroid_4.4.1.bb => python3-astroid_4.4.2.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-astroid_4.4.1.bb => python3-astroid_4.4.2.bb} (89%)

diff --git a/meta-python/recipes-devtools/python/python3-astroid_4.4.1.bb b/meta-python/recipes-devtools/python/python3-astroid_4.4.2.bb
similarity index 89%
rename from meta-python/recipes-devtools/python/python3-astroid_4.4.1.bb
rename to meta-python/recipes-devtools/python/python3-astroid_4.4.2.bb
index 2822f9d414..3276f179d6 100644
--- a/meta-python/recipes-devtools/python/python3-astroid_4.4.1.bb
+++ b/meta-python/recipes-devtools/python/python3-astroid_4.4.2.bb
@@ -4,7 +4,7 @@ SECTION = "devel/python"
 LICENSE = "LGPL-2.1-only"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=a70cf540abf41acb644ac3b621b2fad1"
 
-SRC_URI[sha256sum] = "952df3bf8027f232a88cbb723d76add49f3f1a6a6876052489154b835095c82b"
+SRC_URI[sha256sum] = "9766f4ee4294b678dc73455546fc9a6ee403d711629a7a324dd77d61fef12dbe"
 
 inherit pypi python_setuptools_build_meta
 
