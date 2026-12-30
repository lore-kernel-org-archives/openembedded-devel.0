Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8647.1798599041316396265
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 18:50:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=At7xvuKT;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38d387cb0a3so2963063eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798599041; x=1799203841; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zhr6iciAnXquC3brxe6n17i5uqMtGN5mACGbVmD3HHc=;
        b=At7xvuKTQJy0weFTG+MCn647yNqCUJjYXdluvuzpPZpr3GVQ6J3sLyvde3OOSzdWOF
         y3hFG7X4XEqGR60PJbk5Bu4trOXkYAXQ5mn0o91xmdXUT+DvILPCqTmfMNpahDZUDbNI
         eCDuwfuMxhlx/wIgoGAFZqc+LUP/RHG7qVxFUrcQ5Cuid7FU6cyz6SP8pt9IgDyaPAdH
         GBuPF+FwUvxugTJMTywdcJgq5jZEEojcPi+L3F2yI1GLDnXTOy/OTOloOvVnfMgju1dJ
         ivqjLr/EHRiCDS63pkkpSfk1UJ+jEEzW9/9yzMmkCVHjo3gGJCIUGUGByjRLTcngSi1J
         tX2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798599041; x=1799203841;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zhr6iciAnXquC3brxe6n17i5uqMtGN5mACGbVmD3HHc=;
        b=n8Xr/jsBChoUrrm+8YQVrW8f86oieTyY2w2ZiflkMwCUQ5woIo6hh1wcJ+R5+AcsSM
         GoJzs9ho6Tl2awtVusUbFidfWagxqLoHA0WpJ4uSRVV4ajaW475KwXLTlSonhqktCcu2
         89Vp3BiwN9La2sws+Dm+vuXF0My2aUsBuByBmm+JzkIJglK+LtiC/sE2OhIMbMa5sd5C
         nIVpZqcUPYYyXMLm2i2FoVMeixThj4blZqQ2e4yP4h3twQgsroqigyP9Cs2pLYpswROp
         2B1/FbuB+kGGzLVQb5jiODrCbwbzbI2MNQx+Ny0L6HIW90bqAhiOJfTro0CPM7lMP2Cs
         wZXQ==
X-Gm-Message-State: AB4q+uGfsga0q4mR57NVskJ3eQhRm3eVRdYVFA59bvHm7UGWHsOqnYpK
	qWJq81Knj1vz6fo54h+zyIlzSCrRfIQnFaVD2GkXfN9NZwYtS5uwhcCvvmX9ighcZ0g=
X-Gm-Gg: AZFdTZe+43u/QKoShVq4UYdk/fnkXjZViiDrdsTouarIZIArAN7GPq1DdPW75AHmhmx
	LCLLDKV12u6BH2IRldnudn7ImcFQLDXSOKQ1fjF5RMv37sdFCJbcc3nALQ7XETHF4+QuQQkAMe4
	r8aXtoOkGEp5088uElwxfi1X6qQvIQiPwbbpRda62Ue9xSkPX600CcsMnB8ws45PkBP7BNO5Tnp
	RzFlMAHe7x/nF5nDujR27+HQfm0BBmnn+ugD8gc0nuH8mTRfkQZpjDA24bMa5fZlFD+HA5HbJ0+
	2f3rKY05o9jrLgWxg/bqwXZL3iNNwpuHeZw7cUqrgiPRpjsC06Dvu2AcUHxP6p/31M2B9tKiuHb
	Boa/gJrobbSOMlfkkf/OyUqMrUfCxRBGxG5sWEorXultndheHMyxG/QimMmDs6ti3f9eMBAzOrh
	6SfWjuCwdFGPcWAf1ucswCuva/IjbSoJcqKNOiqnts5MvgjdBy4SrlOH7dQglFLI8H7kFFumxmB
	omcHEELfVevcIVKYbuO+hDO/ClNxfn+FQi7NtJhMV3I9yXfXC7AMJ0XVzn5r6MWQeBezKi9SN5U
	RuggY1BFCwheCP9mV92Edom4ipffiusn9c+dDIiJxuotQmDfro4iQMw0MSx/Owh4maPtFYPyTyX
	SI3cqwsK4+tdfQGX0wo0sdk+8MwAi+GvxtnFvGnX6BJLefKk1VXpZk+hPU7LxhGz3CVXGJMpj5G
	KNj1zILrKCzWGWm9ep40gPks7L1YjQJ2+02QBakbDS02lumTDtiZTAxiGdfT6eFHb5DB9mGinsx
	WQz0/afbfrrAZHImOv2nuRSpnvohgZC5rWO6c+dXTsKAHPi7Y2fxunN9Xlt8i+vb7hddJFAEqJ9
	yyIJbJcmSzMpzWVzOQ==
X-Received: by 2002:a05:7300:dc05:b0:389:9ebd:5538 with SMTP id 5a478bee46e88-38b145b4eacmr37421585eec.0.1798599040628;
        Tue, 29 Dec 2026 18:50:40 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm101795977eec.4.2026.12.29.18.50.39
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:50:40 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 4/5] python3-types-setuptools: Upgrade 84.2.0.20261204 -> 84.2.0.20261229
Date: Tue, 29 Dec 2026 18:50:34 -0800
Message-ID: <20261230025035.67221-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230025035.67221-1-khem.raj@oss.qualcomm.com>
References: <20261230025035.67221-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 02:50:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135165
Content-Type: text/plain; charset="utf-8"

Only replaces the FloatInt alias in the msvc stubs.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ....20261204.bb => python3-types-setuptools_84.2.0.20261229.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-types-setuptools_84.2.0.20261204.bb => python3-types-setuptools_84.2.0.20261229.bb} (75%)

diff --git a/meta-python/recipes-devtools/python/python3-types-setuptools_84.2.0.20261204.bb b/meta-python/recipes-devtools/python/python3-types-setuptools_84.2.0.20261229.bb
similarity index 75%
rename from meta-python/recipes-devtools/python/python3-types-setuptools_84.2.0.20261204.bb
rename to meta-python/recipes-devtools/python/python3-types-setuptools_84.2.0.20261229.bb
index 38ba941e0b..a3c637ca7d 100644
--- a/meta-python/recipes-devtools/python/python3-types-setuptools_84.2.0.20261204.bb
+++ b/meta-python/recipes-devtools/python/python3-types-setuptools_84.2.0.20261229.bb
@@ -6,6 +6,6 @@ LIC_FILES_CHKSUM = "file://PKG-INFO;beginline=6;endline=6;md5=320eb2c24b8d2e890b
 inherit pypi python_setuptools_build_meta
 
 
-SRC_URI[sha256sum] = "3965c19fe0184d73df7f3b1852e284491233b9b091ee036f0c26b80544c51762"
+SRC_URI[sha256sum] = "c9845a6596eeb64b18e87e5c5d6dd18c3c826fa93784ed39f34822a8956d0356"
 
 BBCLASSEXTEND = "native"
