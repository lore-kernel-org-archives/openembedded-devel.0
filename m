Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17144.1797695874492278641
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 07:57:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=bgITIXwv;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a3a7cb097so5113788eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 07:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695874; x=1798300674; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t5UQ3iklREyMYTP2V6xbBw2mcAOl4xiGY/4kLdyQxpU=;
        b=bgITIXwvC21PY1agUiRRrW7xQDf7alL9EFZ+zdLWMbS76GlERclYjaBXOo5sJ2fNGJ
         rs2Fwr2iG3NxNYhTP3+u0sCGWL3woWh1FQnhBI/6rCT28IC8XY0lQadNdAeoPd8IpsaT
         9jQOublqJaOYUESR4DOxFOZv87zIF85gIhd5go43KVwVKNlXKcthToCqu7HktcSVGpHt
         r1vYJOQb7FFA2cBqJCqaWg+9skClmBzWhTaH7TqCfjLgaaItmDuEppg48thVt+I9nz6M
         6aICjllru4g7JdSy786PzXB29GgXbb3S/wVqZwc9zhxCdK8BLjsMkZlZ7XttBCG3iv7h
         n4qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695874; x=1798300674;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t5UQ3iklREyMYTP2V6xbBw2mcAOl4xiGY/4kLdyQxpU=;
        b=Abt26WZmiT9j/P5XT+QUz3VVtyb/RdFHVqBOhGnaPLAk0UKIyxEDBOfaUJCyTgqQN1
         D7lgot3hg406IYt2ZxXRVN85BvGaJ3wZPkq7o1hHEMn2iw+g9/36tU1bAuh1awhkCHWI
         2YhNAh8BIiY0rTVYF4nLdRrJwgO/RemrxR9+ZYETY4VwPWKWWeRYFG2x3VLv2oIAEObW
         3X2FrRKOZgf0zfe5guuDr3QwD9xupZovHzv09wx91YDwoAKevrmPxB4xHlNQCJdovQP3
         icCTUErxmp3q+4lIXRm5s0zuJHcYAK4zdFGqulLLc6F+EmkRqsk42hYjeKz6xkldYo6r
         QfDQ==
X-Gm-Message-State: AB4q+uEjqGiFYmz8/8tuZO5hrPQrBSs834UPlptAeAivK3gjJlABI5Bw
	pnmqp11goqO7Unuvis3a6G5jfkDxB9l8BxDulErK9Oprq23AaWpjmZQTuYpaW7GCbr0=
X-Gm-Gg: AZFdTZdOMIizxDbYh/iGQjs3aMu0tguHKdwAO8iTEsrcA0ZVKSP8ycQ0kQNd1IDpeZf
	bpjGBvhUVE/0CoGVDaZAeEWG2zn1iud+PkOp5KU1AxhllTejxe38/c3wr6wkYBLGCrt2k4uUekR
	1SyPmeE8D4BHHV/mrcj1l1jozf4yxq4vJBZSH5t4AbyiofIaECqvYRyk/x8SiZR5PF4qVbIZhWN
	kmfW10/ZawBIVDtjAjg7hBROT7bOacdp0bgKr7oyMtGVgELNvdFr3trJCXNg9PSbmH05JDY1c6x
	XqGphcJqsD21XiV9CDnEHHPf6c88xEHeg+xoBl6PH3WH15l27JauNvUzLpkcHiETT917zPCJsOl
	te9sy5AiarxjA7EJbqN8w/UT8TGaT2Pu55VhWd49Llmd0eoz+8/8p0KgxcA7GIg99ArszCoJRZW
	aOHMXRUT2o9G2AVmiO+owxsUJXQpoNNIFytZUjbV4OlFuej6zWol2AfmtBoJmn9vOeroArEN3+d
	IZw3LwFcLDI1MgSgOp5ATMv5cckmJZfmalEW2sKRSUUFOcdjQyWfiVQD38xm6ll5m29W4DlyS4b
	cRM/VgJuF7+F1jGzvqxIDrJ07Lh2RSaeqj2RVz4So/Zwf55gt5CfCt/qH/3O3zwTkGrL1NeFew8
	lEH7bGgkTLbq3+Vwy6e1KhTbqz5a0af6W4LFt4uXTNhl4CmSeZJbB+W9r0ghYlfLik41rY1YUvU
	8zIjqhddAI+wwhLvHeLCkZjKkBzTp81DzEPbGZ7dBeV+TD+Y+bcfhYMzSBE57KLxMeWRM0M0Oso
	twK7Tnqsn5TP9qBhC1xKOXwDVX8p1P5qUTVe3QZ4k3CBzs8Q+ZiAdNzuCOeMOWddD1bb6m4mYRa
	M3xYduGFKgeNNAEaadycn/MzLQ==
