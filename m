Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17968.1797503796566796484
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ENhfA13P;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a4e434818so917034eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503796; x=1798108596; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YavpffvTSmEjtSgEmrKmqh5Z9LuIssAi9k0uz58FJoE=;
        b=ENhfA13P/L1xozScGpg0tW5kYvKhK7bPFHNVCGq3UwC8MWPn3jmszsp2pHAejF/nnT
         XuwF5vTjZN4ghkO1wdP52VV0E8cQuLIqJor3rnQ5CbdrFcDz0WphA4tIvpCQl0cYL/Y9
         OBrA3to/OEpNRreHca9i04rryfveGUkOJQEla+iFFdWXgb9erPcgH/8ytYQdYW3zsWXP
         NCcoPysW6+SenNol7kMjlILUNxcIJl2nYl2/XQeEL37vt+s4LG9pK5KyerpB8yQPN7Ib
         Y9iC8gL67RiAM7y7XdZ/1QzYhXoi6htCnC70wIvtrqeTDJU6BXQdbl027/mRXXI39XGK
         2Zxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503796; x=1798108596;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YavpffvTSmEjtSgEmrKmqh5Z9LuIssAi9k0uz58FJoE=;
        b=YuReeUmZuP8HjCSxi6G8P4AaY1g/X8i4onyP7SO2pvT7EtkL2/X8Y7k0/JcahC6jbq
         ezdtDz8V9mphvShXlzZtqkKuQvO8xyY2LIvCD4tD/8rySj+LuX8QwVOhBtjcZfA9Nj//
         wafqRL2N4sThP45WNHFoW5r+a6WxvoVGvRB7eM9Fe7eZh6rzNC7EpXo0mtOYedKI2GDl
         LW7tVC8yfym+ce8AlURvBCCzfEL7D01uxhwWKqPBUtjjDPUgozCE24vS4YbVGdo61nfK
         gcjE/VZd6703KpOO5QfKR930/RcGOXhVt0sdwUES7Rmn+6hDHfejQDa3SRNMjsuDtLWY
         Sdkg==
X-Gm-Message-State: AB4q+uFx2+9OSgO5vVbqr7fLmNdL8KF+q7kliSBsEEjcFuxjiyYEaSb+
	oU8Bu684pHVF3f5QS4qdgkWvrJrKr5bXVZcg58RDdyFyZuQ2dVAMmc2p8d/NPzck4m8=
X-Gm-Gg: AZFdTZdqV1AbeX4r6wUO0hk/UT/d9fVBZxHLOSuV60/SFecV8UfhIbk+GioPPj2H44o
	XUBQvvvt7e82ID4zYGMGYgmXhwcnCJSL5noisg/qN/vf0cOZgtSsRwdd2P/sE84csvinzovd/NK
	lzV7TB1+staidzTz+34YfGmKhUWwHmvfvtlQfXftp1jj0wdfxMfRc971egcyoO8oQ03nlH+mZhR
	wiHy0oaBGpqAxdcX2PeRTw9oImxHHDhvdX8Nf1yDvgCc/e8MPciG68awJ8be5KZXnS7mxCa8T44
	W7g4o64iP9RzZuT+P5NFJ7tvwMCtQjha5236Zd6mUnrAIhTORzMLus9+dMZHTav0PCoZN8Xn4+O
	h2qsF/DunJWL+mZQM04kb3IuDbWiN0WMOc5Un6rrJs4AcZz5DxUh2sLe/f5R30wodskpnArFWT7
	+l8xcP9go7roBYyQk9GBn/dgtIdj0a7UMU7syM26boVS5tHVRl993f6Bml23BshuKvXqhHKg3VJ
	zCkhID6cpexkPXKEiMCz7oih7jRfb/vs6RQYeaVlp3hlHSUfRRM95AObk2gJfTjGz98hqIe1twW
	5d2Ibgz8DteUDKOMS6QpyYKYGZyPf1ByMtBmBbKZ3PZWpzdwFP53XoBgnAV2fE1OKRpw5sS5FkM
	SmoUOY0wF+72zcOolAjEFy15yB6MjTfqnJL67BM4f7mWHHPWvhuWGsI6Ts1leJVZxhcoz7+hMAO
	KL0Hvd9iu2uENNoDW3899AJAxEIMw4J49ApBf5F1E3TXxo8Xoe8l7L/YybduCjsWzRFAclc41Ct
	ZodLYeYMHEAH2rmmxZkO4hXWLbgaymaEsuaRBemd5ICq/mj2u1bSwXgyK0G2a3Sx4XJB0mAj3Df
	sMwfkjZRibjmVfQhY6f+txs0yA==
X-Received: by 2002:a05:7300:f68d:b0:38a:4653:4fd5 with SMTP id 5a478bee46e88-38a7266cefcmr1924355eec.14.1797503795765;
        Thu, 17 Dec 2026 02:36:35 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18801033eec.11.2026.12.17.02.36.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:35 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 21/30] python3-types-psutil: Upgrade 7.2.2.20261206 -> 7.2.2.20261216
Date: Thu, 17 Dec 2026 02:36:01 -0800
Message-ID: <20261217103610.603544-22-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
References: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134587
Content-Type: text/plain; charset="utf-8"

Typeshed stub update.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...7.2.2.20261206.bb => python3-types-psutil_7.2.2.20261216.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-types-psutil_7.2.2.20261206.bb => python3-types-psutil_7.2.2.20261216.bb} (76%)

diff --git a/meta-python/recipes-devtools/python/python3-types-psutil_7.2.2.20261206.bb b/meta-python/recipes-devtools/python/python3-types-psutil_7.2.2.20261216.bb
similarity index 76%
rename from meta-python/recipes-devtools/python/python3-types-psutil_7.2.2.20261206.bb
rename to meta-python/recipes-devtools/python/python3-types-psutil_7.2.2.20261216.bb
index c28dea52c0..44cceb272e 100644
--- a/meta-python/recipes-devtools/python/python3-types-psutil_7.2.2.20261206.bb
+++ b/meta-python/recipes-devtools/python/python3-types-psutil_7.2.2.20261216.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=ec038232ab86edd7354b091c54e190e2"
 
 inherit pypi python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "a65f97235ac33751c85cee0c5679f6aa4e70fb874b2913f6ded27e44a8b0c6b7"
+SRC_URI[sha256sum] = "679bd9e62e67b43f5ebcdc1f37f1442f25d5456e94a0223f156e5e2646c8101a"
 
 BBCLASSEXTEND = "native"
 
