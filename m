Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10285.1797657107165718348
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=0Dibxg9I;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386bd881d39so5291036eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657106; x=1798261906; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4Dc5i+WEnmwLjxCicUso505MWXAt0f4s1duCE0uIKoM=;
        b=0Dibxg9IB0P++5Fl+PD2GS2E6t051jVpkroB67CghWbgXIyuxUAS4uOd81+68QV9Ln
         LIJXPdt/qsJE2M0/pKZo7gyiLgDPWBnOFdjxeU9qGHUieQYjTmHpyDqHDOE4edmTAaJa
         b2gnWMZIpdJSE/JEMaqHbmhoz1TeNH3XF4zFM4WeNfLbZbPLjKEt1X91Cv/7dD/xZp1O
         YupcjtjHdYXPhh/zU2M+aB25vbsZKXUm45d3XwnRR/b2YsX/tcXxuUeuMwb4eWKx+oSw
         837btLXx4sHZlrpVq8Ad/IAbVzLRKFvitr+xO8/zvhIsJkL66kvBOStOTVw/PystDRIM
         zN+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657106; x=1798261906;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Dc5i+WEnmwLjxCicUso505MWXAt0f4s1duCE0uIKoM=;
        b=Cgk6/ERDaMJ1CSNqkzfzB4XNaCugtzYSqsXr2JTTDhLDLW6Pj3mMaTGYjZzUKbqa90
         vg1+gIPKTQuTfOSJ1TJAEz1rs/7LAw0ohJEruHbfrD9rzi3XeGuYToqaskeVb+52sgAd
         mwcHkM9cPeB4pXZxNy0Rd14ePVTCgLoijM+Ei1/93+MbLASh36g334i0vWZJRNGGuami
         j7OvJfOacLQ6z1rx50HeI1voMTIY+XWbq3XJqQK2yZOAAf7KlSIV7vKvVXbjrJGbzg62
         KJhOrDBU+ZjdWIeP7FRQPyYlGghrJtdu/KBBjspOZK5Mb6C8nQNozM8dy+33v2mBXt0G
         dVIg==
X-Gm-Message-State: AB4q+uGqx0b4kG2CLRAJ4G/og/SYsbZ0dXk8lavQn0FXanSdEhPVp/NW
	snr7YeEqDKjUBl/mMTwvW8yM0Yy6Co9EEsf9TSHH2Rw/F1g+hWQSEdzcLiP2HtLyeQY=
X-Gm-Gg: AZFdTZe3yS3M0QCgN2iGI0qHsWLFyOo7HGka8l5+hPA6IdQAr7UNMM4T4vMlqZF/Txl
	6NHFkMOLRquFTMSAaJjT/kkoPJwPPENDsJsG+ND1y0+8fqm8XzLVYTbp6+MDbJATjyQyFymMBMp
	qCzmG9ZzvPhjNkcjNXiQlPxse9q3LDXlHO8BlmKwoBo9wwazaHEezizPPiifLpddMQkAyDZQ3EX
	T5cHmoKwFhm6voHs3206VXDCfi0o9r0AYhnec/T8RO/yg7dudUrcDn4I5Hpu1sIe80sg3hOO1mk
	4axGgITjpzcmnLvM4u4XawzzjKh5DYINH5je02wz/t3NvYtq21Qea5fHHj/wdspEY+SOeD65fao
	7Qn4xaIE4RcHb97XRUcr5Di/ncQUF5omWQHUa4TWo4cGJxFblnaijcAv6f7LiEA0b7VSmlSNkLl
	7Soil351+idgSQ98SmDyVAiXSbQJdHPZv0cljtMSYQvWX1jAFdfTC3qDzHUoTggzgDgLHKfI7Hz
	1KsHiF7eyNP0VHYhbFzm66AfmVX5jYDIM4WmmenIvMevqPyo2fohodNLkA1t2gORGwQt7wMS+9y
	d8vTdGKJGyNb1oSz18vJchUZ5vp9DhU6UPxrdai6lwOFjsjjDYTj/iBja11ff5nB1hpAomJpKLR
	6yzJKJGb5yLEUqF+PNPJrtnNVV/Vw9qG+EWs3g/7T/gWnlG+fUi9T5Jv5O9FaFyRuFPp3XMI5E9
	vN6aJb9NoegpEf9I0y3sPKQ7h+oEFCr8B64M7QFHvXKgAd5T9PQytsPR2XT35Vv+J7/5/a1IdNc
	ZnhyKHDu7GC4zOcg2SYrsT0olKeYLnBxVGgprpH8pX8DU7Jq+gnjzmF+uyJF+UJrwSJ0m5sBpU0
	KO6KPJ8MFCrAvussKngs24lzcg==
