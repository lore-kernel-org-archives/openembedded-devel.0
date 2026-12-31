Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.34435.1798721624703543879
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:53:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=E24BO7o7;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38ab58f2d41so18874656eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 04:53:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721624; x=1799326424; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=solMuG/io2UV9WlhIA5ARgOvjOltwqhQroVN8TARKiE=;
        b=E24BO7o7nRFcJcsiVhoNKnmQGEnRwr5r52l9O9jvQhJmYl2cusuO02vlBHAvXW36Bd
         OVbq2PemDvzfdibbwEI3npoEqmmsvPOYnW+DcW7mGO+Knt53NSqoDflRESJpa/ofZNXZ
         l4UEvsU0m0v1VMga9BR/1j7OuDXrABsSOmMXzAz5fzI1yBS1krSuryLaAUfbhdFKU7Ky
         FnJrjoDRZRqSIMgdY+XnvbaPNQxE15ynWaGbx57zMIf42ZcmTBwqdsbyqrhfgL5T/eyf
         F6E+BUZbU0Oi2gbXyqR4OFZRa4VFPlFLp+LNMU/m/BtEh9RpkvfRd1z14J++zkORcX0Q
         K+fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721624; x=1799326424;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=solMuG/io2UV9WlhIA5ARgOvjOltwqhQroVN8TARKiE=;
        b=ygg0drlscw1Qjwikao6lINfwsDyTJsNYQR9l7iBAYYm0wHlae/zLSOr0adhOJcSOLi
         O2sXFWh2G9Os0s4CSTsJ5+Ov6kdEF48TV0NOrU/DPHphJK7ZNN9WnUUu8ZOykZOF7Zey
         u+Htu1jv+W+mAH2uzp9U/AIm5rK4jBT0Qic3WL8LdRaHSxj4gzx3sSV7PMDiVqb/aRg1
         xQJw+5xkrRNjln1S95/jSpzjReXZBr/wb+ob9LKCCWSV96iEx/V9wMOinEGhlG3edEBe
         Yh7Yr230FpNo3LbCkHKYLLH/3qtUlS3n0yvxhS6zZXYT1yJzIjPaKGHgLmYV5z4t0XaF
         AJmg==
X-Gm-Message-State: AB4q+uHFvwwsXDPvLcFzSlK7Q5giddBH0DsN+nT2v8fq+rrWDKlkk1RN
	XKWlyDZksHrqTj+Xzg0n8TU5Dz2rmtqTSaQJN+S7ly0vAwVPv/xHIynNvHZlhyxT/vY=
X-Gm-Gg: AZFdTZecxinOS7B7xt8CrATLhgmzNovEM7FdomMTdG4nAaDU+BxnO869JLIn1DpaZqI
	TLPN7yP3v8G7l031ISu+Anq1gQ+WhNXakcw2FXT3xDivgH6obtpzFV3T/N4yJ+pqdv1IucYrJfV
	f6Ug42FuHktvvitYVxCW+uDW4cqr4Xb0ixZOaXAoT+7yvyXHqdgBJlO44CFSVBDzjHx3eCUTTKk
	UN6zj8QTBR1elAS0AjIuODOJcq5Pnuh8if8U13FgdH78TILA+B3xLJnsL0BUjG+t2EQCN0gX+Dm
	d8pqc0uvTX2F+hX6ogHWPzhcU3XnTXqlQirDkuyLYhoTqs7atdVVUfji6MDKddP+5r0yuTKiBAq
	XmDHLOVdTT4rRIhFF2RbtQ2lrI1JjDOE0wfDJmeOhYsrusmLh3xaOrxkZGAFHCcIhIsC8Vngp/+
	yPlQiXl2ph8dyD77pPNRiesgXxN85e0zhLiwvdhCEAYPf4nVSXOYt7FiNy0GQvoPE8jYdsYeJ8U
	TdHHqpDPP4P6Ip25+vppB6cqoK0/gP+oRBzZrreR6qMxhfKIGY1AU72sCZbzBSmAoRvTFignzlX
	gBuqtaxr4szQGIYzYc9lb5C/dBXYxxBLFUr3OY1yHGA2vzTln1g8/7FgwZhusIV4Ifbfz/iBZH2
	tyzz9hqmn69epPzOD+Usacin1XKHlcka6f7DPBQVIpgaT5xSLIENrgJwcvER+eZcXHsMSrQk+VT
	AWlTq77eXKif07hGDUo87yqvQFcl9hDEWxrohegI125A2Pg5G9kAwsixaocGf5jYsISXdThnGWL
	yr4FanrfDGhOHcznwwTzGKUZ4idWhqEdKmCVVtIAjlnM4r/y+PowtQTDMj0c4Tt/iXeINyT4ME6
	ORLNsKIJvxz8vgRFdUumwJKWsA==
