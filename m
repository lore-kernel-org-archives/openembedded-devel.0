Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.659.1798569923246852502
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 10:45:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=CM5Bx3dJ;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387486ad5abso12342049eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 10:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569923; x=1799174723; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SIurZRKCiC3Z09oqJ0bvPotKPQmAALM+VnY7/auQGdg=;
        b=CM5Bx3dJsNdzfhY3stb+ah3yI1yXf1IC9gldaFWTwttTRwV+BGiorpvk/ycX9Dbufq
         U3BrywkwAhN7jcmOwylD0LBql0OnfLkTqfGKfevBZLuoeHbqdrUkmZSRXH9hCH8figRO
         zdcrWKpu7o0ri7JhVgMiyyTswNFIVewraja2xBoo0sR1lDwdnNNwo3YGiBbttjjoIFrj
         UWseqncqhB19XYnV14qQnDUtx76jYTYxUbzGRcuXw9Hq5vlene4XjMEtBz6FpzCDS2X7
         I1RvzCHVyzxCmuTDHw5eYY6/sn4ShMdu3TLYUH7WxugJV6pfL0okZWzozp7icGskdOuW
         EisQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569923; x=1799174723;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SIurZRKCiC3Z09oqJ0bvPotKPQmAALM+VnY7/auQGdg=;
        b=Apl1prKIO7ibaZMo9dIMvuJ3ViqfHGh1ied9oCtdr5wVy73/4v2lCOcMLWfkPeO4jQ
         0yO+bs4Pmt8xaWt/kTC45k85qTOJXhGfKh1XPJkSfsUFEw6S5iahzUYmFRKWphfyJO8r
         rUMEVApJr4sY9PMQ6iLOrpd9BQB4gNMKsf/nxJYhzfbrUCNgRSHJ62CU5e3OWqc4Gjl3
         QWzI9vXbvGcHLWhD73zDMnd60ZJ3gSo/g+wO1w8vcYB9xUwRZ4DTobpnKM0M9L2OTx/w
         wapN0ZSZ8TazPNiS4F9YjU1sQdWWkmTYr7X8TJJhTNlE0Y+5vILsv+zG5W+X19XKNvj/
         JoJw==
X-Gm-Message-State: AB4q+uHVU7nILZGRffmHTsuZlROvQT9JYgPwSExyMjzMebCIlPTN4Xmn
	GKZ06gVOAYPIF73kclnl+TrRxIILn/5/pA8E6BzRB8IL3Vb8qGUomZltYgf23Jxk3Lc=
X-Gm-Gg: AZFdTZcq+OKAOGlv5VlkwFRdOiHnFj9foZtaCDkKNEqetMp4Xiq1SJwKQgbaWdLxpl6
	hpPxEetFif5lD2j0tW6x9nYhPucntbP3jkIhZQjtXRt1gP9dL2Slotrdd0QHfT0mShxSEJIBGh3
	SfikdXqgAHAbgNZDe71PNuMc/uz6JXhrruvEVjsU6SJ5emHFUplpuLZ7vTFII9NExu3mefxPMl3
	mnAoKzGLE2UFQpYg+XsK/a1lcKQvbXGtfLm9vURX6wFBqILo3eHvNEzwkvJjwALG+qmgcADhRwg
	me++4hRfDAqKK3iOPetNSJQfPxqDeWZJk7xHgTF5/XJrO5jLDL4H5Pt7rmIGcRgdfMMQkGZRr/h
	kZpsnAAZildxYYu0/AqUCwfyxPvqnUFGp7v/M1qPWRO4aaag40pP4+I1CyH3eNf4iFRBg95djNM
	bst2Roo/HxaCbi2o4MqMPJLQBS6AQ18StM1S0kKT9TCT+YyG/AKvl4HOqQOFVg47VMyXCCvZbC+
	YU2OaoZzoJjcv9G4mFuxKcxVAwLvUMeKnaGDWSrmQLgjgq8een+pbkgd2y8R4QrXXsVYx0kqTvd
	DygHsrKmZ9zOTyfd3Fe7hVm59tv2aH0Y8BqYPzYJb+ayDVhrxR2pNuuu40rwvSMl4J2+1NArx9/
	f0dk2ckgxx2drXVDiTXodChK1zU74t6pU8lb2PcLsIhyn8D1B1TSXZ3MPX2jhGQPFYiDSVPg77I
	g+0Qq+qKjBKf606vZAXdfp0vh07hUcJ3P0QavpmIcTtv7gLkLyp29TZfgamlJMLAmgXfvd1fYON
	YHU+HDf9dzcQSzGDtUuIIcUUYBF90j+YJ6T0Je77uqQdn5LUtdKyNRxJ3tkZTTbYkQ6z4bzEi0t
	KCDa66j420wjIa+W8w==
