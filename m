Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.36351.1796056349457854630
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:32:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ytBI81t9;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38692f62b22so15873987eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:32:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056349; x=1796661149; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uZOzETlPfDW5KHxGgiFVKOVhK1Vkxz0wPqzL8Yl1J9E=;
        b=ytBI81t9a5Bw31VWCZT0iQijrDamFjLYMhYX7K5MtTOZvErqRJHOuTX4gI7/1gt584
         zDVflAwBgI9kv8fN/SVpXrJ7IAkEEzzXWid7d+5/MGfAs6/ulcqC6YIZnSzyg/V65IzB
         M3tOxgyxSufLPbZHx9EaKpE/z82/lxCTDQ4ydtG67irh1HZBcm30AO2IIZUDFI15l7Vp
         yXJyh3Wm8u2qnBil66N5oEdJ0HpyMQ0jwVjFTST6NO6vXjARuG1aJTwgSrELb8MPTr5t
         BMhn5v2DkvCkWiAOTRHI1I3RzRIX+XtelMs4Io5qkd82ygzRjFWgUUjOTaTvVFUTGcxh
         06eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056349; x=1796661149;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uZOzETlPfDW5KHxGgiFVKOVhK1Vkxz0wPqzL8Yl1J9E=;
        b=XsBUVMoyr+mVMz/99g15mP8CEduqonRnYI5XWm7H3+FvXa/5A+Od2EVJrHFAbvn2ae
         cBqsmyWGo7uON1t44bCd3FSH+OcJw8BKFFGr0PejAWsUVscWQMLa0EASoxXKohYLYRB5
         cF8AigJLQ2Rn05WXXCjBWB942k/bgD9KL0MHSjs9J6xoKjM41lL9IJGLQbzSd8tlvq+C
         yNeoxgMNVWFTOqjILLyhtHIH3W38wlQrRHehqinLIsTEEHhjf6a9YBkkfLcCgiEsbJjx
         kKo73UGqWo6Ru5mgfLhX23jeumXkCYhsif0tFM7iPb6wFEAbyeQJpZrNis0KzdWDWjrC
         Qnig==
X-Gm-Message-State: APuU4Z9fKIdnQRFHv6DgJ3bMjLsBI2jcYPWl12yVcc2ZgbqLxBXm6xF7
	GW1sD/BE8K3ra3S9y7RrY5y0Gwgf0IR3mNWE8W5nMXG+MfMfZJeb8rjNPBghXfaF
X-Gm-Gg: AZFdTZdleLrKM5fGg0K/RGN05MK4dRBrrKYxZWt+EAA3QkNUg2pLfo+gjH/G3id6qBe
	tDSpvNfyBzvH3roSXA9Nf63qiI77FyXwwsLgt+VK4hp5lEnL6+FIJoUzVy0wpdwKzAF6IsdN9w1
	vBIGK1+D+SpSaxLoEFAlrb+WJ6W+8wRVMblcQgsL9xwleTh8vtWhbb3yIfiIsIJjmmP+vHIjw2B
	9XdPfpQnAq/qCsTIAitcF3pm1v5FeJ64qfPRp5D0ULUYlAzjp6ljBoO6a0+RmI8b46+tt0sSJIn
	gYNGadQIb5OuSNEkA2l8/sWbe1QxA0GSmm/HkeBP9NAHDBKVxL590soWu2PDJCP0Pm4oxkZfspS
	BzLWOayU6oKXSxE6fQZSFlFOdG3jYhEUWbz/QH5VPCWEWFFtUBD/XMSt0ewdE5HrEjpEegUItkJ
	GgeMwtgwGYh6GVmIokm3YkOBhPeYFp+PBmZTIh4SPzc4gFxVEIniUcTD6DhpYxXuLDVYseA+pgM
	1ehNZtBLg4tAwdT3wa3fvaq8m5FAYH+8xbORaOR0F07bs3jIfZWq5er19ZeYQM4AYKYCj083Qs8
	Kr/3Vhh9/Ye7p/5RuX+/FOZQMNQSZFtfSGpRQICEDeFkJV38eDnpyOwtuw+HJCcMPVolsAKr5kj
	BlYz8dwwUqurOGY5PfKVuGGXBLABJi2QVwsdVWsgJp6cvotHqH0VPH336GA0gyUOSoCOFhptxdm
	jSf3aFM3vD6gQNsMPb9ACBRRIBKXMY9vkJ+BzfhLGg1rRbBkbFfALpH1LuGAx8szrgLQqOQjs/s
	vQYgeMNn/WQMXrzBwVgEtSH1VxSyl19APNgFKz+yKzpabkXnGZvDKuJjG7K59q9V01A0uaeJro0
	7vif+1DObYFCQGwXHRANjqEBQQ==
