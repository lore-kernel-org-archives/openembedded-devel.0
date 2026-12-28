Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.25730.1798440325252876324
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:45:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=eZeiz+De;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8814918eec.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:45:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440325; x=1799045125; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zFyvT/qV7qKoiLQiO+5eZ61ftcX0MbZCQH8uI3/wyBc=;
        b=eZeiz+DeSRWTVP/2f4FB8QtdMiKa2NESWrJ4YsE2qeoh/sPqMEgD77TxCSZdiNlhpp
         We4rcGvl1T8R31Ci0XmIgwZWg/3RGO87IgrV+7d39P85CRYuQwi1pu+M4M1zlVNZPGQT
         P+CvlOMyIHq9nNNP5wAtZwcg8R9lFLyAZS8KplMDpYsXaa3gGHitr/tm7T9/mwJrR1OZ
         SFtkh3vcR43cF+Ez2cGoHhxFB7vRYJTg3HBG0RX74OT7clezeCcCmeBmfIvvxNPB9ubf
         eJlkUogZIJEDT6/99GbvdYCvPmHDOdRjzkcfcL9F6qgzih+vkrz2xe3TRIXqdVMuNwAG
         t4yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440325; x=1799045125;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zFyvT/qV7qKoiLQiO+5eZ61ftcX0MbZCQH8uI3/wyBc=;
        b=wI25o28DpdKpZUdFmHsEl5/CcZmdO+1UJ+Kfaeu1V+GO1z0ltjbZexuDXx2RongDkM
         FxvXD6D746lP7uVNZKh72r94TJbpJ1hwTou/FUbL/RLWOijdgVmLKJOItHPYJ8wdNBG1
         ptYO/04J//ph6B+6yj2qba/+fzvAEpm7UrSbZ73kAuTNzH6JVp6lyPPYBH37kuSEbNro
         2la07xT7b7pc5AF59AeFasVwofTu2CBielq7N5FtX3LRFZ/KeoBUNe3QvozfhZbKYtHA
         u0yza43VMqk9WLxN5BAJU6AxAj1Ha8+wgipLVQsOvBTrREEbkxyrPISlI3oRTc2mJ1iQ
         UtbQ==
X-Gm-Message-State: AB4q+uEY1pQg0BmWsBheGIv3spvJWTrtuE5B+nhhWF0NQbQG6v+tFiGJ
	lRABT2S89e8e6zX4SCERBJd8C5c3IGcaCGmrFETAdIdsO4otFBb9z0ZkW/Y49jEPV8w=
X-Gm-Gg: AZFdTZeGPzhzJhytihJDIvHGyBQhs2xSlwA4+/jyKke+w7odONeDpw6hs2p3t96RybO
	3Ypb72C3LD8ThVfp666RGW5BBRUTuiOkJ9JeMNGo05ONZ6J49y5pWcrgV3qhHH7DjCFCA5TUGun
	Cn76/ZQVp2L2kv90sc6I6d9zdJ9YFOuTcmKqAJ995j2XhLhIQ56hqo4ehMN4nJ10ioJhkVnkK1X
	xIszxe0wvJsu05NACYi1i82az50TwfNio+2hR6F+xV8Yzccv2ZCDpjx+pZLx1420Tgm36Q2WMz3
	egdIhePMNv8kJCjfAafT36G7LKZX7cIuaLje/lfNw8bH5THa0geHFG1QBDSGRXOxEed2MfN3Rt9
	IcC3YtYtzXIGkRk4yXs+pgrvyVyook4rrw1kV5Uvej5zfTC73zNGt9ZYTlz2pSQHo+PiBAqWl4k
	7TGhhzPyMZPyeia2aKumiYTT62hZ/q4YKSTEYBcEPVHCbj73mC11IB10IPyv1hsnf21WG6Cm3sY
	yXLMOOgmxORFd4KZKoI/T6UBOW4kj/UgjkD2KTf+5FrYFl8atwFkJAocjZ7FhDe6uhSsfmDIXrK
	yDF/jpKA0RPWQz9TOfJ5p6w43Fn3FG32zcZnlYbaEqAD5Z0eD7Z/+ZKz4+/PzBRyVRGW1vkGtCK
	pDAL15Bmc6agkPV1VKDfPP0l4qnx5zkfjdIBDOo32plPpulDEdKlpjpP2Wd/lmmxbyV1k/RwCwi
	UiRKllqvfyxw3J9agXqYkVbKG1mVcF/JxDn8zExSdsy35Z3P4V7bS5CwhkQikmdp0sK212GBkuR
	ijV01THqZzV6swvfSKp531PlL9RB0xRNvpKCsmES+qKj60oaQ0g7O4VLXOba8gE53bgeV7fMX8Y
	VurC61H9yEHr/GaeAzTdb9Zn3g==
X-Received: by 2002:a05:7300:5b83:b0:38a:55e5:5aa2 with SMTP id 5a478bee46e88-38b27893c5amr29495189eec.13.1798440324572;
        Sun, 27 Dec 2026 22:45:24 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm57961661eec.16.2026.12.27.22.45.23
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:45:24 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 0/5] meta-python: Follow-ups for pyrate-limiter, striprtf and pillow
Date: Sun, 27 Dec 2026 22:45:17 -0800
Message-ID: <20261228064522.1121585-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135122
Content-Type: text/plain; charset="utf-8"

The series applies on master c8b2b4cce8 after these patches from Thomas
Roos:
- python3-pyrate-limiter: add recipe
- python3-striprtf: add recipe
- python3-pillow: enable WebP support

Patches 1 to 3 add missing dependencies and give the pillow ptest enough
memory. Patches 4 and 5 are upgrades.

Built in Yoe CI (glibc and musl world builds, ptest runs).

Khem Raj (5):
  python3-pyrate-limiter: Add the missing native build dependencies
  python3-striprtf: Add python3-codecs to RDEPENDS
  meta-python-image-ptest: Give the pillow ptest 4G of memory
  python3-pyrate-limiter: Upgrade 4.5.1 -> 4.6.0
  python3-striprtf: Upgrade 0.0.29 -> 0.0.35

 .../images/meta-python-image-ptest.bb         |  2 +-
 ...5.1.bb => python3-pyrate-limiter_4.6.0.bb} |  9 ++++--
 ...ml-Drop-the-upper-limit-on-hatchling.patch | 28 +++++++++++++++++++
 ...f_0.0.29.bb => python3-striprtf_0.0.35.bb} | 10 +++++--
 4 files changed, 44 insertions(+), 5 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-pyrate-limiter_4.5.1.bb => python3-pyrate-limiter_4.6.0.bb} (79%)
 create mode 100644 meta-python/recipes-devtools/python/python3-striprtf/0001-pyproject.toml-Drop-the-upper-limit-on-hatchling.patch
 rename meta-python/recipes-devtools/python/{python3-striprtf_0.0.29.bb => python3-striprtf_0.0.35.bb} (58%)

