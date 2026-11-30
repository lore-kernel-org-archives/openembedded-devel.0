Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28747.1796028471067605745
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=lmSo8a/p;
 spf=pass (domain: gmail.com, ip: 209.85.210.172, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so6488599b3a.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028470; x=1796633270; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sm86xDQrnSBrWDtePNZRk0NTERC84cMRRMilIRw8SuQ=;
        b=lmSo8a/pKhm2nV6ryFvLwDyQ4X46wSg3U8Xwtu9kVoHkLsr2GPUpvlREwTYW5n/l7g
         /5LhQ/vmHAxwTolEOM8YN29x5qOUr2/bTXNfYRT58KoJxSKeHbKlnRFOgEV6SVvSAGjy
         X7WCgDPToAkZ7ZD9EMh4t9GMwOefqCmiGCBzmydasCOUyo0jApsZhAiEDXsAvdlbSETT
         f2YjmVlXc0QaHlf0Tw96Ejm6iadx8yAt1UYspPopO/Su4rl2hGP/zrbXqp/qyv+rYw/u
         wGMqYepIJpZbf3TMXS4uzsoblM/1XACPcwUsMNisT0PYcJcP4ZdvrNbRR7zI1jUQ9JWo
         BBaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028470; x=1796633270;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sm86xDQrnSBrWDtePNZRk0NTERC84cMRRMilIRw8SuQ=;
        b=kG5RcwlWOSldfzRe1YZwyedPMxV4PYeiXwRLUpD2eV89eJTtGtNmXI2gOOW7/fconk
         tVkTWJ7NcsuMGSH7B2J2Ig2BYDn7AYVPHtSOLIQaU/u7rke3sj6whKevqVC5tkBOnwHP
         YIeRW9f3BRFVc+2vamf4/RVEu2vzlWTVesAAj/Iuyt23QQuMhfKF/4UpT9yqP7TzLQ8J
         rNy06c48Bw6IXjXjBQF63fEDspmhQuYbBv7/AEsLkyyVOejDQwvMeOosSDmx8NHoLTPV
         Wq4VrenPQkxHfF6WYyCiaClqLz3vRwQf70FIru8xbxCq3xsIthoB387Jsnd+60sEBJuM
         4aIw==
X-Gm-Message-State: APuU4Z9RRVekPl0FcESx+ajIXzkZADKBAgSjumZUZBIxKTEx2HnOzT7Q
	9q586i70Isb10HLcHXrnzHCeO3wW1zWzL19yW4DfyYCXsNCEjBDo9ydr+sgq1wJS
X-Gm-Gg: AZFdTZdl35bXuJ933EFd9Y3DDSAoHXTvXK8vtcmVtOGvkhantJPNh9zKAEeTH9iwIwB
	5i2S6SCVSEPL+t2quAuPN+Lygjiqs7VyxXdF05gIVPkFABVDw6UPHLkR2MHZCcV4ApTwJ4npQFf
	RaUCRxJP9mwSr/DYLtnxoVqSbbEOOZSgoU5FrTfIxprKp2dUAqgj1VWj0AQ0wLHCZTIWNYWLjfY
	ckguOOQS6DoSJZfn4/0UYv9iY7/+669J9fED0KH9MoJYJjApijBr82xCa+d+HvsUkzQeL4YWunz
	JN/vvJqENiPxkKxP7EfsHnjDp8/DISS3DCUaoosmiX/xYL80luDgc8v9EU5yfEnZILc8P0dzDIr
	MQsDwR+b1GsvdSS7ro9vSnVvjwRnnZvmN6K77GMxXDE+ui9PWekyRzOPdqe2h4Bgl1sQ52DPKqB
	ZALUhS4mVq3+OSqqz/fpYrM2254TVjsSudqBk+QANzzWFbQDvBhiay8JAKllmgvlHEtiUGMBKma
	C2VroOzhhLCaunv2anwfDwYiYlN36kvsF4Zk4FnhS3wQ9s+zF4Nh088csh56UnCHbRXfS/xqYjp
	nVtHkKFdBduCFlyHwuUsUi1PvY9myRcj3hYUVZulWYcw0rjpPpaaAUuBJxpskAJcMVEAZ7RA3xT
	8nP/oAz3IcWcMHt+A3gO/Jy7uIL90ZTOmFxfKqQw3m5xwx8a3aa8OlTqBaeWiv9xUxhyQ3mbpCd
	w0fn/wqDHXyZOMATQrZlGxAh2NeThzMivTbG2gUISiJ+/xTM/8bV69usSabU7F376fYSE0EE23h
	L2XSfdThOW/GaJlNm/KRWbkOUL3QeCicFQh2854PajjPc+f1eJzQRIfmUfl92l80WmiFfD+v1S7
	WZFWt+TW7Y8E5496dUoqiBfcKw==
X-Received: by 2002:a05:6a00:1748:b0:89f:d449:753c with SMTP id d2e1a72fcca58-8c87b4efacdmr34313654b3a.10.1796028470379;
        Mon, 30 Nov 2026 00:47:50 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:49 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 64/72] edid-decode: Remove in favor of the copy in v4l-utils
