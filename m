Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.36348.1796056346613636447
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:32:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=frt62/R3;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38431138772so14463268eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:32:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056346; x=1796661146; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EmNCO11LdGsk643y7KBxBNU8pkJzXi6iq3KIrkSSayo=;
        b=frt62/R3n5xCKCzAjx7OAHsQB8wg8hqn/fER9cchIrGcBZEYUVJbQmVb+i+jFNXBc2
         lYinwn6WOhfjkytrtAUO1h30Dy1ux1RVFEMtzNFCs8JjHC4e7Y2XxCMadkZzaGpekqY+
         MMSZNkaWqEzShQ4db9r7i2p+kgMaJklFuIiF0HXD/A+6uB6xVpXShAawqiTHj+KBDvfe
         WEqiSrbuuC1Hh0qvH9QX22PrNoEUmpU2NMgMgztVVQSpETjT4bUCuRyagQPGM3H9Us6r
         lYNCy/fBC83EUFhn2+Dzk6UrsLELT6N7d4XJEkvlYQye2njrDjR/A82ND/hDUnU8uO0j
         rBjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056346; x=1796661146;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EmNCO11LdGsk643y7KBxBNU8pkJzXi6iq3KIrkSSayo=;
        b=0QVU8+wZghm8p+f5gZZUphvWJC2wwqgwZhPwPqi7osswhLfN692yO8/cJE4CTSN+G6
         uLMKZgp1Qh8iLV/265qSv620z2/+Fv2whKO0kxDLd2rrKJOtV/1JP8hYxOvg5cClLO8n
         EVr98Xe8P/73oFs0fldbDB31y8AZeQorUGbGz2oXE/yR0jtHW7rywVtMXHo9wg2Z1nGJ
         PjmU0wzqbDC6tc+Zr04MBzqYS5yS+QdEPyAnnULpUBBSR2xe4atk3NGKanL0u9LqHEbT
         w9KIQXWDAo+7n3068ET6+cpMj29zWRkS5mi2GCqEmhKyQkDCLSh79kjyVkwdAUiHXAXI
         6GYA==
X-Gm-Message-State: APuU4Z8J9Cw0Ux6GHJfmQ5HnRB3tcUEQFmG3lqzMqZN0sKmu86l6cfV/
	Hezs3Y6Y4RxwcuZvLGU9r1fhHFTra5UGonrmGromQfiEN50cWndpPLBwSQqTwIyl
X-Gm-Gg: AZFdTZcS4/WxomWxMZeQ2TSiR/ybc6HrZN9XSX7s16b4xn+xSGKOvtoUL2FADTVhm4A
	ToAOLbuip6ZC3/+s4shKNNHR593dKe4KDGGgilJZbod7GOKrUoKREdHilyCSrO52d+gj32FPRNC
	Vp/Ndq0HvjZ4edAYpRAwBEqT7oFLaa6fDR2cJ89Mc9UGPlTo19+RtHgLjUaSTZceBjVPXHV3r9N
	j3U/xwXg/fSvY9BN0jsOpuuz/a/Eq9MtBEWUr7cxCq9MT7lzMh18htqKoaQSeyWUsoKByd7oJa+
	s1ET/c5RfA7+2AziClGgo6wKsDvJ2UnqsJYXvE7oHUVA4awg8aDVpQ8h8lVcAVoasnfOeDtFdAX
	N+jk0DM7bLl5aUDe+51zJkbJJdzYcl/AYM426gifl7OCtmKt2aSKyNQNlRrdoPIr8H0D9dJmILT
	Vlu2M70pvViC89ASiK7q3CE63UqHgil4up2Ydp86OkH2UHGkIBFJZVtWyl3IPWOgllJ0EdtgjP3
	nIb/F0C0ponOhmOK0J4naa2k0agampq59gF/xBRuTY0YSd2LYY2ZDQ+uSLT+jeN7Ex7xVP4WWvC
	FvNODfeVCC+deSVOjYLq35VtOJKBci1l6wBd0CeHfHd83ZqCpB+GwMWiW/ElaVMJ/00D20LuXg8
	5jfHGMadatHHXlgJSeH8IKJIjhrFge5aQLFvOfnlqlHnaR0agEFCGaDZLcBw45d9hs0Tb2wz4RM
	grAgCmKQezfzlEsKomc8k37r1KOtpszzxAA5YZd1NFXcmWLGmSt9LX2XDDnktWSmRtKW0U26bkL
	G8lXwM9myR/HzyJ5EDV7AfN4PisEaGLriaS8pipcicaxgiS09kW1iRpC73nFMDuYp86Q7Y1HPUS
	xBE0
X-Received: by 2002:a05:7300:c00f:10b0:386:c3ad:dc25 with SMTP id 5a478bee46e88-386c3adde30mr23027166eec.34.1796056345836;
        Mon, 30 Nov 2026 08:32:25 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385d2b93dd9sm113622103eec.24.2026.11.30.08.32.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:32:25 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-multimedia][PATCH 3/6] pipewire: upgrade 1.6.11 -> 1.6.12
Date: Mon, 30 Nov 2026 08:32:15 -0800
Message-ID: <20261130163218.1629289-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130163218.1629289-1-khem.raj@oss.qualcomm.com>
References: <20261130163218.1629289-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 16:32:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133559
Content-Type: text/plain; charset="utf-8"

Bug fix release:
- pulse-server: avoid ringbuffer wrap around and ignore monitor nodes
  when finding the default source.
- Fix races in the data loop and thread loop, and a stream crash with
  reliable output and no buffer I/O.