X-Received: by 2002:a05:693c:2341:20b0:38a:9f3c:3daf with SMTP id 5a478bee46e88-38a9f3c510emr262569eec.16.1797657106435;
        Fri, 18 Dec 2026 21:11:46 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.11.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:46 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 00/32] meta-python: Recipe upgrades
Date: Fri, 18 Dec 2026 21:11:12 -0800
Message-ID: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:11:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134667
Content-Type: text/plain; charset="utf-8"

Point releases, several with security fixes: mdit-py-plugins,
myst-parser, pypdf, svglib, wheezy-template, pikepdf, tox and
virtualenv. faker, fastapi and types-python-dateutil are upgraded twice,
in the order the releases came out.

filelock 4.6.2, platformdirs 4.16.0, pyproject-api 1.14.2, pytest-env
1.11.2, tox 4.70.0 and virtualenv 21.19.0 apply on top of patches 25-30
of the meta-python series sent on 2026-12-17 ("python3-platformdirs:
Upgrade 4.14.10 -> 4.15.1" and following), not merged yet.

Built in Yoe CI on stage dacc3405: qemux86-64, qemuarm64 and
qemuriscv64 world builds with musl, and qemux86-64 ptest images with
glibc and musl.

Khem Raj (32):
  python3-faker: Upgrade 40.69.0 -> 40.75.0
  python3-fastapi: Upgrade 0.168.1 -> 0.168.2
  python3-linux-procfs: Upgrade 0.7.4 -> 0.7.5
  python3-mdit-py-plugins: Upgrade 0.7.0 -> 0.8.0
  python3-mypy: Upgrade 2.4.1 -> 2.5.0
  python3-myst-parser: Upgrade 5.2.0 -> 5.2.1
  python3-opentelemetry-api: Upgrade 1.46.1 -> 1.46.2
  python3-opentelemetry-sdk: Upgrade 1.46.1 -> 1.46.2
  python3-opentelemetry-semantic-conventions: Upgrade 0.67b1 -> 0.67b2
  python3-pypdf: Upgrade 7.4.0 -> 7.4.1
  python3-python-multipart: Upgrade 0.0.34 -> 0.0.36
  python3-qrcode: Upgrade 8.3 -> 8.3.1
  python3-svglib: Upgrade 2.5.0 -> 2.6.0
  python3-typer: Upgrade 0.29.3 -> 0.29.4
  python3-types-psutil: Upgrade 7.2.2.20261216 -> 7.2.2.20261217
  python3-types-python-dateutil: Upgrade 2.9.0.20261216 ->
    2.9.0.20261217
  python3-vermin: Upgrade 1.9.2 -> 1.9.3
  python3-wheezy-template: Upgrade 3.2.7 -> 3.2.8
  python3-bitarray: Upgrade 3.12.5 -> 3.13.0
  python3-faker: Upgrade 40.75.0 -> 40.83.0
  python3-fastapi: Upgrade 0.168.2 -> 0.168.3
  python3-filelock: Upgrade 4.6.1 -> 4.6.2
  python3-pikepdf: Upgrade 10.18.4 -> 10.18.5
  python3-platformdirs: Upgrade 4.15.1 -> 4.16.0
  python3-pyproject-api: Upgrade 1.14.1 -> 1.14.2
  python3-pytest-env: Upgrade 1.11.1 -> 1.11.2
  python3-python-sbom: Upgrade 0.6.0 -> 0.7.0
  python3-screeninfo: Upgrade 0.8.1 -> 0.9.0
  python3-tox: Upgrade 4.69.1 -> 4.70.0
  python3-types-python-dateutil: Upgrade 2.9.0.20261217 ->
    2.9.0.20261218
  python3-virtualenv: Upgrade 21.18.1 -> 21.19.0
  python3-ruff: Upgrade 0.17.7 -> 0.17.8

 ...y_3.12.5.bb => python3-bitarray_3.13.0.bb} |  2 +-
 ...er_40.69.0.bb => python3-faker_40.83.0.bb} |  2 +-
 ..._0.168.1.bb => python3-fastapi_0.168.3.bb} |  2 +-
 ...ock_4.6.1.bb => python3-filelock_4.6.2.bb} |  2 +-
 ...0.7.4.bb => python3-linux-procfs_0.7.5.bb} |  4 +-
 ...toml-allow-building-with-flit_core-4.patch | 23 ------
 ....0.bb => python3-mdit-py-plugins_0.8.0.bb} |  3 +-
 ...n3-mypy_2.4.1.bb => python3-mypy_2.5.0.bb} |  2 +-
 ..._5.2.0.bb => python3-myst-parser_5.2.1.bb} |  2 +-
 ...bb => python3-opentelemetry-api_1.46.2.bb} |  2 +-
 ...bb => python3-opentelemetry-sdk_1.46.2.bb} |  2 +-
 ...ntelemetry-semantic-conventions_0.67b2.bb} |  2 +-
 ..._10.18.4.bb => python3-pikepdf_10.18.5.bb} |  2 +-
 ...15.1.bb => python3-platformdirs_4.16.0.bb} |  2 +-
 ...-pypdf_7.4.0.bb => python3-pypdf_7.4.1.bb} |  2 +-
 ...4.1.bb => python3-pyproject-api_1.14.2.bb} |  2 +-
 ...1.11.1.bb => python3-pytest-env_1.11.2.bb} |  2 +-
 .../python/python3-python-multipart_0.0.34.bb | 13 ----
 .../python/python3-python-multipart_0.0.36.bb | 23 ++++++
 ..._0.6.0.bb => python3-python-sbom_0.7.0.bb} |  2 +-
 ...-qrcode_8.3.bb => python3-qrcode_8.3.1.bb} |  2 +-
 .../python/python3-ruff-crates.inc            | 74 ++++++++++---------
 ...-ruff_0.17.7.bb => python3-ruff_0.17.8.bb} |  2 +-
 ...o_0.8.1.bb => python3-screeninfo_0.9.0.bb} | 10 ++-
 ...vglib_2.5.0.bb => python3-svglib_2.6.0.bb} |  2 +-
 ...n3-tox_4.69.1.bb => python3-tox_4.70.0.bb} |  2 +-
 ...yper_0.29.3.bb => python3-typer_0.29.4.bb} |  2 +-
 ...=> python3-types-psutil_7.2.2.20261217.bb} |  2 +-
 ...3-types-python-dateutil_2.9.0.20261218.bb} |  2 +-
 ...ermin_1.9.2.bb => python3-vermin_1.9.3.bb} |  2 +-
 ....18.1.bb => python3-virtualenv_21.19.0.bb} |  2 +-
 ....7.bb => python3-wheezy-template_3.2.8.bb} |  2 +-
 32 files changed, 96 insertions(+), 104 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-bitarray_3.12.5.bb => python3-bitarray_3.13.0.bb} (81%)
 rename meta-python/recipes-devtools/python/{python3-faker_40.69.0.bb => python3-faker_40.83.0.bb} (93%)
 rename meta-python/recipes-devtools/python/{python3-fastapi_0.168.1.bb => python3-fastapi_0.168.3.bb} (95%)
 rename meta-python/recipes-devtools/python/{python3-filelock_4.6.1.bb => python3-filelock_4.6.2.bb} (94%)
 rename meta-python/recipes-devtools/python/{python3-linux-procfs_0.7.4.bb => python3-linux-procfs_0.7.5.bb} (81%)
 delete mode 100644 meta-python/recipes-devtools/python/python3-mdit-py-plugins/0001-pyproject.toml-allow-building-with-flit_core-4.patch
 rename meta-python/recipes-devtools/python/{python3-mdit-py-plugins_0.7.0.bb => python3-mdit-py-plugins_0.8.0.bb} (65%)
 rename meta-python/recipes-devtools/python/{python3-mypy_2.4.1.bb => python3-mypy_2.5.0.bb} (89%)
 rename meta-python/recipes-devtools/python/{python3-myst-parser_5.2.0.bb => python3-myst-parser_5.2.1.bb} (84%)
 rename meta-python/recipes-devtools/python/{python3-opentelemetry-api_1.46.1.bb => python3-opentelemetry-api_1.46.2.bb} (78%)
 rename meta-python/recipes-devtools/python/{python3-opentelemetry-sdk_1.46.1.bb => python3-opentelemetry-sdk_1.46.2.bb} (82%)
 rename meta-python/recipes-devtools/python/{python3-opentelemetry-semantic-conventions_0.67b1.bb => python3-opentelemetry-semantic-conventions_0.67b2.bb} (84%)
 rename meta-python/recipes-devtools/python/{python3-pikepdf_10.18.4.bb => python3-pikepdf_10.18.5.bb} (96%)
 rename meta-python/recipes-devtools/python/{python3-platformdirs_4.15.1.bb => python3-platformdirs_4.16.0.bb} (88%)
 rename meta-python/recipes-devtools/python/{python3-pypdf_7.4.0.bb => python3-pypdf_7.4.1.bb} (89%)
 rename meta-python/recipes-devtools/python/{python3-pyproject-api_1.14.1.bb => python3-pyproject-api_1.14.2.bb} (88%)
 rename meta-python/recipes-devtools/python/{python3-pytest-env_1.11.1.bb => python3-pytest-env_1.11.2.bb} (88%)
 delete mode 100644 meta-python/recipes-devtools/python/python3-python-multipart_0.0.34.bb
 create mode 100644 meta-python/recipes-devtools/python/python3-python-multipart_0.0.36.bb
 rename meta-python/recipes-devtools/python/{python3-python-sbom_0.6.0.bb => python3-python-sbom_0.7.0.bb} (91%)
 rename meta-python/recipes-devtools/python/{python3-qrcode_8.3.bb => python3-qrcode_8.3.1.bb} (80%)
 rename meta-python/recipes-devtools/python/{python3-ruff_0.17.7.bb => python3-ruff_0.17.8.bb} (86%)
 rename meta-python/recipes-devtools/python/{python3-screeninfo_0.8.1.bb => python3-screeninfo_0.9.0.bb} (68%)
 rename meta-python/recipes-devtools/python/{python3-svglib_2.5.0.bb => python3-svglib_2.6.0.bb} (87%)
 rename meta-python/recipes-devtools/python/{python3-tox_4.69.1.bb => python3-tox_4.70.0.bb} (93%)
 rename meta-python/recipes-devtools/python/{python3-typer_0.29.3.bb => python3-typer_0.29.4.bb} (94%)
 rename meta-python/recipes-devtools/python/{python3-types-psutil_7.2.2.20261216.bb => python3-types-psutil_7.2.2.20261217.bb} (76%)
 rename meta-python/recipes-devtools/python/{python3-types-python-dateutil_2.9.0.20261216.bb => python3-types-python-dateutil_2.9.0.20261218.bb} (74%)
 rename meta-python/recipes-devtools/python/{python3-vermin_1.9.2.bb => python3-vermin_1.9.3.bb} (77%)
 rename meta-python/recipes-devtools/python/{python3-virtualenv_21.18.1.bb => python3-virtualenv_21.19.0.bb} (89%)
 rename meta-python/recipes-devtools/python/{python3-wheezy-template_3.2.7.bb => python3-wheezy-template_3.2.8.bb} (77%)

