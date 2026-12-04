Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3885.1796409161429984128
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ixpwqKhn;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386d1859e1cso1226810eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409161; x=1797013961; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dhuLhbh0j5XDDLnjm7O2nLMA503IHUIR5bD0ItInV04=;
        b=ixpwqKhnGiyXWtili7JVQRTK+5/Cy+CJOnjCtM7ph5BZwZLulfc9asSFEjSfryGSeB
         CCJjxYcSHi8sdU+yCOawKVB40O+HI5BrGrhaCEJI6Kss1WZUcUYpPb6nGCtdh2OoQtvQ
         CKCV/hKiykzb08TcAyW/fxCuiRcGMWNu0UhlM3aDZnIqE3GjtuQ9jIBnGA4IaEDMGrvf
         IFt+WwRDvm9XZRghMrkFAv506sEOPxNnxw12BWIJMiwE2r2IjBEX+N3w1OrNTfWL7JI2
         cH4HwGksh84ATvEsckEUUZlk9Is9EWzwFtbYziimAFfXGiw3W+1YsubLwb7XvZlRhkMY
         UrbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409161; x=1797013961;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dhuLhbh0j5XDDLnjm7O2nLMA503IHUIR5bD0ItInV04=;
        b=e7y6zrHfOfQP865wbmlyuFw/SAWQIlhyGiBInMI23R85OnuvHj7+F4oe9mmLyhLhuQ
         XXWQTlc2Au1ogb12VPpRvHjXngL+z1SVsLQO0s3G4YHeQbFPCQAYy3FB4FsgJ5EQNXzs
         EdUaUupAKSGtyqiy7ZXzdRnuw1K+EOEUzowGFqts5xNhXLY4mQBGdjonZlb9QrVQolNq
         K/+OZ1mNeH5XVr6um5VlltweYTEsQVcYyUA4Ymj4H65orqxrMLbbHK6TY8S0oggEkJtE
         wivCCb9LiTZMdCM2TXczn2z0m16XEvPvhAZ6bMzKoq9iKJIb1os6EAEJ333PjyjwwZwP
         3Qgw==
X-Gm-Message-State: AB4q+uHDhw8+kXjpHAoZeOE9+ozj2cxYAIMJpXhhbQjIGUI6aUx+3TVL
	B9Z9HQQdC8MqN/WOiET9AKiPuybNe749YmyF960b0pwJOq5eV6XUD0IuxbaOXYrJ
X-Gm-Gg: AZFdTZdT6LDSsTx8GFLCaGrBxhNccl/l4mqkzCuYAP/jCGRtqC/VnC1v5p2wJT9li7U
	+WGRn/MegVgwDNMf/sWNBC8GcoylXAxxywsEdqj1ZDmX9BHWiKdLFxVx+S2UvrjPkv14REvAsbS
	IfqGk5kUEEW3TLUjLLONjNmEBookSNhY49TIIfIGsYwZ8Y+MlZX0Dna19fkjhON1hzA98KL/UVx
	TGzpZqedokFfd6J5SNFI6luV39oig1R7rjtk2gPTjQinzTC0RAeOEE6xvYMccMymayL6Bd++09P
	XhiCOVjHCWki/5+B90Ov6QhPcSF8ZDwgRTc+4GX2dGwIoOTI70l17480sgA14aTBwERpFjlKhf9
	CKdIe32gnnrAaiQecLvkSDkM2VBHvWW6FZBYa/F7owZitbf/xv4RydNbCm8zcTFVjH2dakxZhvs
	VeAsF7qFCfL25m9fzd2vEpJ6ubwnVUHZcLXpeAu3hGWZEbRWcMq42DwSZkmg4OQsqb+t4vCWrG7
	crKjEiZdBkPm/G20U5rtHP1rR0Iz4Lowdl8A0wQDICRKLwuZsQNPnWhm8b8tOGKOKsN3LuaOmNK
	+DFOrn3sgco/ryqU8RJ/iKC5npozU/HMrFT3/NipOEuo/Gje5/HtXmZjdm7hxF0xAAa4K0LAVAg
	LD7Giym9VgRM4tMiIhIGMI+nHZjAHA/SpiDoxf2IyX5rTcyETIZY1KXS7oWhIS9sGl6xsAH0J2D
	Hn8i964d2QL4KzObyEw7K16HXWlhlzgXqayr5fEpCwIHl3LzY2RaKTbaOsdHAeOYuksKgQeg/Hv
	1ZPLb7ev/g2l2U2Tob7CVBuEbuO+vja0h7Tr5CushUy/cRfcm2sTI++xPMaNwefI5qG3wz61Mku
	Nq0H
