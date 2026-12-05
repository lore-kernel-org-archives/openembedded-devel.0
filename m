Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1953.1796453658942251127
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 22:54:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=A6bUs6nO;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386c71feeeaso2154738eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 22:54:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453658; x=1797058458; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FRoficeMmgA6DQGkZjstcG25DGbjW1ugRKbNwu1jaJw=;
        b=A6bUs6nOvhr8nHkjnKiMTGy+XxmxHGRPAPkOGlvk2tSJrPR5sASYOYGVHQ4BqsbNJ2
         /N+NlB1Y8IcQ0H/Z1f79WFiFeucxiltjgIKQ7t0MWfh3l4Mn7Q1/qgd0y8ig5Ok6g/uK
         H7bckMO4mviUZZqv6ovi67ydHlomWOdf3IpMQnjU80wavZJRbKU7C6D4DIpI1Dhg3JEo
         grzt6C7d3evHBJ5mt6zk3OWRMvecxMArH6X5OmvXbZ1aPSK3QJMdkJMhfxip4y3FIsbJ
         8fltG0e+DeJPG+mlvX5eOEj1PTTPZ5UGYmzmakMy88fSPuM5Tj09dTQuMLeueQgH9UY5
         eg4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453658; x=1797058458;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FRoficeMmgA6DQGkZjstcG25DGbjW1ugRKbNwu1jaJw=;
        b=QFUtiX4B4J7/bSY09ojNqdLE7r7Uki0LnDCC3YTPrieG8u4QajQY6LI6dUAYc0Q9o5
         +XS5CNaFq1PSn1mog+iN/bQoqb78e9W8QN0lIIFr7b6tk928zd4LHLgdKwmqxXyBU88L
         fIcRwlKMCy7EGAWuiZSJxzXnqB1H86Zn86WR3wQaDbmBosmrEZvQJiHS/ZJTr1lZ2Kbh
         nmZPhZfppJ3A96jqctkBzW1869kV+ExgxttrvlYBhFkHgwG16GAg0G3IUdlhee38LU6+
         sa8/nbw5KWFboOwYhqu/pFEHLKEaYgEcNzVjamvQh7GLu5k0VgW0u43e0MR+RWOgTJZ5
         c7Ww==
X-Gm-Message-State: AB4q+uEY/KljEPd+J/23yupqZliwL19euiP3g2MpaallbOxTCC31BfA9
	PzG8BnvVBPfOoNV1ncFk5RKVFGJxJJA3Jw2aCoZndxG8Da9snsjGqgEOiDJJxUGDHE8=
X-Gm-Gg: AZFdTZcsk+aVNvHnx7cRtbPnKUrCiwWFCIEz68ft7If6WLvbzonTAIkzI2Oybtrqivo
	31ULbpAypVIzI3PPGKV6Au3VOx63gsIrgST19wQLvWLTYTmawrCwMWS8kbyYe6x1NWQ8Uo61lfw
	sPdiZzDPIk4OEntPGplm2J63tdCrmscYB8iLMl9MZdIakl4+vcIAq9N0+cmjSsoMzloXqkqLg2T
	yz79tQLE+Tm8+NBbuKUjMFZ+pvFHwuGonLjWGBhAz+X5SUjPAfsaJY2iJl3fYcCXHGIlyvKsflx
	L4AsGcSr9EaiOMzPgVm98etHzZ2VLYEV1YWgrKyY1/un2r/yzwzggnZw00kNPWWnFIKQrXdoi4O
	VCpnnsjHgB9Wbk9j6fAtPgKwOVvqsG4o26uUR4DBylo0/b1PjvhUPGk2K6rCWXPT38MOn6izma5
	njhqocU73gGahCggD072/STBK+COnKIqK4bwoWvqGNuDjdBCN5O3mAjekWeKYDoUzS+rdh4iOXQ
	kqEJIgifwOT847WVZBMBY8u4c1gUGDEZ0478qZuwOTNrKavO1oEwzcb2ZFJqEVGyKPQHqe8kr+1
	1DdZ4RP9NFDBsZ7hMC8h4+XlJx/pbrU0BaWrDwalLi1PR55dHSl6frp+Su832RZNG+qqGlCtHpe
	GJaHf+2Uw3m7bD9wFU5AezLfVSvTMFe51zt7gDLHxEcMEGmLTmbyL15WPMa885Sk1t4RiY0PmxU
	BykAoWgPNj7s7IzydTcHlvF44Z0TzLRIMtptDAaedIH8C3sYqhUM/dp2JPpMD32kxNt+e3XF5uT
	uahHoLemjJinm3h5z65DKsn20J2MC9TCXD84JZ6J72wGb3Wz7LdpoZlVtJ5pGPELXCB86UEXfcf
	fnwY
X-Received: by 2002:a05:693c:87d4:20b0:387:5b70:dd40 with SMTP id 5a478bee46e88-3875b70e218mr2365199eec.15.1796453658295;
        Fri, 04 Dec 2026 22:54:18 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm15388893eec.27.2026.12.04.22.54.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:54:17 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 2/6] meta-multimedia: Use libpulse for PulseAudio support
