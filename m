Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9268.1796284318087541239
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:51:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=xRspuuVI;
 spf=pass (domain: gmail.com, ip: 209.85.215.170, mailfrom: raj.khem@gmail.com)
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cde5a7d7849so6165856a12.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:51:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284317; x=1796889117; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IeKCdFnkisCzjaHEDewfGgQ6cQARhh1O44mhzVD/ldY=;
        b=xRspuuVIjmahA4RXx0GiDvvtfOGpcikXk97h92RzUnlrcSFa+HibG1vyJGD21XEzsN
         3bGjJRYSJam+BTgqVh230IUlawNsKti4ugRQchI5wruCNffiRsNFZkv/nT4VjwutrTRC
         JJeAuB8QBHxCN5qyFvOI2OlPEOIpK2UGPrznu37CQB2Qu9jYWyXQgjOuuyJCDvAh/Lr0
         vqxuLW1IS0ArnzSFnpWeR3r6T2Vp5K+PP6xqtTR4t0FnfAcqxwustd4Z7dNpLe7JVQur
         u8XnSknDouTcwAYBm/BeUOiN2BtM30Sx31phf+ClLmynOTwPEUISE2hxabpkQcYGl/wK
         ANyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284317; x=1796889117;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IeKCdFnkisCzjaHEDewfGgQ6cQARhh1O44mhzVD/ldY=;
        b=iG57Lp8JJNEVSpr5kRF3MmvR0M4b5DW9CRao7RxGMpEcYUnfYOhlvqVByTFEucWQ7R
         MEjVWpgbByDDRRjHT0MEZAUXtFqD1m0ujs9o10GAKAqcF7VPW65yDig4wv8vjg3xBNlW
         yPNJun2eDMCQsQ7Fz7gcd5DP00SpGT+4vevOk8j86frXueSvFGqBuw6p0uRMoGP+zBuW
         +k+an2jN3oLdgJy2O5aJdxF1qCwNwfSMgAioO/TnS/ksgo7TEwCKD1HjPgv46yFjRd8N
         0HPbn3hGvDfuhqHLMmQhNmKlBRFqP+SciSRUNoX2v8/l+SNnQs7aCd19UrgGifNq44jS
         w+xQ==
X-Gm-Message-State: APuU4Z/f+ozmWrD+DOvEnrTr8cdwyAYhChoyoF6NfcF0fjtEMJKjDhWG
	Wtm5TXGmNAP+fG9ZlX8NbJoICZjRA6a3o8P7fL/mjtk2w+/k9lp1DgR35RQp72r9
X-Gm-Gg: AZFdTZexdY9OjLhUJzss2pXOjbAzwglRWKal165UUft2Yof2zthjJPqEnwyxBS908dG
	aLlWACDsf6FhQGr19eeAG2SnXLwEdrdXnDlOzrqRot39/6qgJYmbqFTqajUV6//sBjnVyYLgoxU
	bfs4X9Zpltjb1sKOUERZVAhbbp/Rf0xNVoaQTH+nl69F3m3RY/vu/8kjJn+TJ9v7vWvgs2rKX3f
	tqwoc+62fTG/zb2O+UUwz+YG4lvG+iI88op6NvFgDFzkLArhelO/7pckSF+qh21GmWAovW0CWKA
	6NhcctnUIyeNqhkeSX8k8z0McsuPYp2uExC8A1bUVz/xEa+sP9Azcw3Wf89qwqdenSTEjOtThrP
	Z8bWQtEc+Cb6/CyTNLfAXhd8jPiluV2LtwpuIniKngn/AVLD/hXhXI5mjtF5jAEak9SN6z64re7
	8S33i0LNiow2Yz9AjyKYe+8LyYgdiIMvayRwX7NWrcOJZEYATwi+RjBxD8Jc6ldOFAbiB10ZtIB
	E8NEZRa21P4Q94n3GoVCKFV4kKaJoSc2uGf2BRfzPjDLe8xIokiDhLw2ZN5+lLd/ln6BhalQ9eT
	9Tvx03tKwHxc0D0+1HwJMPEylQovVufN/CnB1qT5S1CubrFP6KdUskLTO3ik4s6OCIUBXLCCKUI
	5lE+lS2c9VOeLQ+VtAS03PNVrkF+Ekk+Ok7LEvRqPHmbq/q5b2tmvKfBxixlcIGEjPo0JjOY0mJ
	54IEW33NRmVUF635TgkHtybbKTDrRdRo8AaK62IIBeFhGfHbm9u1YNSyyYAaJ/ryBH+xu5TMbmN
	ZwITzwCO331WYg95+QXjDb/nj9hPBlHITZOrVgx+pN9gocahzhFPcFFF1XM05UdTJDern7KgkJr
	ZZ7y
