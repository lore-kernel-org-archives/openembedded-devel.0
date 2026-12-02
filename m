Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.30592.1796191572457766123
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 22:06:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=mBvBmWR3;
 spf=pass (domain: gmail.com, ip: 74.125.82.52, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so7308079c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 22:06:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796191572; x=1796796372; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZGayqYlcExS+YpFawT7njmx+aG3mDoR6TqiBPvLny1Y=;
        b=mBvBmWR3pnVWBWjmIki6Y0iuB4ZVXi98xOvk/dVbwhNHVEGM8GeGqzmNVs+nIuePi9
         OgSxhNM9m3NsuHrDs3VFpDGakWTt0YkYPUptoytA3wh2ONzQy+WXkAoEO+vpNrvqjA5/
         nfPsFDSBK/ArnykSFyGRU+vPM0hpHPpN1t+bPjQkFk/oDYTVoYLjOVvvBYavAJno8aVp
         tPEaZoGkhoDKahpngySKi9+cviKUDL283XzrzdE80cJjsDunkCfN6SGqPustjI34jghX
         D2bq8ombX3mLpfdvk91Wxv8WUq9E5++gQ04RYDJEWkZnKo5qz/Dt0FIV1z1OezX1VMRi
         SGCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191572; x=1796796372;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZGayqYlcExS+YpFawT7njmx+aG3mDoR6TqiBPvLny1Y=;
        b=lZ18pukTg30RRfRlezaCD+Py+3tpqsts8LGV/fSUajLKZd6Mtw+Ktfdsaow64ZhcXC
         aNUjjQnY1HUo33EeRgpLsN9MXfNjvu9yx2XyMEO8kWdhQYVgJQzMCpATp82+1CdEgfLv
         vKqY5LmLq07lqvi1qCwQBUsTg2+3AQm8sZDIRSnJoZ/a5+g8pJNZ87pnxVJngpvpXeGf
         1JwReK7xjV9ief0PI88CxK+Plaf5E44Xh64Pe1Wg05+kow7quFJ9lKnSo0+taJc6shbW
         W+BKFUh+dOQc+7p1ulvq3kli7GgcrolznyhK3DbEe9M8yhRGhYxYqA6QJBMBxPqPazo3
         Errw==
X-Gm-Message-State: APuU4Z/O0VFXwP6hEaDcqV3uYBjvIGAyxqrtwP/5p+Q/4LoahEEv7Ayy
	w2b/nnf7WjE9DWQldXPOevJdgIYklQck46kkhFqOSsdxlT3JqufQlcx87lQzaak5
X-Gm-Gg: AZFdTZeXGbV3OPmJMv4j4Ysr5tkXZ0RtF0wp5ZPyQmzCYRMQcryvEed5qgtBBzCEECd
	G4w6yaRuan8Ts6qgBAsb6CzDmd2gL7w2bl6/mXyaTewfpwpHtwAjZ6hGNJGyybbPCjUhrB0JOoE
	rWLdK+vRhcwq/QY4Woyd/LTxRVgDnJHBSaa/xaPN9mlUnLeNPVEe6wYqP7y9sxYlgLvyvX1Dai8
	2JSBVbBRdlKdG4Hk4q/lNCQAArrkxwsu5TogCaXyS7vP9lmPJ4Vb7HYnTAr1MhTyI7le9vgfHt1
	59tpOG+BWLio6FF+/zTsxRRm6hA6CYXGdoZeGg+x03rHkmNQDbpQ1g84Bz3w32nNdTnNxEzutea
	so+4LG9Gtst63BKinLl3W5VXeQ8G/Eou+qNjM8JvRqOKDNqLgT9jeIp24k+c2WRteX6gX4kjSon
	49M8T5eij7prI/2vkSK1+uplYwZ0Kpj1eGXlwJVO3yvr5Z3juTNlLD2aRlwEMQsKgf2yeCbrFLD
	bV3w3AZwwz4Rrl1RWdd5fB5hUhSnBUmEnw1PhM336h50rdYsCzD5Gdevat0o9wxQU8sGH8VFftm
	REAoAZqGIz2vd7EiMG7ECpFZtlritNagjgP5q1d3b/XmzDI2AUmN4haXH0GEDY0QOxEo7FaG76E
	Svc4vOw1vgNF9AjxSjEy7n0I0Mww8bc556DJZDezgF2qNOtUYvrz4h/lX6nB1eu2nyS7bf/HFj9
	fGlYwlUl13V6LqhKv94KvzORGe4ehIDIq1A+QlNLKWM6PWarx5/PKKJt88QAK/UkKy7u1LLFlfl
	UXVlVcQll1xJn1LKtJfK1y8K2Pcx59REgG5p9b+7GTbO7qAWM1eZAROc2Xq+/7nA86otTuYl9NZ
	j5mskA==
X-Received: by 2002:a05:7022:3d14:b0:151:6e80:baa9 with SMTP id a92af1059eb24-1b55687f17dmr53883742c88.12.1796191571811;
        Tue, 01 Dec 2026 22:06:11 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm90497683c88.8.2026.12.01.22.06.11
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:06:11 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][PATCH 5/5] cim-schema: Upgrade docs/final 2.40.0 and exper 2.50.0 -> 2.56.0
Date: Tue,  1 Dec 2026 22:06:05 -0800
Message-ID: <20261202060605.3378483-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202060605.3378483-1-khem.raj@oss.qualcomm.com>
References: <20261202060605.3378483-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 06:06:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133809
Content-Type: text/plain; charset="utf-8"

