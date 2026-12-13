Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.49610.1797142146645611906
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 22:09:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=kI/3h0ZE;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386c336eab8so2045548eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 22:09:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142146; x=1797746946; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nRiyPYRHQaSJTQsLrDzkOfhLddOJYVpJP00f2qLXv1g=;
        b=kI/3h0ZERaOzREcehCxkKhAtBRAjOGnLTJ86wmz5OetSlGE17nMEIdESYL29ebSis5
         Y4HOL6h8IH0cHSnbZ9vXhgzEam6JyA5FFYxbaKCdL9LwsDEAeLbaOqBy0Oqpx63LWAW6
         3hgQmc2Jbo+o9Mcmpy6u4j6bctC8muTusHDIz+RkRtukC2B6gAldRe7o1Ue2OUjmMcn6
         eaR1h+sUGNTevFIB7f+1LY4XHjDYY2JmxE45lIToixPKPvZDLBFsHFiY/gBFEu5CQC/u
         D7mM3ZMq+oxwQzNqoiKtMQ3HS84b8LkobG9MEOgjSpRBcwgPNDQbzHNCGJvsAPp4Tqy3
         NG8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142146; x=1797746946;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nRiyPYRHQaSJTQsLrDzkOfhLddOJYVpJP00f2qLXv1g=;
        b=rQXXKL/LQY5zT4bCylaepSEPRlJ+6XZwgJLiMJs+vcJGZwg+Zixd0ZbXLrSq5/M6H9
         y8lzRTiuFDjZQ8tvZB/ODE/IOAunk6RtJ0UsHaedtl7RMulTXqtAFLawAxoMtrCL3m4l
         AWzjJKcy8uCqX+dKUO4W2muR7+4eBigfiAKiWT3c77D4zVB/YERmthPOnHVMWGVoVAyc
         xncf6eZSXt0IiWZJxpXIpX+0Xh9n3FCXzUOisaM5SDB3piZOgbNs1BrGPt38Fk/yACIv
         AVw8qItMOnvBrW8d0gOa5VxlOmrAEJrPTFVlfTms58WUfIs9F0jHqzv+kJgDLu5EEAs5
         4G8w==
X-Gm-Message-State: AB4q+uGK2K7Yx1MQtZfyITo376UqbrFrwj2mNqXOkdAdCJa/EPF1fPW5
	g8zXLQ8vXNJgI2Av4XzdsUrGAR5J74Z2Hu9zRa2VPU54HFQfeQBid3uIL8gBC+qF/FA=
X-Gm-Gg: AZFdTZdh5YL3B/CqVogxPhicEgWDY6hagIoSpEAemDfKiab2VHlYzT6GFTM0rkbSOb8
	W/MJwFwC29+P8WW6jXeEYGjExhT7IyAao8QOUzKhp88Cqt5CXllCc1ih1K92jk+qF8yxqZLg3fI
	Y34YKNcNxFk4r1C8I4blAA9C9m3+eMSVRSChnCZnZ7sgjr4kj31rk+7SnNZtmT5lhZ/jqsuBMjP
	JZYlutODRdUWlAySrTrViOKW7zFd13PLUyJxMKWQYcgXop63aFZC+tldhZbG/Cxtt7Y1I5XqX5/
	2KRtS5iXfZkaly3b4443IVZppQUT0CSWjs86qlQqXCn1IgaVX5go9L4Ku2+aN1z3xNxb6QADY05
	/Up7t1dnb7vWZAWYLy2rcKGN5VKkTt8a/5OE2o7PXhFv/mOOtrR8AqlEFzbX4Y4qowxPi1ckM9g
	lssYmKarY9WX+4L0HGPvf2TNJPXYSD5AEIYGHNFqyTEiaZrAPzFva05gsnVuMnFmEFl7NU1uJue
	B8pCYI20cOk+OkPWh/lQ6N9ZhtlXLQ5XQ51UyO0uv5xKMGou9DAc3GdxGlp7R9ltQsoL7EWXCej
	oC71+LTSq1/UUDQVGBFCkbONB/cS+gEQuLacrnlY0unDdUpr5xj8TUBo2piS+ugk9gRYAhOQ1TW
	1885sLGYsQfnP8ek0xxB9y7uSdrqrQZrBibZjeT/l+A9+cpKepZ5gkHWhh9fPAB96NrDhoWV8X6
	06JyMhXUm3TxRH7qjyoc2Ad+jlZ3cCHpop0QKMNouk7xd/MegKD/I625C2gfezHQLLaMBMyEiNl
	1b1qvBzXc+emh2+jOIn/qyoDA8CQ/q0y/Xx/NnhGBop8/fYf5hGykYd4oPhEYEztfJkZRRVyqZm
	t32ic/GCgB+72eOT7JMEHArTHA==
X-Received: by 2002:a05:693c:20c9:10b0:389:bbe0:312e with SMTP id 5a478bee46e88-389f48bd6f1mr2808262eec.10.1797142145969;
        Sat, 12 Dec 2026 22:09:05 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6fesm17079692eec.7.2026.12.12.22.09.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:09:05 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 5/7] python3-pytest-env: Upgrade 1.10.0 -> 1.10.1
Date: Sat, 12 Dec 2026 22:08:57 -0800
Message-ID: <20261213060859.1403123-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213060859.1403123-1-khem.raj@oss.qualcomm.com>
References: <20261213060859.1403123-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 06:09:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134404
Content-Type: text/plain; charset="utf-8"

Report a pytest usage error naming the .env file when it contains
invalid UTF-8.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...ython3-pytest-env_1.10.0.bb => python3-pytest-env_1.10.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pytest-env_1.10.0.bb => python3-pytest-env_1.10.1.bb} (87%)

diff --git a/meta-python/recipes-devtools/python/python3-pytest-env_1.10.0.bb b/meta-python/recipes-devtools/python/python3-pytest-env_1.10.1.bb
similarity index 87%
rename from meta-python/recipes-devtools/python/python3-pytest-env_1.10.0.bb
rename to meta-python/recipes-devtools/python/python3-pytest-env_1.10.1.bb
index 9b5cab1e7a..fbc3f327d1 100644
--- a/meta-python/recipes-devtools/python/python3-pytest-env_1.10.0.bb
+++ b/meta-python/recipes-devtools/python/python3-pytest-env_1.10.1.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=b70ef84b3d8d608b13b0287ed49df651"
 RECIPE_MAINTAINER = "Tom Geelen <t.f.g.geelen@gmail.com>"
 
 DEPENDS = "python3-hatch-fancy-pypi-readme-native python3-hatch-vcs-native python3-hatchling-native python3-python-sbom-native"
-SRC_URI[sha256sum] = "6c91d02b954d34b18c8868d0535443eaf3c4987ecaa9c6f5a3e1050895545bb3"
+SRC_URI[sha256sum] = "40aedf0171a528da25394d6142813d3457cea57967126904e27716cd3d64c641"
 
 inherit pypi python_hatchling ptest-python-pytest
 
