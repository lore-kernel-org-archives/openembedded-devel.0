Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10328.1797657091986316979
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ss1eIG+m;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso3904243eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657091; x=1798261891; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bf1X+V3c3dppD9FQ4IBNnvWDRkukqp6PfmRtOx7JJFc=;
        b=ss1eIG+mefXKhCTuhHel8KD7JjPdhP9BjR6WCBKnp4v7iYO72Sw+cHBO0VAkpvb9WH
         7tosRGsaILuYg12MlfPNmEICDoC4dmYo4REeY6NaWMaULfQt9DQitbvdU24AV3EVF3uu
         xPZOgvn3VXdI+q5F/1d8uhj2aFrH7fpcS/FhrxO+VskDJM9ae8yeVc8aMoz/iczWCMni
         y6qY8msN1qIlp+tB6ogXKEbNc/9flADrzDYqt4u0ZfSv/ULlooSZJBJIfD/hNB3LYiHF
         XYthD8cUnrKfOc2vIXAfUpqs4vrxjbNmDpcHaAAjn0vi9I/FP/BMgVHKSxG5ZqF3hh94
         1oAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657091; x=1798261891;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bf1X+V3c3dppD9FQ4IBNnvWDRkukqp6PfmRtOx7JJFc=;
        b=caMBuRx64ojSkkwLlrRfxZk2gAgTNijE5LTG7ScjcUxEZ5z4wfYSPONVoOnRDJlfRz
         fQmBeaBzeP+Lg9KdiMjaMAUmkgWMneqiijsIUqb0xlCcFciAi7GmVBsGXgavMtdsbZXs
         SNcgcf5Rxl+8kl3wOYnlJUklTEiFPKnCU6zWhLvNmDvgnwD+EBE3usqMeMpNS2aBe9qJ
         vjQdiXtj/x2d4kD5Jor/Zm99RK1mp4DiEDsYV5jltR+iovFizkGNsqeCPV4jeD1Spj/s
         OkaQiua3ER7QCbjW4Szcnq2BoxnWElImQbizgJqr/BQEDSAXW/BmU7/BVVnkvpQUUUut
         ajwg==
X-Gm-Message-State: AB4q+uFuvr/yHgI2v6UhGnPzMe61q5f1mKlQEWwmNhBiX3yk82fjsIK2
	G8nsJGsKw5El51qF60g2oqUFJ4EvIEquVJCyQ2MSMmeR35TiN8B//18Mh5VU//Y2zO4=
X-Gm-Gg: AZFdTZd0GFKeZGefuUhD5MauI4jIFZowQtJJ8qksTqknvbWg2XJtSkMPDDN8UiOYqva
	KOewLed8Qojm0J1/YaXkPcbjx94XtFdmi8jtKHumYggXp267rFZlmMCMWxKP3t5iGKnG9x+JY4Q
	rGiE3PYlZ6zYU5mMaQkB6B26wnrnq43ds5QWKX06fiJTlUUqKWmZnkdTdmeX8e5+4kGvLIyGnk7
	daPOAbPAhS8NtJxLtALqFtHov6WaNlB9Gq0GB0F6+N9vPNYs9bDJp/2DP2NBie6Jx8QOAk8hI5p
	06V0sl4t7+YfEuGSuDrqPijZNYvznjlwkumAuCzO4eGX8XZkrrkCbWtd+GaqJ91e3zZCNNtr/0G
	5UdpVBRyyppGuRHXf7y9XaS8d+RYZ2sldz0i5Z4lOzjG+AvpthoflqOWLk4LBxVR4ksQTQBtrlD
	rM2eZCACHmoqaN2gKqhiK8GbUrObxMWq3OP0BZ/Vr1jjaTD5Vy8MLsLVXzbNPpWBHs6wgBptBz9
	VwkWkLL2f7rEO5kMBOUGF5YxmpVLBou6oumbGw4dviiJagUobh2sVGF2q13TU3d6cyngLCK6NPY
	94cwtgAC1/QW6c/xewtXx0iFeaYB8+01gvbIv6vHnCn5tIq63q7BSwC0jeAOx/5uV5FBbOZsXpa
	f4UmtHXK9qRvk00TIdlZ6p2xtuk24JQK65sDMmVr4/IBO81zLQy6S8ANgOvOOoXtI+k6b5pbGJk
	5GffnXEX2Csmi3KukG2VA61Br0vnRvqoujRPk2CbmgRJKuTurkD2BmCF/DtmesxCrAxw1nBtAk9
	nidwR1wpp0X0ARt9VYwC1Bpcnxo0IrWe7FSVxZOWY4Spr4JIFoVpxtCpoTLbHhvbUanoRZ4Ovix
	EWp+xuX1TNEnt7EZg6KpjVOD/Vs=
X-Received: by 2002:a05:701a:cc50:20b0:1bf:8b8f:84fc with SMTP id a92af1059eb24-1c1c1fd8592mr431245c88.5.1797657091262;
        Fri, 18 Dec 2026 21:11:31 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm2485223c88.14.2026.12.18.21.11.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:30 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 00/12] meta-oe: Recipe upgrades and ptest fixes
Date: Fri, 18 Dec 2026 21:11:17 -0800
Message-ID: <20261219051129.75099-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:11:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134654
Content-Type: text/plain; charset="utf-8"

Upgrades for fbida (two read-gif heap overflows), bcu, fastfetch
(drops the three patches merged upstream), freerdp3, libnvme,
libtorrent and rtorrent, nano, sip and influxdb3 (RustSec dependency
updates).

