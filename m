Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.16623.1798394589867200251
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 10:03:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=EazL+rU5;
 spf=pass (domain: gmail.com, ip: 74.125.224.46, mailfrom: schonm@gmail.com)
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-68215b119ddso3416823d50.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 10:03:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394589; x=1798999389; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K81GZRS2nufUok3fV/dh0za4VOwH0m+gddfRoRXkO5Q=;
        b=EazL+rU5zyyBdzvZBCYjG2abvRAGphkt/7GAopBkl9v46y9NqQO6KcbxJ1q4ds2s53
         Z0sFLdYVthQAJ6PlW3AXEI8hx7efp/loFgCnLyZE/crKpNwdnnf4o9vSpjfHTrIj7/Bc
         dZxyP1KBv/Nm00zaC6jHYYYJ5QW4M5Yx7GEjG3b2EmW1bMDDIPNPsuXcuJqRLIFKWfxj
         65PrcU6fchkhRdh3Ae6NDd1kFkb414JZ8dz1jM7PrEDBCNZ/26rcWW7dlh46B2bHSSYZ
         cxDNbBO0xlurOsg+piXX6Ek4DiD0wzIC5bSKy4JJftjv1HuSzZ4Cygwz2nCpTXELLrSL
         U8Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394589; x=1798999389;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K81GZRS2nufUok3fV/dh0za4VOwH0m+gddfRoRXkO5Q=;
        b=ne82m8VZqcnPwz+Sso2YZEc5V+RQOVMkuD8X1qVTo6ptDFHaqyeMaq+atLeNYJ0Mad
         rT4D8lEmYJJzOYpTkeUKcip09ytO0hSgKrFmgSv7WdJfAPcOTXIyHB9TNplTmukUQBVH
         VEuKXYZwseMEeBgw7Zyh056v8Pfb/NRA/j+IqhvAPSo9wvs/YB464TMAdDJf8lI4Yi1X
         WLMF8O8vpTfCVGJPzbL2v3Ga232wHHaUmO9Cb31laGgD4HXvDgp/DBwfETWZMClfpoAA
         t9yl6izCNf+XlAK1SsF6d2aNprzThcONU8dTGKv5JlgU+RxBa8SV/P1kg2hVDOKoh0uM
         +jzg==
X-Gm-Message-State: AB4q+uGOvbyruwd2WI82nFRB2/kUQqt3Bgm6LetVK3+LcOXjdZ1JFNX8
	zJgZiZAzOFT/sNDNujAFrNnLZrXW/LpaVHIQdeYQ2L6nlUFLaRgGMko7s0UHFdPd
X-Gm-Gg: AZFdTZdwBOKsPCqA/hMgayuwMIUzaLOr2/1q+mFDkEBVmCcHuGee/ec6QsEdQg9pEqi
	DsHEpdId9Hn1JTPq/uwjRBR38KiEawA/ndOF+/2zZxDkLcENQNodcc01eqbqYnvO31PItuyXESu
	Hr3uWOULU3jiaj0dEs3MLeUvrnM6P5lPMXa1FnO+EQxCugiMe0dhPbDg/ogqAcPI2j8j3rCxAcz
	mK+7h+iVvdF8nX6a5TjMY/51Loid5hmaQFW8bSJmdEZ/hQCENGOuuz7cIOfYG5rkEFnCI1+FjXJ
	7FGY8Nvn4NdLjH/V1pnemE+3XKcyxP/ApjKPf2jOQ9E/EyyJ2BKf0sc3NsCtsQUeytUHo1s8Jvy
	c9UpMJY56XEY/EY6roYBSG8XGC08cVhGDhf8xF5frFUlkSjt1K0IFJS83dTtiPiwtV0PKHhCRk/
	x7pW7FoXCEhA59CVmMBFcL0Orjlu6eQctxfyrLH9eEn3AgeTdTAv3N1OFvX70WrJL56o/tJAaln
	NseFej5KejtzzYmEtSuJH4/mAn8oWGBHK2PfLYrWy8JNYUb1kdWwwnUoVHU+nMrZxVPSdQanrnq
	ETXzbqc8WgSZw+SZp04+SPHK0QSonr1xYhNJYE+P7wcubKsLVeK9pKz0j+114otoKdv41Uo+Bn+
	DmCXBXWeRAujxqYXtW6mDpJcuZ20w668k9GYArnfY2HpWq6lXbFcbAncjvZY9L/Ej6Vq22I4=