2.56.0 is the latest DMTF CIM Schema release; the MOF archives keep the
same layout (top-level cim_schema_<PV>.mof plus per-area directories).
Derive the cim_schema_vNNNN download directory from PV and drop the
deprecated md5sum entries.

dmtf.org only links the releases as cim_schema_vNNNN, so the recipes
stay UPSTREAM_VERSION_UNKNOWN and need manual tracking.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{cim-schema-docs_2.40.0.bb => cim-schema-docs_2.56.0.bb} | 5 ++---
 ...cim-schema-exper_2.50.0.bb => cim-schema-exper_2.56.0.bb} | 5 ++---
 ...cim-schema-final_2.40.0.bb => cim-schema-final_2.56.0.bb} | 5 ++---
 3 files changed, 6 insertions(+), 9 deletions(-)
 rename meta-networking/recipes-support/cim-schema/{cim-schema-docs_2.40.0.bb => cim-schema-docs_2.56.0.bb} (63%)
 rename meta-networking/recipes-support/cim-schema/{cim-schema-exper_2.50.0.bb => cim-schema-exper_2.56.0.bb} (76%)
 rename meta-networking/recipes-support/cim-schema/{cim-schema-final_2.40.0.bb => cim-schema-final_2.56.0.bb} (77%)

diff --git a/meta-networking/recipes-support/cim-schema/cim-schema-docs_2.40.0.bb b/meta-networking/recipes-support/cim-schema/cim-schema-docs_2.56.0.bb
similarity index 63%
rename from meta-networking/recipes-support/cim-schema/cim-schema-docs_2.40.0.bb
rename to meta-networking/recipes-support/cim-schema/cim-schema-docs_2.56.0.bb
index ea4a480875..fb1b101fc7 100644
--- a/meta-networking/recipes-support/cim-schema/cim-schema-docs_2.40.0.bb
+++ b/meta-networking/recipes-support/cim-schema/cim-schema-docs_2.56.0.bb
@@ -4,11 +4,10 @@ SECTION = "doc"
 
 LICENSE = "LicenseRef-DMTF"
 
-SRC_URI = "http://dmtf.org/sites/default/files/cim/cim_schema_v2400/cim_schema_${PV}Final-Doc.zip;subdir=${BP} \
+SRC_URI = "http://dmtf.org/sites/default/files/cim/cim_schema_v${@d.getVar('PV').replace('.', '')}/cim_schema_${PV}Final-Doc.zip;subdir=${BP} \
            file://LICENSE \
           "
