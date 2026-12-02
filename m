Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.32831.1796207061691387853
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 02:24:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=ZgTrZDoX;
 spf=pass (domain: konsulko.com, ip: 209.85.221.41, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso2493305f8f.3
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 02:24:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796207060; x=1796811860; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W0WRRXKGcVoAMAxXxfCKCOAWm2vbu0OBjAzIRHxuulM=;
        b=ZgTrZDoXQkTAz9LeAqXBfiIzBXphUwK7TBVERwvCg4VnFxM6ehMXiJQAANfBg7VSZm
         vNaRY5LLUryfe3sWFgAZj6ZozLMSQEv617wwv2xlda/pS23gswj9zGtNyY3oMYpJqNTY
         htj1iT1SdCwsPI5jgqXTCZ6HL4IwwsVFIHiPI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207060; x=1796811860;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W0WRRXKGcVoAMAxXxfCKCOAWm2vbu0OBjAzIRHxuulM=;
        b=FObvjIv2NSfwtB397wO4jCdeMY7Ku0I7ToYQsCI1A2+7IedeQqkzboy46f/S8uHZmi
         XTGU8brFaWLrwWlsJuv2WSdrW/hTX8O25aptOXB52U+xzbrcyhvfBDpmAbnNt76+a6lJ
         /xbQHp3/MqfKr1y5r3P0mqbklcQEzAQ3uM1qCQ0l7uCdpu4+YQAeoF9KHdWCPZai7E7h
         0wDDbWhWS9lleocEEGioqkKXpnY/a1mNTddKYb3JrxdtYAVzFpF+Xsr02xyXe2QOknwe
         bOwjF3TrlJB8LNU3tPgV82zas+VCL6Qm9fR4N42qjHJ5lNr5DM+dLZCPCE38x+Za3xon
         Kt6g==
X-Gm-Message-State: APuU4Z/79szGlPWYA2B0LQFPH7Bs3pRGG071Sx5oTbSnyQN//U9CBLtj
	EhqY+q1u953TLFryP1pqYCEICxnmjpicy2C0X2KotGmDeukWGT77USRfWfS0CKQKu+hAUfiMczH
	RnZqp
X-Gm-Gg: AZFdTZd4IsVZ2DYKngEfKGkuXMmlMAoEzjwaabNHHCMLkTJRDbdf8RsFapYk4JV12iB
	5eA6/bYHJ6ls1+H8KYliUD1yAognpFfjR2D1ECIduFHNEbrAGilySyh/PUsdOpuLCGpvEuz/9WW
	0rWcR5uvDxyF2mVN9Fe0IXB79admEdIH+BwmkhKtC+G5KIibpYHBV8SxzuOwo3Ddvmjy3T+zxYV
	ZtQg2YR3XBRQsz23jDPkCtnvjZod7ZNgyCLHUjZkc1VwUylDKi1wHOqAaoJs0U8NK8OW52KZH8H
	SqOcVIcFqNtvCBWHvmPMWMp+LEy9rkmH7w2zzYj81upjadlMBLwfutwN8T5ls8s/MQ4oF0EFD7m
	mkrPz+ZisQUjAPeceosaYg+m5D3P/Ivvh18j0/Vv/E00+WobBaHZ7VXJEhoUUmK2JhoZoURMAM4
	DecYAIZI6L4aSo9Sdzf+hfUsI6vcHAoaYxV+E0YQjawyUNCEshXpgdhIEnGhMMlS7R7tCvTl3Iv
	PRWt4QZsHxRePy9alkvrLksJVOAXYHODzM+nMrvqXPiqv7u5ml+h9e3igqn7EenJBslwZCXc87o
	FJEWkH6tRl5BrzAcDFT0wWHULveQawabXNIudJjWlLbFB0vaxrVNyNGRmvwjLer0SKlBIxZh4Ge
	yIjP/gcFQwpT1el6rMBKPCROwVXVdS2f9NiNGcuJef9GGIFohk5H7MA==
X-Received: by 2002:a05:600c:5493:b0:4a2:8c5:5e5 with SMTP id 5b1f17b1804b1-4bb8881c734mr867903585e9.7.1796207060318;
        Wed, 02 Dec 2026 02:24:20 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853ca452sm1030949455e9.15.2026.12.02.02.24.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:24:19 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-oe][PATCH 4/6] libsdl3: Upgrade 3.4.20 -> 3.4.22
Date: Wed,  2 Dec 2026 12:24:13 +0200
Message-ID: <20261202102415.431921-4-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202102415.431921-1-leon.anavi@konsulko.com>
References: <20261202102415.431921-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 10:24:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133829
Content-Type: text/plain; charset="utf-8"

Upgrade to release 3.4.22:

- Fixed getting an 8x8 swap chain for minimized windows with the
  GPU API on Windows
- Fixed Vulkan framebuffer lookup on resolve textures in the GPU
  API
- Scale the desktop mode for DPI unaware applications on Windows
- Fixed the IME window not showing up for small text boxes on
  Windows
- Fixed text input events using UTF-16 offsets instead of code
  point offsets on Windows
- Fixed non-resizable windows being resized when moving to a
  display with a different DPI scaling on Windows
- Fixed support for cursors using inverted (XOR) pixels on Windows
- Use the current video mode for fullscreen desktop windows on
  KMSDRM
