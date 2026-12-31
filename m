Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34381.1798721602607504080
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:53:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=WsQFOA0R;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38d03109f4cso414237eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 04:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721602; x=1799326402; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hKsAunu7vmC4YKuEtRsY79b5p2xLFhc/U0SMdSnomQU=;
        b=WsQFOA0R793esksgpP1L2T7FcnW3xMfkFW+byqHQlzvUORaKEv9i9aaGzKmAAhpPUp
         sfaWDuOE6SEnezKWxx0lTI3Ea/SR7y64sbBpuY97ZIF5El4/N+VIMXXcQdO1oDmfh16T
         8UmEPE3WPRGSlT1uSwzvknnYG8wW5df6+PzS059UA6DevMJBrsYwURLfwRr06kyDQGl9
         Geu8krQ4NkhI5R8sPt4scATPAQMcBPSU1gyONGtM4QE0fn9UztOd1mwW4Xy3plVQo9I0
         OiDv79G0mkf4YodUdrJg5QnAJ3jJQ7g3fkCjEizjg6QlnA65OWUh1PZAtvRKPY8/o6c3
         C1pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721602; x=1799326402;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hKsAunu7vmC4YKuEtRsY79b5p2xLFhc/U0SMdSnomQU=;
        b=jQk6J9F3xSleeU/8wjpImPhbEegWinXKle6P3DjyIBEm7IMDgbSoxU3MgZ7EqRzApm
         AtLU2pa+9wS7wHFEt17gEUb/JwNfRQdrBkohNmo3WGrfqbdaS+1Az6Hwr2pfYtyAhKAZ
         Csuehk8WgW6aUCJv3+smglAF9qyAA9FyrT6/pI4dAyIyWI2k/mbrn/l4soaKYONJ1c4o
         nJPByK4gPhX6aywdRncDIuKV7iCy5QkB+2EMNjOWmXq29k3mMeNCwomN5AEs0n3YJiuV
         PQudHmIQq9UeOlPTGfr/YKM/Ka1sizfdMcirtxrD9pb7Jbn1TCRMYvCwmusG36QFcDMn
         emhw==
X-Gm-Message-State: AB4q+uE0d7EQTwrfCVj0jnND0DGXsXrc+0uKsXdla+MZarXGJShsYF5+
	VO2ah1FKlJSYTopoLfIjDPJur+Txuqs4g/xjY+h0P45ExBXHwn2y5xjzkH6p8AMP58A=
X-Gm-Gg: AZFdTZfB6B8DctLIxaPp26Ov5RxfCA4yoedFBbcsOu9dv6h28K0NdH6gh0DUVoqMvad
	ix4SiBMZZSf1rj+hd9UtziZHcyUsHvUBHg/0StzQafbCB2ERt1gxEMgH9SYpoHisyRD89jNm90n
	N7/bfH4OdS58pwQr198c+hD4DjHDEfVv60EfGSCuxJ1g+nRd7k3h9xGZKhUcNuRmAabtQqruKEC
	fWA7vYXy1v/z8B0GEGU6duXHDxpZlaJci/utDcxi9zEDFtUBcLfL/3dVTIaWMaHSHb0/aXi9i28
	4EABHdNliucBomK6BLkk9UFcy13L4t7Ak85lt3mnBiyPFFhcG6WGJVlPr7npSTKp7apE1KIrzXL
	5YT1Ok8NzWLGi8B75OAso/1+ywmoIvu7aURPrRH9Mum8QcMzswzH20i+Jy/7GXVpCm1dzLGA7XX
	nrzGEAWfvXCs2qIo8ThbBDo2NBcatgwpNPd5oIyeFQeyop2lhS9xpAtmdHsuBf1l/f+fuHOVIxs
	HhFId9YMI6YaO09Thst5mph9mUDAkIjB/pF28IdWBPOkZiEYAP31iFwzFp9hD5TOWMOvBRyv+2K
	jtIVVlwV/UZaN7g4x3+Xjs2yY5sMwgYI4J3dEJ+yYRmrZS8Qh9bNLMIfHpFMv6QnXKdYUCi3lzC
	4Tnu9qIUbMsp/Vxvc7gXT0+doEhjubwc6i6gsWFYs/tGKHCfQmMbYUQAFfCiKMwLSHDi+Niztei
	T3udgEQW5Lggb14S3pRIZBwnQWxVoV5zstLQ9UOTb/dZ73ee2FPaH80c7Zg91aj/Rgx+OMSsnpd
	2t3VQG6c5yE/XmI+z8JJ4QJqYq7cISmONasLMn9ACLC4+QyY8oJ/vfyrH7moAWJaL6bVul2SpOQ
	vNNtS+Sai6XatxiNKtyR68HLPZs=
