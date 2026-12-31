Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.33512.1798716381757023080
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 03:26:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=O9LPzIAQ;
 spf=pass (domain: gmail.com, ip: 209.85.210.179, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso5007269b3a.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 03:26:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798716381; x=1799321181; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BpAJXZKEKIfiVjKD7tXIn3ZC8DGcrAh9/2G0lP744yg=;
        b=O9LPzIAQWR8tHRwkiuqnC7yCuTD8SjrqXrH5FmbQB//XP2O6Q9QHOCRsA65jWZYZG8
         E3khRReu2ooAhtEYtmwXHwdRWAW6U7FU3MC/n8lXGbeChp6v0sgijXuKjy1dRgYpr22o
         JdK/682B0eeVOw1FTMTK7Nci65Qu/6/fow4F9qsATWjc6EMGsnZlDAwMpiGCf25XaaeA
         PvGtwpac2cFKKD6oTEj7lUjBxI0faw1WQ7Kuio1GMZxEqk+hjEfvWdln8dj3YW2v2iX3
         cTrUfjLaA2xnY2xueCYXd3pxwnIje0tXDzgTI9iNOJVHW5a2+T85h69nR+hL+RRpDcJe
         Ab4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798716381; x=1799321181;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BpAJXZKEKIfiVjKD7tXIn3ZC8DGcrAh9/2G0lP744yg=;
        b=M12ZEsVIB3B7ruBdLDu9mCx0FW8RF1mUbB13HsglgPWJKCaiEVOzgFwjglL60QZzzv
         +bDatP2tWx/wT0nbjapmL1LuaFGO/bPaoBjNeeeIymt5U/Hc7SXkgOozn0tvyfrrrBso
         9aSBIuywBEjIACgRdGPvXaK2g4HytxhEqH50Px4dzl1yN8QnnSjuIKuNx5X2TZohgJkf
         8UL2eEfw9pF8leyeCQiTk3AT+6J8DwkwKo1Nhe6ZwVLxLI8hKqUuomrZ1FehOxKIl35C
         dGBTzlL0DyVyw2aYbazZhieaV1JQC9aeQeriKzM0ax1upFnXzQOdFASEhabL8vbFM3lq
         Rmgg==
X-Gm-Message-State: AB4q+uFafKL3jVn5+97aHx/e2mWIdoVMEd0ZrGeGZ1qRY7cVB3l8Tb7K
	bIpY9pC4aC2O8xQXqU/9vrqOMqBl8orHO8MS2kcCFuvfjZwYmsnLTDTM8nKqow==
X-Gm-Gg: AZFdTZdS6+m1qE7W8QqWJuOm6bUiRaKcy5Bybbp5AiZWG+0OHhG6mIAiRQoBzF18tDF
	1ODbvBsopkp/OP1cpGRAojhToLzvS4lSEqLZt7q6mlim6fhA+GjX/MrTcEDgjmn+DO/4lv6iuG8
	ty4pr18j05wl7aRgcnaq8chSGVc7ro3HYsNSZ38cGuEeWrLxqylW/cPXz/fewekt0yCNO6QJbsz
	2wmHk/f6kxJuOH0SXv++s2TcS93DR88EX1PyT46OrnrsCJLZ2x8I5Ii1/UTuLbKH/lnrz1wdvTn
	SUYjMlq3MG6aRHxPT95Bi/zBgHPvI/b/nyhh2cpeMF9VEoETEZXW1XBFx5ZJEYVZSxhlgMcoXWS
	xedDXA1Uj1C92y+rlJxF/zpfupXhwXzuGOVB7Jhwt2tMeC8eizla1XfKkANZdnBdsRwgmEBpm3I
	PlmimGVmUvBNB5/AZ0wLWmEL/bC/1CQjEdK+Pr8yJFCjnEkqGrOWU4GOdI/DzZgphhPqCeAZpIx
	qWbPMTukGT5nd7LSNfGBpbhCSz1u3UhYvWTLDP+0SotROd7TEMOGTHryKh1GFHTMM2ThdGVjR8m
	focLF5wbKeoCQPQt1NXtkXT9W7L8pxJVzcecB6O7ZmnVB0hRsok+cnTIvrYsiAxjXduKzx0OXMi
	eR/0OTouKZ1fgmSmIO9TojwF4PoCKBg9bFkZjo/YRqfT6
X-Received: by 2002:a05:6a00:3027:b0:8f0:577a:793d with SMTP id d2e1a72fcca58-8f26fc48241mr18567459b3a.35.1798716381116;
        Thu, 31 Dec 2026 03:26:21 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628eef4sm26690454b3a.46.2026.12.31.03.26.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 03:26:20 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][PATCH v2] remmina: upgrade 1.4.43 -> 1.4.44
