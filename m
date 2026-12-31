Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.34426.1798721615436220615
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:53:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=QczvG5Es;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38d1f92f073so4623884eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 04:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721615; x=1799326415; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3KHkD9ZkKOe0f1/dNmSSMdlgvHMgNvX6wSO4/vyFodM=;
        b=QczvG5EsYKjsTY6ZPyXsWEFzbBUrxReLq0YHAWtPlp+Y++s83XYZaolzfyR/u06dF7
         kFq00F75sgbb3vByITQl1z0+Ehezcjt24NsxcXtrSFOAuZ96LJKAi+qGmNMuiRY6lUSp
         Qo0knyiyGkTA36peGw7GuTAItI27IOZJfjzCJSDV2VDcmaWPaDkabRUH3XOW9d254B4r
         ri5yVOaF+LsFAT+JlWU3l5MheAS+P52t2NLtNMpGdJRlfFJ79NfxhpPAD2GdXuTlQZkE
         i63cU49swiGMDV9h3nCbOgMhFWV49yKi1gs2ynFCljyabOZSw1uWKwIzQeTDjNNyf7Fh
         9+UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721615; x=1799326415;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3KHkD9ZkKOe0f1/dNmSSMdlgvHMgNvX6wSO4/vyFodM=;
        b=tpF358pRSsKdhUJxHI6A9l2uuUyRjF73EDXszgtv8sMXFLxuC21IsgultdIpcmoipx
         BTB6X9+M5I8plGZuvkG1pi9Vw5JyTn/ZBN9zjIEdwNT4fIL2HEF+nKcizJ+OumvUA6l/
         RRfkj09y2m1d/w0DtiIxrHsB/BKw8V2uLKr9LBSbA4iYEIwjHNyK3H2Rr5mHRlA+At7E
         EHrWMp2rMpOUuxdEE9vwHFv430sFEq0iRQFfWPU3+egGeREE273v/z/+fU6EDIxOh1d4
         fjknEiZqNXB71D6HktI0R55mwgu6kElyliAL9aFmRh5cFpnc0m8F8U/ZwZRS99e3PWqs
         9LKQ==
X-Gm-Message-State: AB4q+uFMboSS0MunzfRrFjEhtn1MnSshxEWWRU6sxwa71EK+q9ma8xYs
	HvB2lbC9G8OpQGvveztff6lOKBObdIqRRCYNj6u8cTR3AP1R4zPluJYLNOlOVVKj6Mw=
X-Gm-Gg: AZFdTZcn1k+szDHKBZ+aZr5gfbTj2lNooxZHKmp3FkbYBawJQovh910BHThOX7nnQRZ
	+4iQOzwXZ7Tdnif1BKro4/YbUmc8f/BycDphI7T54ZXZVly3SSlihnikDGNb0DhfS33Yvg84VzY
	HrwkUorFDamxHVSp+XsYFtkYfuzdBmFaGeVXnqjmpK4ttKrwdkvQPN682ZJkLP+OjJJF3W5K+JM
	WzWqxYR4XiWErx5HQSP45riE4AzbZsRLLGa3TxkEz/RY9MDxyNKxE6sf3qy0r60OVRbk34Xy7Nu
	MtGzsQwz1zc12KTtrFtYa12vEvX3B1dFP1XE9VY1pxoH3sioGDXE06MOtY2agt/TAsJB8adUQrJ
	ZwbDHTcBoyF/fDGq4YAcYBgI46APomyAvPjdfjanOK11lAAp5d+AIGxwhmmRUJ4ebTTJGPuRSou
	SFPoJ8OzIKVgJEA0IyrnXIzL7PRgeLxX7EQTWQQcL/IA3qDxP8I9SVLl+sgov3vegJKF5tEc4J+
	zTfb84VFuQkka0kWMmIg5SLNu7OKbfv+rc7i4wiUAyKu4YMn7vqn7IQXP915EP7Yzf4Fm3eX2AW
	VefkxTZkoilhE7/RBJ2jc2n2WVJkAenSp9qldk7GqixCBVYn7Bf5vBF80wJpHLXgEpRBDMe104O
	oOXaGL9asCs//nJqeTTCEE6fFzYP6bizF06c9keA/bbaejWjQKP0DyZlf+IABxcnhXG5Ib9WWXG
	6POzqojq0KDdhCrU97gvvngFDzAYyDpKcmEW7yrsXq+SRYoGHHBqXF7P0kGq0RWwi65e3qUY3+K
	Mx3+XvyDX3dUSfMxW8TxBCUIHnoGKop5H5BLOEDDD0090ZdXBH5tZ+IzyFmFoaM9erjN8RvZVZs
	t4v36aYrmWKOWNUyw6494qSNvI9npyhi1MY65/V7im3g58Y=
X-Received: by 2002:a05:7301:d185:b0:38d:e85:e413 with SMTP id 5a478bee46e88-38d0e85e6bamr30436524eec.3.1798721614742;
        Thu, 31 Dec 2026 04:53:34 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm52376129eec.10.2026.12.31.04.53.34
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:53:34 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 10/11] simpleiot: Upgrade 0.38.2 -> 0.39.0
Date: Thu, 31 Dec 2026 04:53:23 -0800
Message-ID: <20261231125324.167838-11-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231125324.167838-1-khem.raj@oss.qualcomm.com>
References: <20261231125324.167838-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:53:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135219
Content-Type: text/plain; charset="utf-8"

Incompatible changes:
- samples are stored by their shape instead of every one: steps, peaks,
  bends and on/off changes, and at least one point every 10 minutes.
  Settings are always stored. Set the recording policy of the root node to
  "all" to store every sample as before. History that is already stored
  is not changed
