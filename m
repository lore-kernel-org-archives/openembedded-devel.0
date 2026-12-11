Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7048.1796974424964772230
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 23:33:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=UntoA4lt;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33fb4680717so1261901eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 23:33:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974424; x=1797579224; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r98ktlcv/36fLw5V1DJ45euwPdE/vqAx9AihwwMulb4=;
        b=UntoA4ltsBkKY7x7yjZVQeHgd1blt+zbk+EKU5B8Vgv3NTk1uWIMoQodwslccjq5Dk
         irM8IqgYiJNV4m852oy41sbbUrgD+9TRPNClSfDN97aruPMGsefBa9OyB3wAwjP9kqgF
         TH1stjilcztn5VcSX2RdKrT2bALkhyTy3fvXPCbzEhvncuHPfWi8t5iTcIdCd/ttxkOr
         TZIExDxd9pJfZgTgvg79Ts/HzL/+TCgvb274w9kB9TuAwbxoa2S5GrWpxuxdqRSwLauK
         hxAuqsgQm6w08AfsaHd5CVIUxu4RjeFOyjSpo+O3GHVLM/+VMo9eyVXkIYriUMRzKX+I
         wSeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974424; x=1797579224;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r98ktlcv/36fLw5V1DJ45euwPdE/vqAx9AihwwMulb4=;
        b=tdfGuE2IT+4/HwOHTSTup/KvDxXh5CxYAngnjbiAolAp5YpPs/0IiON37FDhq8z0cF
         5vPCNU8XJzHxANdhGt9wHr6PsDUp1K/lgSVqp6tv4LU3LBhuBqdXNg55qRZkQ8f5F2N9
         Dk1c1EkWKYk94VM4wfsv5hr1MUKjpWO/1g3XMa9BMp3rcMFhl5PnjEjC5Be4uYAodIQ5
         6tul9WCrJXY8QqeV16J7GY3y0944nE4CXeAZgf1ZZtWQE+0sn3qu45qR2814gRLEpR2h
         pxLOaLyEE61Igw+2jJ6R6lKidNf+xAU9waczgmgKbwMHIQK79djbKh4yqBB3rhYWCrEJ
         kZfg==
X-Gm-Message-State: AB4q+uHEI8wm9cn5rgGU7jF23gTG78PbrYJ4ayTjYMsx4mGPNlyYTZ6U
	Bp1ppSVU1ECAhsYfHhGjUL10DYtMbwhW6jT3rSvDLa/6yMBfkLf015hAn1p/Cdkl3UntGw==
X-Gm-Gg: AZFdTZex1pJIg2tVB5dNgE5FS2jPbr+Qx1e4aMl1vzwDwLtcAdyUsvKNnZ3nHpDavEt
	OHtmcP0O3d0t8IKdrpA3NVc+lddWo+U9pXg6ypbLX031V+HsrOuNY5xTYiWGGfwDxk/A6vApnt+
	8HIxfzBDzaQ2K7wbHGLkIXoF7xGGGIeaibngUmuFv7hZUiAlhfio+t65AtA1fjUwGP436rxtbwE
	pcHFy7IMNm1M1ivsD2dAAPNndf5QYcLgZIVZk2ISVNr5HWmHpxMldy+dMwn8zx5f6iH3ocwEg3E
	czegxzTODwZ7BPC/QLp7DNTvCpTgKOHhyUpU5qKAyKQ2mjdFBk1P4PlsBDsGN3+yFc6sYrv6JC9
	c3l1tP1Q1gb7i4LTE3Cjt1ny54J1hRP2dbS+hEmuZiWceg38QCL+SOUP6L51pAFqYmbNHr6Ifg7
	ov12F7TF1tTajtm688m59yKGLdsIX3WmO2Gfd681rMiHWsTjK+vDstkMlpDffKuuj8pNGFdYCJk
	skFwkoxxw5iwB7bL9wt+ceklBpmHvEkFxXNQqYXwZxr/iyy8EIZqhXmfBCICPHi+R3hsDaM3Xgz
	kKt1Ft8DdR1KYWUqlCXeazA6aMLW3IkA+WHzUZUxfco3w+//NlKWFYe449SnBsgwOi44vw08d3B
	fA+KARPIEu35RMWqGFTj+L36c8xd0A0nn6+cmnZSb/JLTwGZqScE3WCOWgqtMqk4+zrZfluVj/G
	RL5Lt7kVWM+gjCorQHU3cd5hYxZsJ9dGBswpd8zFuIU4KsKid8eBxKu2r6N5PDr3/c5nacAT1dK
	FhZcEsVihb4t2I3GbuoAibslFioGQfeCrNo2yZlWBWHKrKhS3UpF0HKiafp/7ha5pnKxirQ6Bg5
	dvjMXcbbg0pqKC+sRAM7FZ8NQA==
X-Received: by 2002:a05:7300:430d:b0:387:2030:3894 with SMTP id 5a478bee46e88-389e3667073mr2320644eec.35.1796974424321;
        Thu, 10 Dec 2026 23:33:44 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c384a3sm2891544c88.12.2026.12.10.23.33.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:33:43 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-webserver][PATCH 1/2] apache2: Upgrade 2.4.71 -> 2.4.72
Date: Thu, 10 Dec 2026 23:33:40 -0800
Message-ID: <20261211073341.2956120-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211073341.2956120-1-khem.raj@oss.qualcomm.com>
References: <20261211073341.2956120-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 07:33:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134336
Content-Type: text/plain; charset="utf-8"

Security release, fixes:

- CVE-2026-58577: mod_http2 use-after-free in nghttp2 user_data
- CVE-2026-141404: mod_http2 reachable assertion in stream setup
- CVE-2026-140065: mod_ssl per-directory SSLVerifyDepth bypass
- CVE-2026-138785: mod_http2 race condition in the allocator
- CVE-2026-138782: mod_http2 NULL pointer dereference on an overlong
  :method pseudo-header

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../apache2/{apache2_2.4.71.bb => apache2_2.4.72.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-webserver/recipes-httpd/apache2/{apache2_2.4.71.bb => apache2_2.4.72.bb} (99%)

diff --git a/meta-webserver/recipes-httpd/apache2/apache2_2.4.71.bb b/meta-webserver/recipes-httpd/apache2/apache2_2.4.72.bb
similarity index 99%
rename from meta-webserver/recipes-httpd/apache2/apache2_2.4.71.bb
rename to meta-webserver/recipes-httpd/apache2/apache2_2.4.72.bb
index 35c4b2f8b9..f8684d62dc 100644
--- a/meta-webserver/recipes-httpd/apache2/apache2_2.4.71.bb
+++ b/meta-webserver/recipes-httpd/apache2/apache2_2.4.72.bb
@@ -27,7 +27,7 @@ SRC_URI:append:class-target = " \
            "
 
 LIC_FILES_CHKSUM = "file://LICENSE;md5=bddeddfac80b2c9a882241d008bb41c3"
-SRC_URI[sha256sum] = "2bc5da5a33c247341de082717d4ebcb5cb49e8b73a05b7fddf7d5d6dc2f8de62"
+SRC_URI[sha256sum] = "da1f6afbe82a8f4425a0b1990c7faf1f8dc0432e12ed540680c6d9054ec37051"
 
 S = "${UNPACKDIR}/httpd-${PV}"
 
