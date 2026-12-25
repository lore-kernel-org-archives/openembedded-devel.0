Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.33399.1798233546521842740
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 13:19:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=T6lF83EM;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38acbc73b74so3714328eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 13:19:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798233546; x=1798838346; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ne+KwZKEaevuvjcbguUaLv36/t489ZZdwsXD3tEV5Ec=;
        b=T6lF83EMntWeco/mUKfO/1Kbr+ZOZPrzAQdBtyk4Qiodr1GGzklzAVQnnYj08bf0Oq
         eLAjjpvNm/mVTjtD6TADsTgQlXp9vYq4KceG/6Khy07lulzIpJPXkd7kT9syeywRJ8Mq
         Xkv/gInud8CZJ/tcoIWYzR90W5Ij1/ECwXIRS9Cf/jhUg3w+Ys/OnMpKUGlmDXCSzBLq
         3sdnbSQ5mRfGkY2lwfqvdpVv6Pjj7KHZ/6eQcNUNWVzjxKWPE/K9WZ74/sD73GqyHpEL
         6s42lLE0ADyVchuNHFvETiCoSRKvkd2w8XVEmyUZZM++dKHx0kcS3RD1SZjrlSoMOjiP
         0DGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798233546; x=1798838346;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ne+KwZKEaevuvjcbguUaLv36/t489ZZdwsXD3tEV5Ec=;
        b=XaQxqx1TYgWEbysuiqd7KXbRAKOC1pAPUpJ62Ms7i3qZWMmm5zyENRSQpC9iw/S89Q
         zAh5zI9obpzTms/sBvTN1kiIPBeAzFMuFTChgdrAiZuAa/X1BjNbRQtqJQxB4uddVdfJ
         Oi/9PG+MmGVG1+/b1PDA6fgTZMgWIiNrBGoeKVJx4W3OfJQ/ngTOZXWQ6wfKZKST3IAr
         12UuCqVrBBvf2T+xJivpi/4l7RIbImY0EWe7hfjrQN0UNUi6EAbPgZ5axeYKxO1xh+6k
         huRf0f1dVTDj+l0WziiS0u51gD1XdDeQJ1kmzpAo0d6X7i8qxPgvD8f/U22ORBA5qXkB
         LjSQ==
X-Gm-Message-State: AB4q+uFAaP9Kw2zJzDoxmOibkffiLI5EerwuHuBWSi1ic2jeQfmmooJY
	J8Z9T0CFpCUj7WvPEddpp4UFKayBVENToUgwpx9Z7FJI6SjH0JPe9gFAlZj4TX7JRyQ=
X-Gm-Gg: AZFdTZdEGCAvMon/6ywLKpxBbEGf7sPQ0BfRoKSoHGIgihESD7ciI+EZVs3p7tV1Ayc
	osurF+6c49kxNWnTvbOtV/TvzykQ8EMZZjXfRe6CoS7TtbhQKH+RRT5zMCELXevMOmJx/qQ8x0Q
	kPdxEFxQSNExT2SmY0JXn4NzhtbkcfubAytWpx3aAuN0PsscxbRiQPgceeQEey6wC4i0wZX6bUa
	Ys8mPlo01ktAYGH5TEAQ3DvjAAlJ3ldJYoRVlDMl8458KdHAYv3/iweWz0dhb11VYfn927c6NNm
	nIM8ShtQzqwQAGDyfyzu/fJceNQXO8SL8u1Jpj7x+AfvrVMspa3zqIZ7x42e8xQkGyoonYV6QsM
	RR85QpyWSwRtidf/0qirbv5AAFocTYz4Nu/sPlSFUWk9Zgpb7HQ5N5KdCun7sw609Kifz7Nf+JO
	rKdQVXOgAxpLmmHwEWiLBw31etaHAwyFPuBCfcrNUfs/ap+7KR4myc0EvNkl4hprAcV8Z8oKmRW
	heq7OEIh4IGEuJs/D74VDrFc3nDt1JSuN/sJHL85lH+vilpTaUtHeRo2gAQTwNVWGLBNabZt5FU
	jTaAFrrca/ZFJF0NRg4INVLc/FU3fJhO0/ed/kL1y4hvICV8+ppHetDCGmgM2CRtDlBNKc+eO9t
	2Q4qwc/D3Z5qzB2zOuSCAkEsjSYunJtwo8C6SYbHUF8yCE7dkYblRHybUhwXFixxK+rbvdnzFBf
	Gfld99F+qtWgbDJbHR6RVUbRlKygyAGd354xVK41n++fD5nx1YcEphiNOw5cSgOjhOf5nm48Iln
	QBuEp/U6blLYEJvsjcH6yMxqqg4hzjnyTGrXdkANa1mqoVhTK7TwKQXmPmhyL6pwBSZyJ2b/Ias
	PBN4rzTslnXzJhPNVCdPG0qxNA==
