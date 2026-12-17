Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17793.1797503819177996938
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=dgq+j3cW;
 spf=pass (domain: gmail.com, ip: 74.125.82.48, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5cd9b3131so520394c88.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503819; x=1798108619; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VRENBgQlh+GyLjwd79Qpqmu9lA6psCc5bpLZqdimJMM=;
        b=dgq+j3cWIo6A96ZwYwcCfTWIVtKQMWmpUgOEIXHkpBFEpyIx+mfp7gsfp7k4rOBVxD
         0TrAJ+LwqI6iWgzVf/so+/F29R/VVLa/E4UUGOlXXE1LGZR3RU8wYUt4JxTsJIrxeeyw
         8rrEGPKoH09CUqF0Z9kYJc1ggq7FgH4h8DN4wA/YrLVwguBeJjUQjisuKJvAOX4HFM6z
         kD/7n7bQJ4S2T51+SrTs15h3gNzfgF0G8+EC4BjzDlHf8dkjdXmO8r0mLgvO4n4/ze6/
         qp0UTFC0aKcLRzbBy2KD+5pgq2mT84x1prBqcE95qooFqih9CGLzbwI8VufVeWCXdMlE
         blkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503819; x=1798108619;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VRENBgQlh+GyLjwd79Qpqmu9lA6psCc5bpLZqdimJMM=;
        b=gxgWPnB7oV93s/VDKecytTYB9dvedTciov3G5/ALHapv3sjfKxhl0OReKMWR4gufhV
         3FwcNsrNWzbmw14783ZVZaGoHWm1Erlry46epH7Z8UDAvU1xy09N6zgFKb/Ajy4fA+jo
         PNe5l+2mHmaTDwqSKC4hYH1W5gfvWGjcktHLgR5W55Sl7ZxBl1Y/EgtYfj3lQOpGhQ5F
         qfV91TOe16e4/EqWlyfZS6HQ06SfJMv6DQFfByHiANwJMMBQfgBTgOIMGAdFtNp3JPSQ
         IT7aVpohOFwRnAOXZyqj5bU+HMpeUDaL0r19WsNOB/Ew1PqKT17Oh7rpnZk1w5bY48NR
         nX4g==
X-Gm-Message-State: AB4q+uHZVrhMp2bbmFiQq5AEzG04MVR4QL+P1pGl9TM/HLFOJie36I1O
	8fdHDSPfkxUyDzZ+NjJdrMWHiWsWKo0r0fxGiFwl1gnt8HfJ94RUMOzaSVIN4Uca2BA=
X-Gm-Gg: AZFdTZdx0AsWilXOEqOcxiTRbmeVH7iTba+6W4IYOs/aIdmVisV3JEgQzacqwGHrckG
	7go1HyaEj5OVTm0w+Wo8XtTgrT7J0vDREeWgBh7PRYnolmJ7M4XXA1hZA1DSu3XaGIoCmTe77Xe
	MWY1wmL7q8axYpyiatvHbwroECrCdlsRh6fePtrLyCp+I3bOJo6Xl+5OdHtoUJmdKELRCMhZxlM
	bx6JoBNboXeXK+RX0EyXa3XF/Tl6HEeNqVTnfcpG/RPFJm5ar4azx3WFPFU2gNtBgQL+20qDsW4
	nAFVmCp4JcqTLNkHHhuBfTz72zBeYIG3Gj56wWbrlnqFVpErwNuFkj5JHl0SMXBsuCVerdCNukh
	WoGM1krc/8QjXqMWotTPaCUGGRgOf6KP1dGJvLo5xn1G1s2N3a4MxqnxQ3zuDjPExf2FGdw/Af2
	8MrwUu6bK5y5gV40eZAYCyTAqGqCss9dxUEnwny6l4F0DCUQDwvWOAjKqmyvyPi7mitky3OhZ4G
	bZhuHuvDy24rj49kmxpwh4fjozlHEOPLZmni0YbkPMOVfZCQ7frl1hmfDKiMPZ0R+dqLniNvGT5
	yw5ehsP/L9OROqnwQzVvv5llU2STAZALOsSgtcLWaUNcGsT3/n2ZkEUVOcYTswqWYo/u8VM6git
	F0mKC4QC8XTL39Cpf+56F0uT3lp3wDvUBikjik8nsPbIhETeia2RS9io8ol1w3f1JTWaAxgMejP
	J+/1gx+dwEd2sOHKRQJtEKg+allcB/ZAOX0dE+0kaEkzBxFNAIl7rD2Tv0uIMsxamgfzBd5ulMd
	hAK+TOdyRiGyBjlI1QwG1Tv810djXb950iiAz5AnUbh8q8denVoIVVRD8eXSxd9indjq8cWtEyV
	+v4ktfCUbL7PW8XjLYrYDWid8w==
X-Received: by 2002:a05:7300:818b:b0:38a:71e2:8bed with SMTP id 5a478bee46e88-38a726046e2mr1870635eec.9.1797503818290;
        Thu, 17 Dec 2026 02:36:58 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18804308eec.11.2026.12.17.02.36.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:57 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-xfce][PATCH 6/8] garcon: Upgrade 4.21.0 -> 4.21.1