X-Received: by 2002:a05:7300:372c:b0:389:aca0:ed41 with SMTP id 5a478bee46e88-38a9cfe6062mr2665315eec.27.1797695873796;
        Sat, 19 Dec 2026 07:57:53 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm7495500eec.13.2026.12.19.07.57.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:57:53 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 5/7] linuxconsole: Upgrade 1.8.1 -> 1.9.0
Date: Sat, 19 Dec 2026 07:57:44 -0800
Message-ID: <20261219155746.422953-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219155746.422953-1-khem.raj@oss.qualcomm.com>
References: <20261219155746.422953-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 15:58:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134709
Content-Type: text/plain; charset="utf-8"

- inputattach supports the Extron DA HD 4K Plus HDMI splitter/amplifier.
- ffmvforce now requires SDL3: the sdl PACKAGECONFIG depends on libsdl3
  instead of virtual/libsdl2.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{linuxconsole_1.8.1.bb => linuxconsole_1.9.0.bb}        | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)
 rename meta-oe/recipes-extended/linuxconsole/{linuxconsole_1.8.1.bb => linuxconsole_1.9.0.bb} (94%)

diff --git a/meta-oe/recipes-extended/linuxconsole/linuxconsole_1.8.1.bb b/meta-oe/recipes-extended/linuxconsole/linuxconsole_1.9.0.bb
similarity index 94%
rename from meta-oe/recipes-extended/linuxconsole/linuxconsole_1.8.1.bb
rename to meta-oe/recipes-extended/linuxconsole/linuxconsole_1.9.0.bb
index 24b2c58b6a..ac53438118 100644
--- a/meta-oe/recipes-extended/linuxconsole/linuxconsole_1.8.1.bb
+++ b/meta-oe/recipes-extended/linuxconsole/linuxconsole_1.9.0.bb
@@ -18,7 +18,7 @@ SRC_URI = "\
     file://inputattach.service \
 "
 
-SRC_URI[sha256sum] = "4da29745c782b7db18f5f37c49e77bf163121dd3761e2fc7636fa0cbf35c2456"
+SRC_URI[sha256sum] = "805fa9ed6e588fcf2b08e88a4583a7786f3df2255837a7d78e9468cf1fd81885"
 UPSTREAM_CHECK_URI = "https://sourceforge.net/projects/linuxconsole/files/"
 UPSTREAM_CHECK_REGEX = "linuxconsoletools-(?P<pver>\d+(\.\d+)+)\.tar"
 
@@ -36,11 +36,11 @@ SYSTEMD_AUTO_ENABLE:inputattach = "enable"
 PROVIDES += "joystick"
 
 PACKAGECONFIG ??= "sdl"
-PACKAGECONFIG[sdl] = ",,virtual/libsdl2"
+PACKAGECONFIG[sdl] = ",,libsdl3"
 
 do_compile() {
     if ! ${@bb.utils.contains('PACKAGECONFIG', 'sdl', 'true', 'false', d)}; then
-        # drop ffmvforce so that we don't need libsdl2
+        # drop ffmvforce so that we don't need libsdl3
         sed '/^PROGRAMS/s/ffmvforce *//g' -i ${S}/utils/Makefile
     fi
     # respect nonarch_base_libdir path to keep QA check happy
