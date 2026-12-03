Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11817.1796296547970320937
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:15:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=dP7+rQBL;
 spf=pass (domain: gmail.com, ip: 209.85.215.174, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cdadf7e248aso6481440a12.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:15:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296547; x=1796901347; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/DXMv7iM7eYBrCsbvV0udHnNqqoSNt6Hn1XWNeUVNk8=;
        b=dP7+rQBL/JUpEhqZTF6JFrBhu7F1nF9WSgTuUc5tycZM38yu3DOpKVc62TKM0CVppU
         iwCpg5ovfDxmHSsG7rXbb2Z0MQbC08oyMlutVkS2OvQqh7kUjVL/aWGn2Va2Pc9/IdBX
         oGegybKDYMAqVGezZMnOVke1r/bFGbqeVBrg035fNfk7kfEjm6lyT9dZb3Bc3TBSC+5L
         400EmqHqF/2+CTmJ3pTBqaHRuXpsPUIThmUCXUUUPfPVAPzaQXlXQK0dZY4lJ7IfAk7h
         /q+Lud2nq8/XoEzt6XYiDyqu5zBrLSn965U9mSt721pivkNKJTX4ZG9xD901RgfEehI5
         TH6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296547; x=1796901347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/DXMv7iM7eYBrCsbvV0udHnNqqoSNt6Hn1XWNeUVNk8=;
        b=UReF8pbN+TxHPATgI+WwSQuC8ywxdetgUoEP/MTTBibftHimK81px+WRVOxhveKAyt
         q2+6hw6czPZ6Q+LJJk+IWFaFBmMmVFvmbou1p0LKXdUd6AI+jVYUmnMbsy9AY1Yo3Zpl
         igC4L/07++8NLpNT9RLkaJc0wSs7Ud8Qc2QG6W3bvw3IEOh7U8gyT0aNTEFlxpjOVc13
         sSVTfWeYt/vhr98vlDhqX+/AfkwP2uxi5djkHM/Oeb3hiky8Qt5vqMyc9FeZG5tiz2kk
         gkmwxcY921YmsepxsNdk+K55UONt8Fy9fRPBuwbaJUOlRfPKT0hGAuj3NpP/aOfzej1K
         0I2w==
X-Gm-Message-State: APuU4Z9yMi3XreHyB3uVsbUm9WecAmDMoEg3HTaLTy4bns/Vtc6yu25G
	sAoVFpIHqzEfpUCFwwLpylVZIGj1kTNQswRNQUzvMD6v6XIGaEH2ec/wHGLyV1AR
X-Gm-Gg: AZFdTZcSRI2saaXOtF5uSgzzM3pgsaSqP0P5lrYciPzJAK6Bb3yr73RKhqH5w+eQqAe
	GOuPxyVIQuZwTj1JXFRAIEeupKwg03tQJ+PrIViqEA2BAJXp14AtM0I5vEMmTUwDrDcPDbZj0l8
	XSm5en2s795y0QMug5P40QogEsilTnR/W84se74wjQ4EtFo3bWWNKPgR7zX0nF0ubnbMaVPIMTh
	uDT4T6KbQdTAZgtleWgtAUhA90nk2PyB51Pa8fWRbqgCKdCwfMpzVXQfHqaxJzBzmcYoWshfzVy
	zXYhgx5LqB3FTvlcfJK0Uk9CL3r6vqmv6epsIdQwhpLe7TDahJW3TjlS3/4X5g8wCsIt2KbLNE8
	87V1ymQkZMN9yGfjvYOrkAPRM9yXanLMJgR9rquYEwKtSBK2KhkW372ruf9j1u+iNeM7/dgnTQ9
	9Gm970klFzX9Vj368r1DaSjTIEyHHEzRoEUtsCh29xYlgGfSqU9kBtciGI7YjnZq+gEU31ABqm5
	TMmaf6S1AI0KS3Z2mTE1l5PikE6ivbN+bdEf0NyeYkX+aswefWoiD9wpXz6opt83tvifZP5yqFT
	ZCT3+L7JPp/FqUP4Bum4xkDikO5WOrc9rB5BC9zuNjmTqzjfzmjPrQ6qzVlP7J3NIyFg0L5cUg4
	Czj8v57+NgSci+cryV6jGQF82Fznry1sf+XhlD+KphaA=
X-Received: by 2002:a17:90b:3810:b0:3a8:cb54:e135 with SMTP id 98e67ed59e1d1-3b41c9007a0mr45200255a91.19.1796296547276;
        Thu, 03 Dec 2026 03:15:47 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.15.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:15:46 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 29/95] libgpiod: update to v2.3.2
