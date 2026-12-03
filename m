Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11796.1796296503691817151
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:15:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=McdCDk7M;
 spf=pass (domain: gmail.com, ip: 209.85.215.179, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cdb2e0062bbso5248490a12.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296503; x=1796901303; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IkTzt/mpIKRekzhZLSRp1eFqEr9OhZbuF2eb6qGXPPs=;
        b=McdCDk7MtMOeqrQdVrlqPc0JGTTxmR9mpvN4H1qEE4ngePbBUbGRdRa6jBTjhqvVqX
         RR3vqaaTDRPHTA9IbjA0sbWfQDFV243kuRVKL6w4Kf8Y8PBNXYKdCiuVnd1cxYtXmxbE
         AgmkMzPlZXzGd/+EZNk/sjUlVzoExQ2xfAJfR1KzV8/fw1X5sb5URXaHuGZYT/Dk3kaI
         ITcNyKf9jZx5ierRxva33aTyMphKrSgow+QIzIIbc5e3e/BT6BCChAHymJNtJlHiqMoR
         kw7ZsJ/rWz8A59KFj1mXSCPtoMj2/em7YDsYqNbxNnRjmVo/mSpy4iN7hAlUa7w6xBPJ
         H+YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296503; x=1796901303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IkTzt/mpIKRekzhZLSRp1eFqEr9OhZbuF2eb6qGXPPs=;
        b=VdRfvbl/Xa2cJ5jaQKB8ZDBTk49iIU3V40KbdDL5icftka6bNvWhFZmF5AUJcVy9bw
         HFwaN9++oJF/Me0Om9Gar1Cky/4Ua6qcN0c5R4ZHhW9g6P7B+fD/sR+xLPA4SjcOjR71
         tFij9Qa8D0QDCQRvBtykVhYzgsr1Upcrg762948zbisVZC4NImi/K/bkmam966eXQqQJ
         mTbeObo1lfO/2wSqKB1A12J+zN5WL4u+Pu6LpL225GU7zgD9k8RBt0ArBFHoavfTExN5
         Y40kiO6/nKDobpdDPg8mvJApkmKyEz+01xKaRhRir8uGgBfbjYCRWApnz1H2IsTH9C1y
         48UA==
X-Gm-Message-State: APuU4Z/mEe52HS/dbuT6Yv0HkKK+ApP0dfJqGplt2ay/SyCZ9UEqO/a0
	SCSv/XkTombMRpgWde/InPQFRZGeibc5l/MTEnfSoaMJXWdpg6HAMllJwfI6vXEn
X-Gm-Gg: AZFdTZcrFbL55CRLRatORcJdPOJZ3wOpsJWSTTB+zrl4y4Ez3LUCMgfMLC16Wp5TbnY
	/uRuntrhMgT+H3eRYvTYz4JdWc6gASFUd7R76XK8idT8uPvlieZFixrNlO6VB6aZQuv1i+eR8CH
	paYTFXJSPzZi3GavThp2/7K3BT4yIRbUsvV0IzSGsvmRgAPVOUUiKhGd/2kmnXXfD3oy7lkp0yV
	OziT8WYxdx+PDj+2/hKSWwKWduJ9YS+bQJ3Y8ueuQ58lkiiUPBRSU9cNkXrnL8+bIYLHq0ajWlc
	27RVmdXWLA1NxLLBX5BuxZwOeq1G/yMUFvyLK9t4o9S3phpJ3DV9NswrGdPisGFjlub3FLF73PS
	vO+0Gr0E1PwOmcxg5Co4dmTP+N4mYu6xDzF/GsT1jjrvZmdnIOA6Mq/prpDxDcpsjRa/QYQbHuB
	VV03CHVq2yLT3TRD7mql151cG5wLdX/zQu/vyW8FssAPKcscU/rFvaJ6gFdBtSFImTT/xHSxJeF
	uPKZiV6doud5nQ8gAS2w6z2erP+sdNxlhggJwSRRmDa4NYdEIMOIxQ2Eeof4SXZeyq3+dlGWVrQ
	5A1NcDO7fjG8qRoT1aKWM88Kx78amW+rXwOlRsFg5+l4xWyssF2mhsAAnemcvSGaNbw32KzbZyz
	DWrNKtmtnGv31/C3JGnhMeg==
X-Received: by 2002:a17:90b:5350:b0:3b4:2eb:d9cf with SMTP id 98e67ed59e1d1-3b41c9086d7mr38149720a91.19.1796296503070;
        Thu, 03 Dec 2026 03:15:03 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.15.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:15:02 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-networking][blacksail][PATCH 15/95] bearssl: Upgrade to tip of trunk
Date: Fri,  4 Dec 2026 00:12:46 +1300
Message-ID: <20261203111406.4182597-15-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:15:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133905
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Brings following changes

3c04036 Fix: make static ECDH selectable with the br_ssl_client_set_single_ec() helper function.
3d9be2f Added dependencies to better support parallel or shuffled compilation.
3479195 Fixed chunked decoding in case of errors (if decoding failed at some point, subsequent chunks should be ignored, trying to reenter the decoder after a failure is a recipe for Bad Thing). Impacted functions were not used over malicious on-the-wire data for "normal" SSL/TLS usage.
8f795e5 Fixed Makefile dependencies.
7bea48e Fixed bug in handling incoming records with invalid length (impacted CBC encryption with 3DES or with the aes_small or aes_big AES implementations; only 3DES was selectable by default).

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 70893a146458ff3642cbf23f1064c79d65d0ec29)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 meta-networking/recipes-connectivity/bearssl/bearssl_0.6.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-networking/recipes-connectivity/bearssl/bearssl_0.6.bb b/meta-networking/recipes-connectivity/bearssl/bearssl_0.6.bb
index 561edb48e7..b61dbfa59f 100644
--- a/meta-networking/recipes-connectivity/bearssl/bearssl_0.6.bb
+++ b/meta-networking/recipes-connectivity/bearssl/bearssl_0.6.bb
@@ -24,7 +24,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=1fc37e1037ae673975fbcb96a98f7191"
 
 PV .= "+git"
-SRCREV = "79c060eea3eea1257797f15ea1608a9a9923aa6f"
+SRCREV = "7bea48e5e850ab4cafbe68d3765cdaba13a86d6f"
 SRC_URI = "git://www.bearssl.org/git/BearSSL;protocol=https;branch=master \
            file://0002-test-test_x509.c-fix-potential-overflow-issue.patch \
            "
