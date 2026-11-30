Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.43047.1796073568515455677
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 13:19:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PnPFQ7KU;
 spf=pass (domain: gmail.com, ip: 209.85.210.177, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-89d6bd67045so5058197b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 13:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073568; x=1796678368; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wv1TGtYYHdYtq0eq8RWraKIAS5BQLReaAOoOrmf6oAU=;
        b=PnPFQ7KUIMGGEcSIsys5NIw2S6o2Bx1smcQOW15L53agGLMjkenS4DaadfSyUiI7aH
         NtRh9cBJrZmMxOrT/XHC8Ixd4x+YBaYwxK3H8e7aUBsB2TGNTzyCnEgY7ELVoynxFvsK
         O3SeEUflQYqXBqyF5HprDzIOFls63DoU7eKaGq6ksVQwux5n1Wf+IeYi7426KiY1T484
         ov7tD5F8HuBuVcaGOc0CDEGkPLeI72L4D4WkxTtEc+4zTI94fcrjP89x+Fm8ZnxeYvuK
         G4oyhyexv8/KYrqkLSK9KUw3G/2F+yaYHrvWMpFyrJHEiEXajTKfbfnAn38/wgrQEmGi
         XvIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073568; x=1796678368;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wv1TGtYYHdYtq0eq8RWraKIAS5BQLReaAOoOrmf6oAU=;
        b=bCJw5Dyu6lS00R0mVaHluy2uoxYsKvgF2NC59ucXCTB95J/hSCDZl7SK/xsXCx/lOI
         kf3755D+usW8vsegubdWaCJtx1g1xFwpw59VDmuMtgegscgUg5CPjamJwkTc0zpu+O/H
         PjHxOKirMz806rjEnzCFnVIEtgjAkXIkDNvPgjWEX+hGpeULfoB5EnK8+iBDtPkU053c
         8WSj/ND9/KWoZtm8LBZsvb0rNIwGXu8QPjgu2zVOxeuNiiMwZykAN7VkeEZU8pzkkNwt
         3sLmsZKQ3a6GjGli5vwdWwiJS9dPjDrex+NXfte+79hFyO5gz5NRNconkDwvvw5k5IQi
         r3Fw==
X-Gm-Message-State: APuU4Z/sqBKotEH0+I0EeAl5VEeN2ZTgCBkScEdbyvROfIInwqXaOfLJ
	EwLsoGvx44AReMSvw82YOwck+q90UB/SrrfByLmx1JQA+nc9rdIzjEYVqJZ4Em+z
X-Gm-Gg: AZFdTZfqx0Y+LDmvf2QOiQNiPiL1J6KV9ipqqfOwRTdqt1qgSY+7G3fUtM+Tt55pn7A
	55mTW+g3CzpIAVmv4WEqdCT5VxX571QHZrSrtnYFirBUQJ5Ydx1SwK8jadMShCZbXeYMneTODQp
	OFCXufJwTSmjf3aMUH/k+uVsF6RIkvQ1KU0PaAA2So1DSB74btSCrVhIt03nLRqJhJU12A/fRsB
	x2wbDs9LiC7jAyMZNeUw7na0VgxnUc4OQ+1C3LLHmDjwv66dTyTdtfvQ+1X/LJTVgduovk/v2Ys
	IvMz9jYeAnWfXNypiCF58rYiTFMMsS8mswJ0HWrYRif9wI6Mgx/1jESghADcY8Ic1PMY5oXeAgY
	1cIvDEX/VHA4xBY0+mWFhwlmh9Kcv7WC4OYvobko3KuqSfIwo4wCP1K0BavQffAWOX7A37isekp
	VER6gOP48Ct1C366O36MNl30n7KDH503RioF9O8cG/iio1e7nqM6Z2ZHgGVfV20k61cIqgpn28L
	f3bplua5RpoqSMtQfKaG0mWpFQ09m78CsNJ/iEICQKTxhgDCxpBraqRIc2BNWndGlVdYFe6h37S
	XC7r7StkNVdhMjd9Lf8/D2oOzTbpwGkDp5koTP6r3a4tZgxrNoFe3X0LlycP4/SvieW6iIAUZ1t
	kVn0ryVi2/edWcw2/Goz2/7+QqMKR2iYgyqyrfup5f3T9M9j3oQLrw0DLT35dP7YBTbbF6Nk/sA
	LUUWGH24QpDkI+SPAyIfLnUT8pMQR0ylg8rvjy0HPrRuVdVThcfTb/EypjgajdE5db2mg8GdKNj
	IIp6Fzx/uZ4HV4vBhuuUIMihpmC8FKTlVxNAkEAheJFf0P+POgPHazWaw5ZoTMXhFaYi0KZe51w
	ZkVY
X-Received: by 2002:a05:6a00:929c:b0:8b8:39ac:fed9 with SMTP id d2e1a72fcca58-8c7ddbc8689mr26250333b3a.27.1796073567772;
        Mon, 30 Nov 2026 13:19:27 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18304563b3a.3.2026.11.30.13.19.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:19:26 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 6/9] drm-info: upgrade 2.10.0 -> 2.11.0
Date: Mon, 30 Nov 2026 13:19:13 -0800
Message-ID: <20261130211916.1887290-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130211916.1887290-1-khem.raj@oss.qualcomm.com>
References: <20261130211916.1887290-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 21:19:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133603
Content-Type: text/plain; charset="utf-8"

- pretty-printed output goes through a pager when stdout is a terminal;
  PAGER selects it (default less), an empty PAGER disables it
- new BACKGROUND_COLOR CRTC property
- SRC_* properties are shown as floating-point numbers with the raw hex
  value, RANGE raw values in hex
- SIGNED_RANGE data is no longer printed as an unsigned integer, and
  RANGE data is no longer assumed to be uint64

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../drm/{drm-info_2.10.0.bb => drm-info_2.11.0.bb}              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-graphics/drm/{drm-info_2.10.0.bb => drm-info_2.11.0.bb} (89%)

diff --git a/meta-oe/recipes-graphics/drm/drm-info_2.10.0.bb b/meta-oe/recipes-graphics/drm/drm-info_2.11.0.bb
similarity index 89%
rename from meta-oe/recipes-graphics/drm/drm-info_2.10.0.bb
rename to meta-oe/recipes-graphics/drm/drm-info_2.11.0.bb
index c2e8a7a696..318cb2eb56 100644
--- a/meta-oe/recipes-graphics/drm/drm-info_2.10.0.bb
+++ b/meta-oe/recipes-graphics/drm/drm-info_2.11.0.bb
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=32fd56d355bd6a61017655d8da26b67c"
 SRC_URI = "git://gitlab.freedesktop.org/emersion/drm_info.git;branch=master;protocol=https;tag=v${PV} \
            file://0001-Reapply-Find-drm_fourcc.h-in-sysroot.patch \
 "
-SRCREV = "462458e0f292145b2a9d5a8b65c392eaeef7362d"
+SRCREV = "d783622f52c199d86bf239e37741e5c3e008e512"
 
 
 inherit meson pkgconfig
