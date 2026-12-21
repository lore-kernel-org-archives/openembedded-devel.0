Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.47390.1797848271873771248
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 02:17:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Irqh9hc1;
 spf=pass (domain: gmail.com, ip: 209.85.215.174, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so2319918a12.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 02:17:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848271; x=1798453071; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s3wNmVESg1CbvCCle4/NT9JMFg21QSqlDLxLFxMN1ww=;
        b=Irqh9hc1uOolNaJh8j66t4KatANJ4GHqY1O+QNB2g6fVvINcuQkIlD12aNxW69FuHx
         oPCoH0//G0ytX8sPd+ZhKw0Go5Sw81XQX+6EyGzvT20VrOB4UKeteayT9vQ0AdNt+c3F
         13tFTsm+ToySN7lQEozrZflp5iOnqe5+KXSaKE+Jx1s/8Y3zCqy+UChqiPWnJwe7ezro
         Tv6p86g9/kOkve9NuhBIZtiQblw3xoAqbBgLAeDCsgopvMmXuNKJ6HMMnIGsyQllhi//
         wCtdYqm9D+Hq7OLdBuGwqG1tEYHggR4Uw/aF2NT65pCBz28wLwYFn0TX6yNSgp/8IhHN
         KWEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848271; x=1798453071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s3wNmVESg1CbvCCle4/NT9JMFg21QSqlDLxLFxMN1ww=;
        b=BSjsLPJFYqKSthIFzEeUe9+sxbcOGKQVxSD8y2J4hgl9tFRXXS/dlJyav9ZF6Zq1i8
         W3S5+KHhPBMrVwk9TrOi+hZejDmyMTu3DDga49l6ZtDbBcNi9Ho1BQ7JY8d46Zn1JNEG
         bB/hQT29wG9jsFbMF4RVullphTELT4HM8SU6btaWcuZdW1sM6lWh+yp6i/uINzqVjGrh
         bRxNinEHBy3217BtJQKecPkbATYozr5++eFdUh8VDEfubsEs9mhLLwu65jhBn78ICQ1D
         VL7iVnxGu5ZuMDuxlUHWHVUsxH8tR7NjpGuOTtiAwJ7jFN7zjDp74gR6j7naNiXnXcwU
         Gk3g==
X-Gm-Message-State: AB4q+uHWp/drtUiBgAXgCfYdaoHwJIfyygAlntVdU3yQHf6bje24DWal
	o+UdV/Ivu9MXQUdxaTicqJJQBoEdKjLxQip7fCDSpx9PpPeVS+waxEVcVvalJw==
X-Gm-Gg: AZFdTZdi+cAb4CiBFOSfa34MQCL8amLP62tmSTXtfzJgZUZBUrTwzFu7Uuhg3cR3fGv
	Qum91+TPHLxMgbyi8D6hOkcjRHdoY9bvvZNXuWyiK/4lVFm7Ej0Xp9mJ0GRHtzqzOEWhMAb4OkS
	D7EzCsFImNz3DBu9d0RZE81n4TLWm1tii97rzEvxhBjWaCpFBhSfxu/7Dama1K/wpNTs94QZSyC
	zj/8l3e/lh12NxzcccuM/L9wX5RkFqKA+Xxltedj4VBE+fg+LxZtFp501v4Ob2DUe6Pzd6Rw8HK
	vTaIlYvXAte2pwgzBKkGhOlWyY25txPl66fyMvUYfFbjwwxmISu8e0DD3UB4mw7V1PEtQBMlJ2/
	wLkvPbKpFHopuYLjiz6Bn+HP8s3CKNe++JX64eQBY54vcMZekeCG9LT2lHESlRShD0PHiyfuhbb
	QING/NoEbQcXeRfaqhnyaZ/5PfHeXdgsSoiPy1LogXAYjin1DpH7XWf5QIffBX25bEDV4Af3sGw
	PO+T0sLyDXygC3/2CFRiz+2+Mz1NN10Y02gxrxw+xPmSN9GgqEGIy2vmVvdSVTgLPph+OWSJRTM
	oyq1AOkO2jG7De2F2xcwzVYx5sbJpOxNwEtY0vRc6bffk/yt4Z4qkpZ4JOam+IWyh1v2jJOwUgB
	ZLswkH1neUTSmpml5nzSHXNaD6q02fJJL2xs0QrofSZI7HEyhFoeXtsCGDMbJm56+aw==
X-Received: by 2002:a05:6a20:3d0b:b0:41d:6ff5:ce41 with SMTP id adf61e73a8af0-42cb787ca8fmr5616958637.82.1797848271110;
        Mon, 21 Dec 2026 02:17:51 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm5374566a12.11.2026.12.21.02.17.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:17:50 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Peter Marko <peter.marko@siemens.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-webserver][blacksail][PATCH 3/25] nginx: upgrade 1.30.8 -> 1.30.9
