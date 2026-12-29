Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.644.1798569913262893805
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 10:45:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=QBceAYnR;
 spf=pass (domain: gmail.com, ip: 74.125.82.53, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1d46385cc5aso1495428c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 10:45:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569913; x=1799174713; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2NEHYl5/yn9y83CRCcTYnesdJwyKFeSpw52uSi2qJAw=;
        b=QBceAYnR08lzRrwWuMt2iNULQQ/D/jMpwemcE5fZEuCNmJVjA0xGLABHTUzdkfGaeJ
         NS4bzG77Ei7JAlRDfDJJTanapmuDk/Z2s6SA0UbU/gyfLXe1FbLs/Fm3kOidOe5Vz/S0
         p06H9uOMFQVnpQkrSuCv408P2ApZbMxOGT2OJMVHkpwYtsWC1VwhzSwgJfIk3D810aZt
         XgJBf9JSEB03yBhHr85VM7dgyWlGlwzFej1JzrGRcvbI5+MqReVwyWwu+AkADyO0BjuB
         S0VH3oXCZYr2WdXAwlyJ52aid4AKTRd3SjRYzVz0JDv1243i8uQxttO2QhTNP8dd3lcm
         5Z5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569913; x=1799174713;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2NEHYl5/yn9y83CRCcTYnesdJwyKFeSpw52uSi2qJAw=;
        b=WAuqzQo5Pvy8gGWRlJjtpoehgkgmaJ4ozg+Ve+Q2eOtoUDVyRwgBmpoyP6on8IcGC8
         Z3h14sZpndj4KES0twZHQ2HLmEl0kePK4BUfZ5L4kmXIftNsrENpKaDuj0Mlk/q96MHx
         YgvabeBXz3Mz/K2/atgLDaBTAHfFCTHoNFinjBVS0n9zf1BiyDK+SXjK5DcoPyA5qR/1
         3PwUGDanTz+KUzmHrmMs+C+8Ul9WgTqTGwMZS4IOgQvnC4+awqegefNIktiVZgrcZd/S
         QmpYlNBC0vCPEeIEIqScDUrv35NCaHK/9YejCM5BBeiGMzfw2nwWGHBnPOBAmBbVQIE0
         y6TQ==
X-Gm-Message-State: AB4q+uGj0X2sh3uD2NSGsWZUL9PMqelT5FmtH2M7WyPXIfAddGSnE+Et
	+ImLJT9Ml+sYeESi6D/OmRIv69RDrZyF4Cn7QBwAkcKDDPOZfOVPI4hj3iqrNZWeKW0=
X-Gm-Gg: AZFdTZdzdTfTpDF5YS7aYTA1TnguuyQ3xM7xzDPT/vz+tgmzl6htu73rpvFDO3s3k7f
	Ir5em624HQuPw27zNhLr8M/H3t4zNmEFuMpWmR0xbBSKsrHvwvyRNNay0M9S9nP/9ddzSYABjtE
	zLItFNcjcUjSnA2nQl6iZ4ivMhDOlGqe14GY8ch37MSAwMlol92Uf0eS82X4ez/XyC4bHrM8o8Y
	BJrgeRTz/HhCe1dL8g7ITyqHXqhs+8rNYwPQz5YBFEcIUvAFzMHusWwgFJUyKb3z8tAHGKpDBga
	umFJBuaTs8cRmF62hnGTUuJCaqdfyZ6s4Po0Xq7+ue5rhnxQhujwntZ6sxdgQlRCCAbgdlcGpyW
	jbrUjO2TIu/CQD4eQ85yxR0uRlKSGINW1OeC/z6IxCwNc0oOzjac4NQLE6aGN3oUcaLMZmP0Ke3
	MOwpG+oeA/+7A+3YxEz0E92pobUrRE1c4XV1pbx6bi09KcrJbY95btxS8VfKt4pniAVCuwBB1xw
	So5Etqk2a/U867GH3fCTewFJXpqA3P1jVfbqyUHl+BftTVZQ35Q394/a1eoizVF/OIvhotl3b6b
	17mSeT4rvGAW/njnehGc8VVQoQdAUbuw2CihJoOacOei18kFLFBtzMRKC6FasqgN0akpWqFFna7
	CxKBFc1BKcGvJwDOigSrb6ahdkWYUmATabcXFhjr8+6Isj7weE14Ut5hG37lP50+40UUBSG+RRj
	DVcV+Lujv0+hlvzoJnD+/By8BXlfSI8d8Xx3r8B4amSHYh9FO3LwYH8RmcrTIckB9oC4RVvNGZv
	NU4gjEBH/L8gI2EFoQUMFQhOfqKYPdYTJl5ZFp5WcPAxrFoC2pie2+cEq5pfXT5lPzsEe2pw/hD
	0uztyYZVXpYjLIV86Q==
X-Received: by 2002:a05:701a:cbd6:10b0:16c:3408:760b with SMTP id a92af1059eb24-1de410ab049mr2687002c88.32.1798569912551;
        Tue, 29 Dec 2026 10:45:12 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm82637946c88.4.2026.12.29.10.45.11
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:45:12 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 0/9] meta-python: Recipe upgrades
Date: Tue, 29 Dec 2026 10:45:01 -0800
Message-ID: <20261229184510.3644310-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:45:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135142
Content-Type: text/plain; charset="utf-8"

