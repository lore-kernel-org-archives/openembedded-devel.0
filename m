Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10350.1797657127887757060
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:12:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=abSGSOIB;
 spf=pass (domain: gmail.com, ip: 74.125.82.53, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a2761c69fbso5914498c88.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:12:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657127; x=1798261927; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=So9dt5bAW6MJlMpr5KFDAmQIj8V2zb81ZcHbHqmi/q8=;
        b=abSGSOIBVhZm4a1dEldWaAZDKtDOJKVuTtgN7hDQ0jpST7c7e+hYJQX+ysPfB4nVpT
         E9B1iDZUny/m2XR3VRyl8NW/FJfkGjVkmFc8rS+UsVs8X9zLZgHzAiE8DRUSZMW7Q5IB
         dyzHF6aYjHvELTAeat66urES+v9u4s4+e9M6SmNXdhDi7i8NCHS+Kx1h1hOPHfu0/3Cw
         j7Mwx59X391PQmmjTnw9mwhR7rwvT1awmrcW6oIKr3EDhVa5HE/y2n8/yq1DCWBzNCUP
         0DLujR7oyHsCySItTcqPwOMYs3bdyeBfs+v0scDqWbZg+feL2JEQWvJlDLe87A4/b1ty
         OpGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657127; x=1798261927;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=So9dt5bAW6MJlMpr5KFDAmQIj8V2zb81ZcHbHqmi/q8=;
        b=urKEKrARxZ6un9mAAzddIChQprxZmCvXj3zOFh28BgEo0Yjz7l8kovCdQ1HVTcbnwb
         xtWLDioyOFrkgJe2yHBwmck8pBzz/RvOh9vldhxtiTvuGxFNLPDMtJbN5clRVZ1j8rYU
         5M3Zaw9sYmEG8pFIPnhXCouP1eVgT8QGDZRastjWV6y8cG1RgyFIgoYftQDquCLmzyhK
         BdJPivaqiSZdNxw/a62D59iLcwjfcUIsszN7I1GXQ7JiUepKcAGohfcVYA5ot6wfFhyM
         Uyv3edLOXi0tVcAv/oRy7qHduavu2LsQ2Jv+Fpawfj7j6VIZDP+p5o8mc/vvTK+lI8mi
         ng0Q==
X-Gm-Message-State: AB4q+uHAEFS3bRI0xTRSSvgJ8+cyU1QW9sV6Avxo1qc5/+s95VaPr+vb
	TCiGxzPfSINKRRK9jN5Zm+gfu/s1JFEw/QRpI2PiOANUCvIwnYXkMzuM9cP3rfqWDPc=
X-Gm-Gg: AZFdTZc0rfn0AJjIcG7/vvArsNrXec0T+mRP+c7YLvywMOq5L9EFTbo59sTa+rmg3lD
	xKbLqELUTGzeoz7zrg0akoDxXKQgg5flbxCpaq619mtwp8CuFa5ZhnMOYeGjfJcr/ZLA3sB8svd
	tciDTKpWGl3oswz6McopzpXymI5T9gxqEYzsqHtvm8ODsjNovIESop6CVthdH8zGcKOA2SyxgLf
	IQPiYbeUDeL+Oflx/myfyL4Zdo9Qc4jiKWf1CNAbS9iiwEX8kMGgdgbxX5aJgR0d8dxxq+sWbmE
	dYnUs2C74bz6R6TSS9dNWh03josGNmCQDkZ/i1dw56h0yv9oWsYOya7oAgk4zNmkuZ3HxV4Zvuo
	cL2VdDlQucanYTces7wS/vW8ffESI1YTsPbhDDrIynUVvoiflGobCqVaMKQnh9kUCr6KCAlcSD+
	UF1GDb2VDUHD6+H2onpUzKJJ8Dh+14a9qNHuIXDCakNn1RZHKyjohACtZUT2ER1BuAer6eqAFdo
	fWEQO5USt5BThldsqCfq8V7Xs4p8Lk+IGhHhsrMkYfKfGvDj0+Qav/dT11+ueSutWC0c9r7qALd
	db9yxELCeugJUytuz8j32xU0GhQm5XeIqwbsnPLQLFgSRYesRmjhoSUojVemcer6go6ECOKgu/3
	dehu6xbzAxlwMAuhN58jmwW5ntuO0/UCewUyiii6gZ2nGwJCOnk4kkkcieMJr7PjETvb3zCFt7X
	gKS6E6LNHhgBCqKpJACBqn9Dmvn2QyWMXR8LCR9u31opWrLKz6kH2dSvHqGD2Qw/yCynKKhCH7h
	ocXDG28KG6Dx1j9jk8bbJmd8gCRqTX6b2ipJiVDwwOCdssv8KBXrSCL3bJToBS3Dab/VBL5P5Am
	Wt2ZPJIm1oH/o28aH/eosSHLSA==
X-Received: by 2002:a05:7300:fd08:b0:38a:43eb:5cfd with SMTP id 5a478bee46e88-38a9a01afb0mr1498432eec.10.1797657127264;
        Fri, 18 Dec 2026 21:12:07 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.12.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:12:06 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 21/32] python3-fastapi: Upgrade 0.168.2 -> 0.168.3
Date: Fri, 18 Dec 2026 21:11:33 -0800
Message-ID: <20261219051144.75146-22-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
References: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:12:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134688
Content-Type: text/plain; charset="utf-8"

Fix Depends(max_concurrency=...) with postponed annotations.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-fastapi_0.168.2.bb => python3-fastapi_0.168.3.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-fastapi_0.168.2.bb => python3-fastapi_0.168.3.bb} (95%)

diff --git a/meta-python/recipes-devtools/python/python3-fastapi_0.168.2.bb b/meta-python/recipes-devtools/python/python3-fastapi_0.168.3.bb
similarity index 95%
rename from meta-python/recipes-devtools/python/python3-fastapi_0.168.2.bb
rename to meta-python/recipes-devtools/python/python3-fastapi_0.168.3.bb
index f85d7f13f0..bc6a8a453a 100644
--- a/meta-python/recipes-devtools/python/python3-fastapi_0.168.2.bb
+++ b/meta-python/recipes-devtools/python/python3-fastapi_0.168.3.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://fastapi.tiangolo.com/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=95792ff3fe8e11aa49ceb247e66e4810"
 
-SRC_URI[sha256sum] = "dd88e50ac4a628d3a999bcd7ae8f466a222afb1934ec9fea9387dbe846abfe75"
+SRC_URI[sha256sum] = "cf94ae7ed632d1aefcd67c57367eef87550e553be913298775648f731fcc6c02"
 
 SRC_URI += "file://run-ptest \
             file://0001-tests-Accept-timeout_millis-in-LogRecordProcessor.shutdown.patch \
