Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.502.1796519046562372672
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 17:04:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Qbj8/ZQ3;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-387486ad5abso3552272eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 17:04:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796519046; x=1797123846; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4c3SuJe7jzHHvbCsDwKWJrdPfPX4iIKEEF3j/TreMF8=;
        b=Qbj8/ZQ3ZpNWNYXHI6RcrLZ4u0KGAp+ciadzk0yDULZX3/k8JPhF6iyWEmK3Bbihca
         2R7i3Xv1fz/3iKgo6FKxWZNJDsFk7noz5Et+UMoNLpRMQD4BTxf/jtExPjk87ihHyOCN
         qOwC2ssoHdI0kI7nLzrm0+UK8wd7Cquu2KPg48XFnnrZfjIr79G0ucmqOpeiv2h8B/sM
         cLLc2DAnNCO8AWOdDx29snY1L9PNtchSeKJFr91t3Q+shoWq/ipz8xzjxJGbKE3o7OnR
         BaXvYrVObTVxVXB0lume9DmFJXcDMS7oJBiX9NfiS3ZiXkY25qEn2Q0TPMMgHpMzOTAB
         vLBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796519046; x=1797123846;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4c3SuJe7jzHHvbCsDwKWJrdPfPX4iIKEEF3j/TreMF8=;
        b=JMBcWnvhVzOScLYM0hBSYBAknXUFPW3ydsZZa2kXkFnwTxQhVG30ni3y69h5jkGKUp
         X/0DweFBUt82nTZVKhCR464/GBDPaHl9yWmGM+ze51Qn9GIBoSKW2PgUilfQUoaz/gRX
         OVZJkVV58nfM3rTMwydJPY7C7MLSd3gtpCBWbaZZ71/hWWVMChxRKMFcx3mvSGfTPOVE
         anr0Q8DSRqTa9ZJakDnwqKiIqhDCOtnN8t/41z6Vl4qFCvkEbKWCYB2zvJzHSKlS356Q
         ImYCEDCB5vioadcnhKhfeD6cR07FdzHPloZSYA3E6Q4Eu4jyPauWhV+z8S/tik6tXP3k
         Wdpg==
X-Gm-Message-State: AB4q+uEuZgJWAhPfaa/tJ1VM3wqpTgF6XBu66LkKP5YW+/iBJUO20WaS
	IoUMdxXrleVQ7mMSiXvY4/0qNajWkyrcTEh58YE5YLwhoyPmHD4g+evbwxQmVAvPOpeoEw==
X-Gm-Gg: AZFdTZdnC5JYYwLIY9pCYRoJBN0WLVl1Od33IsvuKb1OzRbqx2fFY60I5WgJm9TYc85
	6Zdze7s3w0XViu6HpGbxS/syhTTlvSUOW5a1Z/r86Q4SsRijKbOEP8AW4+Sqj2FEKb4FcOf3LhA
	YVixya2JrzyRPHDD02Jve4m3UZwyvYLRd6r14YQ96zPfEGcfksJ/wyn8Nk9+mfemsLQBvNX0D7f
	6cZcjmSyOQJqKGwy7MX3i48IW/axGGtavhvGY4GZo0CQAepGkSuMPfmlKso5X9nWYRDh+kT5QJn
	QqR/XxcuNIxS1PMyKzv0l58Cm/dihzDA43pRLwnZLMFzjEVMhtwXQLDrmBzafnMO6qKBJ8VEwAT
	kJibFnSnXuzPW+RGK9hbo13dcdlyJPeMlCD+rIfo5LiD4S1gxTZz/SZYMKN6GWudylW7BxFttF6
	GZrUwglSsmSDs4L1xqMR+eFoCduGtUuXwM7c6NiPHuM5ZtcGXdKrX/82i6lPi8SCpnfz/or8J+B
	iXrY4xbhpYcjqA6jrgVt4tPSmn4IarnL/KwV1z++nfNmvhys6IlHCJWhL9Hiii9HS1iQFHWrXw9
	cyC7YdVt72P6ALhL+xPAZFUXr3FyMxkFt5aS1JvM3OPpXarZEF3i1W/U+5ttHUHN48rnYPpzJKZ
	/8k85rEj4ZO8vrUDckwf+E+5B9xn0KPTXfm+zKMGyRz0hIItfdNrOm5T7lMBkGztE7jo4LRe5pp
	Dy3x+UC3dev0hfqfq+eR97297+uxah80xeCUNTsNa52LKblw6iFZrly1+kJd368nKv9jp5k/XuX
	jsIVK8piPBCuk1H8NImQPytej4oIJk5O2azOrZz3vOSgzjLJfA49TwMxJ3mPJe2xeEwds32Af3c
	sYeZ
X-Received: by 2002:a05:7300:66c7:b0:386:a16d:1bce with SMTP id 5a478bee46e88-3875220f8ebmr6121725eec.36.1796519045746;
        Sat, 05 Dec 2026 17:04:05 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm26164742eec.25.2026.12.05.17.04.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:04:05 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 1/2] gnome-bluetooth: Use PipeWire for Bluetooth audio
Date: Sat,  5 Dec 2026 17:04:02 -0800
Message-ID: <20261206010403.1254310-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206010403.1254310-1-khem.raj@oss.qualcomm.com>
References: <20261206010403.1254310-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 01:04:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134133
Content-Type: text/plain; charset="utf-8"

oe-core no longer has a pulseaudio recipe, so the pulseaudio
PACKAGECONFIG pulled in PulseAudio Bluetooth modules that cannot be
built. Replace it with a pipewire PACKAGECONFIG, enabled when both the
bluetooth and pipewire distro features are set, which adds PipeWire's
Bluetooth audio plugin (pipewire-spa-plugins-bluez5). PipeWire only
builds that plugin with the bluetooth distro feature.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../gnome-bluetooth/gnome-bluetooth_47.2.bb          | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/meta-gnome/recipes-gnome/gnome-bluetooth/gnome-bluetooth_47.2.bb b/meta-gnome/recipes-gnome/gnome-bluetooth/gnome-bluetooth_47.2.bb
index fc68e37df8..984c65f562 100644
--- a/meta-gnome/recipes-gnome/gnome-bluetooth/gnome-bluetooth_47.2.bb
+++ b/meta-gnome/recipes-gnome/gnome-bluetooth/gnome-bluetooth_47.2.bb
@@ -27,16 +27,8 @@ REQUIRED_DISTRO_FEATURES = "opengl"
 
 SRC_URI[archive.sha256sum] = "41f20e6d6176b72590af63552b232d83f2fffdd77ecfaa5eaf32c5a4a86fad64"
 
-BT_PULSE_PACKS = " \
-    pulseaudio-lib-bluez5-util \
-    pulseaudio-module-bluetooth-discover \
-    pulseaudio-module-bluetooth-policy \
-    pulseaudio-module-bluez5-device \
-    pulseaudio-module-bluez5-discover \
-"
-
-PACKAGECONFIG ??= "${@bb.utils.filter('DISTRO_FEATURES', 'pulseaudio', d)}"
-PACKAGECONFIG[pulseaudio] = ",,,${BT_PULSE_PACKS}"
+PACKAGECONFIG ??= "${@bb.utils.contains('DISTRO_FEATURES', 'bluetooth pipewire', 'pipewire', '', d)}"
+PACKAGECONFIG[pipewire] = ",,,pipewire-spa-plugins-bluez5"
 
 FILES:${PN} += "${datadir}/gnome-bluetooth-3.0"
 
