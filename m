Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.641.1798569908264318543
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 10:45:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=sBsIBhiZ;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab58f2d41so15420492eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 10:45:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569908; x=1799174708; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=88sUVS3yIvbbjr2oefFlp0A7GLhwC7ly+GSYprt8X80=;
        b=sBsIBhiZNIngah111wujqjo/kh4hpw1FSvBHlqoa5LbkVc+F/CvYzAFit03SjU0mMS
         xGuXXwk1Rv+GCuRHL7yf5mobMd6ydO8kunB/qnH3/HpOSuW/T4eylSML1gZ0SswNI89s
         xHopN/pkNiV7XLSGT+gb+Jh/VrDlXIm9Hbra6056UEiGRq75DoMjAeMbNlJieiOJrf7d
         pYjX4LRQnE09TTaLCqj5VBiVAwRIZXSZAnViYAo1WshQmEYx3oY1yI2B2myJeKyYidDp
         jM4GsF7dr4EVmzDbVqGJUWGV9WZxUdWYmpSQhoSVkAwXV/ND6H/z5C4nMIEpJewWMOsI
         1TwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569908; x=1799174708;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=88sUVS3yIvbbjr2oefFlp0A7GLhwC7ly+GSYprt8X80=;
        b=YMur3tEwdhm7SOXYMhFOXrkfg7hAOP7PiU2iQZ8LWhBQLARffj6K9rpjwJgM4+7to6
         d3sgZ4hcCldnpCHVrBs7z7pXuVXctwd3TTXokwLngeTKk3VkVOd7Cjd9ZHSpw0I693eP
         YUibkE5JvhLktP+2Wp7mCGnjLoWiog1Ex4X36L5BONF+0j7T3oGvlNKeSC9geP5MVsgb
         MF3vHm3CDBUPtmN6/Gf492c9Yzmx2GY16EOmWugE/gYsnj7IuV4oCtqLA8M7TPzGJc9w
         hZz7vqo0DRscJmIQ+Gy2KabHpD9dF8X5jxCsfUxsSEEO7CxoOnuePDr6TptufBgnnSlK
         1ogQ==
X-Gm-Message-State: AB4q+uF+2HT/nXpxsY03scudHaeDrDuGcANVpfSNmUSbgBRs735U9cjc
	5jNm8IEc4ehN1EJF4IEyDGjNqXmx2dosAmMc2PgN8AtKH0PzXYQ+AI7Kc6SAdhOMP+I=
X-Gm-Gg: AZFdTZcUmGoss+e2CaNin0jbdgbHlrhcaWKOelygLUDiGLl1f0mRMnd27fOX+wNopLP
	eDOk9sHxQ9Vk/+pFMD78B5qBkKR2QiJKdiPOr2GZX+qLdOFSPwS9+UAuAkmcFEuTexDVb+m+7mB
	CO9WDOktFIrvK6quFspCNo2BSJ1l2FwcIxuWZ7avfA75gfGyEwMDcL8glRAVWVJ1YVH2nz6sR50
	/BTvL9W4tMIR7zUttnXcKbjCgoWCKijf8ertBrWXYEdf783Fv39z0ERXFGcsVGHdXaLBcqlfMgp
	OqM5H4qDoC6l8iKYaPh04kgH6T/oH3x9xUlY9bl6BA8ze2AFtw1WbVSDJJTuK5hUyC1ggi696+r
	sV7n9fI9Q5s5ni6Tl9fx9NAYAtsHipg3iwY9vgs7Qjc+bSUwx4qP8KM6M8f+HDzzfF98WzOnllz
	vtsX5C+bfeVoNCBwcMti+oDSh9coxB4AHopWfaruZZEIBDXzAZ68HNQJvfshRKudxIZYiFeU/sQ
	sSOMxJ/LB4JAivwAEOoR+eQWgOrfOTOsEWTdEg79M3qG6biiQNaPtDoBsbdVeIK/RtSqCF0h1W1
	jTpGbCc10cKjBgR7Cmvdng8BAZRi6RiG/ecgmS0b6ntxsi/F0lOYGkXzrsTFOgEpAsbAy0Z8c8u
	DdvLHwv2OOKCIbG9qF152r6l1MNJUenOjFalhEu7NJLBXTWp8c+RREGOqu+zDfEOof8gCuicuvy
	jf5PBUQWfSuD2tHif44+zzQhm2Tnl0kASKT5nlGIsesZgl/0AhefZC37rx2/Xg01faoyr7a/DHz
	90gYpaOP0iGqAqIjlSfCa9WwJlsPbfk+YL19GW5pgqhpRf59GCmqnwDwc3vsmV1pYfZtRgIwMnb
	AurdkzLljxacsahKEw==