Date: Fri,  1 Jan 2027 00:26:04 +1300
Message-ID: <20261231112604.2420346-2-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231112604.2420346-1-ankur.tyagi85@gmail.com>
References: <20261231112604.2420346-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 11:26:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135203
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Backport patch to fix build without wayland.

Changelog:
https://gitlab.com/Remmina/Remmina/-/blob/v1.4.44/CHANGELOG.md?ref_type=tags

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../remmina/0001-Fix-build-on-macOS.patch     | 32 +++++++++++++++++++
 .../{remmina_1.4.43.bb => remmina_1.4.44.bb}  |  6 ++--
 2 files changed, 36 insertions(+), 2 deletions(-)
 create mode 100644 meta-oe/recipes-support/remmina/remmina/0001-Fix-build-on-macOS.patch
 rename meta-oe/recipes-support/remmina/{remmina_1.4.43.bb => remmina_1.4.44.bb} (91%)

diff --git a/meta-oe/recipes-support/remmina/remmina/0001-Fix-build-on-macOS.patch b/meta-oe/recipes-support/remmina/remmina/0001-Fix-build-on-macOS.patch
new file mode 100644
index 0000000000..39f7ab761b
--- /dev/null
+++ b/meta-oe/recipes-support/remmina/remmina/0001-Fix-build-on-macOS.patch
@@ -0,0 +1,32 @@
+From 0fd0144491eeb9f4f72b45322c758cb95e20feb5 Mon Sep 17 00:00:00 2001
+From: Michael Hoang <enzime@users.noreply.github.com>
+Date: Sat, 21 Nov 2026 20:31:18 +1100
+Subject: [PATCH] Fix build on macOS
+
+af740ab5f added IS_WAYLAND() without the GDK_WINDOWING_WAYLAND guard
+that 138531f34 added to the other GDK_IS_WAYLAND_DISPLAY() callers.
+
+(cherry picked from commit 06e622c7dcfcbc97b598f042181cb033c3023e78)
+
+Upstream-Status: Backport [https://gitlab.com/Remmina/Remmina/-/commit/06e622c7dcfcbc97b598f042181cb033c3023e78]
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
+---
+ src/rcw.c | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/src/rcw.c b/src/rcw.c
+index 924486ae4..086de969f 100644
+--- a/src/rcw.c
++++ b/src/rcw.c
+@@ -85,7 +85,11 @@ G_DEFINE_TYPE(RemminaConnectionWindow, rcw, GTK_TYPE_WINDOW)
+ 
+ #define MOTION_TIME 100
+ 
++#ifdef GDK_WINDOWING_WAYLAND
+ #define IS_WAYLAND(widget) (GDK_IS_WAYLAND_DISPLAY(gtk_widget_get_display(GTK_WIDGET(widget))))
++#else
++#define IS_WAYLAND(widget) FALSE
++#endif
+ 
+ /* default timeout used to hide the floating toolbar when switching profile */
+ #define TB_HIDE_TIME_TIME 1500
diff --git a/meta-oe/recipes-support/remmina/remmina_1.4.43.bb b/meta-oe/recipes-support/remmina/remmina_1.4.44.bb
similarity index 91%
rename from meta-oe/recipes-support/remmina/remmina_1.4.43.bb
rename to meta-oe/recipes-support/remmina/remmina_1.4.44.bb
index ab48dd7c89..bf21f1765a 100644
--- a/meta-oe/recipes-support/remmina/remmina_1.4.43.bb
+++ b/meta-oe/recipes-support/remmina/remmina_1.4.44.bb
@@ -26,8 +26,10 @@ DEPENDS = " \
 DEPENDS:append:libc-musl = " libexecinfo"
 LDFLAGS:append:libc-musl = " -lexecinfo"
 
-SRCREV = "7be0cf2348d149c6bf5bd882fe91d3bec7d6aebb"
-SRC_URI = "git://gitlab.com/Remmina/Remmina;protocol=https;branch=master;tag=v${PV}"
+SRCREV = "03bb026b5fa1646115d1775367ccbfa27ae598cf"
+SRC_URI = "git://gitlab.com/Remmina/Remmina;protocol=https;branch=master;tag=v${PV} \
+           file://0001-Fix-build-on-macOS.patch \
+"
 
 inherit cmake features_check mime mime-xdg gtk-icon-cache pkgconfig
 REQUIRED_DISTRO_FEATURES = "x11"
