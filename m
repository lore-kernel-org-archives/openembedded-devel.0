Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.32574.1797073473541786263
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 03:04:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=A3l7nFxl;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38431138772so2345229eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 03:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073473; x=1797678273; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LkqUzuVU1o7qdRu+1pemgPVXaIvJdu+OlS1D9y089UY=;
        b=A3l7nFxljKLVn3tEbxfEc26DEfn2KhFBtlKjqbatpeLjpblfv31ZM37jIRYjofTgyP
         5EAmZ1ZwqE3I3vnPFdKhqTz9/xFhg3RAd4X6BPlyvu9nZeMR5zO8iKT6cLLbjxIQL5pz
         sbg1ai5CzK3ilS0a4JwFZKfi6eH00mLTpCu/5oKPWunjRDszLn62MwnbeAhqJCiEbbAp
         BMYLzWJCBH0YdARP5PfWslRe+rsffPO1mKXsWiGLvwl/2Livaih4mYS/hbtiURfzAHde
         4MSSMa1l7p3dJUJvOmmx6qM7s4XX3Uvzn24RwqG7X/+XSt5eLn1VKPoSU9XFOqRX2aQs
         T0oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073473; x=1797678273;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LkqUzuVU1o7qdRu+1pemgPVXaIvJdu+OlS1D9y089UY=;
        b=sH8zWzp7DLX2Ft1Kim4BpkK0pcUHxnmLQUm06gqfydRfyBLCthcBfosvc11wE/LsH5
         bhwX174v76XshMBCNIz0Vq9v0B2a9vpQz7NR0SbqazgLbve2TJ3rUqQT68ffAam+Ljyz
         HmeAMX3O2EXFS/tyWLIFgVJPI2GQb6wX2z787zJX7yyIzEZhFt3yIt1HqiGY9FqIdRly
         uRxwSZ/HwAzj6cA3Kb8SZ++9w2cbxdRCXp/C4+ry3ZC3Olte2wQ5YnKz4VND2UwrbUSo
         DZZ0ceh7wTnSbufx8x+gK0PiIVtQDGBV5E28rgqtZadZ2VhIX9I+XMvbGgBLHN7+4Lvn
         gf1Q==
X-Gm-Message-State: AB4q+uEdZsAVeJHP/aapZdLgemUBoTNy1ZTC/t0JMHNgFcQopNp7rKr0
	wYd8GyJXNMz+jUK5qYdlDndNKQ3SCKNv90eNV+VFIjcaQ39om1ROJ/QNQQSHe0TDrFU=
X-Gm-Gg: AZFdTZcjBsUPfxvhuk7h00on/W/A9jlIQ+42UZN1jp2ZzvVUXeomORdCGkX3QcSdUlJ
	EEXmNy/4GsQz5UetJT8fuqQS3RTqyWqFnmbwO1rTXow5YMC9TUiseQMQgdvoleHkFjRIAa01SjK
	nBRl92gnbvuFBF9FX7G4qNyTakPmld2f1hd7+ehC8WXYoiCmtfl1TGsbT1zdswDf2zxCO3jTQSR
	OXdtRKKrXR7ryPnRkkYgEopG0SKgYx1MlUY2cYEdmbgQo8cZxoOmfME2yNBL3P9+UJMwpMTOGhl
	ZWKZxofueJ/whihYg9/A+J+HyRhCzz+ENcKx4A4NOh2yi+zedEAxRrv8GRCkWDWr7MpDQEI7vpn
	57WiOVGYkE/Xr15g3MCx2YrGs/7d4w19ZcVNLook1Rny6VD7EYXahSSWm6uYTl/PR/3tttPvg1u
	MUbDk6tgdNUKQpAcejFYrk2/sriwyXkjztiF4ZJBHFNOV9X/eBSWQPazcfJKr7J2hMHTVJuy2qk
	P7Db3TKH2iHFxI+4VgyxNnAWUhOTvVLRd1ucsamq7XJxyRdbL6mvDB/oCIYHC3hBWzr5lSyHlTv
	JoK0O30FFfAgLOPGGVqEEKDbzRDkp9DBHGCF3VOA5ye6msOgffH9LFZSvf1YXepPMToJYftx1vp
	Q92bp8NrL8EjTQdoElwk+mM3BSmatvCaYtTDGXW+iVxbTv1tDj0DVsOGUM1oE5F7Ze45vj+S714
	AHtZGkfxLGiEwd/6lNBtbjH1qwVAoRz3TlLQyGk8D5ZP7G8E3YClJL6H3SFsvjG/PA8qwn6VTNQ
	l+TAqC6lylm7i6UstLEBqoFkCmrDNAARJ70ypKONSaJErDOcKXe5FY2h4FX4yHDA1DJUt5vXZnC
	g1byJ/Bhtis8SvziQJoV3u9rtA==
X-Received: by 2002:a05:7300:cc12:b0:368:7c2d:a612 with SMTP id 5a478bee46e88-389f636ff61mr1573747eec.10.1797073472907;
        Sat, 12 Dec 2026 03:04:32 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm6881000eec.25.2026.12.12.03.04.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:04:32 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 00/16] meta-python: Recipe upgrades
Date: Sat, 12 Dec 2026 03:04:15 -0800
Message-ID: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 11:04:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134365
Content-Type: text/plain; charset="utf-8"

Point release upgrades. Notable:
- python3-ruff 0.17.7: the portable-atomic AtomicU64 patch is
  refreshed, crates are regenerated, and LICENSE gained two copyright
  lines (still MIT, License-Update trailer).
