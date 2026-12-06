Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9255.1796571781858566041
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 06 Dec 2026 07:43:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=UZPZyOhF;
 spf=pass (domain: gmail.com, ip: 209.85.221.49, mailfrom: alex.kiernan@gmail.com)
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48dee593f18so2700406f8f.3
        for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 07:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796571780; x=1797176580; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kfmNhoaue42r5wcWIIqPfsTKxOvusDkP0CeoGSsw6Qo=;
        b=UZPZyOhFfPsmJ5UJZS3WgBxagdJfsBU/MNaxmXsMNgYcR3JI2T9rWC1mcaJEEFAABZ
         HoKQGTOelhwrsyZEWbbIxthuNAfAmmdJ7g5ImLX/c2MtGEoeSzNk5uKAU62lj9nEt5Wl
         ZeO0nuc5eGP0EVunQvhhGuVE2q16aGGkOHm9DYvEgLMPx451byu0ovmBhYdz2kivOQNV
         HHFHRuNwHDqp5mEAfV2g7v+57Ybi21Gj0rYzvD45xR9x+TpTQpSsp68sF18Ljune2D5Q
         Xnnsfm3gx0iN9e0RpBaiI1NjzfkiRYIX8CzlZ41uzKu7uqAuiAy0EXIDCTV110GhyNkj
         VEeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796571780; x=1797176580;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kfmNhoaue42r5wcWIIqPfsTKxOvusDkP0CeoGSsw6Qo=;
        b=m7ncVtiHXZy2BjENsNmDsrVRouaE5w/TdqrDkCnyQNyQxI/oaMgJy1Qz15sJWh7cbK
         hMkgc8qcZG5DPsdx+J2pnoA8DP42kn+9Zppgsp8PoxI3v6yxE7+i5dtB18F4BJgeP5th
         kUEbagkJeB/74ct3QTVfKDFdj3EwrRf/9IB+9rYDyK9wiVh0PyVKsRGk/OEwv+qDy09O
         1Uk5vX3cuYvTWYt68iebv1NFCoIe7rPfkVAN1V4ewTk0Na4OUMo4a0Xh6vKI5kZxa6W9
         g5EdWelfGBRCR6f+FfLDXtqhVkX2+qBhVsc7DRXktxH1bwxMultPyl/9PB0Sjo83LLHi
         dGmw==
X-Gm-Message-State: AB4q+uE+mGNIn4l8H0xDq467wgU/J6H9519rLNYkzwzI/F2e7VLGMhFo
	RE7eD0Enq5/S4vMuBrnJIfEkPvV+u2ZG6XEKfNTylpo22Y07a1skxdDAhGzFnQ==
X-Gm-Gg: AZFdTZdnFY2exFiaCjQ/OvqWgh5eZv46JvTJblWqCZv7clMvJ5d8x0A1pG6Ob5S85NR
	j/iZFVn6hyqlBabCBu9sbp58r/70r6uKw9BOT6ss1NN2vghcWqfjH5u25xBWzaP64+psfpgPt1f
	mLnmCYZ/xTC6VW6QPB6y+Oc2lUIMUjEX/AyMim1NFW+E3LM6x3kZO+MU9ADnpZ+IL1lFbmwMJ9c
	BTKoqy7uD5WlWtKEbPEDONsWdRI6Y3/2ufpd4vmUBdG/d4/GMCtH0Z5CzOVmbwPJwMMhFOYIj92
	3OwPWR/cg8C6z1FP++UQdwgl+C+5kXqgbsHplpw4jEprfarp+2Kw3j4lDN0u5++Nk+Wr17VoGq4
	4EKRY/XLKWLG8xG2R0IuOy7wEKRTCfUGcLnSQdKyPnBihAmehbcqtELLRRQ+3Ra3AMs9w5M2hiF
	joig5uYEUkddg5rDvWVj5EiqmNasjrib93hiQtM42eVMCMR3B/WAXdMD79/wYCP5Ah8QYd5JrIy
	zr9A9iibPBUIF/18ceHBY88k5azN16KrhV6l0YrrnJSv/KogcKaoXTPaTJqoUQCkR+PN3Na2Kf0
	wHf1pdhbUyYFJUTmsJ9pOpIGbWwJeuv12BmQhSMb/0VzTOf4vg==
X-Received: by 2002:a5d:5888:0:b0:4ad:d65:aaf9 with SMTP id ffacd0b85a97d-4d1ecde3293mr15399148f8f.56.1796571780259;
        Sun, 06 Dec 2026 07:43:00 -0800 (PST)
