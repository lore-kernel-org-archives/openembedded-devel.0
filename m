Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17953.1797503773099367495
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=XJAWIMS/;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33fb4680717so1577805eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503772; x=1798108572; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kGM96zND8QEph6V+QRciCIZNHtEhgXoyG0qf5umNKBI=;
        b=XJAWIMS/Honh03dFPCeC3Pa2VAiTABG3jRR9ev9VtHwmUPdkW9FvysqS03G4y5EM6h
         8snNjWziciLoiRroJa6ZmGml47rk9LVj/7l3I14HMlkXyxXLViifqYOtd+xwhBD3IloQ
         zKvcJC0CyVKHPVBRXyxz5ecjncbcyZdMdzwGKh9KF3qqz1cotmgsJt+POyQ4OpU/cif7
         s4nJTRngYObPpsWRjo6mfmQcAgGAQaoXN7uh1Gebn6/2a7Cc9432c0Tg86YoOz5HGD7m
         mZ3FRKst3ckY2FxDrFZHKQUNnhG0otD59HhW45FldhvfpirbW/PT37kq0qnZpJOHMGKx
         /ZGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503772; x=1798108572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kGM96zND8QEph6V+QRciCIZNHtEhgXoyG0qf5umNKBI=;
        b=X83/fyaCYd9GNl8TvxcrAE1UT3Dm10Y3osu9cEurT0tpXzd81ui9P3IGlcHRKNMOZ4
         LR9HvYWPBjnEu1gGjKxSjoL0QJLvwAdbJmFCwQefX6WEgXat/qYT04EY3cJtDUNKSJwJ
         YuRJcV50M/eYeTR29EnGzt/N82SY+xddQC5apJhckMMhI85zhXSh0ZtQ6pkiDaxfpKt6
         4c50S9bWRi/tT11jnuIw7sKJzMwimXQ+mMzExefTmHw6LPyPqYnme06rPnAE0YIbtBfP
         k8VPFAE4Yi4FtklTpkst2vk97K6T2D1z6iQc9GyhLlwjzTxipSfuPY6+L90Hq4c68MtF
         mD/Q==
X-Gm-Message-State: AB4q+uH0G6zUljdH6F2XGqDcahXAp0SMTbNNqPwNfgfWJv+TspgkEvjO
	W3F3Zef2Br36OjDVM1F+6kkAIL41JJxMcr7fiUb+9a9HtyT+0yViwW+6hwmM+bQ7D/0=
X-Gm-Gg: AZFdTZfMpWFixlce7jGMwoaZ1ICmEvhFFOnfW/ywTq3IRABCP8VJRrCTjMxAoGVMaOp
	2Dv9UG1HVdlb/YHtd16vzud8Viuotj8byOE+Cuw3s+Xw0wYhTPGT9RPXFK7FnAANBhMJ35qHw1A
	XRshWrAKoTCRuG8RlBIu/Ba8qIPg4QICVNamBKeaBvXTDs7prNhuYmo+NrVIHytQ7jFPtu+idhI
	5O3I3j87pAkXuZ3OhQVpH1ks3v1xSk/EvFztf8Ym1/s5mOW7YNZDeACRb9GyrsYDLKDFviKLLFF
	PG5gTGVNFEOEeK8IdvUV53fAFD3bO8B+HA6ezjaY1Ol0rtDNj/SwuJ7ymXza8SJU9GS1hJoa29M
	Oi/ZdSfm6cmH8xbHs6fQygSnticCi+nl5qHUqFTai4ryaeig3ubQarG1DsW18x+iLnNDE5XJ1Qo
	6/3/2RWBOoXq1k1VynMuocyOljlJrvFMwkYBnPnORP3Jw1u9hFjoWTM6Yhzzp2ycEHyhy/zxmKu
	eqAQ2lxJCBZxPy2BEoXjjzTjCds/EF2iMcqei5uaPjVS0h7Gyid6YjaXNglVSIKZtW0f80W3ARE
	qHaAAYsqgTBU/nNoINhtI/B0271AIkQXp0lepiJZ61HDwicn7yXbVNwlWCDoCqtOzA5voRbNGBJ
	7+HOBjKiIX4JfTv58V/5Kze56DKAjWqh95vbSMdF3g0cuYJxbiZOt7s4ksNqFfcgr7bnw53C9Cq
	K2y/bU/MSBIDAn7PgKRJ+/A/u6VEssrahDHd1o/UyZBrA5wwxHVN1GLIDdi00GChXHdu5T+moE+
	j2G2qpf90iePj5O/IBXunpsQGZCV2H2ps3T45tE79EQ5NM+TKo1kIDDaghWI9GMp8SRzk4McWn+
	tFqxo4HBcKUOkwqoc7JCSaiiqw==