X-Received: by 2002:a05:7300:dc05:b0:389:9ebd:5538 with SMTP id 5a478bee46e88-38b145b4eacmr18832755eec.0.1798233545717;
        Fri, 25 Dec 2026 13:19:05 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm15696699eec.11.2026.12.25.13.19.04
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:19:05 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 0/9] meta-oe: Recipe upgrades
Date: Fri, 25 Dec 2026 13:18:54 -0800
Message-ID: <20261225211904.3868210-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 21:19:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135036
Content-Type: text/plain; charset="utf-8"

Upgrades from the daily upgrade-status pass, and a ptest fix.

Security related:
- hdf5 2.3.1 fixes ten CVEs. The soname does not change.
- psqlodbc 18.00.0010 fixes CVE-2026-159032 to CVE-2026-159039. Its ptest
  now tests the Unicode driver.
- ostree 2026.8 hardens the handling of untrusted metadata, deltas and
  ref names.

Others to note:
- simpleiot 0.37.0 plays audio with mpv instead of alsa-utils.
- edit is fetched from the main branch instead of with nobranch=1.
- sdbus-c++: fix timeout tests that fail on a loaded machine.

Built in Yoe CI (glibc and musl world builds, ptest runs).
The series applies on master d092ea3f63.

Khem Raj (9):
  edit: Upgrade 2.0.0 -> 2.1.0
  exiftool: Upgrade 13.70 -> 13.71
  hdf5: Upgrade 2.3.0 -> 2.3.1
  inotify-tools: Upgrade 4.26.302 -> 4.26.310
  ostree: Upgrade 2026.7 -> 2026.8
  psqlodbc: Upgrade 18.00.0009 -> 18.00.0010
  simpleiot: Upgrade 0.36.9 -> 0.37.0
  webkitgtk3: Upgrade 2.54.5 -> 2.54.6
  sdbus-c++: Fix timeout ptests failing under load

 ...s-to-the-operations-that-must-time-o.patch |  54 ++++
 .../recipes-core/sdbus-c++/sdbus-c++_2.4.0.bb |   1 +
 .../psqlodbc-fix-for-ptest-support.patch      |   2 +-
 ...c_18.00.0009.bb => psqlodbc_18.00.0010.bb} |   4 +-
 .../{exiftool_13.70.bb => exiftool_13.71.bb}  |   3 +-
 meta-oe/recipes-extended/edit/edit-crates.inc | 287 ++++++++++--------
 .../edit/{edit_2.0.0.bb => edit_2.1.0.bb}     |   5 +-
 .../{ostree_2026.7.bb => ostree_2026.8.bb}    |   4 +-
 .../simpleiot/simpleiot-go-mods.inc           |  29 +-
 .../simpleiot/simpleiot-licenses.inc          |  32 +-
 ...impleiot_0.36.9.bb => simpleiot_0.37.0.bb} |   2 +-
 .../hdf5/{hdf5_2.3.0.bb => hdf5_2.3.1.bb}     |   2 +-
 ..._4.26.302.bb => inotify-tools_4.26.310.bb} |   2 +-
 ...kitgtk3_2.54.5.bb => webkitgtk3_2.54.6.bb} |   2 +-
 14 files changed, 264 insertions(+), 165 deletions(-)
 create mode 100644 meta-oe/recipes-core/sdbus-c++/sdbus-c++/0005-test-pass-1000-ms-to-the-operations-that-must-time-o.patch
 rename meta-oe/recipes-dbs/psqlodbc/{psqlodbc_18.00.0009.bb => psqlodbc_18.00.0010.bb} (94%)
 rename meta-oe/recipes-devtools/perl/{exiftool_13.70.bb => exiftool_13.71.bb} (89%)
 rename meta-oe/recipes-extended/edit/{edit_2.0.0.bb => edit_2.1.0.bb} (84%)
 rename meta-oe/recipes-extended/ostree/{ostree_2026.7.bb => ostree_2026.8.bb} (97%)
 rename meta-oe/recipes-extended/simpleiot/{simpleiot_0.36.9.bb => simpleiot_0.37.0.bb} (98%)
 rename meta-oe/recipes-support/hdf5/{hdf5_2.3.0.bb => hdf5_2.3.1.bb} (96%)
 rename meta-oe/recipes-support/inotify-tools/{inotify-tools_4.26.302.bb => inotify-tools_4.26.310.bb} (94%)
 rename meta-oe/recipes-support/webkitgtk/{webkitgtk3_2.54.5.bb => webkitgtk3_2.54.6.bb} (99%)

