Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3862.1796409136054338586
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=0Ytat4ZG;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38699cf08dfso1624132eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409135; x=1797013935; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g8BI10MB6fPRZ7rX9h8Z+wUXO7TbtzTDIc+tv+SY+UA=;
        b=0Ytat4ZGBAjIjojg53Xmll4qv/hP/7QLSD6a74WigV12B4Ao2rlppXN08pWyGFKWgD
         k0d9oDU1sOkRvDUS+s/s4kLztVHWinlFgo1/gFszst2ImO8oP826EplvuCZ36x+9QZzh
         H+ZyYj0N5Ut5Hh9Eax4zNBKcHJrtXow5QFNCZf/7oGTdzUQATy99MwUsRUdRwlQlNp0G
         DNaeimBlQcw9dE0YFJFo1OinaNDQkUklDG7Caz+e8h5khk3PmSu7LygZKGJu1kyKbM7x
         XF3FVeIAH3wJOB42/ru9GtLHAxWKGrhb8Nh781hEaBRbyAquBaamU3Hu1wXfnBrbfzPm
         abVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409135; x=1797013935;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g8BI10MB6fPRZ7rX9h8Z+wUXO7TbtzTDIc+tv+SY+UA=;
        b=IbCE5+pviDxdVY61Uw1d94mX4mHc1gUPdzJnfcW0OD+j298B19MyC8dAb5S4T9ztBL
         97F7KUFemVtij1KrSIUWVDjN/J03W3MYiC8zwU0rteWkLkNvqE7U2AQjWyeGw0kv2brp
         XkC5ijSZmvtVRYbFW6qFVih8pbjXelMFxZIy97Sk+4CXFJvGs6GQimTPTbL70JvmKhHL
         gyzv97XnBkUrBtPKYXqwJx+nFf+JbmjWQIEB7h+hR1uiW+L4/pEQmY6VsGDQjNHgDild
         asYYuR2YsJ9hayZdWn0K5f9F+7TYbR78VrOIYImn//MQF5hAb5IwBNfwJyX3wxMBIKKC
         jfeg==
X-Gm-Message-State: AB4q+uFi5pXET81B9zAbe5nUs90OwHB7OlsCy0fETjEWSs+4GLJv7XiR
	9+coSHS6RBhMPnNj96uxvsjHDXTO4jMMdGonwUqPle9mqngVt3XgNoxxg8rkqhji
X-Gm-Gg: AZFdTZfkFJhK9n7oA7x66wvGgpNFWICC84mGHZolB1aneN2OlR65Up30k86wHyDiZMY
	eEzHGlONAFrHWNmVzronf7j99QyhG5Dhbx9hT82IYZl9mMHAjV/goJ76pr3g8CuoCryd18XeQn+
	V3ZvOAHPpfNx8+/o/AxDYxThZduCLbaVlU3lOendFJsqfeqWPYWZ7W3ebVEIYCB9Vqy0FdSnDkO
	HZ9Qn2HK/SaRkKUdS+Lwbly5Czc8czgUNm7g5ienn18yqCfKYtaT4CGbIWScX9MNbFlb5OLpH2O
	dvumYUEUuTYeCH8VubxuAexqQqGql0KWvZM5Od4441V9H57jugLd8OuHBV+pTvenV4Xgej41DL5
	VvfjeaztLASLqPOco7RZ6MF0WvvlVRIBta8Rr4JqnuMOV9acle+zSE+gdyRPB9mnPscTn6bVYfu
	iZ7f2s2sIHpF54FkFPfgTynWKvuxvL/G3CEU3nWttCaM5EeFbg5D0B0998Wau4pAVFvkQM8dvW2
	yk1SMGeQ1cJx+r3UwYmTLNwCHYKw4LG4z3P7S5fF2z+PwmuCFpC4vd+EH+1LT1dbhfKnQ/994NU
	OkPOdpC58AXQEarS6aZr/at3A2LJgpg/NpmMfxFG8Fl+k7KgS713E99t5w39N8N4BBTKde8wPby
	z5aVMCY3OKW3wbjJoc8DYhsda9MyI+PuDprQgy71pmQ4ZPs/km8mJ1+qo2hnlfvDrbD0JLqvOEf
	a80IcLSmSMgRgpZCVDhhnjUjitL5BYmqvroFF9YSA6Vu5YXk2+Td6VfDSAiz1CySn3aNjWo9d7B
	wAo8jwAZVJK29sYsgWot63V7jHl8Ea7sfcOTlZIK6OzYg7NmHypR0TIm3IXgXCQatcIL+IkSupC
	r87z
X-Received: by 2002:a05:7301:b05:b0:386:3e56:d039 with SMTP id 5a478bee46e88-387520f0939mr2733752eec.9.1796409134252;
        Fri, 04 Dec 2026 10:32:14 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm11189231eec.14.2026.12.04.10.32.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:13 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 00/13] meta-oe: Recipe upgrades and a libpulse recipe
Date: Fri,  4 Dec 2026 10:31:58 -0800
Message-ID: <20261204183211.546018-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134039
Content-Type: text/plain; charset="utf-8"

Point release upgrades, several with security fixes (gmime, libcbor,
mercurial), and a new libpulse recipe.

oe-core removed pulseaudio, but GNOME (gnome-shell, gnome-settings-daemon,
gnome-control-center) still needs the PulseAudio client libraries for its
libgvc volume control. libpulse builds only the client side of
pulseaudio 17.0; the libraries talk to PipeWire through pipewire-pulse.
The meta-gnome series that uses it depends on this series.

