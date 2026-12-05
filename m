Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1952.1796453658083500666
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 22:54:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=f8UJXE0J;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-385c497bf94so3976792eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 22:54:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453657; x=1797058457; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wOSKznMfNdjVpoU7jaiV3TyM70Oksu7i1ZKM20gHTPI=;
        b=f8UJXE0JdMGWY1er/RoS78OfDn7+HMr92wHDj92LWGSATrDYsoQ1tydzGai1iINYpQ
         NVDDRBWHGe8ihLAM60jeZMBaeJ/Gd/21O6xhdk6bWuktGcfdhsEv9KPMdnv8BcSVaMrV
         PK6HN8zM7JM/LSczlQP+tIposwtMaVQT9bDsTYE51/iSskX/nJC3t9Rh1SwA52i3a4gT
         qsLKWIG5nmIVpMKJQgKXrfKiO103GWrd4u9A+cuZ5Sxzi9bXdsBX0SQ3IEjDcyu/uQbr
         rtwx77Axn5dIo0B3g5+jVRCW5LxLFZIRNtt1f+wEwhlcXexslB+gKDlgavxh0vl6cVVK
         Y04Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453657; x=1797058457;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wOSKznMfNdjVpoU7jaiV3TyM70Oksu7i1ZKM20gHTPI=;
        b=hAOpO8k4JlSKtjA7lzfRFnlltkAJfQeIQjiG4y4m3x3CJHOiK+4XwMJp0LhFaJerWF
         DiWfy/NTPl6DDvh62E7FFuR/fUoXp9wgR8LxpdBUCZHr8/xZfB0KuDCy6D0hQklL4+rj
         +URX2BI3y/Tnv77wZxvmammY4yV+2ywYv5S2Jwfi60V3blBGqEp/6tYJTsC/7hPUUH/a
         ML5mbQG4qSffBBKSfKPrcW/ONZgQpCamEiOGm+pxs9CzuFaJJXI0UQW5GAW6Dm6a0grS
         lyIuCCfPrTMr5tAPXGSClrnlhzUngPmMJzIFt/bmxFMZprw2WcZ9d328bcidDSxrNz5A
         bWOg==
X-Gm-Message-State: APuU4Z/Ky+nxYoxRpJE9EwgGO8PGlQi9ZXnTbVlLITGDJb9O7SGmiJgV
	sr4K3n1Y7bgAdOn1oSc3NfIkRiBQAYdhNu8YNwgbmpgTPINqlTvxNNXsrqA/UEcVOZs=
X-Gm-Gg: AZFdTZffe8UORgYQtSQSuGWQH4VQ/hE2vu7ro0Lb9vD1yY8au5pYuIyMhVXfeQUmOe6
	0abWyVizA39/Vw0N2EU4JWhpgXRAlwm71ljbj4zcdKlF97WQh5sYKTMajemAjzzRTEGpBUNA9f6
	fa4KV371oqp8rE+vsr37AHyMgnI0mHGdQ20PAIwgBsLbFalqNZkfXul3h3sVEUcuYXG5TaAu4MT
	D9VslQ2TmhDWdIThmiZBty+OPxomxzO/SGduSKWhH3UYWb+G6Xa/zL4n7zqxkUmVVmHaClsCdY2
	TJpHaUf5RfHSsvjgYHZ8Et51X0xagJTIhBJlYVuKUcUAhIo6DEw20SMWkIUfR9CH4Us9Ep0srjW
	s1k+LI6Cs4MPiiwGNnYmitthEc3vu+ALl2VBHUK9AMLLV/mMZzoG4V7k+dCmBkoR7LRxQt+94vq
	UcbKpti5XWEC3lXobksPv+GsMvo6TmbJq5p0StYm/Og8wWNK6k8xeqYiVmNluu+zn0eG5oQxiBR
	Gg7Syigm8AJMjkF2tcmlKbTIfRs1Z4pZPzT3InGoLIhI77OVGTHdyTTLlu3VsI8oa6GBCiicQin
	3XnrLejRFf916EjZ3EAwmt7I+WD8YEJt2L9r4n/ScdNeCegXKL79SIKA0YPjtvtde2N59lrvaGB
	ei7su+g4IiT7xz5xnFX02f5iwKAp8narwy0z3zmAhKhT/JrcnDevJIwLnJ3+X5zOUJ0rnFaO6JT
	LZfMN1i4IsMXam72kDFEa2Qb2LaBIjSKIk2uVN7ScwLvfnVpGDZzKUlbEnvc2qXorpHHZkss6qw
	VRPUztEy8w6jcGdV4jh2Fb07Z+qJRpdTbkgc/2ChnGOjYOVPvSiou0pYYJVG7+y0aFCX+iiL/VB
	Yrqr
