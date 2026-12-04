Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3733.1796409145375624723
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=XWM9uzNP;
 spf=pass (domain: gmail.com, ip: 74.125.82.43, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a3c08d6928so1900639c88.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409145; x=1797013945; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DvkLlmfr2a+wn/Qzs3kb2BXqC0MhSeskqL2XxFedeOs=;
        b=XWM9uzNPS90Zmh8zHddRWnwqb8wQCzSKYtpiumR3lVeoMaVb583k11kBlR/5Xfp3gU
         c3e9/l0cWlGsz9Jz9PBjPCLuxvZOwmDqe2lKBMLe6kKaEGSCf7U8x0ETQLeDfdZS8erK
         FUF6o6QGFcP8wS3wM/WAv2RTmiXvVC6ZBibxD/0FPcA7Xbd7VWvKmTnu8iNPAgl6PoBq
         gbiC6gpc0IMhpHUzqE+O9LGHRKe7A9P1YD6qpHtFyN71g1u0EwU607ilE6fjbIzX/UHD
         B/MOSUV4u0u04TPI5qOgLyFu3YerZZ0r2CiGUjSJWcoAeC4xF5TbjwrDSLjC0VR1/29Z
         ZTFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409145; x=1797013945;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DvkLlmfr2a+wn/Qzs3kb2BXqC0MhSeskqL2XxFedeOs=;
        b=Fd5dnQLpgsuYryIHB1ny7q66HZ/ExOqBnLvHWrPrNM9b1+Sku+AAbqxmp8sApGpxF1
         Oj/P9OgFDPG9MetNhAEpukDvmsdmk67MArdbeBmclfpBH/I0Eqc+v1sz5H1n++OKQyXx
         1tTzLcf3NeqPsEskGUYX5TG3jUWGLtF1PM9RkJ+iIaTNy5rUgak7uklMYUoec++aLxPT
         tDCfJyldmbQIgN9M1IXw5eUjfg2AAMmakfEzT+UlLqb5918nMO0pvehGeJ3CA+KvdpHR
         wxXIJaOHlWVFs+obrefL8HuwbEJX9xsPo+se/SIYxi+LmMQuP9xaS6WG4I6emGPY5g/Z
         fp7Q==
X-Gm-Message-State: APuU4Z9XhniUtuaXZcUW+1eOBdo/3LDbPWOplKhT0NheEWm+V7sQfJg2
	DyvLMIBdnJBTTRDwCScRpOl2gEkZFgV1cT0bR74AetisNZYeGMwvgH7ooSgPDzeI
X-Gm-Gg: AZFdTZdFh8venSv07WUaQFWxdEmq6X+6AVjNdM9jbHgSH1IAy6LwQzdFOTVLSI+yJ4r
	HfXFOgZuVaQdkTyVdInwgR1GheTPts0p0hGPyYXlbGSaZyAyTXWpfdDC48vngbHLaaHyUniTDGR
	t0SZq85FPZIetWOIKfvGO/2xKXD5z82hnTEW6gklVOHQwRMAlCw3nhoq4W6fST9S6A7epGKm4Rd
	/a5DJC9D2ipIc9s9SXf4KGD2pfJSkhl2P0JOUJrPIepoHwa+Xilt46GE7x632Htnpdnbjo96nLT
	XasK+NTUsfGh75E4k90hFadWh4T0NhuE6xaMQEcHoQhhE8v4wHNf3pWMnoy++OICgl438K8MqZl
	5D4/1JzOgsypwZ6fLs3IBAqkXEBu59HadI2GqXDHu5DlX/sHXhMnaWIKS4HuGMF+SpTKq2Fk4M5
	iILS3W9ABtqyvLKcDow3TTEh7LZRnUp1v6G8F6gJ1veF29Ze+iNxsAgwLBFiP7q740lGlaqu/TH
	YnNSDny+iRB9FRY3TNsssHPUdrq4gECvWuP0jE3eMYBx89EzvFMg/iCt9JEh3J5NJ3vrZi202mr
	96S4j0NWfiYZMEjZyzYccwiTthfGvFOuqHveV+VN7zNCkLIrC1NDcNA+579QbG9XpWvhyFY0aZS
	eGINwaLYAwebc2r5cPSPnJVa/0eXDDE6itkRDKlK2AyHsQC2omx/eA8/jh8s+cXVnedOpw4CMzd
	MhJL9NCTtk9LIRcxzaCOXFzIKkQEwQ8FxK4oWTIGur5K4kbwrQFnRBd+8bBPMKxZlou/pw1wxUD
	PO4Y5BsTq9XV/SWRV9LpAXLRMGlZbyPOs8ZLjgA+29P9xRm5Ad6HvCUNtpfiTN0ieigfGoxxUTx
	nuXJIw==
X-Received: by 2002:a05:7023:a83:b0:1b5:d171:ef99 with SMTP id a92af1059eb24-1b5d7234270mr2656324c88.27.1796409144646;
        Fri, 04 Dec 2026 10:32:24 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm11189231eec.14.2026.12.04.10.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:24 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 09/13] bcu: Upgrade 1.1.131 -> 1.1.132
