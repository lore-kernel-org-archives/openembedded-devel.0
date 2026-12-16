Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4977.1797401951082252537
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 22:19:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=svkorODJ;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a3a7cb097so2971278eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 22:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797401950; x=1798006750; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=81aVL9r+Cf89MG0c8KVfDGEdFmrMz+tJByeFor5aLKs=;
        b=svkorODJsGnLAyFpjfq6dAVCeJGu+MfnB3S97kK/Nb5rMsXj61reOWUCL7e3YMwUB5
         +9V0+7qQ8WqGCWR88s2XM/cQLgas6ISSotIkzkrS5OBN1qUqXQV7boH4zPkIH6uN4U7s
         8jY3L9pcIzk6Njz8DVpuQuBxxaiyw2ENC62nXv7tUSR734rnIPdR9zWSFvSO4wbgqqag
         D9cquladbPQnVQZ3PB62SH6c09TxM/J/ITwOvTOaYr7PCK8zHjhNV80QRbIUU62SX1C0
         FxiHzR6TLJ7Uj5fWeoWgmX3zzjz9kiBQELAr9VnAk6GBmUYuIunJh3EFNl/JuW7OIaN4
         keug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401950; x=1798006750;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=81aVL9r+Cf89MG0c8KVfDGEdFmrMz+tJByeFor5aLKs=;
        b=f3U0kveXgR/BAZv6GRrJxlNjacvohXJFZq0nJPcpPkkMKjHbSJYdUU7NyVuCETFNF/
         378+xmol2LLO2kdLteesrL4wzD7uGlWg6N80/qUX8Rwk9YUCnB2ROnP9E/R0Y+9qdETg
         Rs4A1EnTFOxXN9T6fWBGqVCrtHeUNQ7r9HRe8GNxCnFXjgai2eN7Mlelz2+O4eDlB+db
         eDS/eiuqxxUggZkmVUKAdU/Wpqb0kxtMjEQi2UrIRrWvSoglrqztjNhO5L6RX/cKYF1W
         L5ndchxJOAnsrm+gFTYPWMFC93lNzj9tUwh73EcBtdVoLADhALy0j5nBBgxj0MyTPmUh
         20GQ==
X-Gm-Message-State: AB4q+uFlQMBzcEYfOVh/GApQFcusTHbedE7sdNwTmlDiZCsAcf/uCspi
	4SoQvbE+krIgj4+gCfoJPYyuURpJcT6CdJnfEQfwybmES4e4aaYNpGvaliRD/mlPJZk=
X-Gm-Gg: AZFdTZf88z5WGR7V7aaEjKlkU5tlhdNM+WsZDH4mOj1puaNAxzOiGuKTKRrMawg2rlE
	P3747mBLG/VPerObgAS/akSBmYAlXaVL2Wnkn2wmESuZjWGH2veT/kl6YZ8D9qUGAwzWJr4mMOW
	Eq5owUHFbW65W9J02hopLHrUAfZleWLEMRS8TFrjxAPmJJI6zs0VEarw5/kzrnnJVkwvexvVn09
	hz9XWlFwZ7zabJJ09SIr0oWayZsCSRWb1NgyZc/laOr5kt07acX8zVxyd7mKdnUL5I9TPNAo0fG
	wBAs0icnkMV+zeIOQBEz4Zev7G4UD0SHvbvywLT2zBLhr6gusPXuc2rGVymJFTEacNeZQMVT1mp
	x6tHHriau3qVelw4eOOCQ0Ka6Zxk6i+/b5092XtI17x8mb44lcJK2wvAdO/LaXmbU6uALgIzfHY
	lFrDdznagmMs/1Y+X+tlIiuzjLlguiheDQ8zYCHT1uXntwcROoMKgMiKr+FKJIZpNMBM7qm4TqS
	w07Vh7ts/AhNwwGtvpIPkuLKyThGD4X2+RLvggRFHWE7+nREHUOZQCDNZ16tZc5aZ5ujC6v8wHE
	4ES+YhANPwpDqazd+wlS5AEg8USw7rAlfHM9n4AeK1GNajDq/f3/FO/L5bLGg4JXhTTahZh3ajn
	DeYbEWbd1As6u9tfnDPdlhOkTCITVYnp2Y/kRHgS5d2LM618REHWftQHGbmeB8q7uqhQn//1TUl
	v3APrzkStsZ4VNn0UhcLObc66+/IGcDp0Pm8ERUFzkEg6/al7Z2P9QDEnQoouyUoaGFO8JrpYHi
	4U9frp0pvso1zF06Ej8CBQZYF338zKWMzM4j1TwN62+b4uDfdBwm2mU0JZIgaBETE0AEIzvxP7B
	bdzyu1BLke/ZeymRoC+3DtBmtjF445n3Klf9D/spb1CEZHo=
X-Received: by 2002:a05:7023:e5c:20b0:1b6:deb3:164e with SMTP id a92af1059eb24-1b859add24dmr1855323c88.21.1797401949968;
        Tue, 15 Dec 2026 22:19:09 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841bdb5csm8706429c88.9.2026.12.15.22.19.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:19:09 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 0/2] python3-py7zr, python3-pyjks: Use pycryptodome instead of pycryptodomex
Date: Tue, 15 Dec 2026 22:19:05 -0800
Message-ID: <20261216061907.144465-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 16 Dec 2026 06:19:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134511
Content-Type: text/plain; charset="utf-8"

OE-Core dropped python3-pycryptodomex with the pycryptodome 4.7.0
upgrade, because pycryptodome no longer releases the pycryptodomex
variant (the Cryptodome namespace). python3-py7zr and python3-pyjks
still RDEPEND on it, so world builds fail with:

  ERROR: Nothing RPROVIDES 'python3-pycryptodomex'

py7zr: backport the upstream change that moves to the Crypto namespace.
pyjks: it has had no upstream release since 2020, so patch its imports;
the DES3, HMAC and SHA modules it uses are all still in pycryptodome 4.7.0.

Both build for qemux86-64, and the installed modules import Crypto.*.

Khem Raj (2):
  python3-py7zr: Use pycryptodome instead of pycryptodomex
  python3-pyjks: Use pycryptodome instead of pycryptodomex

 ...lace-pycryptodomex-with-pycryptodome.patch | 58 +++++++++++++
 .../python/python3-py7zr_1.1.4.bb             |  6 +-
 ...ycryptodome-instead-of-pycryptodomex.patch | 83 +++++++++++++++++++
 .../python/python3-pyjks_20.0.0.bb            |  4 +-
 4 files changed, 148 insertions(+), 3 deletions(-)
 create mode 100644 meta-python/recipes-devtools/python/python3-py7zr/0001-chore-replace-pycryptodomex-with-pycryptodome.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-pyjks/0001-Use-pycryptodome-instead-of-pycryptodomex.patch