X-Received: by 2002:a05:7300:6902:b0:38a:4b1b:1b3 with SMTP id 5a478bee46e88-38b278334a5mr36516918eec.20.1798569922509;
        Tue, 29 Dec 2026 10:45:22 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm65390835eec.12.2026.12.29.10.45.21
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:45:22 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-xfce][PATCH] libxfce4ui: Upgrade 4.21.11 -> 4.21.12
Date: Tue, 29 Dec 2026 10:45:20 -0800
Message-ID: <20261229184520.3644352-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:45:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135152
Content-Type: text/plain; charset="utf-8"

Adds a new API for global shortcuts (XfceShortcutsManager) with portal and
xx-hotkey-v1 backends, and a test application for it.

libxkbcommon is a new dependency.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{libxfce4ui_4.21.11.bb => libxfce4ui_4.21.12.bb}          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-xfce/recipes-xfce/libxfce4ui/{libxfce4ui_4.21.11.bb => libxfce4ui_4.21.12.bb} (89%)

diff --git a/meta-xfce/recipes-xfce/libxfce4ui/libxfce4ui_4.21.11.bb b/meta-xfce/recipes-xfce/libxfce4ui/libxfce4ui_4.21.12.bb
similarity index 89%
rename from meta-xfce/recipes-xfce/libxfce4ui/libxfce4ui_4.21.11.bb
rename to meta-xfce/recipes-xfce/libxfce4ui/libxfce4ui_4.21.12.bb
index cbe6b325b7..ce9a40b1a6 100644
--- a/meta-xfce/recipes-xfce/libxfce4ui/libxfce4ui_4.21.11.bb
+++ b/meta-xfce/recipes-xfce/libxfce4ui/libxfce4ui_4.21.12.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://docs.xfce.org/xfce/libxfce4ui/start"
 SECTION = "x11/libs"
 LICENSE = "LGPL-2.0-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=4cf66a4984120007c9881cc871cf49db"
-DEPENDS = "intltool-native perl-native glib-2.0-native gtk+3 libxfce4util xfce4-dev-tools xfconf gdk-pixbuf"
+DEPENDS = "intltool-native perl-native glib-2.0-native gtk+3 libxfce4util xfce4-dev-tools xfconf gdk-pixbuf libxkbcommon"
 
 XFCE_COMPRESS_TYPE = "xz"
 XFCEBASEBUILDCLASS = "meson"
@@ -20,7 +20,7 @@ REQUIRED_DISTRO_FEATURES = "${@bb.utils.contains('DISTRO_FEATURES', 'x11','openg
 
 # TODO: Check if 0001-... can go
 SRC_URI += " file://0001-libxfce4kbd-private-xfce4-keyboard-shortcuts.xml-fix.patch"
-SRC_URI[sha256sum] = "5840905d6d6ac08ea0b9f9150278ac909cef9491893636e4c3add4f16f83af7b"
+SRC_URI[sha256sum] = "c9de8a33d336208f565225a67b19ce1d6bfa53acfd37bf3e054a6db402fb097c"
 
 EXTRA_OEMESON = "-Dvala=disabled -Dvendor-info=${DISTRO}"
 
