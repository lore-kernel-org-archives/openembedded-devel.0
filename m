Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.30594.1796191577255036899
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 22:06:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=j6quoU2q;
 spf=pass (domain: gmail.com, ip: 74.125.82.52, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so7308240c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 22:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796191577; x=1796796377; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4JgOIqFwiAhJFSeURw81baW3tK0Uhh6I6vjfRRLmp1c=;
        b=j6quoU2qWVLggwwRgeiyZK9ajMyqD09gN1oxmgnQZxsCgZhVVlv4bDrhSbGxr6LmH5
         zye72Dd7WMdo8RQsPXt71Utlk2BB0W/3OruLCU4Q4t0RpgVplC9lUoE/Unh4k8+wIXWH
         rtL0o3dJZGNxWe6XyXxLGHF9+kzPsY2qUpeV1Vb/8pPD/OZLWZE2j4Lr5FsLbwNDgRbY
         g8aQrTGIJI713AsGbFadDwqUrwwBdxBueuX9swqK+VKhP57qpe+C2ScMTHB+A4WoYADP
         n5CV/7tAPFDUgM1OWnLdYmm7WMs6XOg0696MRx2eZOaX2dvuEeOH9GaYJQEGKzEoWCVq
         Vw/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191577; x=1796796377;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4JgOIqFwiAhJFSeURw81baW3tK0Uhh6I6vjfRRLmp1c=;
        b=dYwyraeFmTwNZv2Zvk1MQ+Udx3SRSXlRa4jfav0a51+4JWouHsezGnBWnNaYt3r910
         iSZKP1HeTCfdKbfoU5R6R43+PaHkYqNYDv9kjSKVFBrGeAtazs6L36Tfg5dfqXeuvv5c
         nWB2it2pPYff5u90aKnfeZMHVh03dpP12gRaRU0KPN1+h+bzovH/xMkNEKYEvaR6pZy7
         dmBYl9gjwo4q8zoWY4lnXjaF7QZF10QnaY3CO11+RIuepLTLdDim4Z4QTewilroJDK+V
         IFnQXa4le4xrU7ys91wjn+Sx9LMQl4nfUNO89vn/P0mzeu4hzTDwD0Ne21v1wLKu1+xL
         CxGQ==
X-Gm-Message-State: APuU4Z+TMCk9xpADmCZ6IEH0+K0IdZkPfpGf57fLc04cpsm63nThYHI2
	xKumO9sXwEPii9nK8uhBEWJfOM7lypmAqr7kSxe0qPluTycLwIwR8UP/YtKdCVql
X-Gm-Gg: AZFdTZdbIayDec3q7G0d2PRd5S/InY57rLwiAuAPpmY0aj93VE19uEXKBmrrqmbRiLp
	PwjKIsm0PR7LFCHUQ7L9L5uBujtwj9IlEdeV7U8c7W87lBghCo4RtX71GwayiFLcRTFr5OD2GWr
	OZnSeqqK/j6MKqNbHseErIECswSfDBYWatElUgorwKyaUOWvfbkIqnyAUEKxJptjJduuwV+WyRz
	TX1wHp2E6CbSKOyWf2FjlqWSr5WpS2eXx96GJaXE/6fi+R3n2LIwMk4FxvXwJr3AbOKoXrA5ZMK
	XUdgLX9xrpEpXwp3kKNAwb8T/dfOeiiMlglc3RuCrSq9oapNrsQaQLaE6d/f1R1aHjpwAT4ExXl
	6AYlkTfB9ZHiCJ9gSt/9NY2f/pJ8HkuVw/N/Xob3QeaSmg0Xxcrd9bMH100H+UUw8xD4XvgQARi
	fevhzdEeTo5ejacPmi6BqEUIIyu2g59d4n27a8g9IskB9JQss8ALi1wevYO/UD8xDfsCgmo/SQX
	VsZlwSbb1NAPw7gI0yNi03bx4aDWrwIBJ/z6eFTe2jb/mhThzoI6/VE++ZoDZrDXYjbU+PkYe7T
	9vvM84dhtY5nE3/xcdvEJ3zNmWVTNSGa7w4wFYKbrbb1kY3QfrXZgZAOMy5f9z9mdl4e6G/bHwX
	DtTHwMcrHTHms9EvuEUZidWOHSqkAdLQ7lb5rEORhYYSmab8XcDv59dfZuz8mW5qIMA40KLaxvI
	Nr0pTR+m+M9A1R+bKUx5NnHMZMTLirAv+HDeDywd5xvSOHIeBSKl63ZhFnhZ2WOezG6Z8NjXs40
	ULVccviQw/5+WICBLC3qrhHzTwxjVKWu/Yk+B7A6EUKpcZL08T+5u3wU89NxpTUvWQ0rUJtCQ+s
	koKp
X-Received: by 2002:a05:7022:f51b:b0:1b5:10cf:c458 with SMTP id a92af1059eb24-1b5568af41amr29711035c88.23.1796191576474;
        Tue, 01 Dec 2026 22:06:16 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm90498541c88.8.2026.12.01.22.06.15
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:06:16 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 03/12] ttf-ubuntu-font-family: Check the Ubuntu ports pool for new versions
Date: Tue,  1 Dec 2026 22:06:03 -0800
Message-ID: <20261202060612.3378528-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202060612.3378528-1-khem.raj@oss.qualcomm.com>
References: <20261202060612.3378528-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 06:06:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133813
Content-Type: text/plain; charset="utf-8"

archive.ubuntu.com now returns 403 for pool directory listings, which
made the check UNKNOWN_BROKEN. ports.ubuntu.com serves the same
fonts-ubuntu pool directory.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../ttf-fonts/ttf-ubuntu-font-family_0.83.bb                 | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/meta-oe/recipes-graphics/ttf-fonts/ttf-ubuntu-font-family_0.83.bb b/meta-oe/recipes-graphics/ttf-fonts/ttf-ubuntu-font-family_0.83.bb
index d33130c35d..1248797b74 100644
--- a/meta-oe/recipes-graphics/ttf-fonts/ttf-ubuntu-font-family_0.83.bb
+++ b/meta-oe/recipes-graphics/ttf-fonts/ttf-ubuntu-font-family_0.83.bb
@@ -14,8 +14,9 @@ SRC_URI[sha256sum] = "61a2b342526fd552f19fef438bb9211a8212de19ad96e32a1209c039f1
 
 # assets.ubuntu.com has no browsable listing and design.ubuntu.com intermittently
 # serves brotli-encoded HTML that the wget fetcher cannot decode, so check the
-# Ubuntu archive pool. Match only plain releases, not +git snapshots.
-UPSTREAM_CHECK_URI = "http://archive.ubuntu.com/ubuntu/pool/main/f/fonts-ubuntu/"
+# Ubuntu ports pool (archive.ubuntu.com now returns 403). Match only plain
+# releases, not +git snapshots.
+UPSTREAM_CHECK_URI = "http://ports.ubuntu.com/pool/main/f/fonts-ubuntu/"
 UPSTREAM_CHECK_REGEX = "fonts-ubuntu_(?P<pver>\d+(\.\d+)+)\.orig\.tar"
 
 S = "${UNPACKDIR}/ubuntu-font-family-${PV}"