Date: Fri,  4 Dec 2026 22:54:09 -0800
Message-ID: <20261205065413.1022724-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205065413.1022724-1-khem.raj@oss.qualcomm.com>
References: <20261205065413.1022724-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 06:54:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134092
Content-Type: text/plain; charset="utf-8"

oe-core no longer has a pulseaudio recipe, so the pulseaudio
PACKAGECONFIG of fluidsynth, libao, libopenmpt, openal-soft and sox,
and the pulseaudio DEPENDS of mpd, could no longer be satisfied. Depend
on libpulse from meta-oe, which provides the PulseAudio client
libraries; at runtime they work with pipewire-pulse.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-multimedia/fluidsynth/fluidsynth_2.6.3.bb           | 2 +-
 meta-multimedia/recipes-multimedia/libao/libao_1.2.0.bb         | 2 +-
 .../recipes-multimedia/libopenmpt/libopenmpt_0.8.10.bb          | 2 +-
 meta-multimedia/recipes-multimedia/musicpd/mpd_0.25.1.bb        | 2 +-
 meta-multimedia/recipes-multimedia/openal/openal-soft_1.25.2.bb | 2 +-
 meta-multimedia/recipes-multimedia/sox/sox_14.4.2.bb            | 2 +-
 6 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/meta-multimedia/recipes-multimedia/fluidsynth/fluidsynth_2.6.3.bb b/meta-multimedia/recipes-multimedia/fluidsynth/fluidsynth_2.6.3.bb
index 12c48b9ad2..ff45a1a6c9 100644
--- a/meta-multimedia/recipes-multimedia/fluidsynth/fluidsynth_2.6.3.bb
+++ b/meta-multimedia/recipes-multimedia/fluidsynth/fluidsynth_2.6.3.bb
@@ -49,7 +49,7 @@ PACKAGECONFIG[oss] = "-Denable-oss=ON,-Denable-oss=OFF"
 PACKAGECONFIG[pipewire] = "-Denable-pipewire=ON,-Denable-pipewire=OFF,pipewire"
 PACKAGECONFIG[portaudio] = "-Denable-portaudio=ON,-Denable-portaudio=OFF,portaudio-v19"
 PACKAGECONFIG[profiling] = "-Denable-profiling=ON,-Denable-profiling=OFF"
-PACKAGECONFIG[pulseaudio] = "-Denable-pulseaudio=ON,-Denable-pulseaudio=OFF,pulseaudio"
+PACKAGECONFIG[pulseaudio] = "-Denable-pulseaudio=ON,-Denable-pulseaudio=OFF,libpulse"
 PACKAGECONFIG[readline] = "-Denable-readline=ON,-Denable-readline=OFF,readline"
 PACKAGECONFIG[sdl] = "-Denable-sdl3=ON,-Denable-sdl3=OFF,libsdl3"
 PACKAGECONFIG[sndfile] = "-Denable-libsndfile=ON,-Denable-libsndfile=OFF,libsndfile1"