Date: Mon, 30 Nov 2026 00:46:35 -0800
Message-ID: <20261130084643.1500716-65-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133501
Content-Type: text/plain; charset="utf-8"

edid-decode moved into v4l-utils (utils/edid-decode); the standalone
repository has been emptied upstream. v4l-utils 1.32.0 already builds
and installs /usr/bin/edid-decode, so both recipes shipped the same
file.

Remove the edid-decode recipe and package the binary from v4l-utils as
edid-decode, with its MIT license, so images that install edid-decode
keep working.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../v4l2apps/v4l-utils_1.32.0.bb              | 11 ++++++---
 .../edid-decode/edid-decode_git.bb            | 23 -------------------
 2 files changed, 8 insertions(+), 26 deletions(-)
 delete mode 100644 meta-oe/recipes-support/edid-decode/edid-decode_git.bb

diff --git a/meta-oe/recipes-multimedia/v4l2apps/v4l-utils_1.32.0.bb b/meta=
-oe/recipes-multimedia/v4l2apps/v4l-utils_1.32.0.bb
index 9c24cd470c..ab3bbf819a 100644
--- a/meta-oe/recipes-multimedia/v4l2apps/v4l-utils_1.32.0.bb
+++ b/meta-oe/recipes-multimedia/v4l2apps/v4l-utils_1.32.0.bb
@@ -1,8 +1,10 @@
 SUMMARY =3D "v4l2 and IR applications"
 HOMEPAGE =3D "https://git.linuxtv.org/v4l-utils.git"
-LICENSE =3D "GPL-2.0-only AND LGPL-2.1-only"
+LICENSE =3D "GPL-2.0-only AND LGPL-2.1-only AND MIT"
+LICENSE:edid-decode =3D "MIT"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D0ebceacbd7029b5e7051e9f529542b7=
c \
-                    file://COPYING.libv4l;md5=3D88b8889c2c4329d4cf18ce5895=
e64c16"
+                    file://COPYING.libv4l;md5=3D88b8889c2c4329d4cf18ce5895=
e64c16 \
+                    file://utils/edid-decode/LICENSE;md5=3Dde537142868e19a=
8ec361b70bd96aa8c"
 PROVIDES =3D "libv4l media-ctl"
=20
 DEPENDS =3D "jpeg \
@@ -40,11 +42,14 @@ EXTRA_OEMESON +=3D "-Dgconv=3Ddisabled"
=20
 VIRTUAL-RUNTIME_ir-keytable-keymaps ?=3D "rc-keymaps"
=20
-PACKAGES =3D+ "media-ctl ir-keytable rc-keymaps libv4l libv4l-dev qv4l2 qv=
idcap"
+PACKAGES =3D+ "media-ctl ir-keytable rc-keymaps libv4l libv4l-dev qv4l2 qv=
idcap edid-decode"
=20
 RPROVIDES:${PN}-dbg +=3D "libv4l-dbg"
=20
 FILES:media-ctl =3D "${bindir}/media-ctl ${libdir}/libmediactl.so.*"
+
+SUMMARY:edid-decode =3D "Decode EDID data in human-readable format"
+FILES:edid-decode =3D "${bindir}/edid-decode"
 FILES:qv4l2 =3D "\
     ${bindir}/qv4l2 \
     ${datadir}/applications/qv4l2.desktop \
diff --git a/meta-oe/recipes-support/edid-decode/edid-decode_git.bb b/meta-=
oe/recipes-support/edid-decode/edid-decode_git.bb
deleted file mode 100644
index cf3cd9c4b4..0000000000
--- a/meta-oe/recipes-support/edid-decode/edid-decode_git.bb
+++ /dev/null
@@ -1,23 +0,0 @@
-SUMMARY =3D "Decode EDID data in human-readable format"
-DESCRIPTION =3D "edid-decode decodes EDID monitor description data in huma=
n-readable format."
-HOMEPAGE =3D "https://hverkuil.home.xs4all.nl/edid-decode/edid-decode.html"
-
-SECTION =3D "console/utils"
-LICENSE =3D "MIT"
-LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D2ef696d66c156139232201f223c2259=
2"
-
-SRC_URI =3D "git://git.linuxtv.org/edid-decode.git;protocol=3Dhttps;branch=
=3Dmaster"
-SRCREV =3D "5920bf2a756b2f748c49ff6a08b9f421026473c5"
-# Upstream (git.linuxtv.org) publishes no tags or releases; track commits.
-UPSTREAM_CHECK_COMMITS =3D "1"
-PV =3D "0.0+git"
-
-# Upstream repo does not tag
-UPSTREAM_CHECK_COMMITS =3D "1"
-
-
-do_install() {
-    oe_runmake 'DESTDIR=3D${D}' install
-}
-
-BBCLASSEXTEND =3D "native"