X-Received: by 2002:a05:7301:1804:b0:386:b0ea:3263 with SMTP id 5a478bee46e88-3875222ae8bmr4127050eec.40.1796453657270;
        Fri, 04 Dec 2026 22:54:17 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm15388893eec.27.2026.12.04.22.54.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:54:16 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 1/6] meta-oe: Use libpulse for PulseAudio support
Date: Fri,  4 Dec 2026 22:54:08 -0800
Message-ID: <20261205065413.1022724-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205065413.1022724-1-khem.raj@oss.qualcomm.com>
References: <20261205065413.1022724-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 06:54:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134091
Content-Type: text/plain; charset="utf-8"

oe-core no longer has a pulseaudio recipe, so the pulseaudio
PACKAGECONFIG of freerdp, freerdp3, libcanberra, libmikmod, libsdl,
libsdl3 and mpv could no longer be satisfied. Depend on libpulse from
meta-oe, which provides the PulseAudio client libraries; at runtime
they work with pipewire-pulse.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-graphics/libsdl/libsdl_1.2.15.bb           | 2 +-
 meta-oe/recipes-graphics/libsdl3/libsdl3_3.4.22.bb         | 2 +-
 meta-oe/recipes-multimedia/mikmod/libmikmod_3.3.17.bb      | 2 +-
 meta-oe/recipes-multimedia/mplayer/mpv_0.42.0.bb           | 2 +-
 meta-oe/recipes-support/freerdp/freerdp3_3.34.1.bb         | 2 +-
 meta-oe/recipes-support/freerdp/freerdp_2.11.8.bb          | 2 +-
 meta-oe/recipes-support/libcanberra/libcanberra_0.30-20.bb | 2 +-
 7 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/meta-oe/recipes-graphics/libsdl/libsdl_1.2.15.bb b/meta-oe/recipes-graphics/libsdl/libsdl_1.2.15.bb
index 8122b88a68..330553ac9c 100644
--- a/meta-oe/recipes-graphics/libsdl/libsdl_1.2.15.bb
+++ b/meta-oe/recipes-graphics/libsdl/libsdl_1.2.15.bb
@@ -60,7 +60,7 @@ PACKAGECONFIG:class-native = "x11"
 PACKAGECONFIG:class-nativesdk = "${@bb.utils.filter('DISTRO_FEATURES', 'x11', d)}"
 
 PACKAGECONFIG[alsa] = "--enable-alsa --disable-alsatest,--disable-alsa,alsa-lib"
-PACKAGECONFIG[pulseaudio] = "--enable-pulseaudio,--disable-pulseaudio,pulseaudio"
+PACKAGECONFIG[pulseaudio] = "--enable-pulseaudio,--disable-pulseaudio,libpulse"
 PACKAGECONFIG[tslib] = "--enable-input-tslib, --disable-input-tslib, tslib"
 PACKAGECONFIG[directfb] = "--enable-video-directfb, --disable-video-directfb, directfb"
 PACKAGECONFIG[opengl] = "--enable-video-opengl, --disable-video-opengl, virtual/libgl libglu"
diff --git a/meta-oe/recipes-graphics/libsdl3/libsdl3_3.4.22.bb b/meta-oe/recipes-graphics/libsdl3/libsdl3_3.4.22.bb
index b3cbf64c98..c35dc17f0c 100644
--- a/meta-oe/recipes-graphics/libsdl3/libsdl3_3.4.22.bb
+++ b/meta-oe/recipes-graphics/libsdl3/libsdl3_3.4.22.bb
@@ -65,7 +65,7 @@ PACKAGECONFIG[libusb] = "-DSDL_HIDAPI_LIBUSB=ON,-DSDL_HIDAPI_LIBUSB=OFF,libusb1"
 PACKAGECONFIG[libdecor] = "-DSDL_WAYLAND_LIBDECOR=ON,-DSDL_WAYLAND_LIBDECOR=OFF,libdecor,libdecor"
 PACKAGECONFIG[opengl]     = "-DSDL_OPENGL=ON,-DSDL_OPENGL=OFF,virtual/egl"
 PACKAGECONFIG[pipewire] = "-DSDL_PIPEWIRE_SHARED=ON,-DSDL_PIPEWIRE_SHARED=OFF,pipewire"