- points of nodes under a serial node are no longer sent to the MCU; use
  a function node to send them
- GPS nodes store fewer fixes, unless "Store every fix" is turned on

Other changes:
- a function node calculates points with a short script
- a recording policy can be set for a node and those below it, and field
  mode stores all points of a node for 15 minutes
- a point can hold a time as its value
- system metrics are read every 5 seconds on new nodes
- a Gen1 Shelly device that was unreachable at start responds to commands
  once it is back

go.starlark.net is a new dependency, used by the function node.

License-Update: go.starlark.net added (BSD-3-Clause)

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-extended/simpleiot/simpleiot-go-mods.inc        | 1 +
 meta-oe/recipes-extended/simpleiot/simpleiot-licenses.inc       | 1 +
 .../simpleiot/{simpleiot_0.38.2.bb => simpleiot_0.39.0.bb}      | 2 +-
 3 files changed, 3 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-extended/simpleiot/{simpleiot_0.38.2.bb => simpleiot_0.39.0.bb} (98%)

diff --git a/meta-oe/recipes-extended/simpleiot/simpleiot-go-mods.inc b/meta-oe/recipes-extended/simpleiot/simpleiot-go-mods.inc
index c3faa9ec5f..09fb10b127 100644
--- a/meta-oe/recipes-extended/simpleiot/simpleiot-go-mods.inc
+++ b/meta-oe/recipes-extended/simpleiot/simpleiot-go-mods.inc
@@ -51,6 +51,7 @@ SRC_URI += "\
     gomod://github.com/x448/float16;version=v0.8.4;sha256sum=73b24a41037ea999ab66851e3798a0973dbb1f214925915b01f0820f7b2f1500 \
     gomod://go.bug.st/serial;version=v1.8.0;sha256sum=378c14e9abfbee0dcf681ce6603a5d21ce10bdb2930a4aedc571aa0e6eb2fb93 \
     gomod://go.einride.tech/can;version=v0.17.0;sha256sum=636fcff5905e020f5ec9f390c9189231fdb2a4956b7a8101158cb1944e4105cb \
+    gomod://go.starlark.net;version=v0.0.0-20261221180255-43101ead1d42;sha256sum=766595def916d268c0706d6436c7d323b241a0b54179da2a640139b83fe191da \
     gomod://golang.org/x/crypto;version=v0.62.0;sha256sum=0dc2d6be83f19bd73f4a9e241b61eefcb4d5064dcfe3553ebf336af17a34d1c3 \
     gomod://golang.org/x/net;version=v0.65.0;sha256sum=b3aebf558583782a18b000993e0c0c0322fd011db5170718cc4650a4c4dab36b \
     gomod://golang.org/x/sync;version=v0.25.0;sha256sum=c27da17d7e217dec0c2f8c715e5ce2b92815fa76fc08da13c41a73dd6a67dfe0 \
diff --git a/meta-oe/recipes-extended/simpleiot/simpleiot-licenses.inc b/meta-oe/recipes-extended/simpleiot/simpleiot-licenses.inc
index 21889425ae..42da8b13c6 100644
--- a/meta-oe/recipes-extended/simpleiot/simpleiot-licenses.inc
+++ b/meta-oe/recipes-extended/simpleiot/simpleiot-licenses.inc
@@ -55,6 +55,7 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/x448/float16@v0.8.4/LICENSE;md5=de8f8e025d57fe7ee0b67f30d571323b;spdx=MIT \
     file://pkg/mod/go.bug.st/serial@v1.8.0/LICENSE;md5=6d76123cc4ba1191dac3099b3828cdd4;spdx=BSD-3-Clause \
     file://pkg/mod/go.einride.tech/can@v0.17.0/LICENSE;md5=4b52f8fd14bd4d6b199350d4963091e5;spdx=MIT \
+    file://pkg/mod/go.starlark.net@v0.0.0-20261221180255-43101ead1d42/LICENSE;md5=30237ff6085f287d7c65ec084235a89e;spdx=BSD-3-Clause \
     file://pkg/mod/golang.org/x/crypto@v0.62.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
     file://pkg/mod/golang.org/x/net@v0.65.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
     file://pkg/mod/golang.org/x/sync@v0.25.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
diff --git a/meta-oe/recipes-extended/simpleiot/simpleiot_0.38.2.bb b/meta-oe/recipes-extended/simpleiot/simpleiot_0.39.0.bb
similarity index 98%
rename from meta-oe/recipes-extended/simpleiot/simpleiot_0.38.2.bb
rename to meta-oe/recipes-extended/simpleiot/simpleiot_0.39.0.bb
index 6e7a88f75b..750fef5e84 100644
--- a/meta-oe/recipes-extended/simpleiot/simpleiot_0.38.2.bb
+++ b/meta-oe/recipes-extended/simpleiot/simpleiot_0.39.0.bb
@@ -8,7 +8,7 @@ LIC_FILES_CHKSUM = "file://src/${GO_IMPORT}/LICENSE;md5=3b83ef96387f14655fc854dd
 
 SRC_URI = "git://${GO_IMPORT};protocol=https;branch=main;tag=v${PV};destsuffix=${GO_SRCURI_DESTSUFFIX}"
 
-SRCREV = "3a1cb1cb09926e23e415d40c1661460836ab3f08"
+SRCREV = "ce3c6c59ce4251aa8c817137f880e0d608777d28"
 # v1.0.912 is a stray 2020 tag, not a release
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>(?!1\.0\.912$)\d+(\.\d+)+)$"
 