X-Received: by 2002:a05:7301:3c0e:b0:38a:4656:f125 with SMTP id 5a478bee46e88-38a721ec4e7mr1788702eec.2.1797503772334;
        Thu, 17 Dec 2026 02:36:12 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18801033eec.11.2026.12.17.02.36.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:11 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 00/30] meta-python: Recipe upgrades, ptest fixes and python-sbom-backend
Date: Thu, 17 Dec 2026 02:35:40 -0800
Message-ID: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134566
Content-Type: text/plain; charset="utf-8"

Upgrades: asgiref 3.14.0, cchardet 2.5.0, diskcache, fastapi 0.168.1,
google-auth 2.63.6 and 2.63.7, pypdf 7.4.0 (security), rstr,
flask-socketio, google-api-core, google-auth-oauthlib 1.6.0,
markdown-it-py 4.4.0 (security: parse time on crafted input), multidict
7.3.0, pika, portalocker 4.5.0 (security: GHSA-w39r-ch5m-2r69), qrcode
8.3, semver, tqdm, types-psutil, types-python-dateutil and uvicorn
0.58.0.

New recipe: python3-python-sbom-backend, the thin PEP 517 backend from
the python-sbom project. The latest tox-dev releases (platformdirs
4.15.1, filelock 4.6.1, pyproject-api 1.14.1, pytest-env 1.11.1,
virtualenv 21.18.1 and tox 4.69.1) switched from the python-sbom hatch
hook to build-backend "python_sbom_backend:hatchling", so they need it
(native included) to build. The recipe comes first in the series, the
six upgrades follow it. The backend asks for python-sbom >= 0.6 at
build time, so these depend on Leon Anavi's pending "python3-python-sbom:
Upgrade 0.5.0 -> 0.6.0" (patchwork 108579).