-PACKAGECONFIG[pulseaudio] = "-DSDL_PULSEAUDIO=ON,-DSDL_PULSEAUDIO=OFF,pulseaudio"
+PACKAGECONFIG[pulseaudio] = "-DSDL_PULSEAUDIO=ON,-DSDL_PULSEAUDIO=OFF,libpulse"
 PACKAGECONFIG[vulkan]    = "-DSDL_VULKAN=ON -DSDL_RENDER_VULKAN=ON,-DSDL_VULKAN=OFF -DSDL_RENDER_VULKAN=OFF"
 PACKAGECONFIG[wayland]    = "-DSDL_WAYLAND=ON,-DSDL_WAYLAND=OFF,wayland-native wayland wayland-protocols libxkbcommon"
 PACKAGECONFIG[x11]        = "-DSDL_X11=ON,-DSDL_X11=OFF,virtual/libx11 libxext libxrandr libxrender libxcursor xinput libxtst"
diff --git a/meta-oe/recipes-multimedia/mikmod/libmikmod_3.3.17.bb b/meta-oe/recipes-multimedia/mikmod/libmikmod_3.3.17.bb
index 91e1c61434..da9dcc6eef 100644
--- a/meta-oe/recipes-multimedia/mikmod/libmikmod_3.3.17.bb
+++ b/meta-oe/recipes-multimedia/mikmod/libmikmod_3.3.17.bb
@@ -26,4 +26,4 @@ EXTRA_OECONF = "\
 "
 
 PACKAGECONFIG ??= "${@bb.utils.filter('DISTRO_FEATURES', 'pulseaudio', d)}"
-PACKAGECONFIG[pulseaudio] = "--enable-pulseaudio,--disable-pulseaudio,pulseaudio"
+PACKAGECONFIG[pulseaudio] = "--enable-pulseaudio,--disable-pulseaudio,libpulse"
diff --git a/meta-oe/recipes-multimedia/mplayer/mpv_0.42.0.bb b/meta-oe/recipes-multimedia/mplayer/mpv_0.42.0.bb
index 91085a6d33..dd3014a83c 100644
--- a/meta-oe/recipes-multimedia/mplayer/mpv_0.42.0.bb
+++ b/meta-oe/recipes-multimedia/mplayer/mpv_0.42.0.bb
@@ -61,7 +61,7 @@ PACKAGECONFIG[libmpv] = "-Dlibmpv=true,-Dlibmpv=false"
 PACKAGECONFIG[jack] = "-Djack=enabled,-Djack=disabled,jack"
 PACKAGECONFIG[mpris] = ",,,playerctl mpv-mpris"
 PACKAGECONFIG[pipewire] = "-Dpipewire=enabled,-Dpipewire=disabled,pipewire"
-PACKAGECONFIG[pulseaudio] = "-Dpulse=enabled,-Dpulse=disabled,pulseaudio"
+PACKAGECONFIG[pulseaudio] = "-Dpulse=enabled,-Dpulse=disabled,libpulse"
 PACKAGECONFIG[vaapi] = "-Dvaapi=enabled,-Dvaapi=disabled,libva"
 PACKAGECONFIG[vulkan] = "-Dvulkan=enabled,-Dvulkan=disabled,vulkan-headers"
 PACKAGECONFIG[vdpau] = "-Dvdpau=enabled,-Dvdpau=disabled,libvdpau nv-codec-headers"
diff --git a/meta-oe/recipes-support/freerdp/freerdp3_3.34.1.bb b/meta-oe/recipes-support/freerdp/freerdp3_3.34.1.bb
index 571cc67d93..2580300703 100644
--- a/meta-oe/recipes-support/freerdp/freerdp3_3.34.1.bb
+++ b/meta-oe/recipes-support/freerdp/freerdp3_3.34.1.bb
@@ -48,7 +48,7 @@ X11_DEPS = "virtual/libx11 libxinerama libxext libxcursor libxv libxi libxrender
 PACKAGECONFIG[x11] = "-DWITH_X11=ON -DWITH_XINERAMA=ON -DWITH_XEXT=ON -DWITH_XCURSOR=ON -DWITH_XV=ON -DWITH_XI=ON -DWITH_XRENDER=ON -DWITH_XFIXES=ON -DWITH_XDAMAGE=ON -DWITH_XRANDR=ON -DWITH_XKBFILE=ON,-DWITH_X11=OFF -DWITH_SHADOW=OFF,${X11_DEPS}"
 PACKAGECONFIG[wayland] = "-DWITH_WAYLAND=ON,-DWITH_WAYLAND=OFF,wayland wayland-native libxkbcommon"
 PACKAGECONFIG[pam] = "-DWITH_PAM=ON,-DWITH_PAM=OFF,libpam"
