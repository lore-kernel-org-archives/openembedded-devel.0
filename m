Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17149.1797695880304006001
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 07:58:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=U5/molmz;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3874cf7625cso3939321eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 07:58:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695880; x=1798300680; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5V6sd0ZGiQ1s7YbMm/ftZguxhv017lXj4tx3RWkHY40=;
        b=U5/molmzXucHMn20RDnDJaM99wyzPIM2Z4g15ThOcA1gXAzGxr2Wp8HHPw9ALedRDA
         ju+AUm15mXKaLMCh8XhGzq5luebFVhG/kvoMlz5jUAqTIOwB17APDeph9i3x4qhGBgrN
         /J+NStBPfp9CDB2iSqSt7ESToBbfVe4+BdJIhzxf+d6VKhrlbgdpqW+dPsmCggwB+smV
         tELXL5b7V/WSThZa2aPCbGQpzNbZH1Kb9/nOtM1+CfnmH1LG1Hgroole7V1ikNh04e0h
         Vq74vPipFzEJScfPMsMk4lTQ+VXliBVz+SjD7BeBKPS/64atZMt89iovtZ1TmLSQN6mU
         kxTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695880; x=1798300680;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5V6sd0ZGiQ1s7YbMm/ftZguxhv017lXj4tx3RWkHY40=;
        b=cMTyw0zMAlqOMBIE4wxHRg+w6YVLt0Vzy5hnSrVyDzSFTEAS8UKhgS5ATlgUR2ukiY
         6qqjH7zTvAGRz/Uow9Y2u+0mnhtv+k+9Rj5NEEBpMW9jo7gJcwl5wHUnt8RqulzvaN2u
         WGY3uGLIQoNXxfMn0jSiNSGnSKz7PkUqphtfJAQxESg1nfRtsqHkl4XsiiO4E5/AhNWr
         9evgJ63lt3iN/K+NycwMAJjB2KtDbRkqbYEjaQto4yYNJVyXUHhfDnyARe8a3jQLa9oQ
         Zw9XfDh7mlGOc6l/UsLgUfYf7lylaHBll+znF3zl5+LmizoMQ2qWBpL2CciydGn2wg48
         Zfmw==
X-Gm-Message-State: AB4q+uG3TxJsNg16QdnGic1XfZK61/Go1lmon9AFbRJmtjEPB+Iu8vrT
	3ZkV00Wk+D6dK7rhpG/qTCOk/T1o7TiSEdu1PciYfji5I6bP5NSvbCIxLtmvwCnuIk4=
X-Gm-Gg: AZFdTZceLuTt7ynxy6bKFzdT1SYSZIfIonTBOzL2C7QC5Hip7fYpIzb2CoK1WQfC81O
	9oOiLLdwExRwxE0i7B7EKp7mKp6LwYGqmbIT0NrM9Hwhk/2LcruPALaWRw2dWU5czyDZ6K7k8A5
	TLFZTgAktOhzUXsfHXcUCBcdWERTv6+H6oyPBOVSpwIZ072n0K5sZ2HnjRdtAjv/K4G5RUs8jWD
	DdOR5W07a2o8hUajS7tkzbowaKCIVlMv+h9Gu5ne8NsQ6B72iM7NHHOuv8jlyMiKdW3cyfiBGUt
	erYEBnozAaSCMIdQNdc2jYK+ei5gBuJqVeBdd2/J1gVBH0t1+o5D0BLKleSH/SMLhAURJGhOe/L
	B0HC8Z6nMIb3XL0OGYldvoHTNELwljnthacD82hYIngvcBTXjFaZS3wEsV3Bvi/9ZPPlaA70WEZ
	zTUc0Fo+UWUDksD9Fiz732rXExd+dj7QxhdG6/Oa8P5/OkQU9e84rRH7uZ1iJSOcH8nIXU4gKw4
	9fhb8SGbrGXuL1JyrILOZsVKMymJ9JBhaJLKKuDW234KQRyMz0jTVqi/DOQ/Gg1305/v/lUBLBQ
	Y9w/rqXVrqeoSi1ammxBysqHaonl1iAr7xYVoZym8lTxR2P3mIe6/KW4iAuUtD58LG/5z6Zempa
	zGsGN5cql3raQkLRqRBw0HRdTySt3OUp7Xmejfq7gw28/t6HARz+q11a83I4W1worPFakmUFosN
	Dz6EF6HwL/d+3F3Zv+D6XdLOixhpt/v3oiTJStAwPUbrhjsJVcHSXNePES3zhMJjVi3uhzfH8YU
	xdOCbW/KZmsrO7mWdi8gK/lKc2UX/4JhPoAouM13Kb5N/u4Y5WVSIzMp2k/GK0C/AjRc95A95ox
	ZH05jWEPqMwxJi7kP/HqOZllpA==