- python3-zeep 5.0.1 has security fixes. With forbid_external enabled,
  local documents can only reference files below their own directory now.
- python3-huey 3.6.0 treats a task whose return value cannot be serialized
  as failed and retries it.
- python3-fastapi 0.170.1 answers HEAD requests on GET routes.
- python3-pikepdf 10.20.0 has a new JBIG2 decoder written in Rust. It is
  turned off, because its crates would be fetched during the build.

Built in Yoe CI (glibc and musl world builds, ptest runs).
The series applies on master d6c2ba0173.

Khem Raj (9):
  python3-aiohue: Upgrade 4.9.5 -> 4.9.6
  python3-annotated-types: Upgrade 0.8.0 -> 0.9.0
  python3-fastapi: Upgrade 0.169.0 -> 0.170.1
  python3-huey: Upgrade 3.5.5 -> 3.6.0
  python3-pikepdf: Upgrade 10.19.0 -> 10.20.0
  python3-regex: Upgrade 2026.12.28 -> 2026.12.31
  python3-texttable: Upgrade 1.7.6 -> 1.7.7
  python3-typer: Upgrade 0.30.1 -> 0.30.3
  python3-zeep: Upgrade 5.0.0 -> 5.0.1

 .../{python3-aiohue_4.9.5.bb => python3-aiohue_4.9.6.bb}   | 2 +-
 ...ted-types_0.8.0.bb => python3-annotated-types_0.9.0.bb} | 2 +-
 ...thon3-fastapi_0.169.0.bb => python3-fastapi_0.170.1.bb} | 2 +-
 .../{python3-huey_3.5.5.bb => python3-huey_3.6.0.bb}       | 2 +-
 ...thon3-pikepdf_10.19.0.bb => python3-pikepdf_10.20.0.bb} | 7 ++++---
 ...on3-regex_2026.12.28.bb => python3-regex_2026.12.31.bb} | 2 +-
 ...thon3-texttable_1.7.6.bb => python3-texttable_1.7.7.bb} | 2 +-
 .../{python3-typer_0.30.1.bb => python3-typer_0.30.3.bb}   | 2 +-
 .../{python3-zeep_5.0.0.bb => python3-zeep_5.0.1.bb}       | 2 +-
 9 files changed, 12 insertions(+), 11 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-aiohue_4.9.5.bb => python3-aiohue_4.9.6.bb} (81%)
 rename meta-python/recipes-devtools/python/{python3-annotated-types_0.8.0.bb => python3-annotated-types_0.9.0.bb} (79%)
 rename meta-python/recipes-devtools/python/{python3-fastapi_0.169.0.bb => python3-fastapi_0.170.1.bb} (95%)
 rename meta-python/recipes-devtools/python/{python3-huey_3.5.5.bb => python3-huey_3.6.0.bb} (79%)
 rename meta-python/recipes-devtools/python/{python3-pikepdf_10.19.0.bb => python3-pikepdf_10.20.0.bb} (84%)
 rename meta-python/recipes-devtools/python/{python3-regex_2026.12.28.bb => python3-regex_2026.12.31.bb} (80%)
 rename meta-python/recipes-devtools/python/{python3-texttable_1.7.6.bb => python3-texttable_1.7.7.bb} (74%)
 rename meta-python/recipes-devtools/python/{python3-typer_0.30.1.bb => python3-typer_0.30.3.bb} (94%)
 rename meta-python/recipes-devtools/python/{python3-zeep_5.0.0.bb => python3-zeep_5.0.1.bb} (84%)

