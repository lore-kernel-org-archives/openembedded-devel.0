Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.76258.1797952039473676769
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 07:07:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=T/3emyPU;
 spf=pass (domain: gmail.com, ip: 74.125.82.48, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5ffcf1681so1152853c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 07:07:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797952039; x=1798556839; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Cw1IURWajKUtbxSLGNowjHJlVxbn4Y4f1KoKLVxewI=;
        b=T/3emyPUK94uXPuj8bdQlUlcFvOpyBREiVBnW9j2y8di2QTz5dOVp3hv7xPvDeLgdG
         UwGooWGYSPWz7h7GY1uLQdGvEYm6sevIe4EiTWykjckl3TNWFaquh96TtGg8OvHfvVtP
         RqXvgiGMUUD3nSc5DAXnZ37X+J7YjWnOt3OWNRAUiMctYGlagIZfDHUOj/G+XloiMYeF
         QzjQN/mZMp0HIp5MuIHb1l7eHACF1xz9h5KpL/IqRjBmFeeoH6KCACkOdLthxP7YGCR+
         x3n/7Nr0h5HzuXGo18YiLe2QVmKVvIWeFwUX6PCawHBAKe/EVu2wjUI/nfrgEAFUSwOD
         telA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952039; x=1798556839;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3Cw1IURWajKUtbxSLGNowjHJlVxbn4Y4f1KoKLVxewI=;
        b=E9ruyLr6L2zFg8T9f/bPHN8AWB3PsXwo1fdRYUXEw8Wz6mveTsyQdmgfBRIjbjebfP
         6DVb+PSPjr9NLLISjObhDBLkr0iyFYnvKGiiqGp6nzpnOa2jyJGcECDkQAx78eeqbKAm
         Dibwc59P6givFST6LdKv2r3JObZdUTgHWePhV1suKg7oTW6bgC7geqsCzLOd0+WoSGJv
         88pYYef4gXDCJab0S2IAlezuqiqPv7WyiHkYJHcNhcuw6jjdoWL9yIVCwGNT6/jexEtz
         r3FPJZYNm8FiQLh4SMYgBNj+NhFDsMpLYy5rqomYF+VlDc8BeKQH5YrF4gduvByOQ6kL
         Soew==
X-Gm-Message-State: AB4q+uH+knytfhGnu057tUSMWbwfAdrXeniOkP8dIHs8wswQVxA851XN
	HcEquwizK/IgGknReB1DPwjgbXPmeZI+eDCiywY/2EKDpoCU8nuXhkhz8Jdtdh99XVO6TPE8
X-Gm-Gg: AZFdTZdNZU7WWKK91rBkkjuKgpOTHyKbUsWwEtwxDzJ5WtfPiGbQUA7nciLSEbeDr1k
	1bMCd2YYUG5zMXRbQBivCyzu98kEbDcarnfy4r1LwRG26rBcKKTN7pt3nOAdtyBcvOu6qxc6Esp
	JFzBTgArp6oRytMDINDKYz1LO4jF/RSDhOPrgRKFmhc2WGoeJgSyX0ZyPgJi6rdNMeV6n5e2u4v
	G/wHH15+kReJ3NoMd1mEFVoIUGh/V2MUZXe0R+1uTq8lqOfpJL0ZFpqutsjd3DTcFiGnxEGUmMu
	63wD6yqknMQGhRvLmFtnykAirmlCvvbTxbUnkVTkxcfM5stYFkauEZYrSJC86K8fuHsJtBOSQ6y
	X/mAeIUY1XTrvNA28AcFUts6Vfhl6jm/hD7E6kWA+XfgxX9T2W9/MtZUtqNPPQgOeqBmwwfMRAd
	93tGB9eaQaOoHn8V+QQRV1ZMLYzGoEmH/7bZyeIQDx860ZY/6BqPy77N+eBIio4LQzxr/CFgY4H
	hD1hSzKSPhZFbNOQnoQZxytMpEHteaFmjhem5Ofm2Y53qT3WBdlOGfzCb1GPqLh34If9lUILdzK
	dzYanLQUtXGEWbyqvEPbilAzLBfCKwULwiFY15GRTK3o4SCZ3Vfm9wE/j6g5lnWGVGXzuSsozsG
	0Cid+q3ZPcKiJaLFrQZ9ZoAReN82PMPH3HOsADMcs3lnRCW+2VlrBnCoZyeowE+qhwVWH0/DQ95
	mAg5uWrH7eQO8Q2DTV/chD7eSEUoP6shUf5Vm/hMh+vmle1ilmwJ0X6UeQQI7FJ+Q9aFTZno7lf
	lAUj2P6lJpQXO3Xyvj/gcBL6Vtfx5xv/BjK8PDbMCZ40TJMDNd6MA4seVbfPiicMFYmuCliFP7q
	Ox3n+dp+QwuR0wZLICFs89dhVw==
X-Received: by 2002:a05:7023:a4b:20b0:1bc:fe0f:9699 with SMTP id a92af1059eb24-1c9b98bd903mr2008880c88.23.1797952037872;
        Tue, 22 Dec 2026 07:07:17 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm33884176c88.1.2026.12.22.07.07.17
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:07:17 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 0/4] meta-python: Recipe upgrades
Date: Tue, 22 Dec 2026 07:07:12 -0800
Message-ID: <20261222150716.1731272-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 15:07:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134864
Content-Type: text/plain; charset="utf-8"