Date: Thu, 17 Dec 2026 02:36:46 -0800
Message-ID: <20261217103648.603687-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103648.603687-1-khem.raj@oss.qualcomm.com>
References: <20261217103648.603687-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:37:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134604
Content-Type: text/plain; charset="utf-8"

Adds the HealthFitness category to the application menu, fixes an XfceRc
leak in garcon_menu_directory_new and raises requirements for Xfce 4.22.
The autotools build is gone, so build with meson: drop the
GIR_EXTRA_LIBS_PATH/garcon-config.h workaround for g-ir-scanner and
disable tests.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{garcon_4.21.0.bb => garcon_4.21.1.bb}      | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)
 rename meta-xfce/recipes-xfce/garcon/{garcon_4.21.0.bb => garcon_4.21.1.bb} (55%)

diff --git a/meta-xfce/recipes-xfce/garcon/garcon_4.21.0.bb b/meta-xfce/recipes-xfce/garcon/garcon_4.21.1.bb
similarity index 55%
rename from meta-xfce/recipes-xfce/garcon/garcon_4.21.0.bb
rename to meta-xfce/recipes-xfce/garcon/garcon_4.21.1.bb
index 980f0e85dd..eabcd75709 100644
--- a/meta-xfce/recipes-xfce/garcon/garcon_4.21.0.bb
+++ b/meta-xfce/recipes-xfce/garcon/garcon_4.21.1.bb
@@ -3,27 +3,22 @@ HOMEPAGE = "https://docs.xfce.org/xfce/garcon/start"
 SECTION = "x11/libs"
 LICENSE = "GFDL-1.1-no-invariants-only AND LGPL-2.0-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=04a01abcbdabffae1ca26335a293276b"
-DEPENDS = "xfce4-dev-tools-native libxfce4ui intltool-native"
+DEPENDS = "xfce4-dev-tools-native libxfce4ui"
 
 XFCE_COMPRESS_TYPE = "xz"
+XFCEBASEBUILDCLASS = "meson"
 
 inherit xfce gtk-doc gobject-introspection features_check
 
+GTKDOC_MESON_OPTION = "gtk-doc"
+
 # xfce4 depends on libwnck3, gtk+3 and libepoxy need to be built with x11 PACKAGECONFIG.
 # cairo would at least needed to be built with xlib.
 ANY_OF_DISTRO_FEATURES = "${GTK3DISTROFEATURES}"
 
 SRC_URI += "file://0001-xfce-applications.menu-don-t-bloat-settings-menu-by-.patch"
-SRC_URI[sha256sum] = "3acc3f6b81059199f4e6646da7b6ca39edf84ea90dd3ff87088ffca6aa108269"
-
-EXTRA_OECONF = "--disable-gtk-doc"
+SRC_URI[sha256sum] = "3b392d32b2b8593e7c667787b97e22a4b8d4e365b3a35e70995c991a8aa7b1fe"
 
-do_compile:prepend() {
-    export GIR_EXTRA_LIBS_PATH="${B}/garcon/.libs"
-    # g-ir-scanner needs garcon/garcon-config.h but it's generated in ${B}/garcon/
-    mkdir -p ${B}/garcon/garcon ${B}/garcon-gtk/garcon
-    ln -sf ${B}/garcon/garcon-config.h ${B}/garcon/garcon/
-    ln -sf ${B}/garcon/garcon-config.h ${B}/garcon-gtk/garcon/
-}
+EXTRA_OEMESON = "-Dtests=false"
 
 FILES:${PN} += "${datadir}/desktop-directories"
