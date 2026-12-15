Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.102458.1797348436471828619
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 07:27:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=uNkKz1q6;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a456f1491so1928652eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 07:27:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797348436; x=1797953236; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=z4MOM7DXB9kEuDVLa6E5+M9f7ARVRrXuGt0lbf1dVG8=;
        b=uNkKz1q6eUTEjkfqLcue+VLjv3vXJZCI+8HYutzypKGCKaein4/dZxWTAQO7ge2+TC
         DzQ6jKsOFzitSsUSCJbOVs5AW7ZbNMlE5qtZrUFdOfTZKsB7ZEs+i+zxdokPSidyhMfX
         9fJPi/6jEdV/oFIZ7nSFBTXOd/fl5LiYnewRbQTWfOPLO3NbMQtDBtmzyNZTktZuDdDs
         /iTZbmOwn22Ecm02rN7CIrns5AL2BwWPTpgyJEy957IAP9syvyZV8M+nsfEA4MpDvq9g
         /TQHMmbz578hZpgjGwaStXusA+txgiRSBlsbfA4XQrstSwima59tF+/MlsGEvOirtqYv
         awGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348436; x=1797953236;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z4MOM7DXB9kEuDVLa6E5+M9f7ARVRrXuGt0lbf1dVG8=;
        b=qWCwpUBv/XpZcSR+YMhxAkuMadsQL6vdKKkdF0F2oDxvjtC7M/+Hw6mx0COrBdUe6/
         /nzpz6Mq3+hTQfFTuOnj3ng6av6t7ZD/kFIjCZlmT0YMN+uBnpqajhwFnNz3gkCTusqj
         cLm43ewEc5+jPI0ulLVDOyOwmpsQHTb+pmsFVYmV1nWWa7FMFRYYPb3ePSGLDIwFcv/2
         Db47mkT0yWT+08s7yUHz6xjcSOP7qGo7omBL+XQNoK6kxwEKvDow799og3VY/Zpqb1yF
         ccrTpmEOHSs/TdqodzORsjFU4ePfhzMmwI2F9JJ5Bbpu1R085rxOFFVVuevlpRvM+VNL
         DLSQ==
X-Gm-Message-State: AB4q+uEy6kit1fr45HR877/yKdDcLlIPNkkkiC8olK4mBvUByTvEmrZW
	Ak0ZcqsSl3f27HJHG06PFpzLWO/C8WH64En/Ro2qSu3T0RZ+S8qTqNqJXQn0sxAzMYA=
X-Gm-Gg: AZFdTZd6rR3+Zti3SqLqAf+pRVTMUU16ohZr7telTtv/3ka8PY5WCSHL7vD+c+C9G4S
	YPtOrEsKRGqo345t2aUPHi2wFwGp9I0vpYj1+NDAxZTUbG9IAQok/ccjJ/aX5pOazCtG2C/PvVu
	babmTUOl4TRtfLVCNv/pP6XomdFdifV19IIG2uX5ViqsMzqBswlVfKYakG3WW2FtAOCHbJfW707
	CDwrlR0sRscRqJ/f9SI8LGegEyQSYNxtPgEIbLJUhS5rJLLk5Jj26QVCRaF5hMBL5wlokvqOv5h
	NYVtq+nJ4sjT0INIpSryZ9NN5067ZRKDZUtdtCkAqnOphWu6c7EkoRHBYvBMqH5mjoqx69/hvom
	GqjA4nH8LKLzBlJ79RkICdrLNa9+ITkUAhMdzMLQHKjwr0fb5nKbM3di/OhtDmDM852KEBKQMGv
	6+ByX6GIiiYRKL8K+Tc4zdMep/cbaOSOi/6TACNEh9MGc4SVz84MHDApE5g4YIz+1oH+Xc9vSBu
	sXSR88GT23SKFEw5EzISabbK8S5YHIDu5aGWGrQqfWH+f3maEOUl6VFCelrmPgX4vlPzZElX47j
	gvO64RsBaCvky0uBO2Wd/JJtlfWXBvC32LZvxKMa5KdvUg959l54JcoFCCzMVRnzn2EmanLDn51
	1ilzfWjjPu3J7Rrhl+HcgnDMSihWrQUM+z08VT0rv2o7eozN0uNOUq5wgmGH9ECeQv0cscmNFdw
	pgsIykSGgSjU/1nRBYCfzy9Pcq4xNR1k7LfLje2eo/UwRJKgLuuTVWjJWYLtWdjb25NgCPQo7Ti
	JK7xEn/lEpYTNEoLsOyKsJdoxqTsX1f4mPMPDl2oq/c0vK8QHEthTcSMYmjn+ZwUhUV/erpj/Hj
	JQFezCSbhnED/fplp38n15ekF8yNFW0jAscvAXYyYYOblvc=