Notable recipe changes besides the version bump:
- hplip: drop three patches now upstream or obsolete, refresh two.
- bcu: drop a patch merged upstream.
- kmscon: follow the v10.1.x branch.
- rocksdb: SRCBRANCH 11.14.fb.
- audit, kmscon, rocksdb: add release tag regexes for the upstream check.
- poppler: soname bump libpoppler.so.166 -> 167.

Built for qemux86-64 with clang.

Khem Raj (13):
  rocksdb: Upgrade 11.13.2 -> 11.14.0
  mercurial: Upgrade 7.2.5 -> 7.2.6
  exiftool: Upgrade 13.64 -> 13.65
  hplip: Upgrade 3.26.6 -> 3.26.10
  libcbor: Upgrade 0.15.0 -> 0.15.1
  gmime: Upgrade 3.2.15 -> 3.2.16
  kmscon: Upgrade 10.1.2 -> 10.1.3
  audit: Upgrade 4.2.1 -> 4.2.2
  bcu: Upgrade 1.1.131 -> 1.1.132
  libstemmer: Upgrade 3.2.0 -> 3.2.1
  poppler: Upgrade 26.11.0 -> 26.12.0
  cmocka: Upgrade 2.0.3 -> 2.0.4
  libpulse: Add recipe

 ...{rocksdb_11.13.2.bb => rocksdb_11.14.0.bb} |   5 +-
 ...{mercurial_7.2.5.bb => mercurial_7.2.6.bb} |   2 +-
 .../{exiftool_13.64.bb => exiftool_13.65.bb}  |   2 +-
 .../0001-Fix-upstream-CFLAGS-override.patch   |  68 ---------
 ....c-Define-column-to-be-int-explcitly.patch |  23 ---
 ...-for-missing-Python3-transition-of-t.patch | 132 ------------------
 .../hplip/hplip/configure.patch               |  10 +-
 .../hplip/hplip/fix-libusb-paths.patch        |  18 +--
 .../{hplip_3.26.6.bb => hplip_3.26.10.bb}     |   6 +-
 .../{libcbor_0.15.0.bb => libcbor_0.15.1.bb}  |   2 +-
 .../{gmime_3.2.15.bb => gmime_3.2.16.bb}      |   2 +-
 .../{kmscon_10.1.2.bb => kmscon_10.1.3.bb}    |   5 +-
 .../libpulse/libpulse_17.0.bb                 |  67 +++++++++
 .../audit/{audit_4.2.1.bb => audit_4.2.2.bb}  |   3 +-
 .../0001-Fix-error-on-ubuntu-25-builds.patch  |  40 ------
 .../bcu/{bcu_1.1.131.bb => bcu_1.1.132.bb}    |   3 +-
 ...ibstemmer_3.2.0.bb => libstemmer_3.2.1.bb} |   2 +-
 ...{poppler_26.11.0.bb => poppler_26.12.0.bb} |   2 +-
 .../{cmocka_2.0.3.bb => cmocka_2.0.4.bb}      |   2 +-
 19 files changed, 100 insertions(+), 294 deletions(-)
 rename meta-oe/recipes-dbs/rocksdb/{rocksdb_11.13.2.bb => rocksdb_11.14.0.bb} (96%)
 rename meta-oe/recipes-devtools/mercurial/{mercurial_7.2.5.bb => mercurial_7.2.6.bb} (96%)
 rename meta-oe/recipes-devtools/perl/{exiftool_13.64.bb => exiftool_13.65.bb} (94%)
 delete mode 100644 meta-oe/recipes-extended/hplip/hplip/0001-Fix-upstream-CFLAGS-override.patch
 delete mode 100644 meta-oe/recipes-extended/hplip/hplip/0003-pserror.c-Define-column-to-be-int-explcitly.patch
 delete mode 100644 meta-oe/recipes-extended/hplip/hplip/0006-Workaround-patch-for-missing-Python3-transition-of-t.patch
 rename meta-oe/recipes-extended/hplip/{hplip_3.26.6.bb => hplip_3.26.10.bb} (91%)
 rename meta-oe/recipes-extended/libcbor/{libcbor_0.15.0.bb => libcbor_0.15.1.bb} (88%)
 rename meta-oe/recipes-gnome/gmime/{gmime_3.2.15.bb => gmime_3.2.16.bb} (89%)
 rename meta-oe/recipes-graphics/kmscon/{kmscon_10.1.2.bb => kmscon_10.1.3.bb} (95%)
 create mode 100644 meta-oe/recipes-multimedia/libpulse/libpulse_17.0.bb
 rename meta-oe/recipes-security/audit/{audit_4.2.1.bb => audit_4.2.2.bb} (97%)
 delete mode 100644 meta-oe/recipes-support/bcu/bcu/0001-Fix-error-on-ubuntu-25-builds.patch
 rename meta-oe/recipes-support/bcu/{bcu_1.1.131.bb => bcu_1.1.132.bb} (89%)
 rename meta-oe/recipes-support/libstemmer/{libstemmer_3.2.0.bb => libstemmer_3.2.1.bb} (96%)
 rename meta-oe/recipes-support/poppler/{poppler_26.11.0.bb => poppler_26.12.0.bb} (96%)
 rename meta-oe/recipes-test/cmocka/{cmocka_2.0.3.bb => cmocka_2.0.4.bb} (96%)