X-Received: by 2002:a05:7300:80d6:b0:386:8d2:929b with SMTP id 5a478bee46e88-38b1fc8a879mr40067067eec.23.1798721601883;
        Thu, 31 Dec 2026 04:53:21 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm93820500eec.3.2026.12.31.04.53.21
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:53:21 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-gnome][PATCH] convey: Upgrade 51.0 -> 51.1
Date: Thu, 31 Dec 2026 04:53:20 -0800
Message-ID: <20261231125320.167789-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:53:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135207
Content-Type: text/plain; charset="utf-8"

Notable changes:

- Asks before attaching files named by a mailto: link (CVE-2026-13324 in
  Geary, from which Convey is derived).
- Fixes a use after free when the monospace font changes, conversation
  web views that were never freed, lost and duplicate drafts, and mail
  stuck in the outbox.
- Emails fit the width of the viewer and can be zoomed. Accounts from
  GNOME Online Accounts can be added within Convey, which now needs the
  goa-backend library, enabled by default in gnome-online-accounts.

Refresh the build paths patch, and limit the upstream version check to
release tags.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../0001-meson-do-not-store-build-paths-in-the-binary.patch   | 4 ++--
 .../convey/{convey_51.0.bb => convey_51.1.bb}                 | 3 ++-
 2 files changed, 4 insertions(+), 3 deletions(-)
 rename meta-gnome/recipes-connectivity/convey/{convey_51.0.bb => convey_51.1.bb} (93%)

diff --git a/meta-gnome/recipes-connectivity/convey/convey/0001-meson-do-not-store-build-paths-in-the-binary.patch b/meta-gnome/recipes-connectivity/convey/convey/0001-meson-do-not-store-build-paths-in-the-binary.patch
index 91e21fd0ec..c7a9e0d2d6 100644
--- a/meta-gnome/recipes-connectivity/convey/convey/0001-meson-do-not-store-build-paths-in-the-binary.patch
+++ b/meta-gnome/recipes-connectivity/convey/convey/0001-meson-do-not-store-build-paths-in-the-binary.patch
@@ -15,13 +15,13 @@ Upstream-Status: Inappropriate [oe-specific]
  1 file changed, 3 insertions(+), 3 deletions(-)
 
 diff --git a/src/meson.build b/src/meson.build
-index 87690ada..ce722126 100644
+index df9cc566..61bb70b3 100644
 --- a/src/meson.build
 +++ b/src/meson.build
 @@ -4,8 +4,8 @@ conf = configuration_data()
  conf.set_quoted('GETTEXT_PACKAGE', meson.project_name())
  conf.set_quoted('G_LOG_DOMAIN', meson.project_name())
- conf.set_quoted('APP_ID', convey_id)
+ conf.set('APP_ID', '(g_getenv("FLATPAK_ID") ?: "@0@")'.format(convey_id))
 -conf.set_quoted('BUILD_ROOT_DIR', meson.project_build_root())
 -conf.set_quoted('GSETTINGS_DIR', meson.project_build_root() / 'desktop')
 +conf.set_quoted('BUILD_ROOT_DIR', '/usr/src')
diff --git a/meta-gnome/recipes-connectivity/convey/convey_51.0.bb b/meta-gnome/recipes-connectivity/convey/convey_51.1.bb
similarity index 93%
rename from meta-gnome/recipes-connectivity/convey/convey_51.0.bb
rename to meta-gnome/recipes-connectivity/convey/convey_51.1.bb
index 0722116b7b..fb9a1bc45f 100644
--- a/meta-gnome/recipes-connectivity/convey/convey_51.0.bb
+++ b/meta-gnome/recipes-connectivity/convey/convey_51.1.bb
@@ -37,7 +37,8 @@ SRC_URI = " \
     file://0002-meson-do-not-check-for-the-iso-xml-files-and-the-C.u.patch \
     file://0003-vala-unit-look-up-g-ir-compiler-with-find_program.patch \
 "
-SRCREV = "d24c1da859fc9cc2cfb19872b1d8e972d4dc1a20"
+SRCREV = "b4991213f5f320d0d8a14bd19b0b16bb6053fc0f"
+UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d+(\.\d+)+)$"
 
 REQUIRED_DISTRO_FEATURES = "gobject-introspection-data opengl"
 
