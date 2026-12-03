Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9381.1796284315363637653
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:51:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=mvvzRzYW;
 spf=pass (domain: gmail.com, ip: 209.85.215.180, mailfrom: raj.khem@gmail.com)
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cdd9d0c9bbdso7951633a12.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:51:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284315; x=1796889115; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xel0t3vr3hpG28NmZ22Qzfp4fukUoWYnSJySlIB+NtY=;
        b=mvvzRzYW45Zlvy3ZNd+/TkGq1J+8r6kRFnJbmNLEo62mHb8gcuGUoz2FC4IXOGcJdp
         7Vvu7QEVfWAK7pT0rtjSft7YkB68tcs49IGQqRVxazPF0pyJW3JwZaNmE7NgKJc5AeRv
         4fKDZQDW40EyrwH7aCbpQYAGBxzWIx1NWyy9YFLFplNED8BtIQptHsinPuahONe+PgwP
         fTO8habxa5GxMOuw3poXNyAam1sCUUvH/ThMlYcV/Kui0Iddij5//A8V9UHfi7TyLwTt
         a9HVdzWnv3oMJxENy1BzP9vAdikUwUHUCBXU628fXVzeUv/0BmpGg579mpcfhSdNkcCe
         rjvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284315; x=1796889115;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xel0t3vr3hpG28NmZ22Qzfp4fukUoWYnSJySlIB+NtY=;
        b=aKSFcQ84cxa/UQHWCrxTHpTCotFM2FjpBBNaFz6xWkBAQVWklWPTIpd6N04Yo24sAu
         Owq4HRNGmoEefZgR/tZZTCEVep903uXimzNVOeA35VsUZdRRi23pCzkOh2AqRaI/rIih
         0j9iPYWRdoN2noCTjPn5500mHk5InwNdCMsXtk234rQKq28auPWPv5Jk4jPQojhf0U8F
         ugHaOb2PrCD56UNEAWUEke0yJmoDr6UExoFiha83q/NSunMXEnOq3TIB/PE6l1ZSLGdK
         3WUciZUBgTjVu4vbMDvp16/U4FG3ilRot9uZSpQC42R45i7Dl7Y2uLIZuFybx/CaV8j2
         WfgA==
X-Gm-Message-State: APuU4Z/Brs3XHbzGBVQSs7h1OD9ZWQD3gfmOdnNlbtmLU8evNaOh4uIn
	7gsAHqwgCs1sjHgHDxCbStFru3KmxCd2q3NLByWvFUwJR2gOP7neuQ5B+A2hdV2B
X-Gm-Gg: AZFdTZczPvBAxyNfTeyelXPY6ZP5UrwcqhTLYg7B3UNARbZBqKC1ayg6H5q9sO2SrrM
	fR9GHRZgAMOwkYc9pzwppo+rPpqR4GqRbA7OzsHznA4GvigVItdKiCwahveZsq9YwHJm9cgR0KW
	8UzAHDGfQ5IabgLS2/uFSj+nOcqtLwUX8Abgj52LkSR8tcXCr5s8PRhHSVmglrKhr9uwbsD4SmA
	uUoqSpW5739T3qKGDOxlGuD0HTxqURSZCd5jP5Ww9TK9I44MLWTAlmIdFhKHyvA/nYDYJx1t7Me
	Jfi1Vy9e7Mxj5iqEMRglh3R9nEibmB3InZAkLrRf0j5qh5FDHpdfEIF+V6wfYrm19xfoaUME76z
	Zm75L0QtMIvH3x4Dnr9OyPTXfGSieCccHxIrXEq3XPZmFA1YS+kyuFmx75osI4W9s4Ay7+ZJU7K
	5K7hD7akKjIb2vSMcs027ACbudhGw2SR/oBNBpBRzClsF9OGiU4LWgWqD8s/WjFsUSVqBl/7k2o
	6Jm7zHCEDeJjH5GB1pxLjdkszodDCjl8vh/FZDnTEiFa4THpAQRfhmptBz63FUSzUHEbBH4p3qa
	+8wJAhy+sRuUdUQubQKFJXbhXEf0GGaVOXRVrRFAdpJnLkr9l1FPZqVnL3BFH+YQnlj0kHl1LNL
	O40wTIg3ZigY7gPEvBfWXYbay+QaU4eQef5X8QitxdU4od2VRUV3aYHgMegCagMXHJeQ9FiXlIQ
	wujmsvq5HuYKt2ic5Ayyk/VKE8JmXlHdC8AL8ypZhtd1kufGVfnnq+UO9vkSBe55dTfDVAOO9zU
	hprONl6Ae91lM/f81sRQihfnbes6sc9tPLYjcsve99MeWmqrm32kdKSDiKcnyVztj9tyzHy5fpj
	dlhv