Date: Fri,  4 Dec 2026 00:13:00 +1300
Message-ID: <20261203111406.4182597-29-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:15:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133919
Content-Type: text/plain; charset="utf-8"

From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

This is a bug-fix release addressing a couple more build issues after the
conversion to meson. Not really necessary for meta-openembedded but
let's upgrade for consistency with upstream.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 8c14a71c1a14beca60e68a69ee10ab0d96387406)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../libgpiod-2.x/fix_gpiodbus_license.patch   | 26 -------------------
 .../{libgpiod_2.3.1.bb => libgpiod_2.3.2.bb}  |  3 +--
 2 files changed, 1 insertion(+), 28 deletions(-)
 delete mode 100644 meta-oe/recipes-support/libgpiod/libgpiod-2.x/fix_gpiodbus_license.patch
 rename meta-oe/recipes-support/libgpiod/{libgpiod_2.3.1.bb => libgpiod_2.3.2.bb} (97%)

diff --git a/meta-oe/recipes-support/libgpiod/libgpiod-2.x/fix_gpiodbus_license.patch b/meta-oe/recipes-support/libgpiod/libgpiod-2.x/fix_gpiodbus_license.patch
deleted file mode 100644
index aa1eb0d8ab..0000000000
--- a/meta-oe/recipes-support/libgpiod/libgpiod-2.x/fix_gpiodbus_license.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-dbus: fix the license of gpiodbus.h
-
-The libgpiodbus library - which is entirely automatically generated with
-gdbus-codegen - was meant to be available under LGPLv2.1 like all the
-other shared libraries in this project. Change the SPDX tag in that
-file to LGPL-2.1-or-later.
-
-Fixes: a5ab76da1e0a ("dbus: add the D-Bus daemon, command-line client and tests")
-Link: https://patch.msgid.link/20260925-libgpiodbus-license-v1-1-d7ddafca8872@oss.qualcomm.com
-Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
-
-Upstream-Status: Backport [https://git.kernel.org/pub/scm/libs/libgpiod/libgpiod.git/commit/?id=668a0efe918f9a763406239615175f759a6835f9]
----
- dbus/lib/gpiodbus.h | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/dbus/lib/gpiodbus.h b/dbus/lib/gpiodbus.h
-index 025c9c8586818051719078ba9d240f6d8b39e016..7557a576a5e9c6703ef78054ddc62a8b270de422 100644
---- a/dbus/lib/gpiodbus.h
-+++ b/dbus/lib/gpiodbus.h
-@@ -1,4 +1,4 @@
--/* SPDX-License-Identifier: GPL-2.0-or-later */
-+/* SPDX-License-Identifier: LGPL-2.1-or-later */
- /* SPDX-FileCopyrightText: 2023 Bartosz Golaszewski <bartosz.golaszewski@linaro.org> */
-
- #ifndef __GPIODBUS_H__
diff --git a/meta-oe/recipes-support/libgpiod/libgpiod_2.3.1.bb b/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb
similarity index 97%
rename from meta-oe/recipes-support/libgpiod/libgpiod_2.3.1.bb
rename to meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb
index 49327591b7..524a40c822 100644
--- a/meta-oe/recipes-support/libgpiod/libgpiod_2.3.1.bb
+++ b/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb
@@ -25,10 +25,9 @@ FILESEXTRAPATHS:prepend := "${THISDIR}/${BPN}-2.x:"
 
 SRC_URI += " \
     file://gpio-manager.init \
-    file://fix_gpiodbus_license.patch \
 "
 
-SRC_URI[sha256sum] = "e3a358a90a9204ff16f92b6f4028ed91460b1926f10589eb54b3566484650a30"
+SRC_URI[sha256sum] = "dc48fb87cd72019745acb201599caf559556b5d913844df0ed011067d19e9a6b"
 
 # Always build tools - they don't have any additional
 # requirements over the library.
