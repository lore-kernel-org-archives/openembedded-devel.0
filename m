Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3748.1796409168509732904
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=QafMKRIc;
 spf=pass (domain: gmail.com, ip: 74.125.82.42, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so1458263c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409168; x=1797013968; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hMcWXJevS84WkbclsnK7PpgUy7VNRaDhk1ecDVWVLHc=;
        b=QafMKRIcTj4MkIEDvBxQKstHHd+LDxvS5u9raq7/IeEJLGgld01SWsp8zlis460DmT
         NQXowuRur0dUPy5R2A2lVZrbZTLJ3/dROwEQSvxPkfEUT5kk4iLCXl3UUWm9Z2J6PM14
         m3ngu4mNbSoZGlBH6w0/m9J157UolsNeHSJYH0LatpH7B6pNTC/8thsze3niEPYAVDMK
         RjfuEdWjh7pUJvXx8Gkyc7QS54Cj8taMNgvOqxO+yFlCEbKXoZxI8sqjH4VnWG5oIZY1
         20ZkTalJRtTLudd970IQepx2gxwT2ynuP8/3qWxuRvA9X0IBQURSouhEeIP1CRswyk+r
         KR5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409168; x=1797013968;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hMcWXJevS84WkbclsnK7PpgUy7VNRaDhk1ecDVWVLHc=;
        b=1f1ZvzGb04FM/nUlJX3jhR0XzebkskJUDy9YCmAbDK5F5UQEJIlL4EvI5fcxHHjabI
         mUTfZJpY5Lei9eKNBAvg/Hlu3OBfU/ZRTnb3WNt4jLneLe27ElEfVFV2emUP9dwJZ/qj
         JCHVa5UFG0inZ6uznoBOOOKHiCy5MhDSrhlQwS1rlsy663q0x53ewsncOWbfwQYrDTLp
         bi2eSqrbQnnbvLA38WdzNUVpkhR0bRWoLl6qrVFHdbo1pp1N9rp+HvGszsI+7cu/u+4k
         1VYgiArbObrj1bBHcPB9sFW+3X9XlhdAc1dywoXpXyacncrMsRvdAm3UkQBwFjz25XtT
         IaAQ==
X-Gm-Message-State: APuU4Z8M6ShgzSKKobeVwwoyQ3prGTgWkgFcmgi9MvoF7QfORk3CRoLu
	1Hb0ZR945NMQvBFh66YaemwCHKK8BN345hJ3Yejd2R4fgorlALe+fci3YFjPIDXc
X-Gm-Gg: AZFdTZdKw/ijuCrWZvNd2SOaO5YI9m4ROtP3wu3Udg158wMSMEoFsBAcW+GRQ29qBrV
	VE6nxDxHE3T+0s9mRDkLPYVu7KIySf746N+MRpgRzBkepjPWg0JpCa5RYFocJKnpbEmJtc/8mxE
	F/1KmT15zFgtwxQj9g59RvhroMe1o5XD3LO8BylfrccdzlOkkpgKnPI0oGxW/2FUWdIa7+msIxv
	4jsPGtozod7FuZ1SH5wJu97XkjRWUfV445nGpgPlQ4axriApfCsBeLLU7OaE5ahQ3BuaDO4fuli
	LjZhZsf0ZLhuU/zP3vjV07LmJgVs5fkQabNAbCyKC4jav01sk1pN42sPdzX4dxMhUqgZ4nkrUxN
	CftvjT0NgVgUvSKXZmJtLUraY6HaDF/6n3R+J1zQCXIrCQ2mdNIwmZUAzCzj/3+z5bX5LmvMThB
	HvFxWD5lpRWJbfOzAODwngpckP3X4+rTcvMJMihD+jKinvEa3HbyK/COymKBrFlOvm/NH/agSGG
	ru+U7J1QS/uGeLkQN/tzOHGmVVkLeisQY6S0bYN6Uj6T63bs9J52dMmO+NY/ChiwKOtzSjWYBJB
	lBaOTa439/2T3wedgH2JuoHEX2yxtPSuSS1l2y3KyUKTxoaJzhNaO3M+4A5+rPAIXUhM1TJnsH3
	+QfAiJ10efihCcxtF7K5LZjTyA+sJDYPu97IQPcflaXMZlCByYbIEXMJ7Gkq9cjGkiMn4ir50ZZ
	Zj6IijYBbn8UELJhZ6NeSSxBdUHtg5te2GAJmZCKQxyWzmjeakwhf8k6PnZZf5oI8oOyQ8fkCCO
	NwT7VtcrS5cFW/PZRzdC3aICrK76qbfMz2e5qwUjnqncUNXtPpekvxGv1w3ZfNUkc3xf2JDVwcj
	wU4C
X-Received: by 2002:a05:7022:f315:b0:1b3:9b4d:85f3 with SMTP id a92af1059eb24-1b5d70e32f4mr2551422c88.19.1796409167799;
        Fri, 04 Dec 2026 10:32:47 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm8999768c88.2.2026.12.04.10.32.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:47 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 00/18] meta-python: Recipe upgrades