X-Received: by 2002:a05:7300:1899:b0:386:b6e2:9fa1 with SMTP id 5a478bee46e88-386b6e2a02fmr34155477eec.34.1796056348681;
        Mon, 30 Nov 2026 08:32:28 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385d2b93dd9sm113622103eec.24.2026.11.30.08.32.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:32:28 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-multimedia][PATCH 6/6] libyuv: Update to latest tip on main
Date: Mon, 30 Nov 2026 08:32:18 -0800
Message-ID: <20261130163218.1629289-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130163218.1629289-1-khem.raj@oss.qualcomm.com>
References: <20261130163218.1629289-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 16:32:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133562
Content-Type: text/plain; charset="utf-8"

Move SRCREV from 5a17753597d7 (2026-05-04) to a149f2752578 (2026-11-27), 20=
9 commits.

Large SIMD update: NEON implementations for the remaining C row
functions, new SVE2/SME, RVV, AVX-512 and LoongArch LASX paths, row and
scale functions made bit-exact across ISAs, and fixes for x86 SIMD
out-of-bounds, color matrix, blend and NV layout bugs.

Refresh 0001-CMakeLists.txt-use-GNUInstallDirs-for-install-destin.patch,
which now applies with fuzz.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-multimedia/recipes-multimedia/libyuv/libyuv.bb       | 2 +-
 ...eLists.txt-use-GNUInstallDirs-for-install-destin.patch | 8 ++++----
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/meta-multimedia/recipes-multimedia/libyuv/libyuv.bb b/meta-mul=
timedia/recipes-multimedia/libyuv/libyuv.bb
index c35fa6d3ba..70de15c7f0 100644
--- a/meta-multimedia/recipes-multimedia/libyuv/libyuv.bb
+++ b/meta-multimedia/recipes-multimedia/libyuv/libyuv.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D464282cfb405b005=
b9637f11103a7325"
 SRC_URI =3D "git://chromium.googlesource.com/libyuv/libyuv;protocol=3Dhttp=
s;branch=3Dmain \
            file://0001-CMakeLists.txt-use-GNUInstallDirs-for-install-desti=
n.patch \
            "
-SRCREV =3D "5a17753597d77dee881d9d93097ca2c2079e9409"
+SRCREV =3D "a149f27525784c9f820a2ff0a536a72cec24e73c"
 PV =3D "0.1+git"
=20
 UPSTREAM_CHECK_COMMITS =3D "1"
diff --git a/meta-multimedia/recipes-multimedia/libyuv/libyuv/0001-CMakeLis=
ts.txt-use-GNUInstallDirs-for-install-destin.patch b/meta-multimedia/recipe=
s-multimedia/libyuv/libyuv/0001-CMakeLists.txt-use-GNUInstallDirs-for-insta=
ll-destin.patch
index 6f8cfb4cd3..d55534d928 100644
--- a/meta-multimedia/recipes-multimedia/libyuv/libyuv/0001-CMakeLists.txt-=
use-GNUInstallDirs-for-install-destin.patch
+++ b/meta-multimedia/recipes-multimedia/libyuv/libyuv/0001-CMakeLists.txt-=
use-GNUInstallDirs-for-install-destin.patch
@@ -18,7 +18,7 @@ Signed-off-by: Kanksha Paturi <Kanksha.Paturi@windriver.c=
om>
  1 file changed, 5 insertions(+), 4 deletions(-)
=20
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 77e0527f..9bec3ced 100644
+index 6bb297a..068629e 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
 @@ -4,6 +4,7 @@
@@ -27,9 +27,9 @@ index 77e0527f..9bec3ced 100644
  project ( YUV C CXX )	# "C" is required even for C++ projects
 +include ( GNUInstallDirs )
  option( UNIT_TEST "Built unit tests" OFF )
-=20
- include(CheckCSourceCompiles)
-@@ -242,10 +243,10 @@ endif()
+ option( LIBYUV_DISABLE_JPEG "Disable JPEG support" OFF )
+ option( LIBYUV_DISABLE_ASM "Disable inline assembly" OFF )
+@@ -326,10 +327,10 @@ endif()
=20=20
=20=20
  # install the conversion tool, .so, .a, and all the header files