X-Received: by 2002:a05:693c:8096:b0:386:a10b:f709 with SMTP id 5a478bee46e88-38742db7b14mr5617772eec.21.1796409160550;
        Fri, 04 Dec 2026 10:32:40 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207a50fsm9535553eec.1.2026.12.04.10.32.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:40 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 1/5] cloudflared: Upgrade 2026.11.2 -> 2026.12.0
Date: Fri,  4 Dec 2026 10:32:33 -0800
Message-ID: <20261204183238.546150-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183238.546150-1-khem.raj@oss.qualcomm.com>
References: <20261204183238.546150-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134061
Content-Type: text/plain; charset="utf-8"

Refresh bootstrap data before reconnecting after account region
changes, add bootstrap metrics and a rate-limit error, and simplify
supervisor tunnel error handling.

Regenerate cloudflared-go-mods.inc and cloudflared-licenses.inc with
'bitbake -c update_modules cloudflared': gobwas/ws 1.5.0 and a newer
gorilla/websocket, gobwas/pool is no longer used.

License-Update: Go module versions changed, gobwas/pool dropped
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-connectivity/cloudflared/cloudflared-go-mods.inc | 5 ++---
 .../cloudflared/cloudflared-licenses.inc                     | 5 ++---
 .../{cloudflared_2026.11.2.bb => cloudflared_2026.12.0.bb}   | 2 +-
 3 files changed, 5 insertions(+), 7 deletions(-)
 rename meta-networking/recipes-connectivity/cloudflared/{cloudflared_2026.11.2.bb => cloudflared_2026.12.0.bb} (96%)

diff --git a/meta-networking/recipes-connectivity/cloudflared/cloudflared-go-mods.inc b/meta-networking/recipes-connectivity/cloudflared/cloudflared-go-mods.inc
index 529f5915c8..1faa507e02 100644
--- a/meta-networking/recipes-connectivity/cloudflared/cloudflared-go-mods.inc
+++ b/meta-networking/recipes-connectivity/cloudflared/cloudflared-go-mods.inc
@@ -22,11 +22,10 @@ SRC_URI += "\
     gomod://github.com/go-logr/logr;version=v1.4.4;sha256sum=3ab107c1d280ce798eaa744efd595982fa709d4023f3f38d24189827483c1710 \
     gomod://github.com/go-logr/stdr;version=v1.2.2;sha256sum=9dd6893bf700198485ae699640b49bc1efbc6c73b37cb5792a0476e1fd8f7fef \
     gomod://github.com/gobwas/httphead;version=v0.1.0;sha256sum=a4646f1d12786fee639c489219e7c667b10f7dc19578a4e7222bd17c5d9bdf8a \
-    gomod://github.com/gobwas/pool;version=v0.2.1;sha256sum=79b505a9f42b141affca1eedd2edc87ae922482d052e16e3b6e5e3c9dcec89e1 \
-    gomod://github.com/gobwas/ws;version=v1.2.1;sha256sum=423d7d8b1364e1d9b0c4418905f7dfc29c092dc2db4c80fb66b695d4a002daca \
+    gomod://github.com/gobwas/ws;version=v1.5.0;sha256sum=7a2a0e465bd59ad7f24dc4d4029e4cade8b31ebea976ccfd8794612f9123ea82 \
     gomod://github.com/google/gopacket;version=v1.1.19;sha256sum=fc8cbe2239683199e677cb39f9303ae8d4a365f3c8cd8a2dcfa1f14c41bcff88 \
     gomod://github.com/google/uuid;version=v1.6.0;sha256sum=d0f02f377217f42702e259684e06441edbf5140dddcc34ba9bea56038b38a6ed \
-    gomod://github.com/gorilla/websocket;version=v1.5.3;sha256sum=dbbd31dd0f08548c5dc43e4c2f12bbba66abff5252b224b1cd06afbb72783a76 \
+    gomod://github.com/gorilla/websocket;version=v1.5.4-0.20250319132907-e064f32e3674;sha256sum=81809e9741b37f386c8d28c9c6a23511f4a2465fd024a690a4c44a439e32e832 \
     gomod://github.com/grpc-ecosystem/grpc-gateway/v2;version=v2.29.0;sha256sum=92aa0dbc15037aeddca97ff7f8e4c61bdc3841a34a0df9bc27af30265e598f2d \
     gomod://github.com/ipostelnik/cli/v2;version=v2.3.1-0.20210324024421-b6ea8234fe3d;sha256sum=aca312ba74a296d714476d2fa1a10ff9a125338589d8e7731206b44f044ba0f2 \
     gomod://github.com/json-iterator/go;version=v1.1.12;sha256sum=d001ea57081afd0e378467c8f4a9b6a51259996bb8bb763f78107eaf12f99501 \
diff --git a/meta-networking/recipes-connectivity/cloudflared/cloudflared-licenses.inc b/meta-networking/recipes-connectivity/cloudflared/cloudflared-licenses.inc
index 7daa2d3001..efc2c58576 100644
--- a/meta-networking/recipes-connectivity/cloudflared/cloudflared-licenses.inc
+++ b/meta-networking/recipes-connectivity/cloudflared/cloudflared-licenses.inc
@@ -25,11 +25,10 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/go-logr/logr@v1.4.4/LICENSE;md5=e3fc50a88d0a364313df4b21ef20c29e;spdx=Apache-2.0 \
     file://pkg/mod/github.com/go-logr/stdr@v1.2.2/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
     file://pkg/mod/github.com/gobwas/httphead@v0.1.0/LICENSE;md5=6c645fd7998b851c6258e6feda6e38b1;spdx=MIT \
