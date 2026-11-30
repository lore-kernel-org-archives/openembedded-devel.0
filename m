Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28777.1796028529179569708
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:48:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Ddg+JiT5;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-385c497bf94so13132914eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:48:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028528; x=1796633328; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ambFOG/nSYu2DVH7QTp/nN4ys4T5NowROHOMqpeBK4s=;
        b=Ddg+JiT5eTMrI564HxgmB48vmJRjYC6tNk/Yl2XgFD4ak5cplMSKcxhyXVeDg3lnyS
         5+oSMZMw7BcXRXG4a+/hAAtwSCy5fazLMQ8k+t5uqv/DzSaMPJgG7abEa7ZPRBJ0oaZn
         nD4Uegfa0GSZ+iI3TkP8k1dDyUAdQAd9OxoG+rVsV9jV6XNPlRqT4cLOHGjQzfJuJxvh
         OEohJmbT4FFFSgYhO5komVrq9gv5vIdX71wZVd/OPXbX+OJJ5A++kde/URhToN2+2PXy
         JYxxXpNstYOv6AU8+6nq2tQ+SYox87yZDK1Ck98VAmg0xcRbhiLk9ajmtRwrlNMJybBn
         Qk1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028528; x=1796633328;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ambFOG/nSYu2DVH7QTp/nN4ys4T5NowROHOMqpeBK4s=;
        b=HPVmGB93Kygag2yGDYDRDtjcmNj8dan656+1CXh8Mk2NRCPfsTz4nmKJ74dEtLi946
         l/6xzrrBt3ikP6Mxej++0RyxMvH8LFBX8z5l9aZFJnIPLS2rYOm7pL3RmMlTEvFnmYpL
         u2wAjqYKL9XIccFkxshTIcCI6dSVJ7nsvQMSQWgY8xiCgYy+odWFvpieQzYpnTm3pRJj
         RFYbZnGfTvCGpiiBqf4lGZfFHMs2nY2c9Va9jgWlL4wqJb/MMTIiz3wvJNYvk16pU2n8
         Iru+KJ8Puy10LS/rb7ZID6elSu5k6uj8dmLFksJXLaW/snlLO34FVRf8/SzlmJ2kKYs7
         heXQ==
X-Gm-Message-State: APuU4Z8EC0HXmDy4xKdoWax+KZOIP+zkdERxJUwTRUeeFHtYpplASjkK
	NkGkSPedwV/eAPfQ10WXY6GnuB5inyjkLC8zfSVLv3cgrH87xYFjdXlzJfDIF5Cb
X-Gm-Gg: AZFdTZeHI8BLn6gwXJail/MhGdXSCwUTN1egq/sxN3DYoYfyPUIAszR/RORpjvF2wdI
	Mj+ICsxLkI+rvqjEJKGnpxtw15nSKEK1WDxg1gj/4sp2i1SXC8xVJ07VuzT26PfZboCy45toPP2
	uRlhBfkFVWesDg74NIMo/soP8FhhoS8G7eaI0TJGUpjzRGW0d81wnGAAK8hP3dpwvWfc/y6fD9P
	8lL0QVnQT/QxmapBcsvW38eSWMZ6Kd+S8rOpS/jesZuECVmawsl+YM/fBkKJAoOQaXNAEpq/DIS
	exSQSZWZqvcgGMCP6uhNZXRNsl++DglPjzHZC/MlPM/sI2GnI6OOmFw+NPXT3Gks8Q8gXjfm9Pp
	9mhoqewrjzHvukg35Hwq+L1WACieOsbieRVMWhgHYgkRNe8tZ2vgEB1EvqzwlBGUswrFmPuDOUf
	hivBbrq+uy9fRnxEOwydr7PsgUN74j+wt/ybA4C6osxeTc/hSUMnkhRnZVrWiZh6mf6IRyLqTiH
	0C/Bteoc/jpGcFQNBsIzcxtbv2ZSUyJ3jwA9QXADY2ZR5/kPd+0k8Y9YXUgu5wmUXrYDIEyTA/F
	+VlfaolXMieqaqkdoaQTX4Shkutc2OF87riPcKCJI+36Xn0FaM6m+2Uoo8wBIe4NQ2zznMxfDG6
	J0wnbFPywCBk8BNuFkyiDYSxJq+JdfnAWQ1m6aCeI/4g+LonRL/e4S2DTGiuOKcfIZWaOSJ4JAd
	TVkTB/8yeWEJjyuUOQYz/8F4ZPAVq443Kvq91yI8SwIe5MZDlNpRBHf/qz6nZP/YP4Z0CCVyboA
	2TVphkdb+XD4Sof8BEA+QRF2bJjGk7oAooZ4Dpk2RtJ0Uk83a5wcwKD6XmLCl2G6iwIYEV389VL
	ilZ7
X-Received: by 2002:a05:7301:f02:b0:384:ce59:5e21 with SMTP id 5a478bee46e88-3856f6503d8mr30790485eec.32.1796028528523;
        Mon, 30 Nov 2026 00:48:48 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm122382600eec.11.2026.11.30.00.48.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:48 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 21/22] python3-snappy: upgrade 0.6.1 -> 0.7.3
Date: Mon, 30 Nov 2026 00:48:20 -0800
Message-ID: <20261130084821.1501209-22-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
References: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:48:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133531
Content-Type: text/plain; charset="utf-8"

0.7 replaces the C extension that linked libsnappy with a pure Python
implementation on top of cramjam, so the snappy dependency goes away.
setup.py lists cramjam in setup_requires, so depend on
python3-cramjam-native for the build. The sdist is now named
python_snappy, which the pypi class default already handles.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-snappy_0.6.1.bb =3D> python3-snappy_0.7.3.bb} | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-snappy_0.6.1.bb =3D> p=
ython3-snappy_0.7.3.bb} (53%)

diff --git a/meta-python/recipes-devtools/python/python3-snappy_0.6.1.bb b/=
meta-python/recipes-devtools/python/python3-snappy_0.7.3.bb
similarity index 53%
rename from meta-python/recipes-devtools/python/python3-snappy_0.6.1.bb
rename to meta-python/recipes-devtools/python/python3-snappy_0.7.3.bb
index 4a3e7bc832..dcf6eb20cf 100644
--- a/meta-python/recipes-devtools/python/python3-snappy_0.6.1.bb
+++ b/meta-python/recipes-devtools/python/python3-snappy_0.7.3.bb
@@ -1,14 +1,15 @@
 DESCRIPTION =3D "Python library for the snappy compression library from Go=
ogle"
-DEPENDS +=3D "snappy"
=20
 LICENSE =3D "BSD-3-Clause"
 LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3Db3090152f53ee19f6a7b64b1a36384f=
b"
=20
-SRC_URI[sha256sum] =3D "b6a107ab06206acc5359d4c5632bd9b22d448702a79b3169b0=
c62e0fb808bb2a"
+SRC_URI[sha256sum] =3D "40216c1badfb2d38ac781ecb162a1d0ec40f8ee9747e610bcf=
efdfa79486cee3"
=20
 inherit pypi setuptools3
=20
 PYPI_PACKAGE =3D "python-snappy"
-PYPI_PACKAGE_SDIST =3D "python-snappy"
=20
-RDEPENDS:${PN} +=3D "snappy"
+# setup.py lists cramjam in setup_requires
+DEPENDS +=3D "python3-cramjam-native"
+
+RDEPENDS:${PN} +=3D "python3-cramjam"
