Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17946.1797503758495479497
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:35:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=GmplwXCG;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38431138772so665010eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503758; x=1798108558; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tWSqxiU6aOzbQrmrIot0yl0REfBN9d6j4ALeBkyON1U=;
        b=GmplwXCGrKLaxVxe/CLM1wIyC7NOrr+OwASo0xtXRMO764nTF9N/ldWQWlYujx+saa
         0Q2yHGBPI8V8wz+EmlzrHLaH+KADuaIYy0cSZfFmPLVi7Fc5xOxXmL6bApHWghZrIvpw
         bUskCatnD0uuEzNa4Wr9GrRcsI1/jC5rp8/i3H0SaWStclSv1PFMF+zKbqQLdXRFGnH5
         SSIzX7SUmqQnjg7NDrdXO/ujNssmILUdi9RLH988cMJrZvAzVlL97HiWuBAZiaMO7yQ6
         qAbrXCBdcaUkBoVh/cABHZVi3OkRnkw5tbvd4siNIRY5C6gCGWthyEl6MXv75UtZhQE0
         DQoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503758; x=1798108558;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tWSqxiU6aOzbQrmrIot0yl0REfBN9d6j4ALeBkyON1U=;
        b=OjqZV7A4kVwJP6SjFWgFgrjma32s+9C1pL6O/IbaF3mrMqlZkq+1lcfuraKbVK115W
         XuNj34cA3x8wQ5MrBGCtsgpo8rEeztXG5xz778GQFvBk+U3gTqzcIHAhVFJofI8+FY0P
         qr9QY7CuLHTJ0QscW0c38/NsySrlxiQGTKWNNXA8kGKLy+DbHisfkWIiYGFE2rDbZWZE
         zbb5n2H2JzVDSLKFTyrpMqsnNlQ7YptmOoIb+pP4f5z0jRUJU55noM44LWWtIcVvGupW
         jItet5z61aXgQEA9TcXW7CLW2ZbNRlZmexLO6/R939LhRpS7PaoavnUV/+MQ6gVVOqII
         SSQA==
X-Gm-Message-State: AB4q+uGzpcviohrHInCLAhuSvg6CZANE7dQSqo1QeTyUGJNBjAAitDK2
	hlo4Ga2him22jqpAlrk4pCGly3ncs5szSN0IsuiqtdvLVFyc6k+gDfce5b2gXEUoHVo=
X-Gm-Gg: AZFdTZfn+Vg+P7CQwU02ngc9VVunpxNvFWS78m8P5sknLRGyxTpvk41PcbXOBExLV0n
	0oWFQe3Dm5Icm/0u7ftIRsJ5oPLxuexFVtp4bVAbw+mnIysDk7kPOG1vhGhgLdywrd1hnJO9hIJ
	LHFEqFDelNcBMfY4LeiKA7dQDMhnuiEF6lArNa59WloeCw4VkXL634sqm/OKzz7KUow9uioUD5r
	2UM0jSENWGCtZFC0doa/RtADK1HvEguDf75fVdmPE8r/eIl8aJHm0yZAwOaqPjBr3nFnXz3BJ/N
	USwj+OGsEUxsWKoFpVHuvrf4XY/uLaf9I/f1WKELgIc/EgYgYAaNNgmgHtUuaZ0Bnt+31AucRyP
	FrnFdVwPq1D4w17vioeuLZDdvxLksUQpVSio9YngqrpKvX7RizG9cuZ7dGnKYLSvvJnI6IdDXfi
	tvwvL8FhdBZyEAvBsfULBjpQWuEvr9KR7gSqJKDhmxF8Vp7zND9iBEH1zeQghhf7bRF6RYNSPps
	V5BZc0nEafnFNzNVAo3LPmsZW10ntTM5JFXaOtodpj93NvRyqQM6AGs9ryq2jg+6t29UCQfVHqJ
	YumAJ7/CgK1P4jqL1OqaC6q1W7e2cG45lu+AmCJ5L/A+abKBrGJQUZpcSxueSKAaQgIPsURPrTa
	99QHmVfuxIS2tNQ2SE/wFOnu4XpFSMfnxbEgqqFmByDgp4gJmUPl7VYX2LU5839vGx2JZrv8/dx
	Cg6usGiuVR/5SPPItIjyZMJRaUIcqjeN8YS/oNHuy+llR3ZFsx7So9e/QuSGAqBA2IjJ4Mywrb3
	/RdLvt/bBo7sEhi1YvUC2LvllVYJGs2Qz6NubtWoOrdy9b9GMU7GfFBduOAzWGruvFU9Fkd+DXP
	vMQdDAwXqyTkzP2WyjJFIODV4e+XGDXXzoGLwfZ4wA+VWKk=
X-Received: by 2002:a05:7300:2202:b0:389:f691:d3f4 with SMTP id 5a478bee46e88-38a725d1869mr1808463eec.15.1797503757749;
        Thu, 17 Dec 2026 02:35:57 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a684182a8sm6008358eec.25.2026.12.17.02.35.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:35:57 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 13/21] lvgl: Upgrade 9.6.0 -> 9.6.1
Date: Thu, 17 Dec 2026 02:35:31 -0800
Message-ID: <20261217103539.603366-14-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
References: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134556
Content-Type: text/plain; charset="utf-8"

Bug fix release on the v9.6 branch: software renderer fixes (int32
overflow in image transform, source pixel step in I1/L8/AL88 blending,
missing swap for opaque L8 in RGB565_SWAPPED), dave2d, DMA2D and LTDC
driver fixes, dropdown/roller index checks and an SVG dash array leak.

Fetch by tag=v${PV} instead of a hardcoded tag and add
UPSTREAM_CHECK_GITTAGREGEX for the release tags.

