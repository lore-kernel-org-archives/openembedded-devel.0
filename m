Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34399.1798721632919242516
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:53:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=xliCy6E8;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a456f1491so369437eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 04:53:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721632; x=1799326432; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vF45JI/OUqehU0Hy3m9KJcSJF74gIX5gNZH49dtNrDo=;
        b=xliCy6E8sY43vljIx8CR2BA3YUswmXKK6zV0iyZdWVAaZnSZlgGbWEi/uR9MAAJDXA
         TG5dmKbfhF03SBhBZ7pCYNCRNQPYQ2ZY9/INj+LJx06sSOEAHZUbId6VVdAv6aGsCP7S
         vLNt5UpEAmQOmAHgGfjqb+gas/h24usPnOOjmbGUSYlxRiX6ANkxxwUd/cVkPwvpVtYe
         TgB6gVcYp3LzeUvFV3ZtFzO1l41RFvsUVfnT/uiX0sjV1uHY3L4IrsmH4YZ7C4zqg6Bs
         1E6ClaxkFAMHzpUiRblCEuwNoFrrEgSIxNAx1I/EN8rcspTcKyfi9DETpCzjWuRWDh66
         g+rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721632; x=1799326432;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vF45JI/OUqehU0Hy3m9KJcSJF74gIX5gNZH49dtNrDo=;
        b=HzB0VTxm5LuidF76CNIuLTKgbtN1SRugeHyFBx03lj0sYMU+FQ0Rbo33kExlwBh/Bn
         0LTp+c7MV1VTA4eBNs9MnlGw+57G5ceUuMgIny8I1JZJqPkgtNCFEtQHP3AzD8SiSMh+
         C8e4zYoyoqy3kO9n54L8Ehxa5BsuZ8Wyk+HfMRPq85YU+I7pHOShLrg4CtlsUtHM0XTX
         4bj8jOXMnXOzT5u0W675cE6TLLVfDkjdGBInwuKy18fl+rCyKFwL0zSGdR2WE8lLzfGk
         tp37kR3/Ywq8Tzu8zz7GtgbUEqER6xBmle49jS6SkWF2dQWMVCCqKbXY7SD9zZI3iVEf
         HMUw==
X-Gm-Message-State: AB4q+uEvwI82ur6/ASv1tU8m9oVxB1Ks52Y9cyi42+sisMXxs75PR97w
	/h4l1xwhwOaOnEIv46myuz87akTTtaz5RtelRRs7zq6gpuLGJXeu8RXSLTSsni2P2GY=
X-Gm-Gg: AZFdTZflHVbre70YUk3TJE1IdnZXWhoMCaZ/aq2bmT+50fjWghmL2KNFImqqqM2/h9f
	x/y84TdskOOFi38Om0x+kRycBQF2msVyBcvKf/z3ASMzlCtFrBuJ3i81cRTXOEtpvlkx8WXAY6V
	h/6uwjdWWf3zJKM1n3HwYGler4C/FwW5PHOhFK+e0jfhzZnvcbiHQUWZTqen3Ns10GB106fnL5F
	icgIY9HxhojrvGH4rfUAuCDhpOENnJ3LiT+u/xkmACDBDTqNMvlQJwDoYtLxf2XmkDyJEC8Vpj6
	i94brXSU4SqjraK8g+OPkR7ZiKVu7b5Vf3hZxbNOhztLy94/S0t/5S1QMlJ/UkfsjsRyvp5h+3s
	fG7WG3sQZ/3WaHBZdZKH1L02k50GjypkR7ix92s3aUi/+0yHete8fZ/41MBEP5/KKL5wlgfU20S
	7T4LBZMX7+g8AuxxNzE3bMJUF6DWKD5NAUFR7cYk/IzLoLsgB+CzjBkChmY9FNcGlEs/KKLO6Mu
	qhnLAArvZAYKvKANqQK9k6cbwblH8ufOLczgliOGyBGOkb4HtIKuf0VBzl+XSemVnWfh2gw7UE/
	Skp+eWWRD4Fm+vRI3JmuTaAPb0yJfGUi45pXJ1h6mbT3lzD+H5UkbpvkVeZNi90x2OuLm5FQFPd
	FwilpSVyjWIsmOHDrxM+D8Mw8jYEwPlCjclUS/GFtpe3i2TnrsjS6KN/OG/9GNDOgqlbORK2Yg1
	CokzM9lw4v+S6AvqE/Olbo++hg+NBEmKcwu2L5WGNjS3nE1jdPAOvlp8gnvoYF+FFOIuWZlnr/F
	PnxUnp9fbaebA/nOM0uR4vCtSeduEwIO2DyaVN6sUz+Q8+0cBa8whcbYzxe7q/e6sRcSUP4Uf5u
	hw8yVKuZAa+zyLA7/cIFIG6gDDvTEtx5TCQTZ2aq3+KyCWs=
X-Received: by 2002:a05:7300:4351:b0:389:e2ab:16e2 with SMTP id 5a478bee46e88-38b1820840emr47500023eec.11.1798721632164;
        Thu, 31 Dec 2026 04:53:52 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm83041925eec.28.2026.12.31.04.53.51
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:53:51 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-xfce][PATCH 1/3] thunar-archive-plugin: Upgrade 0.6.0 -> 0.7.0
Date: Thu, 31 Dec 2026 04:53:47 -0800
Message-ID: <20261231125349.167982-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231125349.167982-1-khem.raj@oss.qualcomm.com>
References: <20261231125349.167982-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:53:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135236
Content-Type: text/plain; charset="utf-8"

Adds support for the PeaZip archive manager and updates translations.

The autotools build is removed upstream, so switch to meson.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...rchive-plugin_0.6.0.bb => thunar-archive-plugin_0.7.0.bb} | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)
 rename meta-xfce/recipes-thunar-plugins/archive/{thunar-archive-plugin_0.6.0.bb => thunar-archive-plugin_0.7.0.bb} (68%)

diff --git a/meta-xfce/recipes-thunar-plugins/archive/thunar-archive-plugin_0.6.0.bb b/meta-xfce/recipes-thunar-plugins/archive/thunar-archive-plugin_0.7.0.bb
similarity index 68%
rename from meta-xfce/recipes-thunar-plugins/archive/thunar-archive-plugin_0.6.0.bb
rename to meta-xfce/recipes-thunar-plugins/archive/thunar-archive-plugin_0.7.0.bb
index e38636be24..6d7af16884 100644
--- a/meta-xfce/recipes-thunar-plugins/archive/thunar-archive-plugin_0.6.0.bb
+++ b/meta-xfce/recipes-thunar-plugins/archive/thunar-archive-plugin_0.7.0.bb
@@ -3,9 +3,10 @@ HOMEPAGE = "https://docs.xfce.org/xfce/thunar/archive"
 LICENSE = "GPL-2.0-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=4cf66a4984120007c9881cc871cf49db"
 
+XFCEBASEBUILDCLASS = "meson"
 inherit thunar-plugin
 
-SRC_URI[sha256sum] = "692708cd047c7a552f2f85fe2ee32f19c7d5be5bf695d0288e8cadf50289db06"
+SRC_URI[sha256sum] = "678f3ab4f93b550ac780497a012065b6e430f7f6906f50141fe6e6bd08dfbda2"
 
 # install tap files in ${libdir}/thunar-archive-plugin
-EXTRA_OECONF += "--libexecdir=${libdir}"
+EXTRA_OEMESON += "--libexecdir=${libdir}"
