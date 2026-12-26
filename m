Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.39011.1798270095058135529
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 23:28:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=bhGB2ikH;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso6269584eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 23:28:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798270094; x=1798874894; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rrVk0Iutg2Dc4xa89CjbZ0LrdeiBrABp4haRuEt0y5g=;
        b=bhGB2ikHjMwn4wg90gUkFqVHCxgbOvMNXbxY7LA4GEtamcab7SeVUGiqCS/1qqNMHI
         J8PN3T0ddxrF1qNvSeyqsA7G2W8pvCMDL8hp5mAo2uOhCA7VhtBJFfVosTsJ9+ljh8cO
         8DbWQaFNly5He7k6Jiu1p0uVT3oDkvDumiIHlXxWNo/w1GuJ/Tddkx3wp96iAK/gOujR
         7WoOUgXiQPT4fn2gxPsvuMYuk7EE2yxuJ4o8Dvr9ZWk0LCNepIuMMwNenOCTUOQanxwh
         IEGPB1vPTEW1LPafbW7zcaSqq3yxoh5vZVRCPM9YKHSPtg49dt68ty6gXD1wfwW1ntKO
         2oDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270094; x=1798874894;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rrVk0Iutg2Dc4xa89CjbZ0LrdeiBrABp4haRuEt0y5g=;
        b=PIU0qxxywzG1bBpS/JhByXOpn1BROIc5SeXAtkAZREbDyL9p2jKzZ6LnQ3+rEA1N/e
         7FX0KvjKDKiXB0zjCezY9KmL8096w6w5buZ/rcUjK2+HzZcAqgxKhWkVJauogfr5uNjN
         3fSVqq83HSVyJ4oaa9RGLck84Ov2bWqGhDx4E5GjsQKNjzd2R4IL4yrnh/KNpC6fbG3y
         EUrkHfGzJOjtZ/YqR4PrDJwWZ7aqHECkkwSBDeUTQ8RICA63xvEuvD8Uxq2W+A3sXO1c
         pM+2ndwNkDp+a1d+UrpA7OvXLxEt8aKKUMFl+UEwKneErsyyXh0jvtusS0nd1qTcnT9l
         s7WA==
X-Gm-Message-State: AB4q+uFmq4gGMEIAR1cKOmk8SDR6eexcr1ADOW+agbRRHdWieAv9hFfN
	A2zYylmUrB74tSgaZaAouFzXzjTHqzNBnv5fYaJQdjnShhgxZaLbwzw8uZAKRcQevis=
X-Gm-Gg: AZFdTZehr45aYSbddbJkltHx5+xuwzLWaijd0YuixbDFbMN5v+uwHGpixKcdIm2hMSM
	IrBeTX9a0/svCOYhedEhqJqUErPK1Gvgq39pu0QvX1xroKyIYaGDfJvzy5lrmbBlX1HBIDSyKOY
	GXakHhja70QccyXF1FHZmZFATXfhfTJ0A8tpt0IS8Fz+r/gI8S8KT/D6/0j2DrUmmW+/uYbKs18
	KLPBxIyYJ9CVbFiT3pHqNHLcmBTE+Q7vz/HYxpSA81XYQGGsrsxKkmv4eANAQuoqt+g9YzaO2WR
	329EmtSaZ1wX3PhiSzw6f2AtjaEvplFcQI9hDVXDs0rvidiBEoKeA5+EFy4D1opieHAiJ9dOM9I
	9646IyueM7AV62gEb2jEgGmj+Jjc8Wr+NqyvufjUY6YlU0E1yjTlv/tOruXFjKHSn7uHPuq2keN
	ZdlLtwvUXmBVKBrXs3JRm61HvxnU4971KKcYqW5YD29qoXM3v7JTpDNGcE4ddWAZTKcOesAgVLB
	5rJ92rk8FerJJAhoKZSZp9yq3hZUDCS6HHQGBwnvOrAnZ/vgUaY5om5tsdRrmUwJkg//nEEvCNl
	fCL9Kh2c7rsqzBE4qLVaSDXLwmzxeV4Njqc+qMUdJG+5TEj/hw8IKzTyhX5cpoXwJGxBRtaJnx+
	4Xpo1mt/rg8HFMtk6B74XSSWPmQw1ibFslWm2ArbHn4MkMEsLLTBaRqRT7h7apH8K9UmGxUdMfM
	AcNnNZGrScKPht2RTpUNj/8z4fkZURfRQKP5DXKU5D24TXyN+O5cHxsMr+XTXMAKj/PHeG3EjpQ
	9pPrx/x75SMlG+bhVFpG5WSaP/IgGSmrBnrKf1Zwehd3Ts6kCgSIqxCHRzS2M81VhB1j6i2O5Gz
	Mc/Ht6QF1fwHk9QGUUh3BG1tzGTZaYwRurk4fBrM6V0gXLU=