Date: Mon, 21 Dec 2026 23:17:13 +1300
Message-ID: <20261221101736.2032361-3-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
References: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 10:17:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134734
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

2026-12-09 nginx-1.30.9 stable and nginx-1.31.11 mainline versions have
           been released, with vulnerability fixes for use-after-free
           when discarding request body (CVE-2026-137663), segmentation
           fault in TLS 1.3 keepalive connections (CVE-2026-141128),
           buffer overflow when using underscores_in_headers
           (CVE-2026-141132), memory disclosure via $document_root
           (CVE-2026-141133), use-after-free in HTTP/3 with OCSP
           (CVE-2026-141135), and buffer overflow in the
           ngx_http_mp4_module (CVE-2026-141138).

Also add CVE_STATUS for fixed CVE, similar as for all other recent CVEs.

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit ba71952e8ed82bd0b2b4531f1ac8706b98c9f1f3)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../nginx/{nginx_1.30.8.bb => nginx_1.30.9.bb}            | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)
 rename meta-webserver/recipes-httpd/nginx/{nginx_1.30.8.bb => nginx_1.30.9.bb} (68%)

diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.30.8.bb b/meta-webserver/recipes-httpd/nginx/nginx_1.30.9.bb
similarity index 68%
rename from meta-webserver/recipes-httpd/nginx/nginx_1.30.8.bb
rename to meta-webserver/recipes-httpd/nginx/nginx_1.30.9.bb
index ef737edcf9..07f90f59fb 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.30.8.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.30.9.bb
@@ -2,7 +2,7 @@ require nginx.inc
 
 LIC_FILES_CHKSUM = "file://LICENSE;md5=79da1c70d587d3a199af9255ad393f99"
 
-SRC_URI[sha256sum] = "f867314ada32e717b949930859656c48a72dc6657aec598db58af2f98a40e1c1"
+SRC_URI[sha256sum] = "ac9d2bdee6da1f98e12eedf25775048dab2ca2253a4979f54f0402eaaf414039"
 
 inherit upstream-version-is-even
 
@@ -21,3 +21,9 @@ CVE_STATUS[CVE-2026-123634] = "fixed-version: Fixed since 1.30.7"
 CVE_STATUS[CVE-2026-123640] = "fixed-version: Fixed since 1.30.7"
 CVE_STATUS[CVE-2026-125283] = "fixed-version: Fixed since 1.30.7"
 CVE_STATUS[CVE-2026-132779] = "fixed-version: Fixed since 1.30.8"
+CVE_STATUS[CVE-2026-137663] = "fixed-version: Fixed since 1.30.9"
+CVE_STATUS[CVE-2026-141128] = "fixed-version: Fixed since 1.30.9"
+CVE_STATUS[CVE-2026-141132] = "fixed-version: Fixed since 1.30.9"
+CVE_STATUS[CVE-2026-141133] = "fixed-version: Fixed since 1.30.9"
+CVE_STATUS[CVE-2026-141135] = "fixed-version: Fixed since 1.30.9"
+CVE_STATUS[CVE-2026-141138] = "fixed-version: Fixed since 1.30.9"
