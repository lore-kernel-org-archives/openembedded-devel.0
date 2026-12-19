Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17147.1797695878220149252
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 07:57:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=WRSLCjCC;
 spf=pass (domain: gmail.com, ip: 74.125.82.49, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d60183f9so2550456c88.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 07:57:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695877; x=1798300677; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5Z6ttv+RtRQ3kbMSjS5qPkidY70/ysHQYqz8JjaK504=;
        b=WRSLCjCCrme2BXbV7g1BB+v+lYqIixjEjMJD+U7ExX2RCA6gtkPfYBXGdNnzBdPTwz
         UVFxI6SVRUH4kpyNO1ztO+k+qS8/oXmPqg8FQvVvO8fCNPIkOs7TnMj19yHxAU8yaseY
         GmgMg8Yu7fLsWYNwgfkuQ1ZidE7EKQn9ndX/wMRHCHwAfBBAEsX5sxehQ0XIz1uFZdmj
         NezDbmW+TcY1X7yuC3uTHZgo250Pq4rnuaHdX6tiWvgOh+znweJAp0f2egrCFSJ18dpi
         3p2DzL4X1/kOQnpe8feUpZGv/15IsDGLuLx9+GvMymqAysia6sg89b3FW8QDx94kEx03
         V1Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695877; x=1798300677;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Z6ttv+RtRQ3kbMSjS5qPkidY70/ysHQYqz8JjaK504=;
        b=ztM6OLlQ0yPKUlQcA894IlZ2oUE/AJ97/JTdDutO6WdpEzgAQIKsFtEuOtGBUsJZsy
         CfzCpDH/aUMZYyXUHD1GLRpJ4SX+Yn5+tuTNKHr3COyfCBFEADGJCCTYL6Lze9wSkXDP
         iDAsROkkb0n+xIIG8oJsfcDBA8WR0Ofr7ug1m8hvcX92Q7jgFJquIE3WpEchxxm2fUxD
         a/WPmGty77V6g5k/DEf9H8eL1Jpap2Ss8IPuThzhPpFdfpEvBiJXvpJmKtlo3tWmio7N
         nlbjHqkKEiX39qcZsqcSnB0u59mRuLABy8B3+uHngfZM0V46NTZeT6gQeg116rHKjrk3
         6MVA==
X-Gm-Message-State: AB4q+uHFwHIq5tpvAPNhP6oshyyOijcxyauTxB+7hnmBiz+lWbxJHaq6
	+JrquCgaFpPOKjNHpI4/n2ubsB5L7LzAYl6iY7Xg9ok4u1SNTu+KJaC5qIq874CZ4K4=
X-Gm-Gg: AZFdTZdA7Z81SC80wyDVXZVcoCfzch2WrP2J+hz8OP/qcuhEV5OpciLzcNnPf4mpIH3
	vUm1wEq2DceYOe8RdwflRPcNfs6gnvPNsIEPz6EzB40CBEWFZVeXpVH5pdjfOeN2cTdZgcgWt3u
	He6mUD401hbu9utv3FoGN5oas12pIh8EGo3zUZIfhKxn9BN+2qcSHH6QYV3SZOisscYkyWIRodc
	gA9Ce/P+c+LI3VP9Abg0664eapVxI1jaIMrXyPZ/e+CB1KfcpFBzWdWbTxJ43X/X12NLmSg6z/h
	lhvemflFnh5PboRm2TFQwPtDb8lRGl1uGDyD8swyhZfDKoFhWemtNnw5uvnw+VPgwThkPwHsYTi
	Vujhdbpu6MRa4h5C8j+bsX9OvXJmPvH9/6MJhUVtA82wBgwNZb2FZHIEt8Lt6vyJx+biwa/6B7U
	zwyXPmix6JPJ2NDICPX1OtUGGbcxtfoiK3z1zqwzyr6svuVqk3EaBjdPQED+oj1/CvVJ6lc7FbJ
	cq6LZzXl7hrJVRmi8syhIC0FGy+yL4U1tGqHSiPKVUyi5Oq1OwjYkjVh4uHBRdgQIr1IxOY1+QN
	vxH89jMWbNj8RSw+MGpXE330ltgHu03KhHXbVdWrN+ImYqTZuOD3YpHUL89nUR+yNIyTHKb9lqN
	RjSg2QYP/eDm7JaW8+w0iMnevmIIsrPPWZIhkXmzNbHQMpaQV1QU+EksP8ITURnWG8rFT/K+Kpg
	ycxk9Hj3txmGzKq4YkGjEhOQj0mwLfwR9zVPQYhjg+SuYNNiBZwD4R8yLUuO0s3WD7pJMWoCUZH
	pqsk7O2spKfitTSjVC6EdhN5cNbgUuLDyt+PtybgO/0UZAY1Q/gP/B2Dh/OcpAnSJT2pVNe6lBH
	1zGq4FfR+D/wk+ssJEMBhVpjtg==
X-Received: by 2002:a05:7022:b197:10b0:1b6:2eff:956 with SMTP id a92af1059eb24-1c1c370aeacmr1557882c88.25.1797695877469;
        Sat, 19 Dec 2026 07:57:57 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade2d5sm6789095c88.2.2026.12.19.07.57.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:57:57 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH] wolfssl: Upgrade 5.9.4 -> 5.9.6
Date: Sat, 19 Dec 2026 07:57:55 -0800
Message-ID: <20261219155755.422996-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 15:58:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134712
Content-Type: text/plain; charset="utf-8"

Security release with 19 CVE fixes, among them:
- High: CVE-2026-150191 (stale temporary CA in wolfSSL_X509_verify_cert()
  lets a forged leaf verify), CVE-2026-150192 (wolfSSL_clear() keeps the
  previous peer public key), CVE-2026-155377 (linuxkm pkcs1 sign stack
  overflow).
- Medium: CVE-2026-154341, CVE-2026-118098 (AES T-table timing),
  CVE-2026-154324 and CVE-2026-151701 (PKCS#7 detached/embedded content
  verification), CVE-2026-154343 (session ticket state on reused
  servers), CVE-2026-153398 (STM32 HAL length truncation).
- Low: CVE-2026-154342, -154296, -154295, -122046, -154291, -121726,
  -124215, -110038, -154344, -151872.
New ports (Silicon Labs EFR32xG25 SE, NXP ELE, ELS on RW612, CSEc) and
assorted fixes.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../wolfssl/{wolfssl_5.9.4.bb => wolfssl_5.9.6.bb}              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-connectivity/wolfssl/{wolfssl_5.9.4.bb => wolfssl_5.9.6.bb} (98%)

diff --git a/meta-networking/recipes-connectivity/wolfssl/wolfssl_5.9.4.bb b/meta-networking/recipes-connectivity/wolfssl/wolfssl_5.9.6.bb
similarity index 98%
rename from meta-networking/recipes-connectivity/wolfssl/wolfssl_5.9.4.bb
rename to meta-networking/recipes-connectivity/wolfssl/wolfssl_5.9.6.bb
index 0259115bc8..104419fef4 100644
--- a/meta-networking/recipes-connectivity/wolfssl/wolfssl_5.9.4.bb
+++ b/meta-networking/recipes-connectivity/wolfssl/wolfssl_5.9.6.bb
@@ -17,7 +17,7 @@ SRC_URI = " \
     file://run-ptest \
 "
 
-SRCREV = "3c5eead44904df64e6a5a1f4ebdce377d35a849a"
+SRCREV = "e45c9bb894c69176b7c1b8c45aa04fbe258a3370"
 
 UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)-stable"
 
