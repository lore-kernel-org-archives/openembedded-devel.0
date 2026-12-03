Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9392.1796284337862612107
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:52:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=bOToFhSO;
 spf=pass (domain: gmail.com, ip: 209.85.216.53, mailfrom: raj.khem@gmail.com)
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so5192641a91.3
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284337; x=1796889137; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jhSnBlUMvfxZidYIOWEQp/F/mn5KgvcbmI2+hippawY=;
        b=bOToFhSOy8VwrX1vBwEQtkjODpbk0fW36dQkLeC7d2myM2bg6WviMfcqWEJX+rrTFm
         o92BTgs+9gSJ4DhDDwg4mPMWcTPyXhR8eje4Zt9a4Zi33wZsYuM5EDEfix7COGwdFBYR
         0IMiMoNDA9Ns+ajV1HED0Bx15evhRpGrIJLrZ40lLwnuyooWJ/v/U1OHXcx3CIRoSAxA
         mWuIHzf3AKlX/BUz7w9cwCKD1eng6kkedv4d7G/4nF1+2+oPjzCWUFLwKXW+h41iB96a
         n1Zw2gmJMM6DOieOFr5Oye9vg0ETdWI7mZieuXS9egnNNPqmqKun9LuYLe8R6/vsBjr5
         rYrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284337; x=1796889137;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jhSnBlUMvfxZidYIOWEQp/F/mn5KgvcbmI2+hippawY=;
        b=iNfokmP2nZb/B59OVSnKJU0qbeWOi/AcV9aHpEVKakjNhZqLQiRojp093D9ddwr2E6
         iJBrgg6Di9rozpbe4MqN02Smf8zCQolu2U/Rzk2uIePd2USoa0u9FxemU6C0TuC2fq/L
         o9zCr+8WFYnYaJpWlXrd9yR6lGdhbfly4CeJRU/QcOPT8qx8CFVNdBS0H435O4o6X1Ir
         fiy+CCLJ3MEiErbZRfb5+UBYG37UhLlNxJfmsiRPmMLq+komBGd9pr0X62QXQVJ4Qnxj
         T+tsRonHs4WmQTICIaxtXoYmjQgFH0OGHqAeB/9DMT8Uh5E8OlCHu//PO+8TymIxVWTh
         TBmg==
X-Gm-Message-State: APuU4Z9pRTSzzmQ2O5hoBt5UTGArPrNUI/ROcAaqu+RJ8DN0i9tPh73e
	l54WHW9qzykwa6aEFFC+md+rSs5c/js5rgSnv2RKrChAvrig3coKcD+GjaKyylYL
X-Gm-Gg: AZFdTZfCJwHGNeemI+albsxHFPrj7jYJJYI+LWJlqEDZmwKndWLEkcI2tauJjw08rNH
	qsLh1iv4pcK1b7voGYiyErNSRbEHQxTZkW4t+joZZP/yHOmF5xLLPEuoaUkHDS1YVUoGuLJb0F6
	3crz0WZ7l0Bg5OpgI53iMpOp+fciIiIbvVOktpfyIMpkz/eClL5or1yNP67OeHcodDGw7oKl1pJ
	CaP+9E60cS8okb6Xm5GI4FTpifBf+N38QFQBDgXBUfOQxQ0jDR8WlpdzkYb515NLqz88Y2aLJ8G
	qO/YYljo+JQLPoxegZ1jX51sPBT+WnZJSMLdV51ekbRrZ/HC+hj80J3el9iVLXElxU/rSwTSKqc
	q9XxuvHss5Ie5uW0u76fsBI7ed5+av0YiJkXKyp8T46KaTgVv5YTWCeImYW7CMHjgmxtiY4cNDj
	kY05GRhNJZ3kF+0vgDK5CL/V2fUMWRuYbeH/8WQ7Y8ReAxuuQ+SHPe9KLmdfGl8gyXJVXI1x6eB
	UsM1kICpkWGlq8dj742073fI8uqsI3dbFocyn6u4qxN/dgvyQAYn41cquCeqpwZS+6x1hzxf3CZ
	a+x2txHVD9On/S/v66YVJE2vHLIlhXPW885XvyJWh/ueVWv/PTZEE0oTKZZXNClLpL2q53omMdP
	4BHkk+8pxlcIJyUSylNT1lxda0DMMOjBUjyXSNYxWOWeshk7cdcJLGtK6UjtpEfHu/1JrofgoNc
	MhKtVbTzOZMQo0IhzjtHxvOEcsHAaY7bGiXetibd4JJkGB5A3Eu5lgaI0lBWjta3S1vGitw8oIq
	YVVuUs7K+KuF/5lp1+Xc0f5I+Uyz/tEmhwC3eTHjonmFlz2Rw43uEedtKchnXadNQzls1ivbi63
	KvtjbENZoHbAktYOsZZTarK/Fg==