- Use the largest refresh rate for fullscreen video modes on KMSDRM
  by default
- Fixed getting refresh rate of 0 for high refresh rate video modes
  on KMSDRM and X11
- Fixed spurious relative motion during pending mouse warps on
  macOS
- Fixed SDL_COPY_BLEND_PREMULTIPLIED when rendering geometry with
  the software renderer
- Fixed color key matching for RGBX pixel formats
- Fixed SDL_ReadSurfacePixel() on bitmap surfaces
- Fixed rendering accented Latin-1 characters with the debug font
- Fixed a rare infinite loop when intersecting lines and rectangles
- Fixed drawing multiple lines when using the Direct3D9 renderer
- Fixed Joy-Con charging grips showing up as Switch 2 Joy-Cons
- Added sensor fusion support for the AYN Thor
- Added HIDAPI support for the 8BitDo Ultimate 2C Wired Controller
- Added support for the 8BitDo 2.4G Wireless Controller in
  Bluetooth mode
- Added support for the Flydigi Vader 5S Pro in Bluetooth mode
- Added trigger rumble support for the Flydigi Vader 4 and 5 Pro
  controllers
- Fixed detecting the Apple TV remote menu button
- Updated the Android build to support the latest gradle plugin
- Fixed a 500 ms delay when changing fullscreen style on Android
- Improved Android mouse event handling, especially relative mode
- Fixed a number of rare crashes and exceptions on Android

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 ...ake-Pass-_GNU_SOURCE-via-CMAKE_REQUIRED_DEFINITION.patch | 6 +++---
 .../libsdl3/{libsdl3_3.4.20.bb => libsdl3_3.4.22.bb}        | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)
 rename meta-oe/recipes-graphics/libsdl3/{libsdl3_3.4.20.bb => libsdl3_3.4.22.bb} (97%)

diff --git a/meta-oe/recipes-graphics/libsdl3/libsdl3/0001-cmake-Pass-_GNU_SOURCE-via-CMAKE_REQUIRED_DEFINITION.patch b/meta-oe/recipes-graphics/libsdl3/libsdl3/0001-cmake-Pass-_GNU_SOURCE-via-CMAKE_REQUIRED_DEFINITION.patch
index 823c4d37a5..c69ad489b6 100644
--- a/meta-oe/recipes-graphics/libsdl3/libsdl3/0001-cmake-Pass-_GNU_SOURCE-via-CMAKE_REQUIRED_DEFINITION.patch
+++ b/meta-oe/recipes-graphics/libsdl3/libsdl3/0001-cmake-Pass-_GNU_SOURCE-via-CMAKE_REQUIRED_DEFINITION.patch
@@ -1,4 +1,4 @@
-From 6f1bd0a468f5c7b49dd63125aacd8af2dd8fd8da Mon Sep 17 00:00:00 2001
+From 0576cfd188ee7d4e1edabdc996c1692f6876ca54 Mon Sep 17 00:00:00 2001
 From: Khem Raj <khem.raj@oss.qualcomm.com>
 Date: Fri, 31 Jul 2026 02:25:45 -0700
 Subject: [PATCH] cmake: Pass _GNU_SOURCE via CMAKE_REQUIRED_DEFINITIONS too
@@ -36,10 +36,10 @@ Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
  1 file changed, 5 insertions(+)
 
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index f7c1528..4381326 100644
+index eb286ca..f33f9ff 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -122,6 +122,11 @@ set(SDL_CHECK_REQUIRED_LINK_OPTIONS "" CACHE STRING "Extra link options (for CMA
+@@ -116,6 +116,11 @@ set(SDL_CHECK_REQUIRED_LINK_OPTIONS "" CACHE STRING "Extra link options (for CMA
  mark_as_advanced(SDL_CHECK_REQUIRED_INCLUDES SDL_CHECK_REQUIRED_LINK_OPTIONS)
  
  string(APPEND CMAKE_REQUIRED_FLAGS " -D_GNU_SOURCE=1")
diff --git a/meta-oe/recipes-graphics/libsdl3/libsdl3_3.4.20.bb b/meta-oe/recipes-graphics/libsdl3/libsdl3_3.4.22.bb
similarity index 97%
rename from meta-oe/recipes-graphics/libsdl3/libsdl3_3.4.20.bb
rename to meta-oe/recipes-graphics/libsdl3/libsdl3_3.4.22.bb
index d496b18f32..b3cbf64c98 100644
--- a/meta-oe/recipes-graphics/libsdl3/libsdl3_3.4.20.bb
+++ b/meta-oe/recipes-graphics/libsdl3/libsdl3_3.4.22.bb
@@ -20,7 +20,7 @@ SRC_URI = "http://www.libsdl.org/release/SDL3-${PV}.tar.gz \
 
 S = "${UNPACKDIR}/SDL3-${PV}"
 
-SRC_URI[sha256sum] = "f3bb06f55bed9557227a700af2ea62e49497ebdf58037732a731a5fb3ef8581f"
+SRC_URI[sha256sum] = "60311d7eb782ba4db8dcf29c01c25e04071973a464a31dd96016dcdbe3ec9427"
 
 inherit cmake lib_package binconfig-disabled pkgconfig upstream-version-is-even
 
-- 
2.47.3