- python3-fastapi 0.167.0: a new tutorial test imports httpx2, so
  python3-httpx2 is added to the ptest RDEPENDS.
- python3-pid 3.0.5 hardens pid file handling.

python3-filelock and python3-virtualenv apply on top of the
"meta-python: Recipe upgrades" series sent on 2026-12-11 (filelock
4.4.2, virtualenv 21.17.2), which is not in master yet.

Khem Raj (16):
  python3-aenum: Upgrade 3.1.17 -> 3.1.18
  python3-argcomplete: Upgrade 3.8.0 -> 3.9.1
  python3-fastapi: Upgrade 0.166.0 -> 0.167.0
  python3-filelock: Upgrade 4.4.2 -> 4.5.0
  python3-google-api-core: Upgrade 2.46.0 -> 2.46.1
  python3-google-api-python-client: Upgrade 2.204.0 -> 2.204.1
  python3-google-auth: Upgrade 2.63.4 -> 2.63.5
  python3-huey: Upgrade 3.5.4 -> 3.5.5
  python3-langtable: Upgrade 0.0.71 -> 0.0.72
  python3-pid: Upgrade 3.0.4 -> 3.0.5
  python3-pymongo: Upgrade 4.20.2 -> 4.20.3
  python3-pytest-env: Upgrade 1.9.1 -> 1.10.0
  python3-pytest-xdist: Upgrade 3.8.0 -> 3.9.0
  python3-ruff: Upgrade 0.17.6 -> 0.17.7
  python3-scikit-build-core: Upgrade 1.1.2 -> 1.2.0
  python3-virtualenv: Upgrade 21.17.2 -> 21.17.3

 ...enum_3.1.17.bb => python3-aenum_3.1.18.bb} |   2 +-
 ..._3.8.0.bb => python3-argcomplete_3.9.1.bb} |   2 +-
 ..._0.166.0.bb => python3-fastapi_0.167.0.bb} |   3 +-
 ...ock_4.4.2.bb => python3-filelock_4.5.0.bb} |   2 +-
 ...0.bb => python3-google-api-core_2.46.1.bb} |   2 +-
 ...thon3-google-api-python-client_2.204.1.bb} |   2 +-
 ....63.4.bb => python3-google-auth_2.63.5.bb} |   2 +-
 ...n3-huey_3.5.4.bb => python3-huey_3.5.5.bb} |   2 +-
 ..._0.0.71.bb => python3-langtable_0.0.72.bb} |   2 +-
 ...hon3-pid_3.0.4.bb => python3-pid_3.0.5.bb} |   2 +-
 ...go_4.20.2.bb => python3-pymongo_4.20.3.bb} |   2 +-
 ..._1.9.1.bb => python3-pytest-env_1.10.0.bb} |   2 +-
 ...3.8.0.bb => python3-pytest-xdist_3.9.0.bb} |   2 +-
 .../python/python3-ruff-crates.inc            | 206 ++++++++----------
 ...e-atomic-for-AtomicU64-on-targets-wi.patch |  35 ++-
 ...-ruff_0.17.6.bb => python3-ruff_0.17.7.bb} |   4 +-
 ....bb => python3-scikit-build-core_1.2.0.bb} |   2 +-
 ....17.2.bb => python3-virtualenv_21.17.3.bb} |   2 +-
 18 files changed, 125 insertions(+), 151 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-aenum_3.1.17.bb => python3-aenum_3.1.18.bb} (77%)
 rename meta-python/recipes-devtools/python/{python3-argcomplete_3.8.0.bb => python3-argcomplete_3.9.1.bb} (83%)
 rename meta-python/recipes-devtools/python/{python3-fastapi_0.166.0.bb => python3-fastapi_0.167.0.bb} (93%)
 rename meta-python/recipes-devtools/python/{python3-filelock_4.4.2.bb => python3-filelock_4.5.0.bb} (94%)
 rename meta-python/recipes-devtools/python/{python3-google-api-core_2.46.0.bb => python3-google-api-core_2.46.1.bb} (86%)
 rename meta-python/recipes-devtools/python/{python3-google-api-python-client_2.204.0.bb => python3-google-api-python-client_2.204.1.bb} (85%)
 rename meta-python/recipes-devtools/python/{python3-google-auth_2.63.4.bb => python3-google-auth_2.63.5.bb} (92%)
 rename meta-python/recipes-devtools/python/{python3-huey_3.5.4.bb => python3-huey_3.5.5.bb} (79%)
 rename meta-python/recipes-devtools/python/{python3-langtable_0.0.71.bb => python3-langtable_0.0.72.bb} (85%)
 rename meta-python/recipes-devtools/python/{python3-pid_3.0.4.bb => python3-pid_3.0.5.bb} (79%)
 rename meta-python/recipes-devtools/python/{python3-pymongo_4.20.2.bb => python3-pymongo_4.20.3.bb} (92%)
 rename meta-python/recipes-devtools/python/{python3-pytest-env_1.9.1.bb => python3-pytest-env_1.10.0.bb} (87%)
 rename meta-python/recipes-devtools/python/{python3-pytest-xdist_3.8.0.bb => python3-pytest-xdist_3.9.0.bb} (81%)
 rename meta-python/recipes-devtools/python/{python3-ruff_0.17.6.bb => python3-ruff_0.17.7.bb} (74%)
 rename meta-python/recipes-devtools/python/{python3-scikit-build-core_1.1.2.bb => python3-scikit-build-core_1.2.0.bb} (83%)
 rename meta-python/recipes-devtools/python/{python3-virtualenv_21.17.2.bb => python3-virtualenv_21.17.3.bb} (88%)