X-Received: by 2002:a05:690e:1209:b0:680:b486:e980 with SMTP id 956f58d0204a3-6820eb52172mr5253265d50.74.1798394588861;
        Sun, 27 Dec 2026 10:03:08 -0800 (PST)
Return-Path: <schonm@gmail.com>
Received: from localhost.localdomain ([67.7.74.75])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94e62f0sm11233766d50.20.2026.12.27.10.03.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:03:08 -0800 (PST)
From: Jason Schonberg <schonm@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Jason Schonberg <schonm@gmail.com>
Subject: [meta-xfce][PATCH v2] xfce4-session: upgrade 4.21.2 -> 4.21.3
Date: Sun, 27 Dec 2026 13:02:56 -0500
Message-ID: <20261227180256.32255-1-schonm@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 18:03:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135085
Content-Type: text/plain; charset="utf-8"

This release drops Wayland support for compositors other than xfwl4.
'startxfce4 --wayland', the wayland-sessions desktop file and the labwc config files are gone,
and we do not have a recipe for xfwl4.

Changelog: https://github.com/xfce-mirror/xfce4-session/releases/tag/xfce4-session-4.21.3

Signed-off-by: Jason Schonberg <schonm@gmail.com>
---
 .../{xfce4-session_4.21.2.bb => xfce4-session_4.21.3.bb}    | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)
 rename meta-xfce/recipes-xfce/xfce4-session/{xfce4-session_4.21.2.bb => xfce4-session_4.21.3.bb} (84%)

diff --git a/meta-xfce/recipes-xfce/xfce4-session/xfce4-session_4.21.2.bb b/meta-xfce/recipes-xfce/xfce4-session/xfce4-session_4.21.3.bb
similarity index 84%
rename from meta-xfce/recipes-xfce/xfce4-session/xfce4-session_4.21.2.bb
rename to meta-xfce/recipes-xfce/xfce4-session/xfce4-session_4.21.3.bb
index 6052d8a283..6c0f57e970 100644
--- a/meta-xfce/recipes-xfce/xfce4-session/xfce4-session_4.21.2.bb
+++ b/meta-xfce/recipes-xfce/xfce4-session/xfce4-session_4.21.3.bb
@@ -14,7 +14,7 @@ inherit xfce update-alternatives features_check gobject-introspection
 SRC_URI += "file://0001-meson.build-hard-code-path-to-iceauth.patch \
             file://0001-meson.build-Make-gdk-pixbuf-csource-available.patch \
 "
-SRC_URI[sha256sum] = "1809216cb1c658cba50c56b70bcdc1bd073bd357980a4dc335d442eb559bf18a"
+SRC_URI[sha256sum] = "8ef048da84c44692f7d36fb13f3205c0419f1e6f8d752e0f0b92485b76771f4d"
 
 REQUIRED_DISTRO_FEATURES = "x11"
 
@@ -28,15 +28,11 @@ ALTERNATIVE_PRIORITY_${PN} = "150"
 FILES:${PN} += " \
     ${libdir}/xfce4/*/*/*.so \
     ${libdir}/xfce4/session/*-*-* \
-    ${datadir}/wayland-sessions \
     ${datadir}/xsessions \
     ${datadir}/themes/Default/balou/* \
     ${datadir}/polkit-1 \
     ${datadir}/xdg-desktop-portal/xfce-portals.conf \
     ${datadir}/xfce4 \
-    ${datadir}/xfce4/labwc \
-    ${datadir}/xfce4/labwc/labwc-environment \
-    ${datadir}/xfce4/labwc/labwc-rc.xml \
 "
 
 RDEPENDS:${PN} = " \
-- 
2.43.0

