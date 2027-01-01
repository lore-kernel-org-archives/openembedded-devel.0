Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4104.1798774278892434171
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 19:31:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=gUn9Aew/;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38af265f23cso18855781eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 19:31:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798774278; x=1799379078; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nIV9V3FvI2Ryrwa4xf+u5XrFfhmGwvH4kJ7uOexgR10=;
        b=gUn9Aew/yynKdE5pfvSS6HYfRgfAgSUCHlSFI/8sy27z8MjaRoJkosFCGE8qVlsZfe
         mhgYFAtZuzJaR5dtUroQuTKQEKAPVajjG12Kba27N2B9xG43bQyb6hLHdjPOWyFCHhSP
         9xOz38Xq1cquQX6XSM0UvAHFMag6CQwRkrhjOuAeyF8F1gPYfcj1BPeKa54+PcqksgJG
         XKl+Vt2W/OgoyJlcyUCYjtjr0AVurCqcvykXORYDAS0dFvpf03maI1F03rJ4lZOR7keI
         4y2sKls5cyj+8VF9wCMFw7Ukje9IJJUA3NlRxuNwHIC+gb0Zn4Bj+SK796T3XbOjlKiy
         pGXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798774278; x=1799379078;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nIV9V3FvI2Ryrwa4xf+u5XrFfhmGwvH4kJ7uOexgR10=;
        b=T6Bv/g0+JdXKKw3Hq84s3j0V/+XKS+oTgJ2Qy8Ws4fFZWbwmtRBSiUGjZbAbdOk2HQ
         1Q4tHnITIowonpiO8n4+qHj//kSp461e4bMiwPgBu4ol2TXr0GaAeoMXLjO9lDD6EM/s
         bSDhsCjfxbtaHXWqm54NI/xIgReiQFuWOR5lJH98Rvc1LGdoQr8+uY4xXcdfsGSseDLr
         FktMnQp1vyUoI3OuyXMcZsvEnsWu7i448kyc/miNh0dbszHM1/QlknvQ37Cfo+HcLLD1
         Zr4X7GrkcuKVsjWtFNJMkNd9e7185Hk+SSQ06VgSXtMhA7o85uP+D56/sOAKg6nZ3T6J
         2LhQ==
X-Gm-Message-State: AB4q+uG58O0W8mEFm59qEdVLol6D4YGkfH+DQQSE60Vmu9OQChdZPRGE
	mNrWf95GejmyuVqZirlsaMkHCvghceDvSEwkPv8i5O/rPJj8Ww4QOPXW7iy/vTo/+Uk=
X-Gm-Gg: AZFdTZcg/AR8nMI7HTwHsnCJkDirLSP9RF6OFTSFGi/Pd4F8nPmlLiY92FPxAzBzUow
	1sEQT1gJjsaejFOpfCkq9/V7aGMotGpYnJKCXZSdHoFP27IZUKDki6ZueAo8blUETEY1VoLiY5I
	gbzlt/v7Ka+vyITwQRt/bjHSUrJmCVVAjbQwT1e0LE1gm02ZrdoEzgZzB7IeVta49OqJVeNSBhH
	VW9g1G0XDMZVV21DcIVCgMgo3+7WmGTs5h2vhhZiwDq7s8hdxyLuuKthtBZ5f28nm2xmA1DLZ2b
	YLyaTrSQzxAtrLwqd1ktwoaZohRUeJ8pYCmivU578e+T/hfVRR5KmBUpl3FtzfIiDAv3qSAv6vU
	Pk1OoDdNVOBYjZG1soBbfdx3EJnpuZhUtQ9+ni+mYIYAr2cnNQQkYWMD+Tn/RC1M/xVygHGCZAj
	6MXgGvwIo4tKNFSlQHCYGh4jVa8a9L9tajDg/zbNEUujCniww3bA2BUMvsu1Pu04lZxuOw0c1Dl
	SmA28qeELZxiw/UYO3ZNlzhb8DitPC8NumQvWiMbB3JRw5LEKUca2SJ9SeYk3DdeH/7beQwsFXR
	PVCjh845n6BnoJm99/AU2roxPUj6sPjrgUFK7wLyd5272OdCdbNJTk4xHb7NGH5YFQe1w3ZrSV3
	arTS4HbRFUuXNfZsRdhbUxFnm5Ehc/ZXb/PLGR2WUwPR2Lv+z0rBTEsvwMmnVrj5A0GQ505fDce
	TLY/eYtVKZx9Au1kLDiABshq+ITOEBke++25rQmfOaxSfjjWSszbmWGJPwndgq2WqNRwrfxGTRD
	1wxW5GzTjYcZErE9YXxAhmNSQW77MXeVHoF7Qi+ui0RzmlRORoKzHkLSvdYhI6RnU5YxJ19bwbh
	Nuv46WHhux9TV/zhulj7N7PswA==
X-Received: by 2002:a05:7300:cb87:b0:38d:675e:4dab with SMTP id 5a478bee46e88-38d675e4e36mr16141631eec.27.1798774278163;
        Thu, 31 Dec 2026 19:31:18 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm70817359eec.7.2026.12.31.19.31.17
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 19:31:17 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 2/3] python3-pikepdf: Upgrade 10.20.1 -> 10.21.0
Date: Thu, 31 Dec 2026 19:31:13 -0800
Message-ID: <20270101033114.501451-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101033114.501451-1-khem.raj@oss.qualcomm.com>
References: <20270101033114.501451-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 01 Jan 2027 03:31:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135245
Content-Type: text/plain; charset="utf-8"

Changes in behavior:
- Pillow 13.0.0 or newer is required. Versions before 12.3.0 could return
  unrelated memory as pixels for truncated images (CVE-2026-54058)
- PdfImage.as_pil_image() returns JPEG images in the colors that PDF
  viewers show. CMYK JPEGs used to come out as a negative, so code that
  inverts them itself must stop doing that
- a PDF with a wrong page count that qpdf cannot repair raises PdfError
  instead of QpdfRuntimeError

Bug fixes, among others:
- extraction of 16-bit soft masks and of inline stencil masks
- multiline and combed form fields were blank in Ghostscript
- characters missing in the font of a form field
- outline items whose destination or action is set to None
- lookups with a default in NumberTree, NameTree and Attachments

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-pikepdf_10.20.1.bb => python3-pikepdf_10.21.0.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pikepdf_10.20.1.bb => python3-pikepdf_10.21.0.bb} (95%)

diff --git a/meta-python/recipes-devtools/python/python3-pikepdf_10.20.1.bb b/meta-python/recipes-devtools/python/python3-pikepdf_10.21.0.bb
similarity index 95%
rename from meta-python/recipes-devtools/python/python3-pikepdf_10.20.1.bb
rename to meta-python/recipes-devtools/python/python3-pikepdf_10.21.0.bb
index f617b89cad..cb02220a7b 100644
--- a/meta-python/recipes-devtools/python/python3-pikepdf_10.20.1.bb
+++ b/meta-python/recipes-devtools/python/python3-pikepdf_10.21.0.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/pikepdf/pikepdf"
 LICENSE = "MPL-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=9741c346eef56131163e13b9db1241b3"
 
-SRC_URI[sha256sum] = "32b48c5a7b6b4ef62f85037762e8190546a3b8e7172a6aea50d655896ab8eaba"
+SRC_URI[sha256sum] = "174153d629dcc51951b3fe459bf709e4f332cb18a363122631c6731cd0fe6640"
 
 SRC_URI += "file://0001-pyproject.toml-Do-not-strip.patch"
 
