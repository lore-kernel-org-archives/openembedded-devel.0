Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17404.1797695871853360515
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 07:57:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=cUgIiEK2;
 spf=pass (domain: gmail.com, ip: 74.125.82.51, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f9938cso2727054c88.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 07:57:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695871; x=1798300671; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tuGuowBL7mtyUpXF5Lq9NkEgxRJrK7AZcU5aUyawuck=;
        b=cUgIiEK2+cB7xVLqRrOTEhUIhMaXRR9SSPssekBasPiHHkNh1Y40enGxBCJS0yxi89
         SDgOR2byHcD4qpdpO5tw72FPohmubYdZnB5EM3ljvl4kG9Lj8lfCwZgdfn0MvEKXmU9Q
         KQZEqtkQ3RexWoQUBhrt7SC8IlJrKgjXa5DklCkiP7XRhNLUZN3YGLm7FdenNR6ZIbWj
         1h0+Jt1TElgWKQfe1IMFFvTyOL9AsUyD6LKxMkzYcGdqgEQ6Hop7LNDgrd9nClzczGPx
         okPXFloKHv6RdRy2fGm/uNft4otCOftPdy0GnhrMHGs7VAwF6YR6JSbe5CHe1zqvevvr
         yyiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695871; x=1798300671;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tuGuowBL7mtyUpXF5Lq9NkEgxRJrK7AZcU5aUyawuck=;
        b=mnqVrR8vax0NNcfnm5tIcqehg/1n8s5XR/BdDIbD11bhRAjDS84NbW+x1Iafc5dxLq
         uqgd1Hdzl6K6XDouwQvpGhZNcj1VoTaCNvrMKP1Cxt3VsMnllaLyA1lR9FoJ6NT8IIZL
         n4D0JTDaGz782qRyUIwZHyw8dhjyzKGw1obSFQIlBLtZuocUjh+aYIlNt4tBDkQOrgE1
         YQWTvJCK62IEaFEvQFSe/YX2BjRn0aYYyPcn+7CX7gdQNs0jqHt8+y91abtlH5aZOWWL
         RmzhYTcCNogCUXy7EkuuLdQlsKE+abdQAvLjSUZT8m4n6qhT4Akj9dFbo011YuQaPQU5
         3A3w==
X-Gm-Message-State: AB4q+uHteC1cwG1E/3jaOu621I34dXAOjvrhVGTwxcU6sHdMFokY+xvS
	+XIVAKBJXv7h3t+8CO5nrsavBy4WxmeTpwCkST2YiMNj6x4XTU8ujL26cBXTiVl6oSo=
X-Gm-Gg: AZFdTZdp1esAvXeIUm1w6IBvNnRpaXPHj2U8JsiqDnm85rbkTxGAgXL31Em1Qi95mHS
	a3rPJVQiuU2oy8uxbT6/6wmG5CNOCDgw24P8tEBMb4BSqMW3Fn5Cr2IUkVDef35v+AR0vIR6GOU
	uolSF/Ue3dMOwHPaXUfrj7zg8ATNry8S8UJtjb/sC/3l0TprryNLEAG8DLco+cJa4Und8YrSi5Q
	v9+TkmVK6wVuIQuQkHUMoZzDmOs8pjzwf4Ymt7lY8VASydd25h4+sumKaBFmm8Lo9OBXtBncnMr
	deE/vh7HW5KznnWhGxPRVarbTJGhjG/zc86C7QinbPIGS8mvFkl7SUcPAvTYqBMAWuxLKpcxr+B
	v+xdPeElJW4cVilwJAZ8nlM/17p516LEpMOjgyWJ9WFA0U2OfHjupSF40hDLnJZHf0MEP7vw69b
	WfkeR9/9VRF2ZphnSJGHD4EjowOLLikF/8sp9zwKLYjhCTShlTWBZOkx06ghILlNzPhSKhz1ZmH
	+9MTDxNT/JxodcHC+W/Rh8o+JBFSU1IPqR0canEk2LnyVO7xDfti97c61r5wTHilz/G7bglEeow
	lw1zttzF//D/cgQ0TiCqDwS/5Kv/qS3E7/3LsCspshTMxKymlyxheaLz7ya5mdaZDoobN2ZTz7I
	dmnBMRABdhS8NYsp7w/GHwcMvXPh6c4jrjYMk6n86cI6BRybiGJJm+NG9D84vFlofQTj1X9V2Vc
	DUxAwbLhe4tVFKOZw4rzVDg8DF75/GgIjHhRxyuGNzcVCt50vtanlLhhStUSXUGVmVpaK2ZVx2m
	MNSN6zsJxvHpH/LJpiKdyiW600Qh6tcY1i+Gb22zPJLO3V3cmorW2CpvxpMCa11e8SdllKh3nAo
	qh9hOR3JP6GjUc14FdT574cS5Q==
X-Received: by 2002:a05:7300:6145:b0:387:2e08:8085 with SMTP id 5a478bee46e88-38a9a4d9148mr3172008eec.31.1797695870919;
        Sat, 19 Dec 2026 07:57:50 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm7495500eec.13.2026.12.19.07.57.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:57:50 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 2/7] fastfetch: Upgrade 2.73.0 -> 2.73.1
Date: Sat, 19 Dec 2026 07:57:41 -0800
Message-ID: <20261219155746.422953-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219155746.422953-1-khem.raj@oss.qualcomm.com>
References: <20261219155746.422953-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 15:57:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134706
Content-Type: text/plain; charset="utf-8"

- Fix building the NPU module with kernel headers older than 6.19.
- Linux brightness detection no longer probes non-display I2C adapters
  (such as AMDGPU SMU buses), which could freeze the system.
- PowerProfile module gains Android support.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../fastfetch/{fastfetch_2.73.0.bb => fastfetch_2.73.1.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/fastfetch/{fastfetch_2.73.0.bb => fastfetch_2.73.1.bb} (98%)

diff --git a/meta-oe/recipes-support/fastfetch/fastfetch_2.73.0.bb b/meta-oe/recipes-support/fastfetch/fastfetch_2.73.1.bb
similarity index 98%
rename from meta-oe/recipes-support/fastfetch/fastfetch_2.73.0.bb
rename to meta-oe/recipes-support/fastfetch/fastfetch_2.73.1.bb
index 0cbde246a9..4331d8b5c3 100644
--- a/meta-oe/recipes-support/fastfetch/fastfetch_2.73.0.bb
+++ b/meta-oe/recipes-support/fastfetch/fastfetch_2.73.1.bb
@@ -11,7 +11,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=2090e7d93df7ad5a3d41f6fb4226ac76"
 DEPENDS = "yyjson"
 
 SRC_URI = "git://github.com/fastfetch-cli/fastfetch.git;protocol=https;branch=master;tag=${PV}"
-SRCREV = "189cc35a8b51be452cedac13b1147976176b47d3"
+SRCREV = "ec3902f5083caeb3caf8484c7759f76d9cf256ad"
 
 UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d+(\.\d+)+)$"
 