X-Received: by 2002:a05:693c:2d88:b0:386:c6e4:5732 with SMTP id 5a478bee46e88-38a99ff0d73mr3268694eec.3.1797695879597;
        Sat, 19 Dec 2026 07:57:59 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fe9dfesm6904089eec.2.2026.12.19.07.57.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:57:59 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 00/13] Upgrades for 2026-12-19
Date: Sat, 19 Dec 2026 07:57:44 -0800
Message-ID: <20261219155757.423015-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 15:58:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134713
Content-Type: text/plain; charset="utf-8"

Point-release upgrades from the daily upgrade-status pass.

python3-starlette 1.11.2 now needs python3-uv-dynamic-versioning-native
at build time, added in the same commit.

Each recipe was built for qemux86-64 from a clean start. The series
applies on master c2ec8e300d.

Khem Raj (13):
  python3-argcomplete: Upgrade 3.9.1 -> 3.9.3
  python3-can: Upgrade 4.6.1 -> 4.7.0
  python3-filelock: Upgrade 4.6.2 -> 4.7.0
  python3-protobuf: Upgrade 7.37.0 -> 7.37.1
  python3-pypdf: Upgrade 7.4.1 -> 7.4.2
  python3-python-multipart: Upgrade 0.0.36 -> 0.0.37
  python3-python-sbom: Upgrade 0.7.0 -> 0.7.1
  python3-regex: Upgrade 2026.12.10 -> 2026.12.19
  python3-scikit-build-core: Upgrade 1.2.0 -> 1.2.1
  python3-starlette: Upgrade 1.10.0 -> 1.11.2
  python3-tox: Upgrade 4.70.0 -> 4.71.1
  python3-typer: Upgrade 0.29.4 -> 0.29.5
  python3-xlsxwriter: Upgrade 3.3.6 -> 3.3.7

 ...omplete_3.9.1.bb => python3-argcomplete_3.9.3.bb} |  2 +-
 .../{python3-can_4.6.1.bb => python3-can_4.7.0.bb}   |  2 +-
 ...3-filelock_4.6.2.bb => python3-filelock_4.7.0.bb} |  2 +-
 ...protobuf_7.37.0.bb => python3-protobuf_7.37.1.bb} |  2 +-
 ...python3-pypdf_7.4.1.bb => python3-pypdf_7.4.2.bb} |  2 +-
 ..._0.0.36.bb => python3-python-multipart_0.0.37.bb} |  2 +-
 ...on-sbom_0.7.0.bb => python3-python-sbom_0.7.1.bb} |  2 +-
 ...gex_2026.12.10.bb => python3-regex_2026.12.19.bb} |  2 +-
 ...e_1.2.0.bb => python3-scikit-build-core_1.2.1.bb} |  2 +-
 ...arlette_1.10.0.bb => python3-starlette_1.11.2.bb} | 12 +++++++++++-
 .../{python3-tox_4.70.0.bb => python3-tox_4.71.1.bb} |  2 +-
 ...thon3-typer_0.29.4.bb => python3-typer_0.29.5.bb} |  2 +-
 ...sxwriter_3.3.6.bb => python3-xlsxwriter_3.3.7.bb} |  2 +-
 13 files changed, 23 insertions(+), 13 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-argcomplete_3.9.1.bb => python3-argcomplete_3.9.3.bb} (83%)
 rename meta-python/recipes-devtools/python/{python3-can_4.6.1.bb => python3-can_4.7.0.bb} (89%)
 rename meta-python/recipes-devtools/python/{python3-filelock_4.6.2.bb => python3-filelock_4.7.0.bb} (94%)
 rename meta-python/recipes-devtools/python/{python3-protobuf_7.37.0.bb => python3-protobuf_7.37.1.bb} (95%)
 rename meta-python/recipes-devtools/python/{python3-pypdf_7.4.1.bb => python3-pypdf_7.4.2.bb} (89%)
 rename meta-python/recipes-devtools/python/{python3-python-multipart_0.0.36.bb => python3-python-multipart_0.0.37.bb} (86%)
 rename meta-python/recipes-devtools/python/{python3-python-sbom_0.7.0.bb => python3-python-sbom_0.7.1.bb} (91%)
 rename meta-python/recipes-devtools/python/{python3-regex_2026.12.10.bb => python3-regex_2026.12.19.bb} (80%)
 rename meta-python/recipes-devtools/python/{python3-scikit-build-core_1.2.0.bb => python3-scikit-build-core_1.2.1.bb} (83%)
 rename meta-python/recipes-devtools/python/{python3-starlette_1.10.0.bb => python3-starlette_1.11.2.bb} (76%)
 rename meta-python/recipes-devtools/python/{python3-tox_4.70.0.bb => python3-tox_4.71.1.bb} (93%)
 rename meta-python/recipes-devtools/python/{python3-typer_0.29.4.bb => python3-typer_0.29.5.bb} (94%)
 rename meta-python/recipes-devtools/python/{python3-xlsxwriter_3.3.6.bb => python3-xlsxwriter_3.3.7.bb} (82%)

