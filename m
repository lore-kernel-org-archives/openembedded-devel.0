Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.70270.1797233318226680985
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 13 Dec 2026 23:28:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=iSsvgkAO;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-385c497bf94so7288534eec.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 23:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797233318; x=1797838118; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MPIBIn7bus8nIuaYr/GOzdAQkdpnvikfedDGhDa2M7A=;
        b=iSsvgkAOh5yf1VAvXD9mSWAs8O3bNTyG4PusED/BN8G1MdnHVA25n0YJ4wnfLYf05s
         YFJ+9NQpe2MuH/lzmGiGmglR9uBiLPNeDCfZH4cJGVYcemRMX9chQQoz4D5JaxB9rZyg
         IdrNrTAdzSapIwh5cTElB/JuMTr13k52tvmEFN8yUnBVkOUyXeM1A37PveBJImsZSpLf
         9VNxtdRH65wZgeLaSqpjxdH710/L+AQx+vEIGBEz7fcZqQGj3YJ3oFniI2WIOFyx6fK4
         9/f+jEEVgYqgJNEe6uLzwrqro+mD/5SLOfLYb+tK4ZgeFQ0eF/Vu/jNH5TFEqBpbD3uk
         BOjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233318; x=1797838118;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MPIBIn7bus8nIuaYr/GOzdAQkdpnvikfedDGhDa2M7A=;
        b=C1XJZ62hoSgysdiIOk89bOpqcZ+K3mL7LUXpttk9txMiAaRV5oPQqOINKJ7G/d/992
         AzfAp/mmuJHNvTmIQ8vQMWLjOH5fJkFiNsyyaE8ZcruQmO0tR2UKWC8Wugq/RrKfkHZ1
         LRRvEjqcbx0YAPL9mzaLwFwwGPAoOkPUaeTrx5Ulb9NxKStyH6KnOTnDb0fyy2TRVTIM
         w7vhy7YzqJfS0dvP8h+bZXZHUw4kedebna8lP6YaljVYgmF7b97W/HsmOV3mIEDHbw52
         buX1wUjbIa99lAFyPOEfrfvvA6vCPRH6vLYg2szqNRsYxAl132To69cKgZaS9BCH9Abo
         IrFw==
X-Gm-Message-State: AB4q+uFOdBJ2th5d6JPVteX143ANLGZRZXoJ/LBOnM3GOJDV3XDygkUv
	60mYf5oIv9jipsKAiWrh6NVplKLHMoKaHBdYBRqEzWHI5FTteN8sICjEqNinCh6WnjPHPD+r
X-Gm-Gg: AZFdTZd3UI5Fg5VmkiknglVsOJzJq1LiMbt4mOjWK9RObJaD/qFDeRUtBK4PMA49FlB
	FK/00MZnJryt4dP6oDEc2Wyv5A5acwRF8aS94BWvnihIo+IzwAbKOCIfkZejvFXb7KZgJiEmo7Z
	Hs+oZtD4PojYDU2fIysydAXWBscnXg/eFnL+yMnT5G0ImfivspNl/8BDJasuBD32NzEosTuZl5B
	RzSlyuVdNPtzfyld7/eHOCbHffXecB6gKO1Io/NZ8YOTtKot21wy3nySzKXfoJkf5RhXeASJ4Y8
	RoBj/7GAz55tVh0iQiAfmNJirmOd6cNWIb+TpVpehRPKkinL3/UZv/0k5+iwGbchXCXYb1jgeNI
	DbS3gbdZ9n1fsLqcIFoWKuLAi1QDFotRJmVYk//5qkLFpAtLc9t+pQTXKAjou3rlnzF5PHs+z+5
	TGioc5uvCYwJhhF2m2dQ26cYcFVoh2U3cEhuacmzbfriIk10iUlat4el/KYnOmJMYpuUned4lt3
	WTeg0UqiQU2TNp7V9wImsR0nANzhopW6fWYvsMqe0zqBomyf+IFjlh1IVo8lhKx7pAcPoTtyxjS
	+cccKhBQlEg6fIzaWTNqxzcahS56Pngov5hxlfWWH3VzFTX5YAXiD02uIuFv93OxhA4Ovoa8gyl
	njayuoDDzu2BIt8S9BOOt8sk1K3GinnrBv9c8qB1wSvymJoc9l18oyaDxqMBHK5C8887WNjIRWn
	A0BudrMnuL5mFPYmsT4P3yhf3mvGvxyeT3aDp/LrrgSDWVIAuboz/awYyIW6PeKNjroe72QAQZC
	rJN9rgOQN5W5D+bwO2qYP9DJHDthiqz4SvJxBd0kjxmVBoi/jwbZ4TWQwpifIFkX+oL1xai/tcT
	qKWoqa9+nANBsX0ftsAsIU73gw==
X-Received: by 2002:a05:7300:188b:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-389f6340c08mr8460689eec.14.1797233317445;
        Sun, 13 Dec 2026 23:28:37 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm20803004c88.9.2026.12.13.23.28.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:28:37 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 2/2] psutils: Upgrade 3.3.17 -> 3.3.18
Date: Sun, 13 Dec 2026 23:28:33 -0800
Message-ID: <20261214072833.1844169-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214072833.1844169-1-khem.raj@oss.qualcomm.com>
References: <20261214072833.1844169-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 07:28:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134415
Content-Type: text/plain; charset="utf-8"

Better parsing of PostScript BoundingBox comments, including negative
coordinates, and clearer error messages.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../psutils/{psutils_3.3.17.bb => psutils_3.3.18.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/dynamic-recipes/meta-oe-python/recipes-support/psutils/{psutils_3.3.17.bb => psutils_3.3.18.bb} (93%)

diff --git a/meta-oe/dynamic-recipes/meta-oe-python/recipes-support/psutils/psutils_3.3.17.bb b/meta-oe/dynamic-recipes/meta-oe-python/recipes-support/psutils/psutils_3.3.18.bb
similarity index 93%
rename from meta-oe/dynamic-recipes/meta-oe-python/recipes-support/psutils/psutils_3.3.17.bb
rename to meta-oe/dynamic-recipes/meta-oe-python/recipes-support/psutils/psutils_3.3.18.bb
index 93b7d2d729..c2911c5228 100644
--- a/meta-oe/dynamic-recipes/meta-oe-python/recipes-support/psutils/psutils_3.3.17.bb
+++ b/meta-oe/dynamic-recipes/meta-oe-python/recipes-support/psutils/psutils_3.3.18.bb
@@ -7,7 +7,7 @@ LICENSE = "GPL-3.0-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=87212b5f1ae096371049a12f80034f32"
 
 SRC_URI = "https://github.com/rrthomas/psutils/releases/download/v${PV}/psutils-${PV}.tar.gz"
-SRC_URI[sha256sum] = "3ff76cc9f9fb535ec553d1591de56d6dbaa0d9f4df86778f6a49731ebd764cdf"
+SRC_URI[sha256sum] = "919009e207d0620897a564af64f1f4b598764afd2900f3a3facfdd219f06739b"
 
 UPSTREAM_CHECK_URI = "https://github.com/rrthomas/psutils/releases"
 UPSTREAM_CHECK_REGEX = "releases/tag/v(?P<pver>\d+(\.\d+)+)"
