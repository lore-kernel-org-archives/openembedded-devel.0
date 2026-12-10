Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13701.1796875477867986929
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 20:04:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=h4TLVV9q;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-389b2887035so253706eec.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 20:04:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875477; x=1797480277; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UvCwIcD5JhcFTDbBs/G2yIxpdHM2K01xKUmS7rG7d0w=;
        b=h4TLVV9qvPVlfuP1zZplgwmkLeC4A5jBiQYBAlTpM8qyMK77Uj/u1yB0Ip1WTzShkb
         gabcgVd2LdlAvUfYSGokPH0dMrJxX6SRw9U0WugqC8cy1jk7xFBqXD1e3XGc1A3LFyEa
         OyjhM5q85RT5bpleFf2CIVvRhy2m7dhbHFYld9iYm/Q8sBJ5EllkluxXgtQc5v+nxKus
         1UzTGHG8ILZmd415Sbayq9UNFooVSoeqVsEbfgvML1vQx63fo+O3lwQ4L/bEgzz4m/32
         2mHYUiVoVBgHLR/jPLoBqbKOleKQAgIELiYk5Rqi2jJLs5bn2UC00lbDb+kHZ7khm7XR
         61qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875477; x=1797480277;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UvCwIcD5JhcFTDbBs/G2yIxpdHM2K01xKUmS7rG7d0w=;
        b=ZyH4/oXa7gFNPNViAWADuAn9N5mZbFrc9qOVjqowTxhr0lelZiF0w5mgRYf4F+mc4l
         MpI9KxeKKS3veUd0+sojM4xyjVj7vyNkK1LdZ4DLga7ibnvA6zfEeR9Ip1BH6kuOP+AT
         09U0chCE+trTD34vgvowSo0leNSLY36R8BJpFiEiiuLkZYVXfz8ABQBktkVfnB0hocgp
         cae0WVLLANRpCIoEkburRjJY+EpgK8KBMguQPgAoMRA70Gg2EJw6ytNeBAiVvI0AvUta
         iSV6rh9HR+5ebA4zFlVxGLku9TqRkg378uoCQ8Ys9jXTREJGhbCQcpKSXQRyRB2w2VXf
         d4Xw==
X-Gm-Message-State: AB4q+uFvCekLEc7Cmt/aVWLmTgwUo+sTfUltVDXw23wLnb12HDPmRmvs
	I7r5TTdTnbjbwwhPBHW4jfdr5dNo3INX5MJw1mV2ShY901piSzpqOm6+ZF1fqkzPPxmJ3w==
X-Gm-Gg: AZFdTZebF4CJ1cpFDJSDbkarRlPUIkbiLGVrfMccJXogOqGufm50oO91jFmqIy/Q5fQ
	UWP29xyfMHWsjHitEUHrXZDMfJynMtrC0EVSt/JzST4gxPR6kLUiasOjeeJMWfe0ZnM6JsyXPYE
	uUOfxPZ9w9YEVDxaCyrnf3EPZyyQlbMmu77DNh2RS9alJxt22BO7sQs1xdMwQqcBOLmVX/myNtk
	iWoGGwbmrA1HKMbxvDJHqB5BoG2ZYkff2eQ8oqTc5+gCoUNAyS/73f6TNQFhuq6jB2pZFp4ZfKp
	F5Y5UElPzrekO5TEb41wJ0jwfELEY9r6+c1AqosKHRBGu+DdG6PemoW3zZjQ2DjgMW5aOgFAKJU
	Jxy9k/cgPZBrZpX1IuPAnfrs7XeRx3voQJ7Ee8OqxRWl94R95G4O5zcmdAI1/FUV5KKnKVad2Bo
	KBYlUcOACTG2WHe7brQXP8HeONCvCTL6/pywIX9QMjm6u9Ioc7ZQM3DHqg9TukwQaMnhRzjEZak
	ZLVbv8IyuUABkGqEh0Ev67xvBCXyjxBRiv9kpj4Mtys2eE2pQQuwpKic6YDc8cWijFc66GjYNHX
	F4Y5L8ZDHZAE9pj5fnVcJOuGOP6RR70VKNts9XRNcmocPK15iJG+S52IXtooq51CeTITZAmmESS
	eEai/Ukmvtm76g1km9WIy5blSJLjlIQ8Mwac94T1/TpKtdMOeJ2GYz4YNtlhHsiV+3/9njzr0eV
	w4SORLa53oCwZ3Urm9DbVKl17elMwQoD8wEKik2pOhLG50H37wsX/eh3wbHiKXHiuTturMlRTAY
	SviDGc7jVir/Zm1LdbFLYV0zPNxWaQn58tJtt8rW4tg0bg43W0iRzXa0hQ4iFpXxenM3VCG3Xoo
	nope
