Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.39003.1798270082190448379
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 23:28:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=h6glDs0G;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38abd922fc3so6038309eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 23:28:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798270082; x=1798874882; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+RNZLxgFDBVFoepJPPXwqYDF9yvc6DlEm0L1S7BEPo8=;
        b=h6glDs0GKXm2EUjNlvLSmPHEklNhB6cND8mgkmxIFkwUaiyLI+/yyuLb9BDmkFQJQ4
         J+8DlsQ87aKVsAPrL5j+kyxV7SYfXMbL3Sg1oOyFhyaxG/WwXkP4DaqIK5CrCv79YNC2
         +uSwoM0c4S3GiOYz85+rvmHb7/tUsMh1/1frZ/0UhlvrVeSzICz+a6jeYsRQwuHyPlhG
         g4B1uJy7Sb7RQnoGniq9cq+2+BJ4dphZCspyy+G1QKIP3Hmt5A+OYTeycplu7THzaNkR
         kFVt1t+pfWwDGRqW6yQH9RIiyDwqb1CnFucEgiv7sYO+Zrj/ECDk+oAqmDUmccH2KRqa
         c3/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270082; x=1798874882;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+RNZLxgFDBVFoepJPPXwqYDF9yvc6DlEm0L1S7BEPo8=;
        b=sqGZUnu7pa0GQXH55vxe46ZRV170JxPL4ZlNoN5LqrUTQl+AyhxyBRdhafU/kXicYg
         n0DQeOz9Qdyk3Ca9r3L9BC6rtvajTJMb3D+Qks+k4e/fa8K6EQcteDujtjwqd4jmJCra
         8nAtszoLnvVPm6jxOiCIZOozTb/O9sJpgHExHX/oh2i3Mpzsuc7Iqd/SkkCtmP5Dq+1J
         86KbRO/42wIHH1hhLuv+V5ABJtV/mmyac3NhHDK390wseBRTAj0LXUXkYH6byac0o/9b
         aEoZ/rUnANYKsqtGaaZSrwtLgktkkB+iIQclnipqTogu/SptXqMOWFE3Kg/L8de33m5i
         Dm5g==
X-Gm-Message-State: AB4q+uEiQowzECknmEWlZd9X/TG4sh6Zsozv4UEEDHE3fd8dbveWhTF1
	j2tpJAjANDqJh5wnpD9U0y62ZpFyNKyy7m3bWPVrX0LOMUtMlA2O+byEg4AvkfawYGU=
X-Gm-Gg: AZFdTZe7Um/QzgiKYA1qO3ixYTUjkKfr6I9T6qWjMeIcqHlADkK27ONHZ5lDq/oisHs
	ftYc/CECkYRdj5VcexeotcD7Ww5ydLmUSjR1DYMj0Sd8Vv5O17z/dANaEL1RGSTn4pBv+suTb90
	+xDZHfxQnArETvPswcyvCt6AmxkvnNU0EJjtoaUew+P5Iu5JAF20G1CjbV6tZzJ3NVHt+8ZYAtn
	eOyc9QR5X8lSr1JJUYB4xupI2nr7n3tERFDlVlUznzDejH+tiypigSy5lTd5dOjgwW33o2R27UJ
	6YUHJcvNDDC36UiOMQIqUZW0n3ancFY5/eYANbju86T48MZ3oHXKmq5zLv80idlBguDJZJLUgwD
	iMikHU7W6JQ6c5e/K0X6mYfPZ9rGY5vzvqyFwO6uo8jXpz/ndFYgBN4Nfz04+ho9JSrvf9pPCRh
	r/V8VrG2V+CJXc3gBrSiw1kOgsMczn+vrcnGv10L5A+28LDFjyHnMf0cGNPeY5cFWBVf664DvHc
	tJyoo1H11uPvQz5xBtAZwKbj/bEQ4dZaHREWukzNNFYNO3cLiSKLt1CtvNV18e9zPG+XNB5EsGD
	tVOv+a3NOOpt5KePCus7g2HNcckkdbQulWUkoYPlF8x40NiufcmFXQCZuQRiRYs710QkoCGzNlA
	Z6g4E7wNO++mxzXeIjYT3/qTKYnGbcRV7br/NCIcAJ8lRmCkNE+iPEOCJv0h/iqRmrFBRfTDTI0
	iCNnJxsp8VeDH/88h+TbFFsN/NwsJeqv5+9Y0YRwiGBwPOAhtAxzbibD20FAyty1az7aEOsvyvd
	jYbuYIR7+yZT+Ur4ahnN0O+/9ltjOJY5nPrvQf+2DnHwjMO1Yu1IrGG9MMpNY5dFqMH6FNcWXz9
	L9wCHPn1gA/TvTSwwnlLHOOwKeexlHlPXhpEW4Rw0CGgAeI=
X-Received: by 2002:a05:7300:4349:b0:389:9662:df38 with SMTP id 5a478bee46e88-38b27839c6bmr20441409eec.5.1798270081387;
        Fri, 25 Dec 2026 23:28:01 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm20604021eec.7.2026.12.25.23.28.00
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:28:00 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 00/22] meta-python: py7zr security upgrade and ptest fixes
Date: Fri, 25 Dec 2026 23:27:37 -0800
Message-ID: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 26 Dec 2026 07:28:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135057
Content-Type: text/plain; charset="utf-8"