X-Received: by 2002:a05:7301:5f09:b0:38a:5af9:a948 with SMTP id 5a478bee46e88-38b27896f82mr32233199eec.10.1798569907510;
        Tue, 29 Dec 2026 10:45:07 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm60529011eec.11.2026.12.29.10.45.06
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:45:07 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 10/11] simpleiot: Upgrade 0.38.0 -> 0.38.2
Date: Tue, 29 Dec 2026 10:44:55 -0800
Message-ID: <20261229184456.3644234-11-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229184456.3644234-1-khem.raj@oss.qualcomm.com>
References: <20261229184456.3644234-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:45:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135139
Content-Type: text/plain; charset="utf-8"

The web UI no longer shows stale "Signed Out" or "TIMEOUT" banners, and
the Go dependencies are updated, including NATS server 2.15.4.

Upstream renamed the master branch to main.

License-Update: module versions in the paths, the license texts are unchanged

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-extended/simpleiot/simpleiot-go-mods.inc      | 4 ++--
 meta-oe/recipes-extended/simpleiot/simpleiot-licenses.inc     | 4 ++--
 .../simpleiot/{simpleiot_0.38.0.bb => simpleiot_0.38.2.bb}    | 4 ++--
 3 files changed, 6 insertions(+), 6 deletions(-)
 rename meta-oe/recipes-extended/simpleiot/{simpleiot_0.38.0.bb => simpleiot_0.38.2.bb} (95%)

diff --git a/meta-oe/recipes-extended/simpleiot/simpleiot-go-mods.inc b/meta-oe/recipes-extended/simpleiot/simpleiot-go-mods.inc
index 3d32a2a345..c3faa9ec5f 100644
--- a/meta-oe/recipes-extended/simpleiot/simpleiot-go-mods.inc
+++ b/meta-oe/recipes-extended/simpleiot/simpleiot-go-mods.inc
@@ -33,7 +33,7 @@ SRC_URI += "\
     gomod://github.com/miekg/dns;version=v1.1.74;sha256sum=185cba65412b17aabb691752f57e3df6d1b5d009f13dc5f6fd7704495ce064c3 \
     gomod://github.com/minio/highwayhash;version=v1.0.4;sha256sum=7161afca7e587e4e3b5f76f6b7b9422eb14b2246c13cc1e7d6a7ac374f5f219b \
     gomod://github.com/nats-io/jwt/v2;version=v2.9.1;sha256sum=6775483f32186e875b90f82d7b04813c1ddd23c601e6090d6787ecc4cfe39c13 \
-    gomod://github.com/nats-io/nats-server/v2;version=v2.15.3;sha256sum=b99a7f555f721a021b7679b3c4860c1affc9fbd4f5e5af1e9c52d6dc2148226e \
+    gomod://github.com/nats-io/nats-server/v2;version=v2.15.4;sha256sum=6362e37ec2bd99838d5e48bfc966254c08585b3d9edff693a3466e6e8fa3b106 \
     gomod://github.com/nats-io/nats.go;version=v1.56.0;sha256sum=5b709b0a0bd62acf04afe8f0a585adb368a6755b4e7ecc05018d5c28a606a59a \
     gomod://github.com/nats-io/nkeys;version=v0.5.1;sha256sum=dbb4fe39a7e6a09152444263c409c84de30e5226daae6a62272e0842bbce6741 \
     gomod://github.com/nats-io/nuid;version=v1.0.1;sha256sum=809d144fbd16f91651a433e28d2008d339e19dafc450c5995e2ed92f1c17c1f3 \
@@ -51,7 +51,7 @@ SRC_URI += "\
     gomod://github.com/x448/float16;version=v0.8.4;sha256sum=73b24a41037ea999ab66851e3798a0973dbb1f214925915b01f0820f7b2f1500 \
     gomod://go.bug.st/serial;version=v1.8.0;sha256sum=378c14e9abfbee0dcf681ce6603a5d21ce10bdb2930a4aedc571aa0e6eb2fb93 \
     gomod://go.einride.tech/can;version=v0.17.0;sha256sum=636fcff5905e020f5ec9f390c9189231fdb2a4956b7a8101158cb1944e4105cb \
