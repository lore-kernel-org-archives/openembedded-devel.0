Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8700.1798599037592423410
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 18:50:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DOAoT9S9;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38aa42d64daso11418927eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:50:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798599037; x=1799203837; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7NKvntCTR6upH5e/Bl0gWLycyEjteBG0IU84PrgieN8=;
        b=DOAoT9S9TriTlFxMwgDXTNk+F6cZVa7eo16gxNPY3VGZggJ7D/sk1yRTQiutcPKsKF
         r82vFZ097sTuyIcwgXmU1WO5tKyo4We8j+z7p4ZHfaLfruQ3LMbB05jQ8Z1KQaGJQlWW
         eHDvnXhwb4BZQMprycIkIpmoV3bXzQ4sKzMxq2Rgvpi4rQT4DGWPzilpud85rwevy76z
         bmCVkS0N7gdO0EY1vRTTfACwRP9fgUPXx3GfRhs8agSbgN74/Jqx0R5wjt89imotkneY
         n8ZzmLX7xMfM5USYVKkLXq1rCKkq92bxOyLSLBinqxCSLwDZuBPPqhzIJtryBB/vctbB
         uU1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798599037; x=1799203837;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7NKvntCTR6upH5e/Bl0gWLycyEjteBG0IU84PrgieN8=;
        b=b4FW04u5fvT8ssQKLj7FnktZhePqMyJoLLEGZGZMklTIIra0pzu2+PTDECRiOj7iIi
         PpmzbPGau/pFAr8L3BZP20onCottwSJsobsp5Ix3VqSMl4ZOOc9Y3zxw0mMo6bp+j/BE
         84thEbuvBnuEcTuOmt3ER1ygCMZk3piycKgX5Z+DI+2XGJLz7XegRA1Ww3DP6DtpX1TR
         qhmTTqwLzagMn4IZEoM7hG2IJNFW1GEEUbJr5UseOIcCBj53/AKU5/IFy0O5XhReWr0s
         mEj7ZCORyhaXvhmNXGs6aPzEGdFRRZ0/w/cRJm7LcKOc3qqngbsrW2CLwNxi6ZsJxzo/
         +3AQ==
X-Gm-Message-State: AB4q+uGduL/x7Zq5WozSoDrO5lzOAsZYWYkiAk80JJz6PcmOTuEFQpBA
	mNK9VVT+al2tqR4JUCxH7yCABlhrLIZ+vxcUNxcIoP2519jZy0yrtujZ+Fv5hpuDLRg=
X-Gm-Gg: AZFdTZfYPZ+5Z+r2t7VEvGlSsxiWNA2qAMt2nh+cRNWo6mcPq+60ENIbmrqmnEO8TpL
	I+ERhd4huYr5m1mlz9IK8XyVK6wPrXYMrjzE3a6TK99wiMyLHpB96bJ53MekjO3uZUSbATBMcAc
	FvTauAD8pdSnUQQZjlM+KIjFmrbBTuUDChxcS8QxuAOgoY57opKFpMqETWEQXi5FGnZO+Kxm3Qc
	RyfcV/QfcLHMBNfEv3A4lGBZPWIIDcPIe+MryGCV4fvUFYv40W9bJOZ9t8IrlohmPrA2imeTKqV
	7LErC5PWeDlnXkkykKla/XFZhWYKtmgbaD+KysQn6gHyUc+7CHaJ17OG9KEE5//2vhcBmskoY/0
	zuKSHcutxMLXNau5dDyrM4DmifL2JgeC5ng9VQk4SrLM7OM60pCgWurYa8wVLuZ16mD0pqM7229
	DlC2lXDmGpfPhAPQAxHLUVL4TxpwLus/xsHsYyNKL1keeT86RziVn7BWIbDUvKo43W1UGxVQV3p
	8hHo+W3TBn5IQ9v90VZeqovtyRDmf0ijoAQ2+o+TtRObbKLryckIQ3WHOZLFvTTCFuszwnIOdcM
	m/I2nnenJs6fT+N7i/bj/ESIKQD8EGdf11qlJ2jvP5JyLWMnNvHVfl6Eimy5tlMDH6jxDDWqMes
	fVLA30q+3ygv31uEjL/AbQ5h0l/qnQI2ll/z3UuNi64NR3kqKfjzwGlYDqMgZ7eWZSY29aRI1Um
	nPnWicb4jmSXO8BuuaXWxzGVFRvae5SoK2pXkAXt8goqfzfLoQd6z5ooAsBhWrqrkdJs5WWiBU/
	5MwiONHtLaJPIcM1tRuhc2QxgEv6TO6HBDgtIVXbAEpLVTabvlw1NPY/6s1N7YfQIeOHlT6GqXu
	x823k+TM+9c4FGoeDg==
X-Received: by 2002:a05:7300:7312:b0:369:1401:c5c2 with SMTP id 5a478bee46e88-38b27835644mr34607396eec.26.1798599036924;
        Tue, 29 Dec 2026 18:50:36 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm101795977eec.4.2026.12.29.18.50.36
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:50:36 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 0/5] coloredlogs, fastapi, flask-cors and other updates
Date: Tue, 29 Dec 2026 18:50:30 -0800
Message-ID: <20261230025035.67221-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 02:50:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135161
Content-Type: text/plain; charset="utf-8"

Four point upgrades and a fix for the python3-scrypt ptest, which fails now
and then on loaded machines.

python3-flask-cors 6.1.0 fixes CVE-2026-160572. Regular expressions in
origins have to match the whole Origin header now, so patterns like
http://localhost:* must be changed to http://localhost:.*

Built for qemux86-64, qemuarm64 and qemuriscv64 with glibc and musl. The
python3-scrypt ptest passes on qemux86-64 and qemuarm64 with both.

Khem Raj (5):
  python3-coloredlogs: Upgrade 15.0.1 -> 15.0.2
  python3-fastapi: Upgrade 0.170.1 -> 0.170.2
  python3-flask-cors: Upgrade 6.0.5 -> 6.1.0
  python3-types-setuptools: Upgrade 84.2.0.20261204 -> 84.2.0.20261229
  python3-scrypt: Fix intermittent ptest failures that depend on CPU
    speed

 ...5.0.1.bb => python3-coloredlogs_15.0.2.bb} |   2 +-
 ..._0.170.1.bb => python3-fastapi_0.170.2.bb} |   2 +-
 ...s_6.0.5.bb => python3-flask-cors_6.1.0.bb} |   2 +-
 ...pare-CPU-speed-estimates-in-the-low-.patch |   2 +-
 ...not-depend-on-the-CPU-speed-estimate.patch | 105 ++++++++++++++++++
 .../python/python3-scrypt_0.9.4.bb            |   1 +
 ...thon3-types-setuptools_84.2.0.20261229.bb} |   2 +-
 7 files changed, 111 insertions(+), 5 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-coloredlogs_15.0.1.bb => python3-coloredlogs_15.0.2.bb} (81%)
 rename meta-python/recipes-devtools/python/{python3-fastapi_0.170.1.bb => python3-fastapi_0.170.2.bb} (95%)
 rename meta-python/recipes-devtools/python/{python3-flask-cors_6.0.5.bb => python3-flask-cors_6.1.0.bb} (85%)
 create mode 100644 meta-python/recipes-devtools/python/python3-scrypt/0004-tests-Do-not-depend-on-the-CPU-speed-estimate.patch
 rename meta-python/recipes-devtools/python/{python3-types-setuptools_84.2.0.20261204.bb => python3-types-setuptools_84.2.0.20261229.bb} (75%)