-SRC_URI[md5sum] = "3d01940bc1085c6c42184c25fb61f739"
-SRC_URI[sha256sum] = "3174cf0f8657b19d80dc59e184778d8e553da424728cb2966fe9d5428dd84267"
+SRC_URI[sha256sum] = "1ed1ffee8e131dc06914b302c7d6753abc3205bb4d2047d428f1a1a2aeee7347"
 LIC_FILES_CHKSUM = "file://${UNPACKDIR}/LICENSE;md5=eecc6f71a56ff3caf17f15bf7aeac7b4"
 
 do_install() {
diff --git a/meta-networking/recipes-support/cim-schema/cim-schema-exper_2.50.0.bb b/meta-networking/recipes-support/cim-schema/cim-schema-exper_2.56.0.bb
similarity index 76%
rename from meta-networking/recipes-support/cim-schema/cim-schema-exper_2.50.0.bb
rename to meta-networking/recipes-support/cim-schema/cim-schema-exper_2.56.0.bb
index 041702795d..bcbc47e0eb 100644
--- a/meta-networking/recipes-support/cim-schema/cim-schema-exper_2.50.0.bb
+++ b/meta-networking/recipes-support/cim-schema/cim-schema-exper_2.56.0.bb
@@ -4,11 +4,10 @@ LICENSE = "LicenseRef-DMTF"
 
 RCONFLICTS:${PN} = "cim-schema-final"
 
-SRC_URI = "http://dmtf.org/sites/default/files/cim/cim_schema_v2500/cim_schema_${PV}Experimental-MOFs.zip;subdir=${BPN}-${PV} \
+SRC_URI = "http://dmtf.org/sites/default/files/cim/cim_schema_v${@d.getVar('PV').replace('.', '')}/cim_schema_${PV}Experimental-MOFs.zip;subdir=${BPN}-${PV} \
     file://LICENSE \
 "
-SRC_URI[md5sum] = "ee4ad6441a2b65ca60a3abc53e3ec629"
-SRC_URI[sha256sum] = "a44d67881325e267ef46b72eabe0c69f90470b1033b1ce7c26d9ba99072adb50"
+SRC_URI[sha256sum] = "7891835bd21e18fca55a3405cf778a1d020ac7aa958647a2f9ee13c71f6d4a71"
 LIC_FILES_CHKSUM = "file://${UNPACKDIR}/LICENSE;md5=eecc6f71a56ff3caf17f15bf7aeac7b4"
 
 do_install() {
diff --git a/meta-networking/recipes-support/cim-schema/cim-schema-final_2.40.0.bb b/meta-networking/recipes-support/cim-schema/cim-schema-final_2.56.0.bb
similarity index 77%
rename from meta-networking/recipes-support/cim-schema/cim-schema-final_2.40.0.bb
rename to meta-networking/recipes-support/cim-schema/cim-schema-final_2.56.0.bb
index 21462ab11f..9b016c4dd8 100644
--- a/meta-networking/recipes-support/cim-schema/cim-schema-final_2.40.0.bb
+++ b/meta-networking/recipes-support/cim-schema/cim-schema-final_2.56.0.bb
@@ -4,11 +4,10 @@ LICENSE = "LicenseRef-DMTF"
 
 RCONFLICTS:${PN} = "cim-schema-exper"
 
-SRC_URI = "http://dmtf.org/sites/default/files/cim/cim_schema_v2400/cim_schema_${PV}Final-MOFs.zip;subdir=${BP} \
+SRC_URI = "http://dmtf.org/sites/default/files/cim/cim_schema_v${@d.getVar('PV').replace('.', '')}/cim_schema_${PV}Final-MOFs.zip;subdir=${BP} \
     file://LICENSE \
 "
-SRC_URI[md5sum] = "a9bdf17c7374e3b5b7adeaac4842c4ad"
-SRC_URI[sha256sum] = "dbfa3064ea427acd71a4bebbc172ca2dc44b0b09a6d83b0945b9ffa988a9058a"
+SRC_URI[sha256sum] = "d9404fb8204e718da4b7e6a9216127b0f213b6caaed6d617e8f1cf3134c098ec"
 LIC_FILES_CHKSUM = "file://${UNPACKDIR}/LICENSE;md5=eecc6f71a56ff3caf17f15bf7aeac7b4"
 
 do_install() {
