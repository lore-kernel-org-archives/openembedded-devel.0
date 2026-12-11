Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7033.1796974411238767338
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 23:33:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=lfWyJck4;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-389b2887035so622416eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 23:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974411; x=1797579211; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=en4FWpWyURGjA/uyQHLvJiWGvDkosr5tYVVGgQyqdmo=;
        b=lfWyJck4M3Bd2QEoUSidodWsFJdl+Ni+6qW/RnzX7b8hmZeiyYE631+cJMJ4qly9/4
         ZbyzzhehSDqsQCwD9IFmoyjmqGDVbd9ejQz3rCThQB5qAgsPYO+z4siBE9HBhfuYmpSI
         5dDMIVCGVAaHwKwYniZNDnBOWMuU2DPwAHtnKkxQD77PJXx25v4TT952pDjrLX/PN9wk
         tySclSmHV5KAZOC4JLXtDAdkw0OvaLr+o3oXjoqNRHrGHBiiFZ2DV5K0ZxukL8ZsNJ00
         DFppc05BRgvLSm1VaAEKZma3cZQqEuYZmypKrK82mETQG/+4IQ0aiX+wlXFV+pFcM26T
         uXkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974411; x=1797579211;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=en4FWpWyURGjA/uyQHLvJiWGvDkosr5tYVVGgQyqdmo=;
        b=q2TMAkfGpIFtqUwvdAyaCwAsj2eU2A5aOGhdu1cR7kFNeU91zVXrgpuWKf5m1gYlRY
         9LIiFKDfdgSbAe3OZlfzqc2wHErS4/c2ckza+gJsmu+oQoYU0Ufv+qWZ9HXfV3xUjQU/
         Dq+1xNTRm04nh2ir1TCgpoXyHGPt21nih7Ikembf+xuZUGlQ9brCdLp539PdWrN7b8L/
         AzJoiKvjN206ai3M3bBnGaxQIIBBgwtyrFrLV+CoS5s/bX217qSSGuMhPVf4QTK5BWUL
         I9X1AriDriu5cBdSkznbft5EcAcShUEgxQ9HMk23v/G6snMQjPnRSHhr2hKoenrqM/mE
         IjJA==
X-Gm-Message-State: AB4q+uHzHwgvlDkJm4AMgvW4WxvEuzUwntOexZ8FFXqEkqPXDnxWwpbD
	UGro3WSbCib9Byfj3YMJO/P98XaTdSrfO/dJTG/WaACF1Y+J0EZXcIR5FyMq4VZRsWTDhg==
X-Gm-Gg: AZFdTZeo3v02PkXbXPx55kYlZPU2YBflW/yMaYeYeYPr6B7QSd4TDvcR4X/4StxVlnL
	Va+LHWvyC/GX4CgLyUtTxunBTu57FXg0VhSBPs+L2cuL5yhunA8LIrH7/WadK67i4/049bJrtnW
	eoQbM42dQq7i2fe+X0NxZTwnLasopIkaCbG3D881abtOHyaNAYer/AKOPVTzn2SLNRaTVHSRxmY
	uSLJrT2TDM1khe2Ohbo6CgxIEGDa5Viftky7eqO0Pl9O/4go7RVlJXUHi88Tc8r8FHAfq7uyEUw
	sVs1kcbnZGVPy9dBEoZQddiQ/OSxLwpXg2Xb96jyoi3MCEgFiuWnqYm51x2GO5JMf3ZSyfaT3Km
	R0Go84dvztj4N5KttRDFQp6bU4t1TkH0NES38AN2FF3faZYmpSLEktsCoSA8Co0vsypkzJI3TUk
	4d6SoCCqF65xSMRx5ZO0jk5q+sOLCoaL1RtvFY6/jUEi7VDCVmwWA5L5RFKu3EdTgvyJ63Qlmy5
	7dSG3Xzz3oDmXy7qrk9dOgnBZN9OJh/g7R3YEeL8wglDxtAu1Y+U02dXvzSJgrkzFhnlC+2QoaW
	2UUUmdx/AZqVPFhjMmu/oY2S0gIhFqgB2m7sPZirPr4N8uhGKh2dj93LwLikOHPYEF1EV8UYw1s
	qWE4UmIXbTISwbxYEFf4czTNWWG59ZTyH6YaoFT0pJSIw3GzvpHkL46DUPyG3PrHaPakghxS3Tb
	fayve3qeUIv1Nor/CQ0osEvDaGElNZ2WwL1OkpFFK+KCa23R4CMQIb1tsHssuIBEy/xd0eGt2tl
	27ZzAP4XCQ8EGBGKPYlPh4DgU8b5byoB8BHxZu3wDmVNdNCnOhWDlbsyM51h/y3Q+UwEYFytjRC
	AY5IIl8/bPXl1LMj6zfz7zDhuA==
X-Received: by 2002:a05:7301:6241:b0:385:3595:5e87 with SMTP id 5a478bee46e88-389e3604792mr1875067eec.16.1796974410593;
        Thu, 10 Dec 2026 23:33:30 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7769c21sm2984062eec.12.2026.12.10.23.33.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:33:30 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 2/5] capnproto: Upgrade 1.6.0 -> 1.6.1
Date: Thu, 10 Dec 2026 23:33:23 -0800
Message-ID: <20261211073327.2956022-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211073327.2956022-1-khem.raj@oss.qualcomm.com>
References: <20261211073327.2956022-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 07:33:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134324
Content-Type: text/plain; charset="utf-8"

Security release:

- kj: own AsyncPipe in blocked adapters, fix a use-after-free in PathProber
  when the target is broken
- bound zlib chunks to the native count width
- keep WebSocket control payloads separate from compression scratch
- detach in-flight tee sinks when a branch is destroyed

Still tagged off master, the recipe keeps nobranch=1.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../capnproto/{capnproto_1.6.0.bb => capnproto_1.6.1.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/capnproto/{capnproto_1.6.0.bb => capnproto_1.6.1.bb} (96%)

diff --git a/meta-oe/recipes-devtools/capnproto/capnproto_1.6.0.bb b/meta-oe/recipes-devtools/capnproto/capnproto_1.6.1.bb
similarity index 96%
rename from meta-oe/recipes-devtools/capnproto/capnproto_1.6.0.bb
rename to meta-oe/recipes-devtools/capnproto/capnproto_1.6.1.bb
index bbfaf5b9af..451a6d4608 100644
--- a/meta-oe/recipes-devtools/capnproto/capnproto_1.6.0.bb
+++ b/meta-oe/recipes-devtools/capnproto/capnproto_1.6.1.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://../LICENSE;md5=a05663ae6cca874123bf667a60dca8c9"
 
 SRC_URI = "git://github.com/sandstorm-io/capnproto.git;nobranch=1;protocol=https;tag=v${PV} \
            file://0001-Export-binaries-only-for-native-build.patch"
-SRCREV = "32e1cbc716342d1cf8b196e8cb0f3dcb00b9aeb3"
+SRCREV = "354f098fb7c927abedfcf5cc1b913bbe3abc28db"
 
 S = "${UNPACKDIR}/${BP}/c++"
 