X-Received: by 2002:a17:90b:3e81:b0:3ad:6090:a190 with SMTP id 98e67ed59e1d1-3b41c9559f5mr41100195a91.41.1796284314666;
        Wed, 02 Dec 2026 23:51:54 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7996864sm3055198a91.14.2026.12.02.23.51.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:51:54 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 2/9] python3-cmake: Upgrade 4.4.5 -> 4.5.1
Date: Wed,  2 Dec 2026 23:51:43 -0800
Message-ID: <20261203075150.3403376-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203075150.3403376-1-khem.raj@oss.qualcomm.com>
References: <20261203075150.3403376-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:52:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133856
Content-Type: text/plain; charset="utf-8"

- Wraps CMake 4.5.1, matching the cmake version in oe-core that this
  recipe runs from PATH.
- License metadata is now the SPDX expression
  "Apache-2.0 AND BSD-3-Clause" with explicit license-files.
- Building on a system without a pre-built CMake archive now fails with
  a clear message asking for BUILD_CMAKE_FROM_SOURCE (not relevant here,
  the recipe replaces CMakeLists.txt with a stub).
- scikit-build-core >= 0.11 is now required (meta-python has 1.1.2).

License-Update: LICENSE_BSD_3 was replaced by cmake-licenses/LICENSE.rst,
CMake's current BSD-3-Clause text (copyright now "Kitware, Inc. and
Contributors", Insight Software Consortium dropped from the clauses);
the license itself is unchanged.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-cmake_4.4.5.bb => python3-cmake_4.5.1.bb} | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-cmake_4.4.5.bb => python3-cmake_4.5.1.bb} (83%)

diff --git a/meta-python/recipes-devtools/python/python3-cmake_4.4.5.bb b/meta-python/recipes-devtools/python/python3-cmake_4.5.1.bb
similarity index 83%
rename from meta-python/recipes-devtools/python/python3-cmake_4.4.5.bb
rename to meta-python/recipes-devtools/python/python3-cmake_4.5.1.bb
index 9734b0188d..320c16efeb 100644
--- a/meta-python/recipes-devtools/python/python3-cmake_4.4.5.bb
+++ b/meta-python/recipes-devtools/python/python3-cmake_4.5.1.bb
@@ -1,7 +1,7 @@
 SUMMARY = "CMake is an open-source, cross-platform family of tools designed to build, test and package software"
 LICENSE = "Apache-2.0 AND BSD-3-Clause"
 LIC_FILES_CHKSUM = " \
-	file://LICENSE_BSD_3;md5=9134cb61aebbdd79dd826ccb9ae6afcd \
+	file://cmake-licenses/LICENSE.rst;md5=69baa2b64b4976226122f87ecbad32c5 \
 	file://LICENSE_Apache_20;md5=19cbd64715b51267a47bf3750cc6a8a5 \
 "
 
@@ -10,7 +10,7 @@ DEPENDS = "ninja-native cmake-native python3-scikit-build-native python3-scikit-
 PYPI_ARCHIVE_NAME_PREFIX = "pypi-"
 
 inherit pypi python_setuptools_build_meta
-SRC_URI[sha256sum] = "88088f35743b423482408ec9342ade6299fd01f48f56b2066f51c624cada69a5"
+SRC_URI[sha256sum] = "a6183dc25bcdf2a686caf49e81a7ec2edc92ba408070f1549a3e927a6e8fb5c7"
 
 SRC_URI += " \
 	file://CMakeLists.txt \
