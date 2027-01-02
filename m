Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12288.1798908067813358454
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 02 Jan 2027 08:41:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=qsix+sh7;
 spf=pass (domain: gmail.com, ip: 74.125.82.41, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a3c08d6928so11385246c88.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 08:41:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798908067; x=1799512867; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W7VG7ynflN8BKQR777a20DSKFbMQ5DOhYEv9+XYEM3I=;
        b=qsix+sh7sykWUV1DDE3AeOUOcvsyKsvk2pebt/fP5RBxTRKvePukaRR/K0vnbaY66C
         uzrU1NLKkXPWbbEfJbUupTYmkqm4s/TtYkN6eVvvdm6cX2fD7IGeo+60w6icx7hCELmV
         FaIY1VVsU3fW7UTNAXn1QGwMy1LFzr/C/7MrA6jRNumYb7Kk80GQ+BXaxQ5B04zPuQWw
         RzG6BpPH2FCiM5zAsQFLeYCkG5/EdNTOzI9gt7wSTtRx9UXlkzlv1cGcTsNcDlzeXTxj
         CCuDsCoSVf2hwAK6V01/CIfZ5o4Nl1G2APxtYql+Q05w8t5CfVbZKt15t9Qz8u4FMztz
         opOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798908067; x=1799512867;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=W7VG7ynflN8BKQR777a20DSKFbMQ5DOhYEv9+XYEM3I=;
        b=MlY/0tbOSVQaEfAzFQ5wHxJ/zz/jaeAr3YAxAzhBotiT3PBSMZTWFP6UIH+6lo1Mro
         C6fo07AUGA3Xgj1pdBAWLirkdoNqLCoxGlHFj/nXTTsn5IYTn1++9D3iJzLvjgPSe+Hh
         0lIlZ1aSUhSGjuHyi6j3TzG+BxmxFlyKNcoJkKBImqZpp8n5xYQXyymp738E821NeX/Y
         i/08daqlrCvVkbcZ1oDO8HrkXzwEZ9P2KiyhVmAjMUYvLbO9oTeLBAlEPM6G5cUkj9il
         ftG3yyTiz4DdxqqVhoTvVR8yIpVb589bzb4GoUkVfFcYmdU/eVz/NqydvRNj55NeIfnU
         yD3g==
X-Gm-Message-State: AB4q+uEGrYfXyTxgLw2RfX4/BWlO+jsTDuC2SXrC5LUYxDK1kD/RlU4j
	OXR+gsj2cZiJ42Qpa/TpTeghitxEkbra6LCbQ90tKA09mB7SN6Nkp4FRLWmVhkH20OY=
X-Gm-Gg: AZFdTZdVdl3aOXurcNt7Yzk40kuqHOjc/qIaIYNQVqOxUq3164ZUtQxQ1bapWSqIhLd
	Xk1wKvIm/pL3N9Lt2PobqaFr1mx8ebtFKxuYNZ5vnOI4rudUsrSKZEtqScOCh4a7wlqOSMjW+x6
	QR6WdwQDx+gwu1E9FC8PZCXxf2QSHR4V/RCf/cv7aOG+YUgw2QzmHouCGTiw+wHVsvskv8xYrGc
	jQkCKFxJeycvbiBJP6j1Jx+os/zQPfnG6cYxTS6/krfuk0yBNildI0ac0Vi1/esyNF6wDr+YZ+3
	n3SQp+YFfOQFA/rwRg+U6MFffbCfpCr/t0NQWCWBc7W374zgg1lrx2RTQppK0Z/0TCmRSYX1+bD
	SAjRVGuFRQB9ukC2oGhMJNcXqzmHzPASJOiAhIfFC7GkyrR4M5VIMAExgB2ax8qQxRVkC4Bc3F2
	5InAXV8kZssIoWIwnH+VQv4KfEFSIGIYEQ+WKzLu9z6IZ3QGFr4/YkzPFz2k2nUcRrRZoS21uVY
	KgPyymxzfQ1WqZcEUQ9N8Lt8jEJOUQBXTb6k4U17bLSLc6/taacdQV67MJCcW4US650Co3u7WTh
	kJ0rf1h72CfgCrn7hpFaTGDAROw0gLpNEqnz1kIvO+VlD21G5qIF4uz53Lbuki068DQLfmpSHpw
	V/rLbMhtNHjIYPI2Q//hoYE93ydy+VgzFDNHAQwdZfJBfpGvDtz2qKVto8RVn5Zt8uPlfnH5QTl
	X/d0XJ+TDw3xLNs95QyE2w2NVpS5Va1JwhSxFi3K9tp7374HJsPFAiR7B5m2QCON5j72hV41hoP
	dguoOJ1WeZEI95nT1/DSPD1KWf4gfkUChHb1tC+EUV/WTrGKFPK0IXkHQq8d1yAKj8oCLhi/1Iz
	uqs1YDpPGYo5jJthvnZwL6sE/A==
X-Received: by 2002:a05:7022:b044:10b0:1c3:86f5:e123 with SMTP id a92af1059eb24-1c9b6883f5cmr34269305c88.18.1798908067076;
        Sat, 02 Jan 2027 08:41:07 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm124952039c88.14.2027.01.02.08.41.06
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 08:41:06 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 0/2] kernel-selftest: fix test failures on busy hosts
Date: Sat,  2 Jan 2027 08:41:03 -0800
Message-ID: <20270102164105.3684864-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 16:41:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135276
Content-Type: text/plain; charset="utf-8"

When the build host is overloaded, the ptest of an emulated machine can
fail in cgroup:test_cpu and in two of the coredump tests. The coredump
tests are stopped after 45 seconds while they still make progress, and
test_cpu compares CPU times that the host influences.

This goes on top of the series "kernel-selftest: fix building with Linux
7.4 and on aarch64", which is on the list already.

Tested on qemux86-64 with glibc: 224 passed, 0 failed. With 16 busy loops
per CPU on the host both coredump tests pass, in 50 and 189 seconds.

Khem Raj (2):
  kernel-selftest: Raise the time limits of the cgroup and coredump
    tests
  kernel-selftest: Skip cgroup:test_cpu in virtual machines

 .../kernel-selftest/kernel-selftest.bb        |  6 ++-
 ...-add-settings-file-with-a-longer-tim.patch | 48 +++++++++++++++++++
 ...mp-add-settings-file-with-a-longer-t.patch | 40 ++++++++++++++++
 .../kernel-selftest/kernel-selftest/run-ptest |  7 +++
 4 files changed, 99 insertions(+), 2 deletions(-)
 create mode 100644 meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/0001-selftests-cgroup-add-settings-file-with-a-longer-tim.patch
 create mode 100644 meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/0001-selftests-coredump-add-settings-file-with-a-longer-t.patch