Upgrades from the daily upgrade-status pass.

- python3-cramjam 2.15.1 fixes reads padding with null bytes and
  panics/aborts on bad input.
- python3-fastapi 0.168.4 has the telemetry test fix for OpenTelemetry
  1.46, so our test patch is dropped. run-ptest now ignores
  tests/test_telemetry as a whole, because its conftest imports the
  OpenTelemetry OTLP exporter, which is not in OE.
- python3-imageio 2.39.0 adds python3-packaging to RDEPENDS.
- python3-simple-websocket 1.2.1 validates the Origin header by default
  (same-origin only) and includes both test patches we carried, so they
  are dropped. HOMEPAGE follows the move to code.miguelgrinberg.com.

Built and tested in Yoe CI (glibc and musl world builds, ptest runs).
The series applies on master 27c6230716.

Khem Raj (4):
  python3-cramjam: Upgrade 2.15.0 -> 2.15.1
  python3-fastapi: Upgrade 0.168.3 -> 0.168.4
  python3-imageio: Upgrade 2.38.2 -> 2.39.0
  python3-simple-websocket: Upgrade 1.1.0 -> 1.2.1

 ...am_2.15.0.bb => python3-cramjam_2.15.1.bb} |   2 +-
 ...illis-in-LogRecordProcessor.shutdown.patch |  74 ---
 .../python/python3-fastapi/run-ptest          |   9 +-
 ..._0.168.3.bb => python3-fastapi_0.168.4.bb} |   6 +-
 ...io_2.38.2.bb => python3-imageio_2.39.0.bb} |   4 +-
 ...test-improvements-for-Python-3.14-48.patch | 422 ------------------
 ...ess-requirement-in-client-unit-tests.patch | 141 ------
 ...0.bb => python3-simple-websocket_1.2.1.bb} |   7 +-
 8 files changed, 9 insertions(+), 656 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-cramjam_2.15.0.bb => python3-cramjam_2.15.1.bb} (89%)
 delete mode 100644 meta-python/recipes-devtools/python/python3-fastapi/0001-tests-Accept-timeout_millis-in-LogRecordProcessor.shutdown.patch
 rename meta-python/recipes-devtools/python/{python3-fastapi_0.168.3.bb => python3-fastapi_0.168.4.bb} (89%)
 rename meta-python/recipes-devtools/python/{python3-imageio_2.38.2.bb => python3-imageio_2.39.0.bb} (71%)
 delete mode 100644 meta-python/recipes-devtools/python/python3-simple-websocket/0001-Async-test-improvements-for-Python-3.14-48.patch
 delete mode 100644 meta-python/recipes-devtools/python/python3-simple-websocket/0002-Removed-net-access-requirement-in-client-unit-tests.patch
 rename meta-python/recipes-devtools/python/{python3-simple-websocket_1.1.0.bb => python3-simple-websocket_1.2.1.bb} (52%)