Drop 0001-build-cmake-generate-proper-.so-links-when-installin.patch,
backported upstream as 8df3de9c in this release.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...rate-proper-.so-links-when-installin.patch | 71 -------------------
 .../lvgl/{lvgl_9.6.0.bb => lvgl_9.6.1.bb}     |  7 +-
 2 files changed, 3 insertions(+), 75 deletions(-)
 delete mode 100644 meta-oe/recipes-graphics/lvgl/files/0001-build-cmake-generate-proper-.so-links-when-installin.patch
 rename meta-oe/recipes-graphics/lvgl/{lvgl_9.6.0.bb => lvgl_9.6.1.bb} (74%)

diff --git a/meta-oe/recipes-graphics/lvgl/files/0001-build-cmake-generate-proper-.so-links-when-installin.patch b/meta-oe/recipes-graphics/lvgl/files/0001-build-cmake-generate-proper-.so-links-when-installin.patch
deleted file mode 100644
index 07e6557cb7..0000000000
--- a/meta-oe/recipes-graphics/lvgl/files/0001-build-cmake-generate-proper-.so-links-when-installin.patch
+++ /dev/null
@@ -1,71 +0,0 @@
-From a9841c03f4670d1b0373cb869573740df92cd1cf Mon Sep 17 00:00:00 2001
-From: Thorsten Schmelzer <t.schmelzer@phytec.de>
-Date: Tue, 6 Oct 2026 11:58:15 +0200
-Subject: [PATCH] build(cmake): generate proper .so links when installing
- shared library
-
-Commit 789d453 removed the set_target_properties sections for the
-library installations. That results in only the plain liblvgl.so being
-installed in the install location, when building a shared library.
-Other package and build systems (like yocto), however expect to have a
-proper versioned library and links like this:
-liblvgl.so -> liblvgl.so.9
-liblvgl.so.9 -> liblvgl.so.9.6.0
-liblvgl.so.9.6.0
-
-Fix this by setting VERSION and SOVERSION in set_target_properties
-for lvgl, lvgl_demos and lvgl_examples library targets.
-
-Upstream-Status: Backport [8df3de9c4c5e45ad7b0fef5adc2fa6eaa5d21579]
-
-Signed-off-by: Thorsten Schmelzer <t.schmelzer@phytec.de>
----
- env_support/cmake/install.cmake | 21 +++++++++++++++++++++
- 1 file changed, 21 insertions(+)
-
-diff --git a/env_support/cmake/install.cmake b/env_support/cmake/install.cmake
-index cb647af9ea9b..93a0272f81c8 100644
---- a/env_support/cmake/install.cmake
-+++ b/env_support/cmake/install.cmake
-@@ -91,6 +91,13 @@ install(
-     DESTINATION "${CMAKE_INSTALL_LIBDIR}/cmake/lvgl"
- )
- 
-+set_target_properties(
-+    lvgl
-+    PROPERTIES OUTPUT_NAME lvgl
-+    VERSION ${LVGL_VERSION}
-+    SOVERSION ${LVGL_SOVERSION}
-+)
-+
- install(TARGETS lvgl
-     EXPORT lvglTargets
-     ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
-@@ -132,6 +139,13 @@ if(CONFIG_LV_BUILD_DEMOS)
-         FILES_MATCHING PATTERN "*.h"
-     )
- 
-+    set_target_properties(
-+        lvgl_demos
-+        PROPERTIES OUTPUT_NAME lvgl_demos
-+        VERSION ${LVGL_VERSION}
-+        SOVERSION ${LVGL_SOVERSION}
-+    )
-+
-     # Demo library target (if you build one)
-     install(TARGETS lvgl_demos
- 	EXPORT lvglDemosTargets
-@@ -155,6 +169,13 @@ if(CONFIG_LV_BUILD_EXAMPLES)
-         FILES_MATCHING PATTERN "*.h"
-     )
- 
-+    set_target_properties(
-+        lvgl_examples
-+        PROPERTIES OUTPUT_NAME lvgl_examples
-+        VERSION ${LVGL_VERSION}
-+        SOVERSION ${LVGL_SOVERSION}
-+    )
-+
-     install(TARGETS lvgl_examples
- 	EXPORT lvglExamplesTargets
-         ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
diff --git a/meta-oe/recipes-graphics/lvgl/lvgl_9.6.0.bb b/meta-oe/recipes-graphics/lvgl/lvgl_9.6.1.bb
similarity index 74%
rename from meta-oe/recipes-graphics/lvgl/lvgl_9.6.0.bb
rename to meta-oe/recipes-graphics/lvgl/lvgl_9.6.1.bb
index 260ea094e6..f7876a55d6 100644
--- a/meta-oe/recipes-graphics/lvgl/lvgl_9.6.0.bb
+++ b/meta-oe/recipes-graphics/lvgl/lvgl_9.6.1.bb
@@ -9,11 +9,10 @@ HOMEPAGE = "https://lvgl.io/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENCE.txt;md5=4570b6241b4fced1d1d18eb691a0e083"
 
-SRC_URI = "git://github.com/lvgl/lvgl;protocol=https;branch=release/v9.6;tag=v9.6.0 \
-           file://0001-build-cmake-generate-proper-.so-links-when-installin.patch \
-           "
+SRC_URI = "git://github.com/lvgl/lvgl;protocol=https;branch=release/v9.6;tag=v${PV}"
 
-SRCREV = "80ca777e37a2b176770726a02e07a6fb79ef0b39"
+SRCREV = "a57f5f6880774798fed780267f0c7f7ed28e4973"
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 inherit cmake pkgconfig
 