-PACKAGECONFIG[pulseaudio] = "-DWITH_PULSEAUDIO=ON,-DWITH_PULSEAUDIO=OFF,pulseaudio"
+PACKAGECONFIG[pulseaudio] = "-DWITH_PULSEAUDIO=ON,-DWITH_PULSEAUDIO=OFF,libpulse"
 PACKAGECONFIG[gstreamer] = "-DWITH_GSTREAMER_1_0=ON,-DWITH_GSTREAMER_1_0=OFF,gstreamer1.0 gstreamer1.0-plugins-base"
 PACKAGECONFIG[cups] = "-DWITH_CUPS=ON,-DWITH_CUPS=OFF,cups"
 PACKAGECONFIG[fuse] = "-DWITH_FUSE=ON,-DWITH_FUSE=OFF,fuse3,fuse3"
diff --git a/meta-oe/recipes-support/freerdp/freerdp_2.11.8.bb b/meta-oe/recipes-support/freerdp/freerdp_2.11.8.bb
index f9bc82ab5f..ffb6deaaa4 100644
--- a/meta-oe/recipes-support/freerdp/freerdp_2.11.8.bb
+++ b/meta-oe/recipes-support/freerdp/freerdp_2.11.8.bb
@@ -55,7 +55,7 @@ PACKAGECONFIG[wayland] = "-DWITH_WAYLAND=ON,-DWITH_WAYLAND=OFF,wayland wayland-n
 PACKAGECONFIG[directfb] = "-DWITH_DIRECTFB=ON,-DWITH_DIRECTFB=OFF,directfb"
 PACKAGECONFIG[pam] = "-DWITH_PAM=ON,-DWITH_PAM=OFF,libpam"
 PACKAGECONFIG[pcsc] = "-DWITH_PCSC=ON,-DWITH_PCSC=OFF,pcsc-lite"
-PACKAGECONFIG[pulseaudio] = "-DWITH_PULSEAUDIO=ON,-DWITH_PULSEAUDIO=OFF,pulseaudio"
+PACKAGECONFIG[pulseaudio] = "-DWITH_PULSEAUDIO=ON,-DWITH_PULSEAUDIO=OFF,libpulse"
 PACKAGECONFIG[gstreamer] = "-DWITH_GSTREAMER_1_0=ON,-DWITH_GSTREAMER_1_0=OFF,gstreamer1.0 gstreamer1.0-plugins-base"
 PACKAGECONFIG[cups] = "-DWITH_CUPS=ON,-DWITH_CUPS=OFF,cups"
 PACKAGECONFIG[server] = "-DWITH_SERVER=ON,-DWITH_SERVER=OFF"
diff --git a/meta-oe/recipes-support/libcanberra/libcanberra_0.30-20.bb b/meta-oe/recipes-support/libcanberra/libcanberra_0.30-20.bb
index 1e18c5c191..01c27d5657 100644
--- a/meta-oe/recipes-support/libcanberra/libcanberra_0.30-20.bb
+++ b/meta-oe/recipes-support/libcanberra/libcanberra_0.30-20.bb
@@ -32,7 +32,7 @@ PACKAGECONFIG ??= " \
 	${@bb.utils.contains('DISTRO_FEATURES', 'x11', 'gtk3', '', d)} \
 "
 PACKAGECONFIG[alsa] = "--enable-alsa, --disable-alsa, alsa-lib"
-PACKAGECONFIG[pulseaudio] = "--enable-pulse, --disable-pulse, pulseaudio"
+PACKAGECONFIG[pulseaudio] = "--enable-pulse, --disable-pulse, libpulse"
 PACKAGECONFIG[gstreamer] = "--enable-gstreamer, --disable-gstreamer, gstreamer1.0"
 PACKAGECONFIG[gtk] = "--enable-gtk, --disable-gtk, gtk+"
 PACKAGECONFIG[gtk3] = "--enable-gtk3, --disable-gtk3, gtk+3"
