Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.25713.1798440291242158924
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:44:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=SMhyp7fB;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38ab327ff1bso3290516eec.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:44:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440291; x=1799045091; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g7YZQoX2Fa7yNN099qqptmYcJ2epmX4ADs/curc2BHI=;
        b=SMhyp7fBLXQl0yrnwspsZAxHRfJy25sw13umL3Wa4jOHt1X9JbbOigbjYcmxvHVAMQ
         KoaAvYfQvoMWWmdh91hHF0OkvtR+aIpvQDtCo1jlZjPpNS6TjU9lMoE7UM7uodXaE/h+
         4dG/RxmFpC1Ip7E7rwOu1BJjHkmogs0QtPs4NjTxSs1eOPMNsxP5p7SSPvCdFriHnx8O
         P0dcPezNOY7lGtN9xg59CXV/qLUDM2ZgsOQXRgAFKbf0OpW5eWZlWiMhGv6JYGz/1Cdd
         xfuBfrOoV4N+LelUtlrjKZy78zGsoYswtTEmBzRQzP2HmShNkSh7l05Dpf4X/xhcFrzF
         1V5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440291; x=1799045091;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g7YZQoX2Fa7yNN099qqptmYcJ2epmX4ADs/curc2BHI=;
        b=Mr57bqy7MClBDR1MWCyx1fFlx7S6/Oq6+AEsC2PSFK+mUStaoltVKsOtu49jVi62mN
         xD/c8VW0kPtUk1gJQmJFlz4/5v9u6ilzhyttnONBfPbRBI7NMQlxGL6z7x1Zg8bJ5qwu
         75zx6VkYWYnxmmZk+4Pnz0DEkpHSGVGONhz4WyNzg+9E9TTnoEc4gY+vro9Pc8M6D+pc
         8jVvXoVmcfKohEw+XmQ0VZiiPePIELkLpG9ATia8JvnfdFzUNb9s0ZBIR+/AxzgXa6SN
         71DmRiX6BuNuU//rxH2JuRcqDhwQtoKazDKltK8kcydEOYWfkUh62bIAVYLwX/mEAW8f
         aO+w==
X-Gm-Message-State: AB4q+uEs4u9MTcL/495l62sEzS7NU3375BRbEfe35oYjaNyZ1lhlH9PM
	D+FrFVSBpeXKQ7kNY95Jqelqahl/A65NlX+Q3z3C5QdG2lDK1SSg3o4/n3wmc2EzxPw=
X-Gm-Gg: AZFdTZemrttsZaBbFzM8WiXQVFU9F/2QtQSABEODxIGiSdcOZmZFAHojGhWZGDDgIQG
	0I7ZDK8wqbet+t7SH7t3Rw1XKTDNzo6bGEzTdPRYkcm7bcVDoYkqncqysNywIJvEylPvmmk2v9q
	pl/hQjKfD5635f/JhB+XCN1gvbXhodvmZ6ag9WapGiW14yrv8NDNyJn4yRvFPzMxFqDLiGU5lvT
	qs1iGPpw5o/JzVR2DT0Hki6CpRPeCfgRnQPetyXQ4JQb5BQdNo6juOr114GsvwEjNn4m79mU6Gp
	zS8wf7YCi1sNRdC28f9k41IBaMZKBovigg/OllODTKwXXdACRcEblhvTEAezqO1r9KgJITbE4fK
	Fs2JWaRVBJS8WLev9cvuF9VHjOhPBgRHgh1/HZkeTV11KXLho85dwEKVssRF+mW5TtWZLHmLnT2
	oPrKvlYSUMMe8epvKSTjSMLUwvxKH5QpWnjKSDZ0oE4B84HLdsKz7+DZ+hpEeNOoFjruxN0z4ks
	+d7rOp5Obbi5rRyzAZzO0q1cXMIFEjQi8rwblB6VL9VBew3lrg4sEwPBpS/+hQZUAhbvp9jFO/B
	I08dnrQuVtV2aiL9/hN0NuQWrEUOMY7KKJy+JNQmW38A/sZr4vaTOp8dtWGTuQEYsjVI+VwGZSL
	2868TNZa0OXrNsBRahhLJ5LuffBPut8mOxFgoXWZxKoSaIiv6RC5Kf8LKnlGnQH5q9NGjtJ/RjF
	wjbdpHoFFAiAmgpjWq1HtitjLNJHlHDBynu0TJx8toT/gmWMB4LBkpZFavNipxzPIUSGBSomjXa
	tfgBqqA/9P21CybIEq7gVHOaWG51StZUEhUWKP42sHlbKgaR/SHd0r5QbUNIbudWXgu+TW75Blm
	OMnRjZf2/g1F6BAsRae0K+AZjA==
