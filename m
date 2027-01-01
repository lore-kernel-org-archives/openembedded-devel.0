Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1829.1798798106969772426
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 01 Jan 2027 02:08:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=UypxBeiJ;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso16529205eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 01 Jan 2027 02:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798798106; x=1799402906; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hRenxPl+ec6H2vso8WVp2Hfs/gKUvhxmaOuY+dbYocE=;
        b=UypxBeiJXv6dvtv2JX0i8rlZ675NX9WCvdzCkB1R4pnD8JRuLJ5+xp9jo8Z/CfZNxb
         hU8DoLnBYjnRjA2W2cg0NQ6tAmaBTDxOt/ve1B+RrCvkoderINvThd32267B9dH+Au17
         NvBdsMNbDNjncQ/cjFUIegf6zroXhLMLtpxnpvxStkMFvO39NxdVdyYwbFyMhO9OHyof
         NNpPo/A7pWOEVWJ7WNyj0oV/vuo1Meg9Z0hbjDwWsCENkQmmto5sAuxdMxjsCGI6nBsM
         SPRqpbk+gG/xSIVCX5u822qxsR1nkkA93AatM4kq4pjTAjNO1/Mo4MSgSgnm9GDD5ZHM
         zbdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798798106; x=1799402906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hRenxPl+ec6H2vso8WVp2Hfs/gKUvhxmaOuY+dbYocE=;
        b=trCEPQ2nossEAQ/U+pPOG3N1eSLD8oJ5AAitQmPvax9zOWvVffdfdIPEV0rTkuaash
         xes3IODXGbMpImAaZvgOwRxa4nWtwl2/iZxgK1xzyqN5Qtnks+Sd1dYZV3VEAFxSuwdn
         eeCnCxJp11T35zv0ZCZkMlcfTXt5H3irF6ubgbmsFCYQvQ4TsOu2uBcdvS63f42R/mzk
         VzCJbsU89YL/JPVKihIf1/GCT6QqJtwUzbYoE8bR5jD7X9Gz39eJDSK3RkQyfHJjRcJP
         FULK8coI7ZnZ6xy1AtEJfZlbJ9xWiQlvyr5hNJi8vWGp2gtbXKudZioA8x1lJbnfPYbf
         V5fw==
X-Gm-Message-State: AB4q+uEJTWMMMsSpo+YcjBt4Ov4WqtpJz+QfL8LEwNqG18D9W2aUZ2Y6
	3+ZKzrjp+ieA3O1m1ySF6Dt2OsrHzdCAGqu6veCeYRE48Gz//U916zoUYtGX6LiXvQI=
X-Gm-Gg: AZFdTZciKcn68BxK3VZn1+VA+QKczeyJGVj8Z0kLPI03LPrPTY9EzD+TOy1T08oHcdJ
	eL0ZRzil/E/G9tFmnhswAwVueFqZumd+6Rwpk/AFhA1ybvy5hnvVO1I+kjBFZYQTbzpQhdybarj
	I/NUS7BbGpoWW8eHa3TcFLlF1ycnhG+2g+tOu82yOIU1yjnMkg5xcesusq3PjkmEibSAvuV4KFO
	cfeFCnb6cqB+JBRQnfEknUNI01ioKMZdO1f27jjOuoEZciR0Au9GuKbam3ZODV+xpvQWksX31X3
	oAHvypjYUPpAGm9MrTvxG/reTOO2XO6XZqgoUG8GXMCYquYw3gYgBH6JzJ3fuGzqQ9afM2mH2Oj
	WQw2jt6uu2PHRkoDdEAoDyQM4R0cUaUqlEkK/cMitH1WvLp1peYxJAGmAD0Dnu/sWcFCTPBjGYE
	8lc0SUod0n3mx6eQ5DqmOAfUCNMVb+sUiO2JVOaMfgv0RIVgyUgPmCzbwWYpAPWiciSBZZpWh7g
	eb0AjaEOuzqCAq/v3pH2P+cFTZXjoXepWKioLJFOeOztJjR6Q8g94qu0y47EEgCzoL63iJje/Aa
	W4mBFwxggPFro3JKAQSKhx9emDdkfy9Kn+Jr2Apc6xKNmSSmlV87bbl1pWg1um99DBupQN7jHbY
	zUJ8inNrWkuHRQsin5CwxYOwLBP6VTub6kUhNKbJrAAEZx4yZOO8kI+BABuKgKsacw3TRNX+v7c
	qoUI4y5QYBBSGoGC2SFdLzcE9uvvY4RUkw4l4c1umLRjSz9hhl/thZm1ovJ3LyCTLc6RwA67MMw
	zfFJiteh9+V/3hXHdX/xTdfnz08+J9W/I3ZRJ7khV5JP9Y6xzMd3lAk4MS7M5aQOvjouKkgN4DK
	Z+ZFk2qqQpPpL9PlwRIobax9RnGKnnrVI8jiQHfp7tIHVtg=