Return-Path: <alex.kiernan@gmail.com>
Received: from alexk.lan ([2a02:390:9c57:0:a025:4545:9506:e12d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e0b0c00sm14202582f8f.5.2026.12.06.07.42.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 07:42:59 -0800 (PST)
From: Alex Kiernan <alex.kiernan@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Alex Kiernan <alex.kiernan@gmail.com>
Subject: [meta-multimedia][PATCH 3/3] baresip: add recipe
Date: Sun,  6 Dec 2026 15:42:49 +0000
Message-ID: <20261206154249.65083-3-alex.kiernan@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206154249.65083-1-alex.kiernan@gmail.com>
References: <20261206154249.65083-1-alex.kiernan@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 15:43:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134150
Content-Type: text/plain; charset="utf-8"

baresip is a modular SIP user agent with audio and video support.

Each PACKAGECONFIG option requires or disables the find_package() of the
modules it covers, so a module is never built just because its library
is in the sysroot. Each module is packaged separately and recommended
by baresip.

The mqtt option needs mosquitto from meta-networking.

AI-Generated: Claude Code (Claude Opus 5.5)
Signed-off-by: Alex Kiernan <alex.kiernan@gmail.com>
---
 .../baresip/baresip_4.13.0.bb                 | 67 +++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 meta-multimedia/recipes-connectivity/baresip/baresip_4.13.0.bb

diff --git a/meta-multimedia/recipes-connectivity/baresip/baresip_4.13.0.bb b/meta-multimedia/recipes-connectivity/baresip/baresip_4.13.0.bb
new file mode 100644
index 000000000000..e95d90adcfbf
--- /dev/null
+++ b/meta-multimedia/recipes-connectivity/baresip/baresip_4.13.0.bb
@@ -0,0 +1,67 @@
+SUMMARY = "Modular SIP user agent with audio and video support"
+DESCRIPTION = "baresip is a portable and modular SIP user agent with audio \
+and video support. Codecs, audio and video drivers, user interfaces and \
+media processing are loadable modules."
+HOMEPAGE = "https://github.com/baresip/baresip"
+BUGTRACKER = "https://github.com/baresip/baresip/issues"
+SECTION = "net"
+LICENSE = "BSD-3-Clause"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=5c9d769bd5f2f792b52518bcf6961f69"
+
+SRC_URI = "git://github.com/baresip/baresip.git;protocol=https;branch=main;tag=v${PV}"
+SRCREV = "8a4f18c1c1b5331daa026236dcdd108deff601e8"
+
+DEPENDS = "libre"
+
+inherit cmake pkgconfig
+
+# Each module that needs a library builds only when its option is on: the
+# option either requires the module's find_package() or disables it, so
+# nothing is built because its library happens to be in the sysroot. The
+# modules with no dependency beyond libre are always built.
+PACKAGECONFIG ??= "${@bb.utils.filter('DISTRO_FEATURES', 'alsa pipewire pulseaudio', d)} \
+    openssl opus"
+
+PACKAGECONFIG[aac] = "-DCMAKE_REQUIRE_FIND_PACKAGE_AAC=ON,-DCMAKE_DISABLE_FIND_PACKAGE_AAC=ON,fdk-aac"
+PACKAGECONFIG[alsa] = "-DCMAKE_REQUIRE_FIND_PACKAGE_ALSA=ON,-DCMAKE_DISABLE_FIND_PACKAGE_ALSA=ON,alsa-lib"
+PACKAGECONFIG[amr] = "-DCMAKE_REQUIRE_FIND_PACKAGE_AMR=ON,-DCMAKE_DISABLE_FIND_PACKAGE_AMR=ON,opencore-amr vo-amrwbenc"
+PACKAGECONFIG[av1] = "-DCMAKE_REQUIRE_FIND_PACKAGE_AOM=ON,-DCMAKE_DISABLE_FIND_PACKAGE_AOM=ON,aom"
+PACKAGECONFIG[ctrl-dbus] = "-DCMAKE_REQUIRE_FIND_PACKAGE_GIO=ON,-DCMAKE_DISABLE_FIND_PACKAGE_GIO=ON,glib-2.0 glib-2.0-native"
+PACKAGECONFIG[ffmpeg] = "-DCMAKE_REQUIRE_FIND_PACKAGE_FFMPEG=ON,-DCMAKE_DISABLE_FIND_PACKAGE_FFMPEG=ON,ffmpeg"
+PACKAGECONFIG[gst] = "-DCMAKE_REQUIRE_FIND_PACKAGE_GST=ON,-DCMAKE_DISABLE_FIND_PACKAGE_GST=ON,gstreamer1.0"
+PACKAGECONFIG[gtk] = "-DCMAKE_REQUIRE_FIND_PACKAGE_GTK3=ON,-DCMAKE_DISABLE_FIND_PACKAGE_GTK3=ON,gtk+3"
+PACKAGECONFIG[jack] = "-DCMAKE_REQUIRE_FIND_PACKAGE_JACK=ON,-DCMAKE_DISABLE_FIND_PACKAGE_JACK=ON,jack"
+# mosquitto is in meta-networking.
+PACKAGECONFIG[mqtt] = "-DCMAKE_REQUIRE_FIND_PACKAGE_MOSQUITTO=ON,-DCMAKE_DISABLE_FIND_PACKAGE_MOSQUITTO=ON,mosquitto"
+PACKAGECONFIG[openssl] = "-DUSE_OPENSSL=ON -DCMAKE_REQUIRE_FIND_PACKAGE_OpenSSL=ON,-DUSE_OPENSSL=OFF -DCMAKE_DISABLE_FIND_PACKAGE_OpenSSL=ON,openssl"
+PACKAGECONFIG[opus] = "-DCMAKE_REQUIRE_FIND_PACKAGE_OPUS=ON,-DCMAKE_DISABLE_FIND_PACKAGE_OPUS=ON,libopus"
+PACKAGECONFIG[pipewire] = "-DCMAKE_REQUIRE_FIND_PACKAGE_PIPEWIRE=ON,-DCMAKE_DISABLE_FIND_PACKAGE_PIPEWIRE=ON,pipewire"
+PACKAGECONFIG[portaudio] = "-DCMAKE_REQUIRE_FIND_PACKAGE_PORTAUDIO=ON,-DCMAKE_DISABLE_FIND_PACKAGE_PORTAUDIO=ON,portaudio-v19"
+PACKAGECONFIG[pulseaudio] = "-DCMAKE_REQUIRE_FIND_PACKAGE_PULSE=ON,-DCMAKE_DISABLE_FIND_PACKAGE_PULSE=ON,libpulse"
+PACKAGECONFIG[sdl] = "-DCMAKE_REQUIRE_FIND_PACKAGE_SDL=ON,-DCMAKE_DISABLE_FIND_PACKAGE_SDL=ON,libsdl2"
+PACKAGECONFIG[snapshot] = "-DCMAKE_REQUIRE_FIND_PACKAGE_PNG=ON,-DCMAKE_DISABLE_FIND_PACKAGE_PNG=ON,libpng"
+PACKAGECONFIG[sndfile] = "-DCMAKE_REQUIRE_FIND_PACKAGE_SNDFILE=ON,-DCMAKE_DISABLE_FIND_PACKAGE_SNDFILE=ON,libsndfile1"
+PACKAGECONFIG[spandsp] = "-DCMAKE_REQUIRE_FIND_PACKAGE_SPANDSP=ON,-DCMAKE_DISABLE_FIND_PACKAGE_SPANDSP=ON,spandsp"
+PACKAGECONFIG[v4l2] = "-DCMAKE_REQUIRE_FIND_PACKAGE_V4L2=ON,-DCMAKE_DISABLE_FIND_PACKAGE_V4L2=ON,v4l-utils"
+PACKAGECONFIG[vpx] = "-DCMAKE_REQUIRE_FIND_PACKAGE_VPX=ON,-DCMAKE_DISABLE_FIND_PACKAGE_VPX=ON,libvpx"
+PACKAGECONFIG[webrtc-aec] = "-DCMAKE_REQUIRE_FIND_PACKAGE_WEBRTC_AEC=ON,-DCMAKE_DISABLE_FIND_PACKAGE_WEBRTC_AEC=ON,webrtc-audio-processing-1"
+PACKAGECONFIG[x11] = "-DCMAKE_REQUIRE_FIND_PACKAGE_X11=ON,-DCMAKE_DISABLE_FIND_PACKAGE_X11=ON,libx11 libxext"
+
+# The aptx, codec2, g7221, gzrtp and libg722 modules' libraries have no
+# recipe. baresip uses no zlib itself: that lookup is libre's CMake config.
+EXTRA_OECMAKE = "-DCMAKE_DISABLE_FIND_PACKAGE_APTX=ON \
+    -DCMAKE_DISABLE_FIND_PACKAGE_CODEC2=ON \
+    -DCMAKE_DISABLE_FIND_PACKAGE_G7221=ON \
+    -DCMAKE_DISABLE_FIND_PACKAGE_GZRTP=ON \
+    -DCMAKE_DISABLE_FIND_PACKAGE_LIBG722=ON \
+    -DCMAKE_DISABLE_FIND_PACKAGE_ZLIB=ON \
+    -DDEFAULT_CAFILE=${sysconfdir}/ssl/certs/ca-certificates.crt"
+
+PACKAGES_DYNAMIC = "^${PN}-module-.*"
+
+python populate_packages:prepend () {
+    moddir = d.expand('${libdir}/baresip/modules')
+    modules = do_split_packages(d, moddir, r'^(.*)\.so$', '${PN}-module-%s',
+                                'baresip %s module', prepend=True)
+    d.appendVar('RRECOMMENDS:' + d.getVar('PN'), ' ' + ' '.join(sorted(modules)))
+}