Date: Fri,  4 Dec 2026 10:32:28 -0800
Message-ID: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134066
Content-Type: text/plain; charset="utf-8"

Point releases. python3-django 6.1.4 and 6.0.11 and python3-tornado
6.6.2 are security releases. python3-jalali-core's LICENSE file changed
text (license unchanged), so it carries a License-Update trailer.

Built for qemux86-64 with clang.

Khem Raj (18):
  python3-aiohue: Upgrade 4.9.2 -> 4.9.3
  python3-bitarray: Upgrade 3.12.4 -> 3.12.5
  python3-django: Upgrade 6.0.10 -> 6.0.11
  python3-django: Upgrade 6.1.3 -> 6.1.4
  python3-engineio: Upgrade 4.15.1 -> 4.15.2
  python3-faker: Upgrade 40.63.0 -> 40.69.0
  python3-fastapi: Upgrade 0.165.0 -> 0.165.1
  python3-google-api-core: Upgrade 2.44.0 -> 2.45.0
  python3-google-api-python-client: Upgrade 2.202.0 -> 2.203.0
  python3-google-auth: Upgrade 2.63.1 -> 2.63.3
  python3-jalali-core: Upgrade 1.0.0 -> 1.0.1
  python3-mmh3: Upgrade 5.3.1 -> 5.3.2
  python3-passlib: Upgrade 1.9.5 -> 1.9.6
  python3-pika: Upgrade 1.5.0 -> 1.5.1
  python3-snagboot: Upgrade 3.0.1 -> 3.1.0
  python3-socketio: Upgrade 5.18.1 -> 5.19.0
  python3-tornado: Upgrade 6.6.1 -> 6.6.2
  python3-types-setuptools: Upgrade 84.2.0.20261122 -> 84.2.0.20261204

 .../{python3-aiohue_4.9.2.bb => python3-aiohue_4.9.3.bb}      | 2 +-
 ...{python3-bitarray_3.12.4.bb => python3-bitarray_3.12.5.bb} | 2 +-
 .../{python3-django_6.0.10.bb => python3-django_6.0.11.bb}    | 2 +-
 meta-python/recipes-devtools/python/python3-django_6.1.3.bb   | 4 ----
 meta-python/recipes-devtools/python/python3-django_6.1.4.bb   | 4 ++++
 ...{python3-engineio_4.15.1.bb => python3-engineio_4.15.2.bb} | 2 +-
 .../{python3-faker_40.63.0.bb => python3-faker_40.69.0.bb}    | 2 +-
 ...{python3-fastapi_0.165.0.bb => python3-fastapi_0.165.1.bb} | 2 +-
 ...e-api-core_2.44.0.bb => python3-google-api-core_2.45.0.bb} | 2 +-
 ...2.202.0.bb => python3-google-api-python-client_2.203.0.bb} | 2 +-
 ...n3-google-auth_2.63.1.bb => python3-google-auth_2.63.3.bb} | 2 +-
 ...hon3-jalali-core_1.0.0.bb => python3-jalali-core_1.0.1.bb} | 4 ++--
 .../python/{python3-mmh3_5.3.1.bb => python3-mmh3_5.3.2.bb}   | 2 +-
 .../{python3-passlib_1.9.5.bb => python3-passlib_1.9.6.bb}    | 2 +-
 .../python/{python3-pika_1.5.0.bb => python3-pika_1.5.1.bb}   | 2 +-
 .../{python3-snagboot_3.0.1.bb => python3-snagboot_3.1.0.bb}  | 2 +-
 ...{python3-socketio_5.18.1.bb => python3-socketio_5.19.0.bb} | 2 +-
 .../{python3-tornado_6.6.1.bb => python3-tornado_6.6.2.bb}    | 2 +-
 ...0261122.bb => python3-types-setuptools_84.2.0.20261204.bb} | 2 +-
 19 files changed, 22 insertions(+), 22 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-aiohue_4.9.2.bb => python3-aiohue_4.9.3.bb} (81%)
 rename meta-python/recipes-devtools/python/{python3-bitarray_3.12.4.bb => python3-bitarray_3.12.5.bb} (81%)
 rename meta-python/recipes-devtools/python/{python3-django_6.0.10.bb => python3-django_6.0.11.bb} (75%)
 delete mode 100644 meta-python/recipes-devtools/python/python3-django_6.1.3.bb
 create mode 100644 meta-python/recipes-devtools/python/python3-django_6.1.4.bb
 rename meta-python/recipes-devtools/python/{python3-engineio_4.15.1.bb => python3-engineio_4.15.2.bb} (84%)
 rename meta-python/recipes-devtools/python/{python3-faker_40.63.0.bb => python3-faker_40.69.0.bb} (93%)
 rename meta-python/recipes-devtools/python/{python3-fastapi_0.165.0.bb => python3-fastapi_0.165.1.bb} (95%)
 rename meta-python/recipes-devtools/python/{python3-google-api-core_2.44.0.bb => python3-google-api-core_2.45.0.bb} (86%)
 rename meta-python/recipes-devtools/python/{python3-google-api-python-client_2.202.0.bb => python3-google-api-python-client_2.203.0.bb} (85%)
 rename meta-python/recipes-devtools/python/{python3-google-auth_2.63.1.bb => python3-google-auth_2.63.3.bb} (92%)
 rename meta-python/recipes-devtools/python/{python3-jalali-core_1.0.0.bb => python3-jalali-core_1.0.1.bb} (52%)
 rename meta-python/recipes-devtools/python/{python3-mmh3_5.3.1.bb => python3-mmh3_5.3.2.bb} (80%)
 rename meta-python/recipes-devtools/python/{python3-passlib_1.9.5.bb => python3-passlib_1.9.6.bb} (90%)
 rename meta-python/recipes-devtools/python/{python3-pika_1.5.0.bb => python3-pika_1.5.1.bb} (95%)
 rename meta-python/recipes-devtools/python/{python3-snagboot_3.0.1.bb => python3-snagboot_3.1.0.bb} (86%)
 rename meta-python/recipes-devtools/python/{python3-socketio_5.18.1.bb => python3-socketio_5.19.0.bb} (88%)
 rename meta-python/recipes-devtools/python/{python3-tornado_6.6.1.bb => python3-tornado_6.6.2.bb} (93%)
 rename meta-python/recipes-devtools/python/{python3-types-setuptools_84.2.0.20261122.bb => python3-types-setuptools_84.2.0.20261204.bb} (75%)