-    file://pkg/mod/github.com/gobwas/pool@v0.2.1/LICENSE;md5=a031292df06f5159d11738249adc0b6f;spdx=MIT \
-    file://pkg/mod/github.com/gobwas/ws@v1.2.1/LICENSE;md5=1d9d717a4f334cf460508e84abffe47a;spdx=MIT \
+    file://pkg/mod/github.com/gobwas/ws@v1.5.0/LICENSE;md5=1d9d717a4f334cf460508e84abffe47a;spdx=MIT \
     file://pkg/mod/github.com/google/gopacket@v1.1.19/LICENSE;md5=b32b347fe7ed4541e05033e8b0b29001;spdx=BSD-3-Clause \
     file://pkg/mod/github.com/google/uuid@v1.6.0/LICENSE;md5=88073b6dd8ec00fe09da59e0b6dfded1;spdx=BSD-3-Clause \
-    file://pkg/mod/github.com/gorilla/websocket@v1.5.3/LICENSE;md5=c007b54a1743d596f46b2748d9f8c044;spdx=BSD-2-Clause \
+    file://pkg/mod/github.com/gorilla/websocket@v1.5.4-0.20250319132907-e064f32e3674/LICENSE;md5=c007b54a1743d596f46b2748d9f8c044;spdx=BSD-2-Clause \
     file://pkg/mod/github.com/grpc-ecosystem/grpc-gateway/v2@v2.29.0/LICENSE;md5=c510a2a01572b82d27f28fd4d02ca318;spdx=BSD-3-Clause \
     file://pkg/mod/github.com/ipostelnik/cli/v2@v2.3.1-0.20210324024421-b6ea8234fe3d/LICENSE;md5=c542707ca9fc0b7802407ba62310bd8f;spdx=MIT \
     file://pkg/mod/github.com/json-iterator/go@v1.1.12/LICENSE;md5=0b69744b481d72d30dbf69f84a451cfd;spdx=MIT \
diff --git a/meta-networking/recipes-connectivity/cloudflared/cloudflared_2026.11.2.bb b/meta-networking/recipes-connectivity/cloudflared/cloudflared_2026.12.0.bb
similarity index 96%
rename from meta-networking/recipes-connectivity/cloudflared/cloudflared_2026.11.2.bb
rename to meta-networking/recipes-connectivity/cloudflared/cloudflared_2026.12.0.bb
index 79aacb974d..b5efb210f8 100644
--- a/meta-networking/recipes-connectivity/cloudflared/cloudflared_2026.11.2.bb
+++ b/meta-networking/recipes-connectivity/cloudflared/cloudflared_2026.12.0.bb
@@ -12,7 +12,7 @@ SRC_URI = "git://github.com/cloudflare/cloudflared.git;protocol=https;branch=mas
            file://cloudflared.service \
            file://default \
            "
-SRCREV = "dc57315806d5faa8715f728fd37b5302c81c467b"
+SRCREV = "735442ba3f83806cb7e9c350d94b1b3904de1638"
 
 UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d{4}\.\d+\.\d+)$"
 