Date: Fri,  4 Dec 2026 10:32:07 -0800
Message-ID: <20261204183211.546018-10-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183211.546018-1-khem.raj@oss.qualcomm.com>
References: <20261204183211.546018-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134047
Content-Type: text/plain; charset="utf-8"

Fix wrong SFP4 pin names, add the SA56004 temperature sensor of
S32N79-RDB, and fix builds on Ubuntu 25+.

Drop 0001-Fix-error-on-ubuntu-25-builds.patch, it is part of this
release.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../0001-Fix-error-on-ubuntu-25-builds.patch  | 40 -------------------
 .../bcu/{bcu_1.1.131.bb => bcu_1.1.132.bb}    |  3 +-
 2 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 meta-oe/recipes-support/bcu/bcu/0001-Fix-error-on-ubuntu-25-builds.patch
 rename meta-oe/recipes-support/bcu/{bcu_1.1.131.bb => bcu_1.1.132.bb} (89%)

diff --git a/meta-oe/recipes-support/bcu/bcu/0001-Fix-error-on-ubuntu-25-builds.patch b/meta-oe/recipes-support/bcu/bcu/0001-Fix-error-on-ubuntu-25-builds.patch
deleted file mode 100644
index 53ea3e74cb..0000000000
--- a/meta-oe/recipes-support/bcu/bcu/0001-Fix-error-on-ubuntu-25-builds.patch
+++ /dev/null
@@ -1,40 +0,0 @@
-From 6ee0a2792ac66f6beb7c9082e3441b3fd4a96a5d Mon Sep 17 00:00:00 2001
-From: Costin Constantin <costin.constantin@nxp.com>
-Date: Mon, 12 Oct 2026 13:17:40 +0300
-Subject: [PATCH] Fix error on ubuntu 25+ builds
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-Fix building on versions of Ubuntu greater than 25.04.
-The following error is encountered:
-bcu.c:930:41: error: passing argument 1 of ‘free_device_linkedlist_backward’
-from incompatible pointer type [-Wincompatible-pointer-types]
-
-Signed-off-by: Costin Constantin <costin.constantin@nxp.com>
-Upstream-Status: Backport [https://github.com/nxp-imx/bcu/commit/6ee0a2792ac66f6beb7c9082e3441b3fd4a96a5d]
-Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
----
- bcu.c | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/bcu.c b/bcu.c
-index d4219fb..bd8c2f1 100644
---- a/bcu.c
-+++ b/bcu.c
-@@ -1,5 +1,5 @@
- /*
--* Copyright 2019-2021 NXP.
-+* Copyright 2019-2026 NXP.
- *
- * Redistribution and use in source and binary forms, with or without modification,
- * are permitted provided that the following conditions are met:
-@@ -927,7 +927,7 @@ static void set_eeprom_boot_mode(struct options_setting* setting)
- 	if (board->boot_configs[j].name == NULL) {
- 		printf("set_boot_mode: No correct boot configuration provided for boot_mode %s!\n", board->boot_modes[i].name);
- 	}
--	free_device_linkedlist_backward(end_point);
-+	free_device_linkedlist_backward(&end_point->device);
- }
- 
- static void set_boot_mode(struct options_setting* setting)
diff --git a/meta-oe/recipes-support/bcu/bcu_1.1.131.bb b/meta-oe/recipes-support/bcu/bcu_1.1.132.bb
similarity index 89%
rename from meta-oe/recipes-support/bcu/bcu_1.1.131.bb
rename to meta-oe/recipes-support/bcu/bcu_1.1.132.bb
index ab7fcd18e2..385a3f20c9 100644
--- a/meta-oe/recipes-support/bcu/bcu_1.1.131.bb
+++ b/meta-oe/recipes-support/bcu/bcu_1.1.132.bb
@@ -10,10 +10,9 @@ LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=884d48c2aa7b82e1ad4a33909fab24b6"
 
 SRC_URI = "git://github.com/nxp-imx/bcu;protocol=https;branch=master;tag=${BPN}_${PV} \
-           file://0001-Fix-error-on-ubuntu-25-builds.patch \
            file://0001-create_version_h.sh-Add-a-shebang.patch \
            "
-SRCREV = "a6625496b140e9e7a738c59e75bb163d3edd6f09"
+SRCREV = "c16f6047f523b5eaf8085215fd327eef8bec1daf"
 
 # bcu_1.2.1 is a stray 2023 tag outside master; releases are 1.1.x
 PE = "1"