X-Received: by 2002:a05:7300:7301:b0:376:203e:7d7b with SMTP id 5a478bee46e88-38b181e9ac6mr39170276eec.2.1798721624099;
        Thu, 31 Dec 2026 04:53:44 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm65395548eec.14.2026.12.31.04.53.43
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:53:43 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 07/13] python3-pikepdf: Upgrade 10.20.0 -> 10.20.1
Date: Thu, 31 Dec 2026 04:53:30 -0800
Message-ID: <20261231125336.167904-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231125336.167904-1-khem.raj@oss.qualcomm.com>
References: <20261231125336.167904-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:53:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135228
Content-Type: text/plain; charset="utf-8"

Security fixes:

- A Pdf that was destroyed while its attachments, acroform, name tree or
  number tree were still in use caused a use after free.
- The functions in pikepdf.sanitize that remove attachments, JavaScript,
  external access and multimedia kept some of them, such as associated
  files of nested objects and actions in unusual places.

Each of the four test workers needs up to 350 MB, as with 10.20.0, so one
can be killed for lack of memory. Give the ptest image 2 GB.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-python/recipes-core/images/meta-python-image-ptest.bb      | 1 +
 .../{python3-pikepdf_10.20.0.bb => python3-pikepdf_10.20.1.bb}  | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pikepdf_10.20.0.bb => python3-pikepdf_10.20.1.bb} (95%)

diff --git a/meta-python/recipes-core/images/meta-python-image-ptest.bb b/meta-python/recipes-core/images/meta-python-image-ptest.bb
index 150415f41b..bbfd559fdf 100644
--- a/meta-python/recipes-core/images/meta-python-image-ptest.bb
+++ b/meta-python/recipes-core/images/meta-python-image-ptest.bb
@@ -32,6 +32,7 @@ QB_MEM:virtclass-mcextend-python3-scrypt = "-m 2048"
 # Needs atleast 5G to avoid OOMs
 QB_MEM:virtclass-mcextend-python3-fastjsonschema = "-m 5120"
 QB_MEM:virtclass-mcextend-python3-pillow = "-m 4096"
+QB_MEM:virtclass-mcextend-python3-pikepdf = "-m 2048"
 QB_MEM:virtclass-mcextend-python3-django = "-m 3072"
 QB_MEM:virtclass-mcextend-python3-pint = "-m 2048"
 QB_MEM:virtclass-mcextend-python3-pydantic-core = "-m 2048"
diff --git a/meta-python/recipes-devtools/python/python3-pikepdf_10.20.0.bb b/meta-python/recipes-devtools/python/python3-pikepdf_10.20.1.bb
similarity index 95%
rename from meta-python/recipes-devtools/python/python3-pikepdf_10.20.0.bb
rename to meta-python/recipes-devtools/python/python3-pikepdf_10.20.1.bb
index af5a2b259c..f617b89cad 100644
--- a/meta-python/recipes-devtools/python/python3-pikepdf_10.20.0.bb
+++ b/meta-python/recipes-devtools/python/python3-pikepdf_10.20.1.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/pikepdf/pikepdf"
 LICENSE = "MPL-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=9741c346eef56131163e13b9db1241b3"
 
-SRC_URI[sha256sum] = "35110dac7f5eb46454de5199eb29533b334fb59f2b3cfa642870a9ba3da97f71"
+SRC_URI[sha256sum] = "32b48c5a7b6b4ef62f85037762e8190546a3b8e7172a6aea50d655896ab8eaba"
 
 SRC_URI += "file://0001-pyproject.toml-Do-not-strip.patch"
 