X-Received: by 2002:a05:7300:2d15:b0:389:a95f:28ed with SMTP id 5a478bee46e88-38b18345f18mr48577358eec.11.1798798106319;
        Fri, 01 Jan 2027 02:08:26 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm77892916eec.20.2027.01.01.02.08.25
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 02:08:25 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 4/4] kernel-selftest: Skip more tests the running kernel can't support
Date: Fri,  1 Jan 2027 02:08:19 -0800
Message-ID: <20270101100819.699076-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101100819.699076-1-khem.raj@oss.qualcomm.com>
References: <20270101100819.699076-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 01 Jan 2027 10:08:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135255
Content-Type: text/plain; charset="utf-8"

The landlock tests need SECURITY_LANDLOCK, and not only AUDIT, and
msgque, gpio-mockup.sh and the syscall user dispatch tests fail instead
of skipping when the kernel lacks CHECKPOINT_RESTORE, GPIO_MOCKUP or
SYSCALL_USER_DISPATCH. The last one is not available on arm64 at all.

Seen on arm64 with the linux-qcom-next kernel.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../kernel-selftest/kernel-selftest/run-ptest | 21 ++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/run-ptest b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/run-ptest
index b64d003ba1..7e752f8c82 100755
--- a/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/run-ptest
+++ b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/run-ptest
@@ -39,11 +39,19 @@ fi
 # need (the options are in each collection's "config" file). Skip a test when
 # the running kernel has any of its options neither built in nor as a module.
 NEEDS_CONFIG="
-landlock:audit_test AUDIT
-landlock:fs_test AUDIT
-landlock:net_test AUDIT
-landlock:ptrace_test AUDIT
-landlock:scoped_abstract_unix_test AUDIT
+gpio:gpio-mockup.sh GPIO_MOCKUP
+ipc:msgque CHECKPOINT_RESTORE
+landlock:audit_test SECURITY_LANDLOCK AUDIT
+landlock:base_test SECURITY_LANDLOCK
+landlock:cap_test SECURITY_LANDLOCK
+landlock:fs_test SECURITY_LANDLOCK AUDIT
+landlock:net_test SECURITY_LANDLOCK AUDIT
+landlock:ns_test SECURITY_LANDLOCK
+landlock:ptrace_test SECURITY_LANDLOCK AUDIT
+landlock:scoped_abstract_unix_test SECURITY_LANDLOCK AUDIT
+landlock:scoped_signal_test SECURITY_LANDLOCK
+landlock:scoped_test SECURITY_LANDLOCK
+landlock:tsync_test SECURITY_LANDLOCK
 net:bridge_vlan_dump.sh BRIDGE_VLAN_FILTERING
 net:busy_poll_test.sh NETDEVSIM
 net:cmsg_so_mark.sh IPV6_MULTIPLE_TABLES
@@ -83,6 +91,9 @@ net:udpgro_frglist.sh NET_CLS_BPF
 net:vlan_bridge_binding.sh BRIDGE_VLAN_FILTERING
 net:vrf-xfrm-tests.sh NET_VRF XFRM_INTERFACE
 net:vrf_route_leaking.sh NET_VRF
+ptrace:get_set_sud SYSCALL_USER_DISPATCH
+syscall_user_dispatch:sud_benchmark SYSCALL_USER_DISPATCH
+syscall_user_dispatch:sud_test SYSCALL_USER_DISPATCH
 "
 if [ -r /proc/config.gz ]; then
     KCONFIG=$(zcat /proc/config.gz)