X-Received: by 2002:a05:7300:bb04:b0:376:6530:248f with SMTP id 5a478bee46e88-38b278d5298mr19696256eec.24.1798270094248;
        Fri, 25 Dec 2026 23:28:14 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm20604021eec.7.2026.12.25.23.28.13
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:28:13 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 13/22] python3-pikepdf: Fix the ptests
Date: Fri, 25 Dec 2026 23:27:50 -0800
Message-ID: <20261226072759.648047-14-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
References: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 26 Dec 2026 07:28:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135070
Content-Type: text/plain; charset="utf-8"

Install the whole third-party-licenses directory instead of a list of
files, and add the timezone data the tests need.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/python3-pikepdf_10.19.0.bb                | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/meta-python/recipes-devtools/python/python3-pikepdf_10.19.0.bb b/meta-python/recipes-devtools/python/python3-pikepdf_10.19.0.bb
index 97ab0b7ae5..9d6604f217 100644
--- a/meta-python/recipes-devtools/python/python3-pikepdf_10.19.0.bb
+++ b/meta-python/recipes-devtools/python/python3-pikepdf_10.19.0.bb
@@ -46,21 +46,13 @@ RDEPENDS:${PN}-ptest += " \
     python3-dateutil \
     python3-python-xmp-toolkit \
     python3-tomli \
+    tzdata-core \
 "
 
 do_install_ptest:append() {
     install -m 0644 ${S}/pyproject.toml ${D}${PTEST_PATH}/
     install -m 0644 ${S}/LICENSE.txt ${D}${PTEST_PATH}/
-    install -d ${D}${PTEST_PATH}/third-party-licenses/
-    install -m 0644 ${S}/third-party-licenses/README.md ${D}${PTEST_PATH}/third-party-licenses/
-    install -m 0644 ${S}/third-party-licenses/GCC-exception-3.1.txt ${D}${PTEST_PATH}/third-party-licenses/
-    install -m 0644 ${S}/third-party-licenses/GPL-3.0.txt ${D}${PTEST_PATH}/third-party-licenses/
-    install -m 0644 ${S}/third-party-licenses/libjpeg-turbo-README.ijg.txt ${D}${PTEST_PATH}/third-party-licenses/
-    install -m 0644 ${S}/third-party-licenses/libjpeg-turbo.txt ${D}${PTEST_PATH}/third-party-licenses/
-    install -m 0644 ${S}/third-party-licenses/microsoft-visual-cpp-runtime.txt ${D}${PTEST_PATH}/third-party-licenses/
-    install -m 0644 ${S}/third-party-licenses/openssl.txt ${D}${PTEST_PATH}/third-party-licenses/
-    install -m 0644 ${S}/third-party-licenses/qpdf.txt ${D}${PTEST_PATH}/third-party-licenses/
-    install -m 0644 ${S}/third-party-licenses/zlib.txt ${D}${PTEST_PATH}/third-party-licenses/
+    cp -r ${S}/third-party-licenses ${D}${PTEST_PATH}/
     install -d ${D}${PTEST_PATH}/misc
     install -m 0644 ${S}/misc/pdfa_differential.py ${D}${PTEST_PATH}/misc/
 }