X-Received: by 2002:a05:693c:20ce:10b0:36e:b05e:9a74 with SMTP id 5a478bee46e88-389bc5c857amr3993728eec.30.1796875476813;
        Wed, 09 Dec 2026 20:04:36 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befdf9b1sm18470247eec.27.2026.12.09.20.04.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:04:36 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 0/9] meta-oe: Recipe upgrades
Date: Wed,  9 Dec 2026 20:04:25 -0800
Message-ID: <20261210040434.1701628-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 04:04:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134271
Content-Type: text/plain; charset="utf-8"

Point release upgrades. Notable:
- valkey 9.2.2 is a security release (eight CVEs).
- capnproto 1.6.0 carries security fixes; upstream tagged v1.6.0 off
  master without a release branch, so it is fetched with nobranch=1.
- libabigail 3.1 bumps the library SONAME; the argp patch is dropped
  (merged upstream).
- mongodb 7.0.50 drops two patches now upstream and trims a third.

Khem Raj (9):
  capnproto: Upgrade 1.5.0 -> 1.6.0
  exiftool: Upgrade 13.66 -> 13.67
  libabigail: Upgrade 3.0 -> 3.1
  libspiro: Upgrade 20240903 -> 20261208
  mcelog: Upgrade 213 -> 214
  mongodb: Upgrade 7.0.48 -> 7.0.50
  python3-gammu: Upgrade 3.5.1 -> 3.5.2
  tmux: Upgrade 3.8 -> 3.8a
  valkey: Upgrade 9.2.1 -> 9.2.2

 ...goDB-fails-to-compile-with-Clang-15-.patch | 133 --------------
 ...9426-fix-build-issues-under-clang-15.patch | 173 +-----------------
 ...econfig.py-python-3.12-compatibility.patch |  54 ------
 .../{mongodb_7.0.48.bb => mongodb_7.0.50.bb}  |   4 +-
 ...-gammu_3.5.1.bb => python3-gammu_3.5.2.bb} |   2 +-
 ...{capnproto_1.5.0.bb => capnproto_1.6.0.bb} |   4 +-
 ...argp-standalone-when-the-C-library-l.patch |  48 -----
 ...g-config-cflags-for-elfutils-header-.patch |  13 +-
 .../{libabigail_3.0.bb => libabigail_3.1.bb}  |   3 +-
 .../{exiftool_13.66.bb => exiftool_13.67.bb}  |   2 +-
 .../tmux/{tmux_3.8.bb => tmux_3.8a.bb}        |   2 +-
 .../{valkey_9.2.1.bb => valkey_9.2.2.bb}      |   2 +-
 ...spiro_20240903.bb => libspiro_20261208.bb} |   2 +-
 .../mcelog/{mcelog_213.bb => mcelog_214.bb}   |   2 +-
 14 files changed, 18 insertions(+), 426 deletions(-)
 delete mode 100644 meta-oe/dynamic-recipes/meta-oe-python/recipes-dbs/mongodb/mongodb/0001-SERVER-77007-MongoDB-fails-to-compile-with-Clang-15-.patch
 delete mode 100644 meta-oe/dynamic-recipes/meta-oe-python/recipes-dbs/mongodb/mongodb/0001-moduleconfig.py-python-3.12-compatibility.patch
 rename meta-oe/dynamic-recipes/meta-oe-python/recipes-dbs/mongodb/{mongodb_7.0.48.bb => mongodb_7.0.50.bb} (96%)
 rename meta-oe/recipes-connectivity/gammu/{python3-gammu_3.5.1.bb => python3-gammu_3.5.2.bb} (86%)
 rename meta-oe/recipes-devtools/capnproto/{capnproto_1.5.0.bb => capnproto_1.6.0.bb} (90%)
 delete mode 100644 meta-oe/recipes-devtools/libabigail/libabigail/0001-Link-tools-with-argp-standalone-when-the-C-library-l.patch
 rename meta-oe/recipes-devtools/libabigail/{libabigail_3.0.bb => libabigail_3.1.bb} (76%)
 rename meta-oe/recipes-devtools/perl/{exiftool_13.66.bb => exiftool_13.67.bb} (94%)
 rename meta-oe/recipes-extended/tmux/{tmux_3.8.bb => tmux_3.8a.bb} (90%)
 rename meta-oe/recipes-extended/valkey/{valkey_9.2.1.bb => valkey_9.2.2.bb} (98%)
 rename meta-oe/recipes-graphics/fontforge/{libspiro_20240903.bb => libspiro_20261208.bb} (87%)
 rename meta-oe/recipes-support/mcelog/{mcelog_213.bb => mcelog_214.bb} (96%)