py7zr 1.1.5 fixes three security issues (GHSA-v7rv-29hq-cmgw,
GHSA-mhmq-gpmw-5w7g, GHSA-xjxc-8p8p-5f4q).

The rest adds 32 recipes, py7zr included, to the ptest package lists, so
that their tests run in CI, and fixes the ptests which failed.

Some of the fixes are not only for the tests:
- python-xmp-toolkit and wand could not load their C library on musl
  without a toolchain installed.
- bumble, devtools, matplotlib, screeninfo and wand lacked run-time
  dependencies.

devtools is now fetched from git, as the PyPI archive has no tests.

Khem Raj (22):
  python3-py7zr: Upgrade 1.1.4 -> 1.1.5
  python3-py7zr: Fix the ptests and run them in CI
  python3-bumble: Add missing python3-statistics dependency
  python3-covdefaults: Fix ptests with coverage 7.7 and newer
  python3-devtools: Fetch from git and fix the ptests
  python3-discovery: Add missing ptest dependencies
  python3-jdatetime: Add the fa_IR locale for the ptests
  python3-libevdev: Fix the ptests
  python3-matplotlib: Add missing python3-fonttools dependency
  python3-odfpy: Fix the ptests
  python3-pika: Skip ptests which cannot run on the target
  python3-python-xmp-toolkit: Fix loading exempi on musl
  python3-pikepdf: Fix the ptests
  python3-pycurl: Skip ptests which cannot run on the target
  python3-pyee: Fix the ptests
  python3-pyppmd: Fix the ptests
  python3-pytest-httpserver: Add missing ptest dependency
  python3-screeninfo: Add missing python3-ctypes dependency
  python3-unidecode: Add missing ptest dependency
  python3-wand: Fix loading ImageMagick on musl
  python3-zeroconf: Skip a ptest which needs IPv6 multicast on loopback
  ptest-packagelists-meta-python: Add recipes with working ptests

 .../ptest-packagelists-meta-python.inc        | 32 ++++++++++
 .../python/python3-bumble_0.0.236.bb          |  1 +
 ...001-Support-Coverage-7.7.0-and-above.patch | 30 ++++++++++
 .../python/python3-covdefaults_2.3.0.bb       |  1 +
 .../python/python3-devtools_0.13.0.bb         | 16 ++++-
 .../python/python3-discovery_1.9.8.bb         |  5 ++
 .../python/python3-jdatetime_6.1.1.bb         |  2 +
 .../python/python3-libevdev/run-ptest         |  3 +-
 .../python/python3-libevdev_0.13.1.bb         |  1 +
 .../python/python3-matplotlib_3.11.2.bb       |  1 +
 .../python/python3-odfpy/run-ptest            |  2 +-
 .../python/python3-pika/run-ptest             | 11 +++-
 .../python/python3-pikepdf_10.19.0.bb         | 12 +---
 ...lace-pycryptodomex-with-pycryptodome.patch | 58 -------------------
 .../python/python3-py7zr/run-ptest            |  6 ++
 ...-py7zr_1.1.4.bb => python3-py7zr_1.1.5.bb} | 26 ++++++---
 .../python/python3-pycurl/run-ptest           | 12 +++-
 .../python/python3-pyee/run-ptest             |  4 ++
 .../python/python3-pyee_16.1.2.bb             |  7 +++
 .../python/python3-pyppmd/run-ptest           |  3 +-
 .../python/python3-pyppmd_1.3.3.bb            |  2 +
 .../python/python3-pytest-httpserver_1.2.1.bb |  1 +
 ...mpi-Fall-back-to-the-soname-on-Linux.patch | 35 +++++++++++
 .../python3-python-xmp-toolkit_2.1.0.bb       |  1 +
 .../python/python3-screeninfo/run-ptest       |  3 +-
 .../python/python3-screeninfo_0.9.0.bb        |  1 +
 .../python/python3-unidecode_1.4.0.bb         |  1 +
 ...o-the-ImageMagick-7-sonames-on-Linux.patch | 31 ++++++++++
 .../python/python3-wand_0.7.4.bb              |  2 +
 .../python/python3-zeroconf/run-ptest         |  4 +-
 30 files changed, 228 insertions(+), 86 deletions(-)
 create mode 100644 meta-python/recipes-devtools/python/python3-covdefaults/0001-Support-Coverage-7.7.0-and-above.patch
 delete mode 100644 meta-python/recipes-devtools/python/python3-py7zr/0001-chore-replace-pycryptodomex-with-pycryptodome.patch
 create mode 100755 meta-python/recipes-devtools/python/python3-py7zr/run-ptest
 rename meta-python/recipes-devtools/python/{python3-py7zr_1.1.4.bb => python3-py7zr_1.1.5.bb} (59%)
 create mode 100755 meta-python/recipes-devtools/python/python3-pyee/run-ptest
 create mode 100644 meta-python/recipes-devtools/python/python3-python-xmp-toolkit/0001-exempi-Fall-back-to-the-soname-on-Linux.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-wand/0001-api-Fall-back-to-the-ImageMagick-7-sonames-on-Linux.patch

