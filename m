Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1934.1797386181386424079
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 17:56:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=SWZW620l;
 spf=pass (domain: gmail.com, ip: 209.85.210.169, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e9316550d7so728016b3a.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 17:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797386181; x=1797990981; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bGK5ibD6UAwXvf6x/he4jRZWc3/BslpgO+qcoqst2Dc=;
        b=SWZW620l44j7oPe2TXyw+Y3HAzWsC0qR/hTVKnuM5xLuhN5k+n6XyWxOSn+Y2YIXev
         lUweuvoTo9Iy0A34tAPmKcwTn+bZdnDFiVR29WGPQFeg9ZZQuTcYplvoz1LSyP6KobIy
         gsiCWXOZSY301excSzFFI5rK7mwuLugVxNBNCW9v9P0NUIB+EHjaKE9C+fBIk5P8z6XU
         H8Ki8j1uVbrlUNNS4XBggZ2GHU+wAChZZK+k5CAZWuLv8VGbgOTVdGepaiGqKDjbQFl5
         oUoUr/L7I4leer3OyX7F9LnxxTs+/h8POp71IOvU4HBI6CTI/GxAS0rtRjgRv8wyMKHH
         F7Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797386181; x=1797990981;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bGK5ibD6UAwXvf6x/he4jRZWc3/BslpgO+qcoqst2Dc=;
        b=mn1ZRVjFqPU54Kzrbz3XglbhqBi621gTR/ANLyeSb7I4X1E2lKzDDBBp3hpdgvPrf4
         91U2BkeJGsK8rFXh6IQez2SFGSdlnK3IHc0ksNXhzzuHtjAFfkWlvv0OspBIrbrgy6GE
         0+OeM5TCyLkuFxxJoVVFPm7AWQwGk0HO9yY+Ffnd5xhQxIcSKGTpimmjCva5uCZrkiWE
         /SW41V3oY4F5p4A1K4APEEiQ3sca8T/M9q/wkWh/eGiOmHzYI2VknvllLbuFzrlvLqFi
         +hnGKnGqW/P+tEnKr0TX5r8ssDaqQI6OAyA9Nzt/6wG1qJAJ/KU4aq/3Mv909/f/PyuB
         F3vw==
X-Gm-Message-State: AB4q+uGsU4pfiIm5isVJXn2d6lkojnr9n3lGhEKz4DtbiKHxdEq2Bt1i
	5lwj31foFCWdARRqXcXvuPVYJivSYFbAvm8TIfB2OSzv+RGBplqAK1kcWGxHXft1Eaw=
X-Gm-Gg: AZFdTZcaDvleRsghAafskndvBBTjJLUDuw0+ekf5tA8UUx4DQTpSaGiiXsW57eReSqu
	tWaUx4WB4Ai8UF+Br5WKRYWKGueMC6faAsqI0VFMpqEuJm89YhgCdIFgtaLcNlmgr/tN4+AzSJy
	NchJ0HwPdt0pv2GMePKbA7gMFGvMVHCt887uuxPMPjYHzzx/ghMHu+eCRnmK1YlN1xktA+GWOPC
	ZZqlTq6zA3px4L8XKpA7m1zDWjEnsw1Q2uPbZNoPxa5tkidy/FtoBeKcQTDbX/GXiPhO6O6graV
	iC7SM3EVYEGQilZNia9NkA6OW8kSCFWrvn11iKAV7pvf4aFFAhNxvoSLYJaWgcqrwHIaZcGyUO2
	A9X411ucuv53shH5IVtqKNBHVtawMVXAU9oWqkTfAucCKqGCkZXtVCy0ao8HLK0F9fXvBPKId4N
	8NwlykR5dOQL2+UmU/UYbrBlWbdADdXmUDfGPx9f/3h0BJRmVC3N0QPPfXySxGYulmH0VD+yhFI
	iP2M0aJFpDA5CT4QkaMlNbSZmIejJSgBxHDwRGhW2OUSEUqpuJUAEYvGby/l8aUp8rZRs133Bat
	TUwngecnM/gL/RQSUdHH4Z42YqXZVsrQ+Y938ZkgUWyTfYuDv0OyF48+3zNOlQ/jRld7NVsZP20
	/row9xbm4lknp4iYzB0ZU653DbaRNnSw=
X-Received: by 2002:a05:6a00:4fc5:b0:8e4:4784:d8ba with SMTP id d2e1a72fcca58-8f0a19dfb43mr598950b3a.26.1797386180695;
        Tue, 15 Dec 2026 17:56:20 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2f9csm3547170b3a.31.2026.12.15.17.56.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:56:20 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH] libsdl3: add alsa-lib to PACKAGECONFIG rdepends
Date: Wed, 16 Dec 2026 01:56:19 +0000
Message-ID: <20261216015619.7-1-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 16 Dec 2026 01:56:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134509
Content-Type: text/plain; charset="utf-8"

libsdl3 loads libasound with dlopen(), so shlibs does not add a runtime
dependency on alsa-lib. Add it to the alsa PACKAGECONFIG rdepends.

AI-Generated: Uses Claude (claude-opus-5-5)
Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 meta-oe/recipes-graphics/libsdl3/libsdl3_3.4.22.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-graphics/libsdl3/libsdl3_3.4.22.bb b/meta-oe/recipes-graphics/libsdl3/libsdl3_3.4.22.bb
index e33808e96d..709b5dba2b 100644
--- a/meta-oe/recipes-graphics/libsdl3/libsdl3_3.4.22.bb
+++ b/meta-oe/recipes-graphics/libsdl3/libsdl3_3.4.22.bb
@@ -53,7 +53,7 @@ PACKAGECONFIG ??= " \
 	${@bb.utils.contains("TUNE_FEATURES", "neon","arm-neon","",d)} \
 	${@bb.utils.contains_any("DISTRO_FEATURES", "x11 wayland","","console-build",d)} \
 "
-PACKAGECONFIG[alsa]       = "-DSDL_ALSA=ON,-DSDL_ALSA=OFF,alsa-lib,"
+PACKAGECONFIG[alsa]       = "-DSDL_ALSA=ON,-DSDL_ALSA=OFF,alsa-lib,alsa-lib"
 PACKAGECONFIG[arm-neon]   = "-DSDL_ARMNEON=ON,-DSDL_ARMNEON=OFF"
 PACKAGECONFIG[console-build] = "-DSDL_UNIX_CONSOLE_BUILD=ON"
 PACKAGECONFIG[gles2]      = "-DSDL_OPENGLES=ON,-DSDL_OPENGLES=OFF,virtual/libgles2"
-- 
2.43.0