X-Received: by 2002:a17:90b:1c84:b0:3b5:4f49:b828 with SMTP id 98e67ed59e1d1-3b54f49bdb8mr17379218a91.67.1796284317376;
        Wed, 02 Dec 2026 23:51:57 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7996864sm3055198a91.14.2026.12.02.23.51.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:51:56 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 5/9] python3-marshmallow: Upgrade 4.3.1 -> 4.4.0
Date: Wed,  2 Dec 2026 23:51:46 -0800
Message-ID: <20261203075150.3403376-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203075150.3403376-1-khem.raj@oss.qualcomm.com>
References: <20261203075150.3403376-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:52:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133859
Content-Type: text/plain; charset="utf-8"

Features:
- Simplify get_value to match actual usage.

Bug fixes:
- Raise ValidationError (not ValueError) for NaN in TimeDelta.
- Fix Pluck handling of an empty data_key.

Other changes:
- Drop support for Python 3.10; the Python < 3.11 only dependencies
  (backports-datetime-fromisoformat, typing-extensions) are gone.

The build requirement is now flit_core>=4,<5 while oe-core ships
flit_core 3.12, so pyproject-build refuses to build. Add a patch that
accepts flit_core 3.12 as well; the project only uses static [project]
metadata.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...l-Allow-building-with-flit_core-3.12.patch | 25 +++++++++++++++++++
 ..._4.3.1.bb => python3-marshmallow_4.4.0.bb} |  3 ++-
 2 files changed, 27 insertions(+), 1 deletion(-)
 create mode 100644 meta-python/recipes-devtools/python/python3-marshmallow/0001-pyproject.toml-Allow-building-with-flit_core-3.12.patch
 rename meta-python/recipes-devtools/python/{python3-marshmallow_4.3.1.bb => python3-marshmallow_4.4.0.bb} (85%)

diff --git a/meta-python/recipes-devtools/python/python3-marshmallow/0001-pyproject.toml-Allow-building-with-flit_core-3.12.patch b/meta-python/recipes-devtools/python/python3-marshmallow/0001-pyproject.toml-Allow-building-with-flit_core-3.12.patch
new file mode 100644
index 0000000000..4ce1ecc91f
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-marshmallow/0001-pyproject.toml-Allow-building-with-flit_core-3.12.patch
@@ -0,0 +1,25 @@
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Tue, 1 Dec 2026 23:00:00 -0800
+Subject: [PATCH] pyproject.toml: Allow building with flit_core 3.12
+
+marshmallow 4.4.0 raised the build requirement to flit_core>=4,<5, but
+oe-core still ships flit_core 3.12, which handles the static [project]
+metadata used here. Accept both 3.12 and 4.x.
+
+Upstream-Status: Inappropriate [oe-core specific]
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ pyproject.toml | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -55,7 +55,7 @@
+ exclude-newer = "1 week"
+ 
+ [build-system]
+-requires = ["flit_core>=4,<5"]
++requires = ["flit_core>=3.12,<5"]
+ build-backend = "flit_core.buildapi"
+ 
+ [tool.flit.sdist]
diff --git a/meta-python/recipes-devtools/python/python3-marshmallow_4.3.1.bb b/meta-python/recipes-devtools/python/python3-marshmallow_4.4.0.bb
similarity index 85%
rename from meta-python/recipes-devtools/python/python3-marshmallow_4.3.1.bb
rename to meta-python/recipes-devtools/python/python3-marshmallow_4.4.0.bb
index 67263d6dd9..309be0d3c3 100644
--- a/meta-python/recipes-devtools/python/python3-marshmallow_4.3.1.bb
+++ b/meta-python/recipes-devtools/python/python3-marshmallow_4.4.0.bb
@@ -6,7 +6,8 @@ LIC_FILES_CHKSUM = "\
                     file://LICENSE;md5=27586b20700d7544c06933afe56f7df4 \
                     file://docs/license.rst;md5=13da439ad060419fb7cf364523017cfb"
 
-SRC_URI[sha256sum] = "fb6b8048af08d4ab061610d5b7d3696a7e4c95337dbda880edb9f95812cabc20"
+SRC_URI += "file://0001-pyproject.toml-Allow-building-with-flit_core-3.12.patch"
+SRC_URI[sha256sum] = "9e6ffa8511012ca89732324c1c253efd7b4d35632dcbdf80aa793fe01804af3e"
 
 CVE_PRODUCT = "marshmallow"
 