- Improve link permission checks.
- GStreamer, V4L2, ALSA plugin, JACK and echo-cancel fixes.
- libcamera 0.8 compatibility.

Drop 0003-spa-libcamera-device-0.8-compatibility.patch, a backport of
upstream 15c4a92cea which is in this release.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...a-libcamera-device-0.8-compatibility.patch | 50 -------------------
 ...{pipewire_1.6.11.bb =3D> pipewire_1.6.12.bb} |  3 +-
 2 files changed, 1 insertion(+), 52 deletions(-)
 delete mode 100644 meta-multimedia/recipes-multimedia/pipewire/pipewire/00=
03-spa-libcamera-device-0.8-compatibility.patch
 rename meta-multimedia/recipes-multimedia/pipewire/{pipewire_1.6.11.bb =3D=
> pipewire_1.6.12.bb} (99%)

diff --git a/meta-multimedia/recipes-multimedia/pipewire/pipewire/0003-spa-=
libcamera-device-0.8-compatibility.patch b/meta-multimedia/recipes-multimed=
ia/pipewire/pipewire/0003-spa-libcamera-device-0.8-compatibility.patch
deleted file mode 100644
index 1030d6aaaf..0000000000
--- a/meta-multimedia/recipes-multimedia/pipewire/pipewire/0003-spa-libcame=
ra-device-0.8-compatibility.patch
+++ /dev/null
@@ -1,50 +0,0 @@
-From 15c4a92ceae560a4e8c6c14b8c338db075860a57 Mon Sep 17 00:00:00 2001
-From: =3D?UTF-8?q?Barnab=3DC3=3DA1s=3D20P=3DC5=3D91cze?=3D <pobrn@protonma=
il.com>
-Date: Tue, 27 Oct 2026 21:28:56 +0100
-Subject: [PATCH] spa: libcamera: device: 0.8 compatibility
-
-Version 0.8 of libcamera has incompatible changes, so adjust the code,
-while keeping compatibility with older versions as well.
-
-(cherry picked from commit 54f2f51f5233026e608f8235f5377b9b473918e3)
-
-Upstream-Status: Backport [https://gitlab.freedesktop.org/pipewire/pipewir=
e/-/commit/15c4a92ceae560a4e8c6c14b8c338db075860a57]
-Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
----
- spa/plugins/libcamera/libcamera-device.cpp | 10 ++++++++++
- 1 file changed, 10 insertions(+)
-
-diff --git a/spa/plugins/libcamera/libcamera-device.cpp b/spa/plugins/libc=
amera/libcamera-device.cpp
-index 0aeaed855..c6b6106bc 100644
---- a/spa/plugins/libcamera/libcamera-device.cpp
-+++ b/spa/plugins/libcamera/libcamera-device.cpp
-@@ -28,6 +28,7 @@
-=20
- #include <libcamera/camera.h>
- #include <libcamera/property_ids.h>
-+#include <libcamera/version.h>
-=20
- using namespace libcamera;
-=20
-@@ -69,12 +70,21 @@ const char *cameraLoc(const Camera& camera)
- {
- 	if (auto location =3D camera.properties().get(properties::Location)) {
- 		switch (location.value()) {
-+#if LIBCAMERA_VERSION_MAJOR > 0 || (LIBCAMERA_VERSION_MAJOR =3D=3D 0 && L=
IBCAMERA_VERSION_MINOR >=3D 8)
-+		case properties::LocationFront:
-+			return "front";
-+		case properties::LocationBack:
-+			return "back";
-+		case properties::LocationExternal:
-+			return "external";
-+#else
- 		case properties::CameraLocationFront:
- 			return "front";
- 		case properties::CameraLocationBack:
- 			return "back";
- 		case properties::CameraLocationExternal:
- 			return "external";
-+#endif
- 		}
- 	}
-=20
diff --git a/meta-multimedia/recipes-multimedia/pipewire/pipewire_1.6.11.bb=
 b/meta-multimedia/recipes-multimedia/pipewire/pipewire_1.6.12.bb
similarity index 99%
rename from meta-multimedia/recipes-multimedia/pipewire/pipewire_1.6.11.bb
rename to meta-multimedia/recipes-multimedia/pipewire/pipewire_1.6.12.bb
index e63fe1ed1b..3e3acacbaf 100644
--- a/meta-multimedia/recipes-multimedia/pipewire/pipewire_1.6.11.bb
+++ b/meta-multimedia/recipes-multimedia/pipewire/pipewire_1.6.12.bb
@@ -12,12 +12,11 @@ LIC_FILES_CHKSUM =3D " \
=20
 DEPENDS =3D "dbus"
=20
-SRCREV =3D "4287f31510771fc999f8a58a024c81ca10b8d55f"
+SRCREV =3D "d3069f761fe7d6e54980d55d59de22ce8cdf6bb4"
 BRANCH =3D "${@oe.utils.trim_version('${PV}', 2)}"
 SRC_URI =3D "git://gitlab.freedesktop.org/pipewire/pipewire.git;branch=3D$=
{BRANCH};protocol=3Dhttps;tag=3D${PV}"
 SRC_URI +=3D "file://0001-pipewire-compress-offload.patch"
 SRC_URI +=3D "file://0002-spa-plugins-alsa-acp-compat.h-p-is-already-const=
-do-.patch"
-SRC_URI +=3D "file://0003-spa-libcamera-device-0.8-compatibility.patch"
=20
 inherit meson pkgconfig systemd gettext useradd
=20
