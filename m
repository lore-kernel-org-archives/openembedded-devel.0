Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28766.1796028518733582696
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:48:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=pltBiVxV;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3869f03af6aso9562810eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:48:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028518; x=1796633318; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IBbpxMVzhrRU7lFiPTf3v0Xai+h+Ekp0661RHNY6ZzI=;
        b=pltBiVxVZAE96y6UxCwTbPxWLRzkV2tsJMxaDmntJO3m0SeAk7b9Yi7D7tRk2MOCWz
         nuQjagiuS9JBWfqZKHixKgOVBiarb8twR62/RGoLAUr9PJmuJXTnRFOw7n164EB/kJU1
         VX2QYaMO+YO/1DaA2KJ66tqj3Gfcyj7qCFKh1VMqG6I2bmcyon4qJJFXfgHnsIV9f+ma
         F54Q9e0UBxCTabnMCPj/tTWyFB5sZ4HrtVYz2LiHajpj80siJ//ojtAbbR8GJ3G0E1tv
         d1RgFWZs5wuRYLj98F4predvdHGKeY1NsBISsZ2AWJMDc9Qx3FqU0EZWM+xu0tFzR7hy
         yfgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028518; x=1796633318;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IBbpxMVzhrRU7lFiPTf3v0Xai+h+Ekp0661RHNY6ZzI=;
        b=VygGslZ5x6+wsexADDXNZV6PI4ScPtBkxPZqZIowaHH1br26nTJeiqrVSck0JD8xhr
         3YQtY47cD56j6AjkNd8dvj1wpDTsK5ibyRkhFpTh3CQ1KL3jYUBEJOeOgI6j1PqAKZzx
         4hb/rEOXTA68UdUVCL//5DUT22BuUW9KsV8inCDlnIKNWd4E1YRc9zjKGLd9bhAfZ0+I
         d8NSkq13QmwSma9NOmyXKOq1fJzaeu4cidPQBg9hcRW4Pc8WxjIvcakanUcVi18cx04K
         dvsWGHkdVGNb2sWtsest6ogpCA5RZ8h5Zz/qF03FGGaostyBCaqGqbRfd7yZwkShwEbb
         TOUA==
X-Gm-Message-State: APuU4Z/poaQqqJ4fxxQssPhWlnL/PKYT/TfLsfUVWfDoqh4U/3E6+VAw
	J744EBcJDZ3inflFPu8dpzbIzdHfdxqytV8M6evw+VvRsQAr6EXuIcp9EABdBUb2
X-Gm-Gg: AZFdTZcGYJ9RSPdna+9QtiW4K6gwXmPddZ2XIn68G05Vp8vhiIUyDsbPHw/RpH3KBgW
	Uo/exnt3ML8xbVCoJd2S6G2ozGXUZ8SfnF9sXZCgLuGLFkCrO9xskcYyL+wV1C1JsqsQwiqRaS4
	yLp5CP6wNiKns9gNcTasBaEAFN15MQTUl/Y/LI719/uUt0EeJi4keh+sjwwEAnIDH7sYsvkOL51
	Ex4SCgS0s9Nf/oiM10FyXatCEtPdXtYDuiI410EdRa5DrI9Ww85/NlfHw0pty8loCjOBlYIgOow
	4//gs6NmaYWoRprnRMkwmz1KuY2vUEQvd2j1pVzaqkg9ozoZ10hJmrWubV5Y6Cm9Dy6+cSw+Vkq
	heT5xFzIIKJMsWI9WMTocG/xUCYoLxvoKiK3d0/3wpGbgTV22BePqzeHCjSULUGY3QcjbTbggsN
	0CrICzLAKO3hEUVWQQ2Smtr1yrieHfvp3TcEtCQ4cb2eGIgoK1dvEW6qy1EZAqjZW2ctTtSyjWu
	3KlIxmg9DZj7d48UETwzU3s2Iv/BPALIZZMhZLJxOgDmnkXAaNCV7QpfR916KOwEnANdLVzSHP9
	ZQ567CqG5pAgK2/z/754P5ee1sxNikwyw/nqe3pj5G2i+i93gw6NGC1o2DfgpHwUZeHQrbeyVdL
	t20afJ7mzSOPLwBQyLyQhFKHpqgCMeYoLACNaWd3y/UOs3Y8bpWEI0wXRODMdZtsAqxdF0TkFkz
	SlM29Vr940p2skfo65KyuSdqjIDVujkSiOOt9xyGG5t6f7RzJY8SFg5DW8S1YjkijKXBxwaGdT+
	Ol2pA33pDordWwtNgpwf9rDnroUBb5UWX/p1lind4Iemk2EODtTQI/cjflsXpwD1XF/MU4JPubD
	Su3W7LOLdE6OoLSDcm6oOhdnBQ==
X-Received: by 2002:a05:7301:2b5:b0:386:b8a7:a195 with SMTP id 5a478bee46e88-386b8a7a885mr22830296eec.2.1796028518076;
        Mon, 30 Nov 2026 00:48:38 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm122382600eec.11.2026.11.30.00.48.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:37 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 12/22] python3-py-ecc: Add recipe
Date: Mon, 30 Nov 2026 00:48:11 -0800
Message-ID: <20261130084821.1501209-13-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
References: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:48:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133522
Content-Type: text/plain; charset="utf-8"

Elliptic curve crypto in pure Python (secp256k1, alt_bn128 and
bls12_381) from the Ethereum Foundation. python3-eth-keyfile 0.10.0
imports it for v4 (EIP-2335)
BLS12-381 keystores.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../packagegroups/packagegroup-meta-python.bb      |  1 +
 .../python/python3-py-ecc_8.0.0.bb                 | 14 ++++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-py-ecc_8.0.=
0.bb

diff --git a/meta-python/recipes-core/packagegroups/packagegroup-meta-pytho=
n.bb b/meta-python/recipes-core/packagegroups/packagegroup-meta-python.bb
index 376f288db3..7b8b4fe709 100644
--- a/meta-python/recipes-core/packagegroups/packagegroup-meta-python.bb
+++ b/meta-python/recipes-core/packagegroups/packagegroup-meta-python.bb
@@ -302,6 +302,7 @@ RDEPENDS:packagegroup-meta-python3 =3D "\
     python3-pulsectl \
     python3-puremagic \
     python3-py-cpuinfo \
+    python3-py-ecc \
     python3-py-ubjson \
     python3-pyalsaaudio \
     python3-pyasn1-modules \
diff --git a/meta-python/recipes-devtools/python/python3-py-ecc_8.0.0.bb b/=
meta-python/recipes-devtools/python/python3-py-ecc_8.0.0.bb
new file mode 100644
index 0000000000..23600c4fe5
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-py-ecc_8.0.0.bb
@@ -0,0 +1,14 @@
+SUMMARY =3D "Elliptic curve crypto in python including secp256k1, alt_bn12=
8, and bls12_381"
+HOMEPAGE =3D "https://github.com/ethereum/py_ecc"
+SECTION =3D "devel/python"
+LICENSE =3D "MIT"
+LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D3799286261cc175242ef1b9ef893a6a=
b"
+
+SRC_URI[sha256sum] =3D "56aca19e5dc37294f60c1cc76666c03c2276e7666412b9a559=
fa0145d099933d"
+
+inherit pypi setuptools3
+
+RDEPENDS:${PN} +=3D " \
+    python3-eth-typing \
+    python3-eth-utils \
+"
