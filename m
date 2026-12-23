Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3893.1797998880379667902
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:08:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=NgJ+2YrD;
 spf=pass (domain: gmail.com, ip: 209.85.214.179, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f71330bc20so13463065ad.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:08:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998880; x=1798603680; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+k8xN+HYmrsaL21N9iyrNnjs8R7hCnGg7l/XpemjIKY=;
        b=NgJ+2YrDzyG9z/7nneZjAW0xp0wG8ce7bvTSAknMiMrQOF6d1knqVBNCDt11b/4m37
         ZXeseH0+idyqm5X4ZCHeNPPHMh+aUUtj4q3TLFRWEQOgqHmjMzgD/4LRb7m+hFui+d9q
         ytsEF0oYMti9/U25CGrWeaQlInvVHYzSMbypTrfPQrRqwqI+h/uAK5sf/hYrdUY5XKhz
         SAsK1v44PKClQoI7ibYi5cS+b8S7WK3j9jgrTiG5jZ4qYOWNZQrQGHULMWsgZp2WQtpT
         S7CzN1XChpdi7v9cOny8dpDr7Ra7lHKOlfxTZI7tSmW62qxbP9EzZI7g4CjXgoUGjtX9
         A43w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998880; x=1798603680;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+k8xN+HYmrsaL21N9iyrNnjs8R7hCnGg7l/XpemjIKY=;
        b=vzpNrlTbzXDIPbMP6QoivG5bHJTtV9f1tQT0r2WSWRhZAlYuU0p/OcwkrExthqMaTi
         jjoh3ZSHZBGbydMKToQk0C9Vn1Tdx/6WPdGzTrwWpxaRX1cxX+G9/4QmowO6ZygQmEWf
         QMwY3CVcVigmcl2EeyVs6CT8M1MV7kWku0He3svsvoLlnYtAU28aHd2ZgdjHIIimEPQK
         IBzfmsfzcgjDDJda+ty5piGCy3oVdkA+g3GwxRzYVOKcPE79Ree6Vv+drScnMHIEpIuW
         FRDgAC071vL+HS93j3c9H9KER2JOyLTuXuFaEPfLBLNwroePZsC2FVJk842btb87ljLJ
         gknA==
X-Gm-Message-State: AB4q+uGYUQ8ASj2ZjVB7wgQcsCECuyDlmNVOtwR05reUulaf9WLB7IOF
	LpHrEmHyu5ajk81gyDy+zMQdz8jZlSuX27V2qQNSi75Ih9ykahLRJ7DeDrjAlw==
X-Gm-Gg: AZFdTZduFrB3QwErnGnHw/3pQCKqL0txWdHZQt4Rvx2Bgi7nwHno8pLU/YtMKRu9EG8
	WBiEQ6kj4SRHNuPqtGDN4M6eS02rZnAe/N8sroEJYOHJAlpvE7QQs0BuiljmsQSHb75dCGaPMPt
	WHX8PhE6EwosuvOASHoTdqVNj4SvM/jEo7a/WeZKW3kal78OaWDSOXFWMi0E+HSLfde7xrAaKLF
	1ZPJzGjezkpkYAOtuhRZthVReQxTSsmCHHW3WIkii6uHH/0ynQD+MBigyEYBvZLPDSiW0TytHYE
	SsWU3unWHwjDQa5uyf6sodmd5EUN6bdFV8ycahaQL2PyVVZjYwbvft9MAQgCDSRzFPFoTXZJN9h
	Wy6i0J7LMxJ6EzRlovfGF2bSuMfXckNhrME1/8pKCIq9TSIGkMnemNZhaojgiSAw3OMDxA8WgD2
	7lDfI+11VsxlNxaWUePMP8umbSUcgRIpe0Oa9WCbpF+YpdfBhe9OuFhkA99/wSbj8mj7/QdfQ3E
	3nJmwRsYt+vPlOxDhWYqMdAOJ5PO6q/iHNwM1XrGxkxJdGc64njZzU+WuiK2V3TObI603Kt8ynI
	wNLOZkYLDwghSlo36uaQGB7TsSYeNLKzYJzThazKMz6Q+wEfFVx5b7LRJ/92GxcFRHhUck5Wa6E
	ndxQWNsE8U0OE4+3b9NVZA9DwFvdKswEQ0o/U0nsXoMVWog==
X-Received: by 2002:a17:903:b0e:b0:2f7:2f2e:4297 with SMTP id d9443c01a7336-2f7722ffbd9mr44386345ad.19.1797998879700;
        Tue, 22 Dec 2026 20:07:59 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.07.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:07:59 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-networking][blacksail][PATCH 7/39] wolfssl: Upgrade 5.9.4 -> 5.9.6
Date: Wed, 23 Dec 2026 17:07:01 +1300
Message-ID: <20261223040733.814184-7-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:08:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134900
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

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
(cherry picked from commit ac9bede3f2376fada05fcf65d9d230dfd4bed9c8)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../wolfssl/{wolfssl_5.9.4.bb => wolfssl_5.9.6.bb}              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-connectivity/wolfssl/{wolfssl_5.9.4.bb => wolfssl_5.9.6.bb} (98%)

diff --git a/meta-networking/recipes-connectivity/wolfssl/wolfssl_5.9.4.bb b/meta-networking/recipes-connectivity/wolfssl/wolfssl_5.9.6.bb
similarity index 98%
rename from meta-networking/recipes-connectivity/wolfssl/wolfssl_5.9.4.bb
rename to meta-networking/recipes-connectivity/wolfssl/wolfssl_5.9.6.bb
index a2b41b2d3c..8ea03104fc 100644
--- a/meta-networking/recipes-connectivity/wolfssl/wolfssl_5.9.4.bb
+++ b/meta-networking/recipes-connectivity/wolfssl/wolfssl_5.9.6.bb
@@ -17,7 +17,7 @@ SRC_URI = " \
     file://run-ptest \
 "
 
-SRCREV = "3c5eead44904df64e6a5a1f4ebdce377d35a849a"
+SRCREV = "e45c9bb894c69176b7c1b8c45aa04fbe258a3370"
 
 
 inherit autotools ptest