-    gomod://golang.org/x/crypto;version=v0.61.0;sha256sum=65d1f92aa6115ad9e15e0e636e2ab81ec10e3975a91c648a42b63183cc2c0bc0 \
+    gomod://golang.org/x/crypto;version=v0.62.0;sha256sum=0dc2d6be83f19bd73f4a9e241b61eefcb4d5064dcfe3553ebf336af17a34d1c3 \
     gomod://golang.org/x/net;version=v0.65.0;sha256sum=b3aebf558583782a18b000993e0c0c0322fd011db5170718cc4650a4c4dab36b \
     gomod://golang.org/x/sync;version=v0.25.0;sha256sum=c27da17d7e217dec0c2f8c715e5ce2b92815fa76fc08da13c41a73dd6a67dfe0 \
     gomod://golang.org/x/sys;version=v0.51.0;sha256sum=10f9cb628114e11cc863455fadc93013e1b666dc99267c37eb9125dabab4b02c \
diff --git a/meta-oe/recipes-extended/simpleiot/simpleiot-licenses.inc b/meta-oe/recipes-extended/simpleiot/simpleiot-licenses.inc
index 92d060a251..21889425ae 100644
--- a/meta-oe/recipes-extended/simpleiot/simpleiot-licenses.inc
+++ b/meta-oe/recipes-extended/simpleiot/simpleiot-licenses.inc
@@ -37,7 +37,7 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/miekg/dns@v1.1.74/COPYRIGHT;md5=2ba6b7bd91e16af46a856eca87db2504;spdx=BSD-3-Clause \
     file://pkg/mod/github.com/minio/highwayhash@v1.0.4/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
     file://pkg/mod/github.com/nats-io/jwt/v2@v2.9.1/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/nats-io/nats-server/v2@v2.15.3/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
+    file://pkg/mod/github.com/nats-io/nats-server/v2@v2.15.4/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
     file://pkg/mod/github.com/nats-io/nats.go@v1.56.0/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
     file://pkg/mod/github.com/nats-io/nkeys@v0.5.1/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
     file://pkg/mod/github.com/nats-io/nuid@v1.0.1/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
@@ -55,7 +55,7 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/x448/float16@v0.8.4/LICENSE;md5=de8f8e025d57fe7ee0b67f30d571323b;spdx=MIT \
     file://pkg/mod/go.bug.st/serial@v1.8.0/LICENSE;md5=6d76123cc4ba1191dac3099b3828cdd4;spdx=BSD-3-Clause \
     file://pkg/mod/go.einride.tech/can@v0.17.0/LICENSE;md5=4b52f8fd14bd4d6b199350d4963091e5;spdx=MIT \
-    file://pkg/mod/golang.org/x/crypto@v0.61.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
+    file://pkg/mod/golang.org/x/crypto@v0.62.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
     file://pkg/mod/golang.org/x/net@v0.65.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
     file://pkg/mod/golang.org/x/sync@v0.25.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
     file://pkg/mod/golang.org/x/sys@v0.51.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
diff --git a/meta-oe/recipes-extended/simpleiot/simpleiot_0.38.0.bb b/meta-oe/recipes-extended/simpleiot/simpleiot_0.38.2.bb
similarity index 95%
rename from meta-oe/recipes-extended/simpleiot/simpleiot_0.38.0.bb
rename to meta-oe/recipes-extended/simpleiot/simpleiot_0.38.2.bb
index 9537945c5e..6e7a88f75b 100644
--- a/meta-oe/recipes-extended/simpleiot/simpleiot_0.38.0.bb
+++ b/meta-oe/recipes-extended/simpleiot/simpleiot_0.38.2.bb
@@ -6,9 +6,9 @@ HOMEPAGE = "http://simpleiot.org"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://src/${GO_IMPORT}/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57"
 
-SRC_URI = "git://${GO_IMPORT};protocol=https;branch=master;tag=v${PV};destsuffix=${GO_SRCURI_DESTSUFFIX}"
+SRC_URI = "git://${GO_IMPORT};protocol=https;branch=main;tag=v${PV};destsuffix=${GO_SRCURI_DESTSUFFIX}"
 
-SRCREV = "f6aadc99e20b1285d88263972458c485c0ca9c47"
+SRCREV = "3a1cb1cb09926e23e415d40c1661460836ab3f08"
 # v1.0.912 is a stray 2020 tag, not a release
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>(?!1\.0\.912$)\d+(\.\d+)+)$"
 