ptest fixes: backport the asgiref fix for test_timeout_is_deprecated,
which fails with the 3.14.0 release, and let the fastapi telemetry test
stubs accept the timeout_millis argument that opentelemetry-sdk 1.46
(Leon Anavi's pending upgrade) passes on shutdown.

Dependencies on earlier series that are not merged yet: fastapi 0.168.1
and its ptest fix apply on top of "python3-fastapi: Upgrade 0.167.0 ->
0.168.0" (sent 2026-12-13); filelock, pyproject-api, tox and virtualenv
on top of the filelock 4.5.3, pyproject-api 1.14.0, tox 4.68.4 and
virtualenv 21.17.5 upgrades (sent 2026-12-14); pytest-env and uvicorn on
top of the pytest-env 1.11.0 and uvicorn 0.57.0 upgrades (sent
2026-12-15).

Built for qemux86-64 and tested in Yoe CI (qemux86-64, qemuarm64,
qemuriscv64 world builds and ptest images).

Khem Raj (30):
  python3-asgiref: Upgrade 3.13.0 -> 3.14.0
  python3-cchardet: Upgrade 2.4.1 -> 2.5.0
  python3-diskcache: Upgrade 5.6.3 -> 5.6.4
  python3-fastapi: Upgrade 0.168.0 -> 0.168.1
  python3-google-auth: Upgrade 2.63.5 -> 2.63.6
  python3-pypdf: Upgrade 7.3.1 -> 7.4.0
  python3-rstr: Upgrade 4.0.0 -> 4.0.1
  python3-fastapi: Fix telemetry test teardown with opentelemetry-sdk
    1.46
  python3-asgiref: Backport fix for test_timeout_is_deprecated
  python3-flask-socketio: Upgrade 5.7.2 -> 5.7.3
  python3-google-api-core: Upgrade 2.46.1 -> 2.46.2
  python3-google-auth-oauthlib: Upgrade 1.5.0 -> 1.6.0
  python3-google-auth: Upgrade 2.63.6 -> 2.63.7
  python3-markdown-it-py: Upgrade 4.3.0 -> 4.4.0
  python3-multidict: Upgrade 7.2.1 -> 7.3.0
  python3-pika: Upgrade 1.5.1 -> 1.5.2
  python3-portalocker: Upgrade 4.4.2 -> 4.5.0
  python3-qrcode: Upgrade 8.2 -> 8.3
  python3-semver: Upgrade 3.2.1 -> 3.2.2
  python3-tqdm: Upgrade 4.70.1 -> 4.70.2
  python3-types-psutil: Upgrade 7.2.2.20261206 -> 7.2.2.20261216
  python3-types-python-dateutil: Upgrade 2.9.0.20261122 ->
    2.9.0.20261216
  python3-uvicorn: Upgrade 0.57.0 -> 0.58.0
  python3-python-sbom-backend: Add recipe
  python3-platformdirs: Upgrade 4.14.10 -> 4.15.1
  python3-filelock: Upgrade 4.5.3 -> 4.6.1
  python3-pyproject-api: Upgrade 1.14.0 -> 1.14.1
  python3-pytest-env: Upgrade 1.11.0 -> 1.11.1
  python3-virtualenv: Upgrade 21.17.5 -> 21.18.1
  python3-tox: Upgrade 4.68.4 -> 4.69.1

 ...-Bump-timeout-removal-to-after-v3.15.patch | 23 ++++++
 ...ef_3.13.0.bb => python3-asgiref_3.14.0.bb} |  4 +-
 ...det_2.4.1.bb => python3-cchardet_2.5.0.bb} |  2 +-
 ...he_5.6.3.bb => python3-diskcache_5.6.4.bb} |  2 +-
 ...illis-in-LogRecordProcessor.shutdown.patch | 74 +++++++++++++++++++
 ..._0.168.0.bb => python3-fastapi_0.168.1.bb} |  6 +-
 ...ock_4.5.3.bb => python3-filelock_4.6.1.bb} |  3 +-
 ...7.2.bb => python3-flask-socketio_5.7.3.bb} |  2 +-
 ...1.bb => python3-google-api-core_2.46.2.bb} |  2 +-
 ... => python3-google-auth-oauthlib_1.6.0.bb} |  2 +-
 ....63.5.bb => python3-google-auth_2.63.7.bb} |  2 +-
 ...3.0.bb => python3-markdown-it-py_4.4.0.bb} |  2 +-
 ...ct_7.2.1.bb => python3-multidict_7.3.0.bb} |  2 +-
 ...n3-pika_1.5.1.bb => python3-pika_1.5.2.bb} |  2 +-
 ...4.10.bb => python3-platformdirs_4.15.1.bb} |  3 +-
 ...-pypdf_7.3.1.bb => python3-pypdf_7.4.0.bb} |  2 +-
 ...4.0.bb => python3-pyproject-api_1.14.1.bb} |  3 +-
 ...1.11.0.bb => python3-pytest-env_1.11.1.bb} |  6 +-
 .../python3-python-sbom-backend_0.1.1.bb      | 20 +++++
 ...n3-qrcode_8.2.bb => python3-qrcode_8.3.bb} |  2 +-
 ...n3-rstr_4.0.0.bb => python3-rstr_4.0.1.bb} |  2 +-
 ...emver_3.2.1.bb => python3-semver_3.2.2.bb} |  2 +-
 ...n3-tox_4.68.4.bb => python3-tox_4.69.1.bb} |  3 +-
 ...-tqdm_4.70.1.bb => python3-tqdm_4.70.2.bb} |  2 +-
 ...=> python3-types-psutil_7.2.2.20261216.bb} |  2 +-
 ...3-types-python-dateutil_2.9.0.20261216.bb} |  2 +-
 ...rn_0.57.0.bb => python3-uvicorn_0.58.0.bb} |  2 +-
 ....17.5.bb => python3-virtualenv_21.18.1.bb} |  7 +-
 .../python3-portalocker/run-ptest             |  6 +-
 ..._4.4.2.bb => python3-portalocker_4.5.0.bb} |  6 +-
 30 files changed, 165 insertions(+), 33 deletions(-)
 create mode 100644 meta-python/recipes-devtools/python/python3-asgiref/0001-Bump-timeout-removal-to-after-v3.15.patch
 rename meta-python/recipes-devtools/python/{python3-asgiref_3.13.0.bb => python3-asgiref_3.14.0.bb} (78%)
 rename meta-python/recipes-devtools/python/{python3-cchardet_2.4.1.bb => python3-cchardet_2.5.0.bb} (76%)
 rename meta-python/recipes-devtools/python/{python3-diskcache_5.6.3.bb => python3-diskcache_5.6.4.bb} (83%)
 create mode 100644 meta-python/recipes-devtools/python/python3-fastapi/0001-tests-Accept-timeout_millis-in-LogRecordProcessor.shutdown.patch
 rename meta-python/recipes-devtools/python/{python3-fastapi_0.168.0.bb => python3-fastapi_0.168.1.bb} (89%)
 rename meta-python/recipes-devtools/python/{python3-filelock_4.5.3.bb => python3-filelock_4.6.1.bb} (91%)
 rename meta-python/recipes-devtools/python/{python3-flask-socketio_5.7.2.bb => python3-flask-socketio_5.7.3.bb} (79%)
 rename meta-python/recipes-devtools/python/{python3-google-api-core_2.46.1.bb => python3-google-api-core_2.46.2.bb} (86%)
 rename meta-python/recipes-devtools/python/{python3-google-auth-oauthlib_1.5.0.bb => python3-google-auth-oauthlib_1.6.0.bb} (91%)
 rename meta-python/recipes-devtools/python/{python3-google-auth_2.63.5.bb => python3-google-auth_2.63.7.bb} (92%)
 rename meta-python/recipes-devtools/python/{python3-markdown-it-py_4.3.0.bb => python3-markdown-it-py_4.4.0.bb} (80%)
 rename meta-python/recipes-devtools/python/{python3-multidict_7.2.1.bb => python3-multidict_7.3.0.bb} (94%)
 rename meta-python/recipes-devtools/python/{python3-pika_1.5.1.bb => python3-pika_1.5.2.bb} (95%)
 rename meta-python/recipes-devtools/python/{python3-platformdirs_4.14.10.bb => python3-platformdirs_4.15.1.bb} (82%)
 rename meta-python/recipes-devtools/python/{python3-pypdf_7.3.1.bb => python3-pypdf_7.4.0.bb} (89%)
 rename meta-python/recipes-devtools/python/{python3-pyproject-api_1.14.0.bb => python3-pyproject-api_1.14.1.bb} (82%)
 rename meta-python/recipes-devtools/python/{python3-pytest-env_1.11.0.bb => python3-pytest-env_1.11.1.bb} (66%)
 create mode 100644 meta-python/recipes-devtools/python/python3-python-sbom-backend_0.1.1.bb
 rename meta-python/recipes-devtools/python/{python3-qrcode_8.2.bb => python3-qrcode_8.3.bb} (80%)
 rename meta-python/recipes-devtools/python/{python3-rstr_4.0.0.bb => python3-rstr_4.0.1.bb} (80%)
 rename meta-python/recipes-devtools/python/{python3-semver_3.2.1.bb => python3-semver_3.2.2.bb} (82%)
 rename meta-python/recipes-devtools/python/{python3-tox_4.68.4.bb => python3-tox_4.69.1.bb} (90%)
 rename meta-python/recipes-devtools/python/{python3-tqdm_4.70.1.bb => python3-tqdm_4.70.2.bb} (82%)
 rename meta-python/recipes-devtools/python/{python3-types-psutil_7.2.2.20261206.bb => python3-types-psutil_7.2.2.20261216.bb} (76%)
 rename meta-python/recipes-devtools/python/{python3-types-python-dateutil_2.9.0.20261122.bb => python3-types-python-dateutil_2.9.0.20261216.bb} (74%)
 rename meta-python/recipes-devtools/python/{python3-uvicorn_0.57.0.bb => python3-uvicorn_0.58.0.bb} (92%)
 rename meta-python/recipes-devtools/python/{python3-virtualenv_21.17.5.bb => python3-virtualenv_21.18.1.bb} (75%)
 rename meta-python/recipes-extended/python3-portalocker/{python3-portalocker_4.4.2.bb => python3-portalocker_4.5.0.bb} (79%)

