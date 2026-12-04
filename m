Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3878.1796409153609664768
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=tYHwE3Yz;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38431138772so1789820eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409153; x=1797013953; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/VTiGXCxg1TVWFxrOKx7TbI7Ax1TqYBwSHStqEun4z4=;
        b=tYHwE3YzMtI/5aZq3H5THWZPJoybDnuB1A890fEaZmY3bcpJ5aGL4dCd1XsvjYY+iz
         rbAN0iOimDBUg7oMtar5LdiL6DAZ+nD8fd+/FTfm1+YcOd7LBm4+/wmDhpE1P54Bklrc
         KHHrGVAHzo+MbWTLf8YsD0uDk7D8ezw0TXCe7KMciMO9aoRjFoqFsSwXhwb11KTsiw35
         tsNE0hsCzxC1+pENWskHHu5WOTN+OFSS9eiC0PIHimWbj3/fnb3Ekv6U0eyHK4xwW6Nq
         TgM22n61FkuACAqMwXwdKZmMvBdkUqByC7rgQx6wyvGyYq2012mY/TYWSsqPFh+dN423
         L4Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409153; x=1797013953;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/VTiGXCxg1TVWFxrOKx7TbI7Ax1TqYBwSHStqEun4z4=;
        b=JvzkKrCZsgA7CBOxwNgmvJGnTGkgi9HavZwDRTgexnifqhUtj7QKQcEccC8anm5Dsa
         y5wlDkfVHaB9980VHqQocr/1UhUVTjPsWGfgfZ84YRwO1dkiKtlkJNjUPrW1A+fr0D9L
         eHezTJkpJyQPpJrHL7QCorkximY/C9FRI/MaGAkI3hmLkswFpC5arYPqspKFZQ4/ciyd
         EmlA/NtF2qIApHPKFPJXMj55bbH1nC70yt50GMzwGlFPF7og+56Ikj/YjOB7aUhrpxUf
         MCHcVt66/vZ0nz5V9THZvuVkCYCMimjZux3WLJ4znb29+xG9dlgGygrToy6/P7QXsawW
         DJSQ==
X-Gm-Message-State: AB4q+uH+pH+CZZpvn5sqB7DCOGABheMvwdgCDWiUF4dIWduvrro8T7rC
	nxesb3YdlbEroPlacl4pJZYAdqGkgopdT1F5MoYOjf+lTNz1im9+zzKcNF+dpB4O
X-Gm-Gg: AZFdTZffbcYthm4SSLvnW5SeOlW3N8+GOeJeBNtCLkfxiMwzpU9CTgZJhXFCbo+1oCo
	8rHTPv7IYDCO7wT0b8nO0BlaRGxVMk+ZGQBYJAnY/4wC+IrSuvbH6e52VY5uQTc6HEvTMx4KUR6
	7leWbB1KqlKQgwN/cHXbnronGnpDt9XDsNygvMPV43qhyO3svZsgKusCkIUi0+mFyyaLVyqlsmx
	EIURe2i1S1gbZgsbQVpIRqhiQ1RDH2O0t86q9vSm9S4m2kiZF8oya1m1NUKSbSUBeyDNy1abhuZ
	ee9AUqO/fKHa59g4SHbtqliD5dnFaMNPG1c/JyEfJhAOJOSFBykcxjc/GeDDkCvwvdfpbD2undX
	hm0tFL0OWuliRJcWYhQ/bjVzMkin089mMSxYQNyCSBVk2iqu30EJh9vX8PHXDs1B1ONZG3hdXVr
	gtktjB1l1Sds0Qbt8xLyOIiNnhWT2QWtaNSaZIQNx0NYa1i64eqzU1y9eoXMGtggng2lTAJ54ik
	qzWeO3OqcVv+AJJBdRiBYQ3z//Apa+Hd+DEJiM57KF8hbkBiZDW2mYHNH0LakFF4bP/j9qKoIa+
	qgCoIv+qA8O7seDNcHxE6ozgJkvdd0c3cVXVRR7GMb8Qv0aMEk11cY67ZMQdWKpqxrtZj/pLE+a
	C11fLr8fGjIecUM/cqq79dxfKSGWkFRz7UV5jw3MDRNfWe6tlfKU2WdJOUHxmildmbkyVoT4WKH
	MrP+HruwH0XPqmbjXsIZTFdmFO0PozsTyRjgWRC5YkiNcO9s/Ao5OxZOY7RTplIF/SwQthPSbeo
	fpWRtxWy8wJNh7kT909HpilSzIeeH41ObG8tsWGLqnQdHZ38Fe8uHf9a/NRj+vvuqQbVjnOiBFR
	MIuvXQ==
X-Received: by 2002:a05:7300:1c1b:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38751e4fc8fmr2375322eec.0.1796409152912;
        Fri, 04 Dec 2026 10:32:32 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm10664135eec.19.2026.12.04.10.32.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:32 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-gnome][PATCH 3/4] gnome-control-center: Build against libpulse
Date: Fri,  4 Dec 2026 10:32:27 -0800
Message-ID: <20261204183228.546082-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183228.546082-1-khem.raj@oss.qualcomm.com>
References: <20261204183228.546082-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134055
Content-Type: text/plain; charset="utf-8"

The sound panel and the bundled libgvc need libpulse and
libpulse-mainloop-glib. Depend on the client-only libpulse recipe
instead of pulseaudio, which oe-core removed, and drop pulseaudio from
REQUIRED_DISTRO_FEATURES.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../gnome-control-center/gnome-control-center_51.2.1.bb       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta-gnome/recipes-gnome/gnome-control-center/gnome-control-center_51.2.1.bb b/meta-gnome/recipes-gnome/gnome-control-center/gnome-control-center_51.2.1.bb
index 116c3b3893..7e6e8a4b5c 100644
--- a/meta-gnome/recipes-gnome/gnome-control-center/gnome-control-center_51.2.1.bb
+++ b/meta-gnome/recipes-gnome/gnome-control-center/gnome-control-center_51.2.1.bb
@@ -22,10 +22,10 @@ DEPENDS = " \
     libgtop \
     libgudev \
     libnma \
+    libpulse \
     libpwquality \
     libxml2 \
     polkit \
-    pulseaudio \
     samba \
     setxkbmap-native \
     tecla \
@@ -37,7 +37,7 @@ DEPENDS = " \
 
 inherit gtk-icon-cache pkgconfig gnomebase gsettings gettext gi-docgen upstream-version-is-even bash-completion features_check
 
-REQUIRED_DISTRO_FEATURES += "opengl polkit pulseaudio systemd"
+REQUIRED_DISTRO_FEATURES += "opengl polkit systemd"
 
 SRC_URI = "https://download.gnome.org/sources/gnome-control-center/${@oe.utils.trim_version('${PV}', 1)}/gnome-control-center-${PV}.tar.xz"
 SRC_URI[sha256sum] = "6dab67eab50ec842ae55c797b180b853b8a8d3f0292cf4325a081fbb5b75ffc1"
