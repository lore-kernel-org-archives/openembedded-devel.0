Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.152.1797524426547967544
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 08:20:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=V8p5tKPV;
 spf=pass (domain: konsulko.com, ip: 209.85.128.52, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso9226195e9.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 08:20:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797524425; x=1798129225; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XSiD6AxF3P5j+lg3X1ubKKZpZDz/sy95JrW6wf19fb4=;
        b=V8p5tKPVpbpjizmNbNJ6Tx9mu3SeuHhqJFyUgLGkQbmr/RMoenYd0QJhQQn1/u41hw
         ds7MHiZrWxRAGG6pk7RSfBvjOqtdqSqPW4qBlwZf/WYJKDx47KpGy3V92TiKGaHcFUpu
         WqrstVyjexcHcWFdsO9RstjsFlj/VpHXabDZY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524425; x=1798129225;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XSiD6AxF3P5j+lg3X1ubKKZpZDz/sy95JrW6wf19fb4=;
        b=l0x2wGv4q96t5gRALeD3NskgL8i85zqIG7m+zcH14iIjTSTEarQXBlZ+bTYzYhm7nu
         xNdjxaGDbkDtUM8cv+iBPBNIw0exExaN5xt6qgZVYSRIkTRMbblUO8t1SScIE/m4g9EU
         NjIo8YckpQwHqUrqSy9l9D/FxjvmFtzVppyAISdt6o4A61Q/vPMcqoOXWPJNr1tsgfhh
         vuC0xIdzx025RrrTulyFffhNHqHlr3DiXvf62nu82h6pxJzk3SKgjOs+/DNn8QuWkQ6P
         IxJJcVrBVnqUP8Ukv4WrUWI0s7W3AyVj5r7NHg09CPS2Km7UnPL9AJO/CfjY7bArk+a0
         SZ4w==
X-Gm-Message-State: AB4q+uEoyaTUOpzL7tebf9yoITslJEfv/DwZIiMqEB5AO25I94O6Qbrl
	xf6uWyKIQ7ux1eDwQPvxmNfOUvImcEajV7KqrKJblMXlj09SYvzUv1zhDzB3whT76/cbqzGgpIW
	NHB3AKgc=
X-Gm-Gg: AZFdTZd4hdLJp1o7geeUtpR0S/Rvn7/kl6EnJWHLdMj6y9Kaz0BY/tErFapzi2Wjklw
	XM374kmOioH8SkxV5LBPqMSaehDAQaBZ08revDYahMIfxBlA0uMAB8TuWtbZnYmEc946x2aIhfl
	WAh7cSDRd/dVIj/hO3v9lMjaRYZKauFCR7XGxGfbAAew9sIUdujJlz601GGmJipbdpCSgOe4DrF
	vcb/co1R5uRVyq/eKCDmQwffw1QF18IK4vKBo6BDjj7Yi9E/wQBjWBQsehS3YQ2RvcOlM7q61Od
	uCsoCh7oU8Dwts6IKNwVJeJJIi41jps5CskuYaFwATQW5FuWsut/Ejld4d0Uhr8eFAMKXfJklVR
	BaSdY1Gi15Hf8hWRCXUPep/nR5aWVp3ZM4bmRpGx55lCy4r2bIak4cpc4+BHnZNVZ0WdTuSWpm1
	n6D7Ws5oKRy/nRrlRVWuniE4tCFSeYroyD787Bq/7FKWR4lrfV51UU1NbjZhIa3+Z7Mx0UMRgaT
	9gEQn6KMKw8tcJsiuYhOJkE/4qouaJJb2qNE6XYNPpY34QlOheM3xj4uXyl5h8zWDjL76RgUJYK
	6AOmo95BzOGe149barc2oxLKZz+7xVkpOhMYrz2P2JVJ950utemZo2lIendo1ZbthTHdk3vT2Pu
	D5iORBfCbUFMtuW6jsMcuMPryjzoK/TDI2/ipX1zTBkJ8FGFQ0aO5qxTQkqcgoOGjNMnBsP6pAg
	o=
X-Received: by 2002:a05:600c:8b27:b0:4bd:9711:25e8 with SMTP id 5b1f17b1804b1-4bd9e0babd6mr44761765e9.17.1797524424511;
        Thu, 17 Dec 2026 08:20:24 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ebb679bb54sm7270547f8f.49.2026.12.17.08.20.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:20:24 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-multimedia][PATCH] meta-multimedia: Use booleans for PTEST_ENABLED
Date: Thu, 17 Dec 2026 18:20:16 +0200
Message-ID: <20261217162016.516741-1-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 16:20:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134608
Content-Type: text/plain; charset="utf-8"

Convert PTEST_ENABLED checks to use to_boolean(), following the
same change in openembedded-core:
https://git.openembedded.org/openembedded-core/commit/?id=325845f5b5d8c3b3f5266986c85accef7f5db05d

Affects recipes for libupnp and libopenmpt.

AI-Generated: Uses Claude Code
Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 meta-multimedia/recipes-connectivity/libupnp/libupnp_22.4.1.bb  | 2 +-
 .../recipes-multimedia/libopenmpt/libopenmpt_0.8.10.bb          | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta-multimedia/recipes-connectivity/libupnp/libupnp_22.4.1.bb b/meta-multimedia/recipes-connectivity/libupnp/libupnp_22.4.1.bb
index f8f3d4b3bf..8876006a67 100644
--- a/meta-multimedia/recipes-connectivity/libupnp/libupnp_22.4.1.bb
+++ b/meta-multimedia/recipes-connectivity/libupnp/libupnp_22.4.1.bb
@@ -30,7 +30,7 @@ EXTRA_OECMAKE = "\
 PACKAGECONFIG ??= ""
 PACKAGECONFIG[openssl] = "-DUPNP_ENABLE_OPEN_SSL=ON,-DUPNP_ENABLE_OPEN_SSL=OFF,openssl"
 
-DEPENDS += "${@bb.utils.contains('PTEST_ENABLED', '1', 'googletest python3-pytest-native', '', d)}"
+DEPENDS += "${@'googletest python3-pytest-native' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 
 # Most tests use internal symbols and only link against the static
 # libraries, which share a CMake export set with the shared ones, so the
diff --git a/meta-multimedia/recipes-multimedia/libopenmpt/libopenmpt_0.8.10.bb b/meta-multimedia/recipes-multimedia/libopenmpt/libopenmpt_0.8.10.bb
index 51226fb179..32ef0e7556 100644
--- a/meta-multimedia/recipes-multimedia/libopenmpt/libopenmpt_0.8.10.bb
+++ b/meta-multimedia/recipes-multimedia/libopenmpt/libopenmpt_0.8.10.bb
@@ -24,7 +24,7 @@ inherit autotools pkgconfig ptest
 
 PACKAGECONFIG ??= " \
     openmpt123 \
-    ${@bb.utils.contains('PTEST_ENABLED', '1', 'tests', '', d)} \
+    ${@'tests' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''} \
     flac mpg123 ogg sndfile vorbis vorbisfile zlib \
     ${@bb.utils.filter('DISTRO_FEATURES', 'pulseaudio', d)} \
 "
-- 
2.47.3

