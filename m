Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11851.1796296643469913702
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:17:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DMzglQAw;
 spf=pass (domain: gmail.com, ip: 209.85.215.170, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cded697ba49so3059876a12.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:17:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296643; x=1796901443; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Npk5Ez8PqNwCNvR9zGMjgLlyMSw19x/XiErSo/io7s=;
        b=DMzglQAwwe/m02BCLzVF+KOd4gFDv6govNTQo4IpDVnJ2EULZZCbxRzfFNQ+wguFuf
         wy63npmuK+R9sTMAsDsDxFV7fSdZAwRbKhVn1uo9myHIAoPzJmz8JNefvmzn2k2OqYF6
         cqkkBnHQDV1GWz79vETY14umGykj5m/GvVLb5PYE350Gy7cExw6PstvSGycmOxyMEWr0
         FKFuXafdz5HaI3pksJhiUDOfdwlHTv0NPr0anE6GLbRxGskBjI4IhlvyNUU3G4ff5lWX
         0sTP1uGLA/iruNW+MSOivTGOPH6AP2pgewYIjIBo73ysYCArrZZACipqLvqlOCc13WOD
         bP9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296643; x=1796901443;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Npk5Ez8PqNwCNvR9zGMjgLlyMSw19x/XiErSo/io7s=;
        b=pbPdlf+EMOYoBCEMb+KdlEGRKnENvjdq3f0fIZv2rOWUtI6uis81QoIgXIOplK+iJw
         6L5daouYwSGjrsf+/B+XDXglU32nm0J7ulfMggfpPZqx5Muh0E2Cooi7pR5VrTUWgpAl
         7uHb5lj+ycya8scQHJpWkyU0BrqhjS1EKIUoBBrrvsaP6DBzXEOQ9lNYFz1XwAByaFrp
         5ae2F27+BnxezSZI1zhU4nx2iB/lJubkCjYoGrMwF8gBZSZS9T4DdNsCUHv0QuFnqp9V
         kAgbFh201yYaPfZTOP/NSiDQasy9q8LEzYDsIEEBnJYf+19qWeoDbrMk7Mli4+0nykvJ
         yT7w==
X-Gm-Message-State: APuU4Z8eouPZT09Bsj3oJ2lxij8cFUlveW80HywdNK1ayGJoBEWT0/zx
	jyVLBeux80tMqYC/UFXhox5Umui+4S4m2bwYbQz7DNATrvKLJqFBXYKtsZmG2Rbd
X-Gm-Gg: AZFdTZegs8JHK3u2lY9jjRpv6dQKxw89/DkLv9h2QO5Sqrqlcpso9+prG42CH8t+Tuw
	+ycxesZzQTqmHc4WInQHnRqwxZedmaSGuvq1WHShn0pDTX2Tl/5RazGAw7uSpPA9KCgPHiat25Q
	+yV1qoc0uDnFHVBI4f6Y/yBBBBf5gooeysafC+173rEEwNAxpzVdxOyojQo66ZowzxdYJ40cBu3
	XO14gQmi2U6O088zK1euwCX2YUz9PXwWq8nZ1FOVD0iZlLgsX8sklvPVQlnXPxNpk25vXGeZeUy
	ghXzkdzXcI1SOrRmBzaqSSmxb61G/yyUUmSWa64QMMxWoFXytIlMh85RB0gsr2y6ZKO+nmW1gNi
	NvARDr9Lo/vJh9VrAPkcpSXIXCp8ts/TvZdIDsW/763vSYF144XJ6Xmf3vGZIbP4cohxPExWzi4
	iprHOg4jLK5rUrAoIV3U0wV17Y4LL/8JocZ1vFApmiZVOTDRoRlCfmVaw8yJ2AzSmFUuPQDxv6c
	IISff4fM0r0p2NnGAAvFrcNdC5hix9LA7Y25So1Yn7gjbBQ0bRFTPFSqAMBUocjZroQDqM3yTve
	uOvsGrbJrBEa+ew/fdvdAP5vb1GtcDziCKIQrAytNdfph2OyI5HvyTZZ6BuxzZ1heTx0Pwnsr0u
	Iv2RajKwlTOJb8l+HSO4UJeVd
X-Received: by 2002:a17:90a:d885:b0:3b4:6094:2f9e with SMTP id 98e67ed59e1d1-3b4609433d7mr37712079a91.46.1796296642903;
        Thu, 03 Dec 2026 03:17:22 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.17.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:17:22 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 58/95] python3-telnetlib3: Upgrade 5.0.1 -> 5.0.2
Date: Fri,  4 Dec 2026 00:13:29 +1300
Message-ID: <20261203111406.4182597-58-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:17:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133948
Content-Type: text/plain; charset="utf-8"

From: Leon Anavi <leon.anavi@konsulko.com>

Upgrade to release 5.0.2:

- fixes of decoding in read() functions

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 2f2e5ec23cb622e5f7556e4f45928baabd3f1982)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...{python3-telnetlib3_5.0.1.bb => python3-telnetlib3_5.0.2.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-telnetlib3_5.0.1.bb => python3-telnetlib3_5.0.2.bb} (79%)

diff --git a/meta-python/recipes-devtools/python/python3-telnetlib3_5.0.1.bb b/meta-python/recipes-devtools/python/python3-telnetlib3_5.0.2.bb
similarity index 79%
rename from meta-python/recipes-devtools/python/python3-telnetlib3_5.0.1.bb
rename to meta-python/recipes-devtools/python/python3-telnetlib3_5.0.2.bb
index 2642f08c88..bfa49f14d5 100644
--- a/meta-python/recipes-devtools/python/python3-telnetlib3_5.0.1.bb
+++ b/meta-python/recipes-devtools/python/python3-telnetlib3_5.0.2.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/jquast/telnetlib3"
 LICENSE = "ISC"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=15abe157ad6f0b483975cc34bcc1aa99"
 
-SRC_URI[sha256sum] = "6fde197ffb71cf26ad27fe2c88694d8364f4b1cc962a37762e0cf7e79b9afaed"
+SRC_URI[sha256sum] = "30bee6ccbacc5c7540ae1a4fb990809eb81993d98900597c0795a5d1ad45e40f"
 
 
 inherit pypi python_setuptools_build_meta python_hatchling