diff --git a/meta-multimedia/recipes-multimedia/libao/libao_1.2.0.bb b/meta-multimedia/recipes-multimedia/libao/libao_1.2.0.bb
index 42c0934b2e..9e251d0839 100644
--- a/meta-multimedia/recipes-multimedia/libao/libao_1.2.0.bb
+++ b/meta-multimedia/recipes-multimedia/libao/libao_1.2.0.bb
@@ -29,7 +29,7 @@ python populate_packages:prepend () {
 
 PACKAGECONFIG ?= "${@bb.utils.filter('DISTRO_FEATURES', 'alsa pulseaudio', d)}"
 PACKAGECONFIG[alsa] = "--enable-alsa,--disable-alsa,alsa-lib"
-PACKAGECONFIG[pulseaudio] = "--enable-pulse,--disable-pulse,pulseaudio"
+PACKAGECONFIG[pulseaudio] = "--enable-pulse,--disable-pulse,libpulse"
 FILES:${BPN}-ckport = "${libdir}/ckport"
 
 CVE_STATUS[CVE-2017-11548] = "disputed: the referenced vulnerability is not in libao"
diff --git a/meta-multimedia/recipes-multimedia/libopenmpt/libopenmpt_0.8.10.bb b/meta-multimedia/recipes-multimedia/libopenmpt/libopenmpt_0.8.10.bb
index fd3e05a2d1..51226fb179 100644
--- a/meta-multimedia/recipes-multimedia/libopenmpt/libopenmpt_0.8.10.bb
+++ b/meta-multimedia/recipes-multimedia/libopenmpt/libopenmpt_0.8.10.bb
@@ -37,7 +37,7 @@ PACKAGECONFIG[flac]               = "--with-flac,--without-flac,flac"
 PACKAGECONFIG[mpg123]             = "--with-mpg123,--without-mpg123,mpg123"
 PACKAGECONFIG[ogg]                = "--with-ogg,--without-ogg,libogg"
 PACKAGECONFIG[portaudio]          = "--with-portaudio,--without-portaudio,portaudio-v19"
-PACKAGECONFIG[pulseaudio]         = "--with-pulseaudio,--without-pulseaudio,pulseaudio"
+PACKAGECONFIG[pulseaudio]         = "--with-pulseaudio,--without-pulseaudio,libpulse"
 PACKAGECONFIG[sdl2]               = "--with-sdl2,--without-sdl2,virtual/libsdl2"
 PACKAGECONFIG[sndfile]            = "--with-sndfile,--without-sndfile,libsndfile1"
 PACKAGECONFIG[vorbis]             = "--with-vorbis,--without-vorbis,libvorbis"
diff --git a/meta-multimedia/recipes-multimedia/musicpd/mpd_0.25.1.bb b/meta-multimedia/recipes-multimedia/musicpd/mpd_0.25.1.bb
index 4827a90270..5ef1f62df6 100644
--- a/meta-multimedia/recipes-multimedia/musicpd/mpd_0.25.1.bb
+++ b/meta-multimedia/recipes-multimedia/musicpd/mpd_0.25.1.bb
@@ -10,7 +10,7 @@ DEPENDS += " \
     curl \
     fmt \
     sqlite3 \
-    ${@bb.utils.filter('DISTRO_FEATURES', 'pulseaudio', d)} \
+    ${@bb.utils.contains('DISTRO_FEATURES', 'pulseaudio', 'libpulse', '', d)} \
     yajl \
     boost \
     icu \
diff --git a/meta-multimedia/recipes-multimedia/openal/openal-soft_1.25.2.bb b/meta-multimedia/recipes-multimedia/openal/openal-soft_1.25.2.bb
index 15cc83b7cc..975a4e2396 100644
--- a/meta-multimedia/recipes-multimedia/openal/openal-soft_1.25.2.bb
+++ b/meta-multimedia/recipes-multimedia/openal/openal-soft_1.25.2.bb
@@ -21,7 +21,7 @@ EXTRA_OECMAKE:append:toolchain-clang = " -DHAVE_WFUNCTION_EFFECTS=OFF"
 PACKAGECONFIG ?= "${@bb.utils.filter('DISTRO_FEATURES', 'alsa pipewire pulseaudio', d)}"
 PACKAGECONFIG[alsa] = "-DALSOFT_BACKEND_ALSA=ON,-DALSOFT_BACKEND_ALSA=OFF,alsa-lib"
 PACKAGECONFIG[oss] = "-DALSOFT_BACKEND_OSS=ON,-DALSOFT_BACKEND_OSS=OFF"
-PACKAGECONFIG[pulseaudio] = "-DALSOFT_BACKEND_PULSEAUDIO=ON,-DALSOFT_BACKEND_PULSEAUDIO=OFF,pulseaudio"
+PACKAGECONFIG[pulseaudio] = "-DALSOFT_BACKEND_PULSEAUDIO=ON,-DALSOFT_BACKEND_PULSEAUDIO=OFF,libpulse"
 PACKAGECONFIG[pipewire] = "-DALSOFT_BACKEND_PIPEWIRE=ON,-DALSOFT_BACKEND_PIPEWIRE=OFF,pipewire"
 PACKAGECONFIG[examples] = "-DALSOFT_EXAMPLES=ON,-DALSOFT_EXAMPLES=OFF"
 PACKAGECONFIG[sdl2] = "-DALSOFT_BACKEND_SDL2=ON,-DALSOFT_BACKEND_SDL2=OFF,virtual/libsdl2 ffmpeg"
diff --git a/meta-multimedia/recipes-multimedia/sox/sox_14.4.2.bb b/meta-multimedia/recipes-multimedia/sox/sox_14.4.2.bb
index 1bbb28b424..94e3bc82a1 100644
--- a/meta-multimedia/recipes-multimedia/sox/sox_14.4.2.bb
+++ b/meta-multimedia/recipes-multimedia/sox/sox_14.4.2.bb
@@ -9,7 +9,7 @@ DEPENDS = "autoconf-archive-native libpng libsndfile1 libtool"
 PACKAGECONFIG ??= "${@bb.utils.filter('DISTRO_FEATURES', 'alsa pulseaudio', d)} \
                    magic \
 "
-PACKAGECONFIG[pulseaudio] = "--enable-pulseaudio=dyn,--disable-pulseaudio,pulseaudio,"
+PACKAGECONFIG[pulseaudio] = "--enable-pulseaudio=dyn,--disable-pulseaudio,libpulse,"
 PACKAGECONFIG[alsa] = "--enable-alsa=dyn,--disable-alsa,alsa-lib,"
 PACKAGECONFIG[wavpack] = "--enable-wavpack=dyn,--disable-wavpack,wavpack,"
 PACKAGECONFIG[flac] = "--enable-flac=dyn,--disable-flac,flac,"