Fixes: libgpiod's edge-event index test races with irq_sim on loaded
QEMU guests (new patch, Upstream-Status: Pending); freerdp3 3.35.0's new
TestFreeRDPCodecVideo ptest failed under qemu because the video probe
reported h264_v4l2m2m without a V4L2 M2M device, so a patch probes the
encoder with a frame. xmlsec1's upstream check skips release
candidates.

Built in Yoe CI on stage dacc3405: qemux86-64, qemuarm64 and
qemuriscv64 world builds with musl, and qemux86-64 ptest images with
glibc and musl.

Khem Raj (12):
  fbida: Upgrade 2.15 -> 2.16
  xmlsec1: Ignore release candidates in the upstream version check
  libgpiod: fix a race in the edge-event tests
  bcu: Upgrade 1.1.132 -> 1.1.134
  fastfetch: Upgrade 2.72.0 -> 2.73.0
  freerdp3: Upgrade 3.34.2 -> 3.35.0
  libnvme: Upgrade 1.16.2 -> 1.17
  libtorrent: Upgrade 0.16.29 -> 0.16.30
  rtorrent: Upgrade 0.16.29 -> 0.16.30
  nano: Upgrade 9.3 -> 9.4
  sip: Upgrade 6.17.3 -> 6.17.4
  influxdb3: Upgrade 3.12.3 -> 3.12.4

 ...rrent_0.16.29.bb => libtorrent_0.16.30.bb} |   4 +-
 ...torrent_0.16.29.bb => rtorrent_0.16.30.bb} |   4 +-
 .../influxdb3/influxdb3-crates.inc            | 234 +++++++++---------
 ...001-Use-pre-fetched-git-dependencies.patch |  86 +++----
 ...nfluxdb3_3.12.3.bb => influxdb3_3.12.4.bb} |  14 +-
 .../sip/{sip_6.17.3.bb => sip_6.17.4.bb}      |   2 +-
 .../fbida/{fbida_2.15.bb => fbida_2.16.bb}    |   4 +-
 ...01-create_version_h.sh-Add-a-shebang.patch |  32 ---
 .../bcu/{bcu_1.1.132.bb => bcu_1.1.134.bb}    |   6 +-
 ...opy-dt-needed-entries-if-the-linker-.patch |  37 ---
 ...ent-to-endutent-when-utmpx.h-is-unav.patch |  29 ---
 ...cb-and-libX11-explicitly-when-not-us.patch |  45 ----
 ...astfetch_2.72.0.bb => fastfetch_2.73.0.bb} |  10 +-
 ...probe-the-H.264-encoder-with-a-frame.patch |  96 +++++++
 ...{freerdp3_3.34.2.bb => freerdp3_3.35.0.bb} |   3 +-
 ...-wait-for-all-events-in-the-index-ou.patch | 103 ++++++++
 .../libgpiod/libgpiod_2.3.2.bb                |   1 +
 .../{libnvme_1.16.2.bb => libnvme_1.17.bb}    |   4 +-
 .../nano/{nano_9.3.bb => nano_9.4.bb}         |   5 +-
 .../recipes-support/xmlsec1/xmlsec1_1.3.13.bb |   2 +-
 20 files changed, 391 insertions(+), 330 deletions(-)
 rename meta-oe/recipes-connectivity/libtorrent/{libtorrent_0.16.29.bb => libtorrent_0.16.30.bb} (87%)
 rename meta-oe/recipes-connectivity/rtorrent/{rtorrent_0.16.29.bb => rtorrent_0.16.30.bb} (80%)
 rename meta-oe/recipes-dbs/influxdb3/{influxdb3_3.12.3.bb => influxdb3_3.12.4.bb} (90%)
 rename meta-oe/recipes-devtools/sip/{sip_6.17.3.bb => sip_6.17.4.bb} (87%)
 rename meta-oe/recipes-graphics/fbida/{fbida_2.15.bb => fbida_2.16.bb} (90%)
 delete mode 100644 meta-oe/recipes-support/bcu/bcu/0001-create_version_h.sh-Add-a-shebang.patch
 rename meta-oe/recipes-support/bcu/{bcu_1.1.132.bb => bcu_1.1.134.bb} (84%)
 delete mode 100644 meta-oe/recipes-support/fastfetch/fastfetch/0001-CMake-Only-use-copy-dt-needed-entries-if-the-linker-.patch
 delete mode 100644 meta-oe/recipes-support/fastfetch/fastfetch/0002-users-Map-endutxent-to-endutent-when-utmpx.h-is-unav.patch
 delete mode 100644 meta-oe/recipes-support/fastfetch/fastfetch/0003-CMake-links-libxcb-and-libX11-explicitly-when-not-us.patch
 rename meta-oe/recipes-support/fastfetch/{fastfetch_2.72.0.bb => fastfetch_2.73.0.bb} (90%)
 create mode 100644 meta-oe/recipes-support/freerdp/freerdp3/0001-codec-video-probe-the-H.264-encoder-with-a-frame.patch
 rename meta-oe/recipes-support/freerdp/{freerdp3_3.34.2.bb => freerdp3_3.35.0.bb} (97%)
 create mode 100644 meta-oe/recipes-support/libgpiod/libgpiod-2.x/0004-tests-edge-event-wait-for-all-events-in-the-index-ou.patch
 rename meta-oe/recipes-support/libnvme/{libnvme_1.16.2.bb => libnvme_1.17.bb} (91%)
 rename meta-oe/recipes-support/nano/{nano_9.3.bb => nano_9.4.bb} (74%)