X-Received: by 2002:a05:7300:4305:b0:38a:a118:b2bb with SMTP id 5a478bee46e88-38b278ad987mr29684298eec.5.1798440290516;
        Sun, 27 Dec 2026 22:44:50 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm41934468eec.11.2026.12.27.22.44.49
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:44:50 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 00/19] meta-oe: ptest fixes and recipe upgrades
Date: Sun, 27 Dec 2026 22:44:29 -0800
Message-ID: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135091
Content-Type: text/plain; charset="utf-8"

Patches 1 to 13 fix ptests that ran nothing, printed no results or were
disabled, and add them to the ptest lists. Patch 14 removes a do_package
warning.

The upgrades are patches 15 to 18:
- conserver 8.4.3 fixes two problems that a client could cause without
  logging in. The conserver-convert package and the dmalloc option are
  gone, upstream removed both.
- libplist 2.9.1 fixes quadratic run time with crafted input.

Patch 19 fixes an intermittent failure in the ptest added by patch 1.

Built in Yoe CI (glibc and musl world builds, ptest runs).
The series applies on master c8b2b4cce8.

Khem Raj (19):
  canopenterm: run the upstream unit tests as ptest
  canvenient: add a ptest
  double-conversion: print the ptest results
  hiredis: give every ptest result its own name
  ptest-packagelists-meta-oe: add five passing ptests
  bitwise: print the ptest result and enable it in CI
  lapack: fix the ptest with busybox sed
  bit7z: fix the ptest when run as root
  protobuf: fix the ptest and enable it again
  xmlsec1: fix the ptest and enable it again
  kernel-selftest: print the output of failing tests
  kernel-selftest: skip seccomp_benchmark
  function2: add a ptest
  libsdl3: ignore the desktop OpenGL dlopen dependency without x11 and
    glvnd
  conserver: Upgrade 8.4.2 -> 8.4.3
  ctags: Upgrade 6.2.20261220.0 -> 6.2.20261227.0
  inotify-tools: Upgrade 4.26.312 -> 4.26.318
  libplist: Upgrade 2.9.0 -> 2.9.1
  canopenterm: fix a race with time synchronization in the delay ptest

 .../include/ptest-packagelists-meta-oe.inc    |  12 ++
 ...-test-Use-head-n-1-instead-of-head-1.patch | 119 ----------------
 ...{conserver_8.4.2.bb => conserver_8.4.3.bb} |   9 +-
 .../canvenient/canvenient_1.02.bb             |  13 ++
 .../canvenient/files/run-ptest                |  11 ++
 .../canvenient/files/test-canvenient.c        | 129 ++++++++++++++++++
 ....20261220.0.bb => ctags_6.2.20261227.0.bb} |   2 +-
 .../recipes-devtools/lapack/lapack/run-ptest  |   2 +-
 .../protobuf/protobuf/run-ptest               |  67 ++++-----
 .../protobuf/protobuf_7.36.2.bb               |  13 +-
 meta-oe/recipes-extended/7zip/bit7z/run-ptest |  14 +-
 .../recipes-extended/bitwise/files/run-ptest  |   3 +-
 .../canopenterm/canopenterm/run-ptest         |  14 ++
 .../canopenterm/canopenterm_2.04.bb           |  33 ++++-
 .../hiredis/hiredis/run-ptest                 |  32 ++---
 .../{libplist_2.9.0.bb => libplist_2.9.1.bb}  |   4 +-
 .../libsdl3/libsdl3_3.4.22.bb                 |   2 +
 .../kernel-selftest/kernel-selftest/run-ptest |  17 +++
 meta-oe/recipes-support/dc/files/run-ptest    |   5 +-
 .../recipes-support/function2/files/run-ptest |  21 +++
 .../function2/function2_4.2.5.bb              |  17 ++-
 ..._4.26.312.bb => inotify-tools_4.26.318.bb} |   2 +-
 .../recipes-support/xmlsec1/xmlsec1/run-ptest |  38 ++++--
 .../recipes-support/xmlsec1/xmlsec1_1.3.13.bb |   6 +-
 24 files changed, 371 insertions(+), 214 deletions(-)
 delete mode 100644 meta-oe/recipes-connectivity/conserver/conserver/0001-test-Use-head-n-1-instead-of-head-1.patch
 rename meta-oe/recipes-connectivity/conserver/{conserver_8.4.2.bb => conserver_8.4.3.bb} (91%)
 create mode 100755 meta-oe/recipes-devtools/canvenient/files/run-ptest
 create mode 100644 meta-oe/recipes-devtools/canvenient/files/test-canvenient.c
 rename meta-oe/recipes-devtools/ctags/{ctags_6.2.20261220.0.bb => ctags_6.2.20261227.0.bb} (96%)
 create mode 100755 meta-oe/recipes-extended/canopenterm/canopenterm/run-ptest
 rename meta-oe/recipes-extended/libimobiledevice/{libplist_2.9.0.bb => libplist_2.9.1.bb} (96%)
 create mode 100755 meta-oe/recipes-support/function2/files/run-ptest
 rename meta-oe/recipes-support/inotify-tools/{inotify-tools_4.26.312.bb => inotify-tools_4.26.318.bb} (94%)