X-Received: by 2002:a05:7300:434c:b0:386:a554:1074 with SMTP id 5a478bee46e88-38a40b11b3bmr3177733eec.25.1797348435658;
        Tue, 15 Dec 2026 07:27:15 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm1829093eec.15.2026.12.15.07.27.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:27:14 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 0/6] meta-oe: Recipe upgrades
Date: Tue, 15 Dec 2026 07:27:07 -0800
Message-ID: <20261215152713.3934603-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 15:27:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134473
Content-Type: text/plain; charset="utf-8"

Point releases for imagemagick (security: ten GHSA advisories),
liboauth2, libtreesitter, paho-mqtt-c (also adds an upstream version
check), webkitgtk3 and xdelta3.

Built for qemux86-64 and tested in Yoe CI (qemux86-64, qemuarm64,
qemuriscv64 world builds and ptest images).

Khem Raj (6):
  imagemagick: Upgrade 7.1.2-37 -> 7.1.2-38
  liboauth2: Upgrade 2.4.1 -> 2.4.2
  libtreesitter: Upgrade 0.27.2 -> 0.27.3
  paho-mqtt-c: Upgrade 1.3.16 -> 1.3.17
  webkitgtk3: Upgrade 2.54.4 -> 2.54.5
  xdelta3: Upgrade 3.2.2 -> 3.3.0

 .../{paho-mqtt-c_1.3.16.bb => paho-mqtt-c_1.3.17.bb}           | 3 ++-
 .../{libtreesitter_0.27.2.bb => libtreesitter_0.27.3.bb}       | 2 +-
 .../{imagemagick_7.1.2-37.bb => imagemagick_7.1.2-38.bb}       | 2 +-
 .../liboauth2/{liboauth2_2.4.1.bb => liboauth2_2.4.2.bb}       | 2 +-
 .../webkitgtk/{webkitgtk3_2.54.4.bb => webkitgtk3_2.54.5.bb}   | 2 +-
 .../xdelta/{xdelta3_3.2.2.bb => xdelta3_3.3.0.bb}              | 2 +-
 6 files changed, 7 insertions(+), 6 deletions(-)
 rename meta-oe/recipes-connectivity/paho-mqtt-c/{paho-mqtt-c_1.3.16.bb => paho-mqtt-c_1.3.17.bb} (90%)
 rename meta-oe/recipes-devtools/tree-sitter/{libtreesitter_0.27.2.bb => libtreesitter_0.27.3.bb} (92%)
 rename meta-oe/recipes-support/imagemagick/{imagemagick_7.1.2-37.bb => imagemagick_7.1.2-38.bb} (99%)
 rename meta-oe/recipes-support/liboauth2/{liboauth2_2.4.1.bb => liboauth2_2.4.2.bb} (93%)
 rename meta-oe/recipes-support/webkitgtk/{webkitgtk3_2.54.4.bb => webkitgtk3_2.54.5.bb} (99%)
 rename meta-oe/recipes-support/xdelta/{xdelta3_3.2.2.bb => xdelta3_3.3.0.bb} (96%)