X-Received: by 2002:a17:90b:3c11:b0:3ac:8fff:5a1b with SMTP id 98e67ed59e1d1-3b41c905970mr43971058a91.34.1796284337196;
        Wed, 02 Dec 2026 23:52:17 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b2156c2sm30558208a91.0.2026.12.02.23.52.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:52:16 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 12/13] simpleiot: Upgrade 0.36.3 -> 0.36.9
Date: Wed,  2 Dec 2026 23:52:00 -0800
Message-ID: <20261203075202.3404502-13-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203075202.3404502-1-khem.raj@oss.qualcomm.com>
References: <20261203075202.3404502-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:52:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133876
Content-Type: text/plain; charset="utf-8"

Bug-fix releases:
- WebSocket connections use a secure random mask key (gorilla/websocket
  moved to a newer revision)
- device nodes shared into an upstream group survive an upstream restart
- Shelly devices: named newer devices and Gen1 devices (RGBW2, 1PM) are
  discovered again, and devices that get an address while running are
  fully set up
- rules report "off" before first activation, set their outputs from the
  start, and clear errors when the failing action/condition is deleted
- exports leave out the per-instance active state of rules
- the web UI can be installed as an app (PWA) over HTTPS
- dashboards pick up nodes added after they open

Regenerate simpleiot-go-mods.inc and simpleiot-licenses.inc with
do_update_modules for the updated Go dependencies (golang.org/x/*,
brotli, bitset, hugo, ...).

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-extended/simpleiot/simpleiot-go-mods.inc   | 10 +++++-----
 .../recipes-extended/simpleiot/simpleiot-licenses.inc  | 10 +++++-----
 .../{simpleiot_0.36.3.bb => simpleiot_0.36.9.bb}       |  2 +-
 3 files changed, 11 insertions(+), 11 deletions(-)
 rename meta-oe/recipes-extended/simpleiot/{simpleiot_0.36.3.bb => simpleiot_0.36.9.bb} (98%)

diff --git a/meta-oe/recipes-extended/simpleiot/simpleiot-go-mods.inc b/meta-oe/recipes-extended/simpleiot/simpleiot-go-mods.inc
index 13a521cdf0..062dd5e14c 100644
--- a/meta-oe/recipes-extended/simpleiot/simpleiot-go-mods.inc
+++ b/meta-oe/recipes-extended/simpleiot/simpleiot-go-mods.inc
@@ -25,7 +25,7 @@ SRC_URI += "\
     gomod://github.com/golang/protobuf;version=v1.5.4;sha256sum=9a2f43d3eac8ceda506ebbeb4f229254b87235ce90346692a0e233614182190b \
     gomod://github.com/golang-jwt/jwt/v4;version=v4.5.2;sha256sum=ec5ee69a31fd478fc197fddce7c06dad1abe7543095a55c4ee6546ae79d99a0f \
     gomod://github.com/google/uuid;version=v1.6.0;sha256sum=d0f02f377217f42702e259684e06441edbf5140dddcc34ba9bea56038b38a6ed \
-    gomod://github.com/gorilla/websocket;version=v1.5.3;sha256sum=dbbd31dd0f08548c5dc43e4c2f12bbba66abff5252b224b1cd06afbb72783a76 \
+    gomod://github.com/gorilla/websocket;version=v1.5.4-0.20250319132907-e064f32e3674;sha256sum=81809e9741b37f386c8d28c9c6a23511f4a2465fd024a690a4c44a439e32e832 \
     gomod://github.com/influxdata/influxdb-client-go/v2;version=v2.14.0;sha256sum=4ffe08fb3627acb6b8d2e3123b81e078b1ac80e43f7df99c07774350ee28cb20 \
     gomod://github.com/influxdata/line-protocol;version=v0.0.0-20210922203350-b1ad95c89adf;sha256sum=5066d4c259facbf60f7bb1e9958ccdd6ea1a48b3091f473728264fbaa3acc868 \
     gomod://github.com/kevinburke/go-types;version=v1.3.0;sha256sum=63a551ac86d3cf40ecb2fafbd96e5dccfc589ba9b36fddefdbf3011d8c217000 \
@@ -55,10 +55,10 @@ SRC_URI += "\
     gomod://go.bug.st/serial;version=v1.8.0;sha256sum=378c14e9abfbee0dcf681ce6603a5d21ce10bdb2930a4aedc571aa0e6eb2fb93 \
     gomod://go.einride.tech/can;version=v0.17.0;sha256sum=636fcff5905e020f5ec9f390c9189231fdb2a4956b7a8101158cb1944e4105cb \
     gomod://golang.org/x/crypto;version=v0.58.0;sha256sum=b0a45594cda20ddb4264d84aeff9b588b8570bf6a2833c51a0b821734a298d95 \
-    gomod://golang.org/x/net;version=v0.61.0;sha256sum=f6843a98d608298e48a6ca287292c9a6fae066284050ce174d5ffb781c9b3dcf \
-    gomod://golang.org/x/sync;version=v0.24.0;sha256sum=ca3fcf3ea8259e75891f7947e1a816a5b89402c542d45d8bbbd9e061b0c58019 \
-    gomod://golang.org/x/sys;version=v0.49.0;sha256sum=e73a06591ca0d7016ce3ccb45c36a8ed7128468aecc1a357f94d815c760c6b31 \
-    gomod://golang.org/x/text;version=v0.43.0;sha256sum=b75131f628f6e2e4892fd638d33127e952a5027775e0162b94ba069cb4e13863 \
+    gomod://golang.org/x/net;version=v0.62.0;sha256sum=50e869800f4921e910eb6550369f937c7187d130a7f7f78a26ef9b589a7071a6 \
+    gomod://golang.org/x/sync;version=v0.25.0;sha256sum=c27da17d7e217dec0c2f8c715e5ce2b92815fa76fc08da13c41a73dd6a67dfe0 \
+    gomod://golang.org/x/sys;version=v0.50.0;sha256sum=b115e8a144a7c9d1df3ffb8af20b283e162844b5b624a97ee342955cca69b9e6 \
+    gomod://golang.org/x/text;version=v0.44.0;sha256sum=e51c60a7d121a493048b1638023983ce183bd5d70df1db495423ce1415663202 \
     gomod://golang.org/x/time;version=v0.16.0;sha256sum=ac27777be8088859ba3b1bea3648064dc95ff8bac3023b1b059d1ab126dc729e \
     gomod://google.golang.org/protobuf;version=v1.36.12;sha256sum=68f8a3174aff42950fd9bd02c11b45c6986eb8060508d124d1c3dd6bf86b9be6 \
 "
diff --git a/meta-oe/recipes-extended/simpleiot/simpleiot-licenses.inc b/meta-oe/recipes-extended/simpleiot/simpleiot-licenses.inc
index 2a68e49e71..0821ffa7b8 100644
--- a/meta-oe/recipes-extended/simpleiot/simpleiot-licenses.inc
+++ b/meta-oe/recipes-extended/simpleiot/simpleiot-licenses.inc
@@ -27,7 +27,7 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/golang/protobuf@v1.5.4/LICENSE;md5=939cce1ec101726fa754e698ac871622;spdx=BSD-3-Clause \
     file://pkg/mod/github.com/golang-jwt/jwt/v4@v4.5.2/LICENSE;md5=a21b708d8b320c68979c44ac9dba9b0d;spdx=MIT \
     file://pkg/mod/github.com/google/uuid@v1.6.0/LICENSE;md5=88073b6dd8ec00fe09da59e0b6dfded1;spdx=BSD-3-Clause \
-    file://pkg/mod/github.com/gorilla/websocket@v1.5.3/LICENSE;md5=c007b54a1743d596f46b2748d9f8c044;spdx=BSD-2-Clause \
+    file://pkg/mod/github.com/gorilla/websocket@v1.5.4-0.20250319132907-e064f32e3674/LICENSE;md5=c007b54a1743d596f46b2748d9f8c044;spdx=BSD-2-Clause \
     file://pkg/mod/github.com/influxdata/influxdb-client-go/v2@v2.14.0/LICENSE;md5=d9c113dde7e4204f5f9d358891a4e443;spdx=MIT \
     file://pkg/mod/github.com/influxdata/line-protocol@v0.0.0-20210922203350-b1ad95c89adf/LICENSE;md5=f39a8d10930fb37bd59adabb3b9d0bd6;spdx=MIT \
     file://pkg/mod/github.com/kevinburke/go-types@v1.3.0/LICENSE;md5=4204bfe0edce818653d44307464444b7;spdx=MIT \
@@ -58,10 +58,10 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/go.bug.st/serial@v1.8.0/LICENSE;md5=6d76123cc4ba1191dac3099b3828cdd4;spdx=BSD-3-Clause \
     file://pkg/mod/go.einride.tech/can@v0.17.0/LICENSE;md5=4b52f8fd14bd4d6b199350d4963091e5;spdx=MIT \
     file://pkg/mod/golang.org/x/crypto@v0.58.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
-    file://pkg/mod/golang.org/x/net@v0.61.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
-    file://pkg/mod/golang.org/x/sync@v0.24.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
-    file://pkg/mod/golang.org/x/sys@v0.49.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
-    file://pkg/mod/golang.org/x/text@v0.43.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
+    file://pkg/mod/golang.org/x/net@v0.62.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
+    file://pkg/mod/golang.org/x/sync@v0.25.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
+    file://pkg/mod/golang.org/x/sys@v0.50.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
+    file://pkg/mod/golang.org/x/text@v0.44.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
     file://pkg/mod/golang.org/x/time@v0.16.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
     file://pkg/mod/google.golang.org/protobuf@v1.36.12/LICENSE;md5=02d4002e9171d41a8fad93aa7faf3956;spdx=BSD-3-Clause \
 "
diff --git a/meta-oe/recipes-extended/simpleiot/simpleiot_0.36.3.bb b/meta-oe/recipes-extended/simpleiot/simpleiot_0.36.9.bb
similarity index 98%
rename from meta-oe/recipes-extended/simpleiot/simpleiot_0.36.3.bb
rename to meta-oe/recipes-extended/simpleiot/simpleiot_0.36.9.bb
index 68c431f296..960db1be8c 100644
--- a/meta-oe/recipes-extended/simpleiot/simpleiot_0.36.3.bb
+++ b/meta-oe/recipes-extended/simpleiot/simpleiot_0.36.9.bb
@@ -8,7 +8,7 @@ LIC_FILES_CHKSUM = "file://src/${GO_IMPORT}/LICENSE;md5=3b83ef96387f14655fc854dd
 
 SRC_URI = "git://${GO_IMPORT};protocol=https;branch=master;tag=v${PV};destsuffix=${GO_SRCURI_DESTSUFFIX}"
 
-SRCREV = "a15baead62418331b47835608564af1dd77f62c7"
+SRCREV = "53bdcc5838856213ce950887dd4252a391a07e9e"
 # v1.0.912 is a stray 2020 tag, not a release
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>(?!1\.0\.912$)\d+(\.\d+)+)$"
 
