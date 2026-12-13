Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.49603.1797142137337692884
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 22:08:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=JPA7oc5c;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38699cf08dfso3343768eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 22:08:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142137; x=1797746937; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=igqz7gAWg1c89Lfzu0xRBZ9i8/q9dLQuH5rx/jM2ex8=;
        b=JPA7oc5clT7JgQjx85aKElY1bcXsZysPYTCw6wuvIZjdffM8wrOjW7ddcHNRc9LMLV
         NmZdG/WT+7ra1+A8/VAgdGRmVEnqcENYBea7ilvVNVZswxeHPU6YuiTHyhkh1Fmr0hOp
         0NCbiXKjkA5DXu5y7nj4RykrOoCp1Lhd+2VD1ClxQGqA/8Rz6oN40/R2+kR1OyFTW9c7
         Lxplz7hqS0TBsHDOsPCsf4QNwfzL3NIGrwdyiMdirKmpFgnj8NXWBQNHBTlmPD8GpZrG
         fPUmG9nfowVahacBtB6qaJmioO0z8TYgFI3EvMA8+nzFo4A7LjKiQVDVIDEbDDyrXAQv
         a7yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142137; x=1797746937;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=igqz7gAWg1c89Lfzu0xRBZ9i8/q9dLQuH5rx/jM2ex8=;
        b=LUou6yZLaTqNu64KJHWAt4yWQwC4k1es9LJCUm67+p7ZxBF9bmoD7pCO2iK6GTGeN0
         79F0f9HcX/pOPCuz5y4vBkkH7BnbKU3c30oODqc04Z7Wl6LTe13bQxxshr/Oo6RsXLQv
         zVoHeXZ1M/uf3UkEFIvX3Nkfy+BjZd4UzUS+fpmjLYttsa6xHCQbELlC1yvdy1X+MS7I
         /fUNvKVR+PXKLA1Wmag3f8BDFcQSO/filhNcJsBvWVlpZhaU1OGqavkAtwomtt0bEI0H
         teuZ8F+1iep8wPijRoWs1K4rdAFglbGmpysRUqYzRXB+BNAAct7SvdAbyt+P45wXgx/o
         rLIQ==
X-Gm-Message-State: AB4q+uEjiM5K/Bkwg46/Tv6/co4DLkpGWlIN6XXabsYeZjEVDNfMEOEv
	OZX1ylUHbvxNQIFYxJR1XJ0S0lNX6Z7SKMzF9tK7mYs94Dw10944I+gvDdwyejIEfZM=
X-Gm-Gg: AZFdTZdzYPKGqFV2UqnyDq5nUwVb07n2H0cyUjerwxZotII6oswXPLBsepgHBe5U5Tf
	04c5XHr9jnrbImB6oDLMJErPlvB6hEo9IWNUbuMD7bQ70uKSBlRk7cQ3cN04EcTzheX8NXOkkdz
	Ag1PVi7d90eYtctOqo2AxTPQhFJTBtuSRrBDvLztWX0h+GJWJcpFbTHRxBJSpds3ph4on7GRuEb
	kZESR7nXDD0C1m+Mk4H5SBCxHV5FeOdFBFCXtjA8XcchGjYtENrelUcb2yLRv69yt8zpALIrrXz
	oODtE9QxZ0ywkz/C3Wc5IB7v/Xzfs1Ox4c/5j6mBEoQC90Tbpj0HmPa5uzuzWGj0MyQtwWTqmqY
	Bvm3/ifSx7842OI7F4lZkAUf8zQRE0FANik/zjRYIavT90YDOwknSZwQwwHgq5XkEccssi/Qfqf
	aZYk2mCX9AQny1CKWAKh88GHjJjt8AXDG9euGTe90Vdk/GSW+c5/lN9Fy91rWO9d6/cZuPo68na
	cm29x/nZKaxwZrL/gqYEy2eEFmvoQ/3Ud437BI9XGXSqWaekgqKmhokhX+j05CizVPJfvpKvONx
	zv0QD9mCTzObhjUZKRgaglrlw2GPM/krxwtp/iFqskzYz0bMnbSg5kztRoWS/JWasrfEcPs7x5z
	jQrJBz4iYe5m2IhWP/8A2dAaTUFdhZwjG6/QveFmtkfBnT9KGK8djKj/1RMGNC6XeGzi4AylFLR
	x3ItwVJ9QP5KLigwBUp9R5UXeYE5pcgZB6tz+iHMQXanf3euuqdK2KdNnPUw5+hjI7okFVfw2XF
	lI7xdLmKNiMhT4s2dGlUr7Uxz0lBqpyCKh/s+wD2/cwKpCiOpVUSa5y6NPJrfIgtoYDmUmVGBb0
	/U75Z9adDjm7+/AFyien0zk8zDNq+5EMYW+UmoEdKeg3PQU=
X-Received: by 2002:a05:7300:f10a:b0:383:f646:9feb with SMTP id 5a478bee46e88-389fc804e0bmr2812693eec.2.1797142136650;
        Sat, 12 Dec 2026 22:08:56 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dcca8sm14402767eec.20.2026.12.12.22.08.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:08:56 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 0/2] meta-oe: libgpiod ptest fix and pocketpy upgrade
Date: Sat, 12 Dec 2026 22:08:53 -0800
Message-ID: <20261213060855.1403042-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 06:09:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134396
Content-Type: text/plain; charset="utf-8"

libgpiod: the core and GLib seqno tests assumed the events for two
lines arrive in order, but the kernel queues each line's event from its
own interrupt thread. The GLib test failed on a loaded qemux86-64 musl
guest. Match the events by offset instead.

pocketpy: upgrade to 2.2.1 and drop the threads.h patch, merged
upstream in this release.

Khem Raj (2):
  libgpiod: Fix racy seqno ptests
  pocketpy: Upgrade 2.2.0 -> 2.2.1

 ...nclude-threads.h-for-c11_thrd__yield.patch |  31 ---
 .../{pocketpy_2.2.0.bb => pocketpy_2.2.1.bb}  |   7 +-
 ...-don-t-depend-on-event-order-in-the-.patch | 217 ++++++++++++++++++
 .../libgpiod/libgpiod_2.3.2.bb                |   1 +
 4 files changed, 221 insertions(+), 35 deletions(-)
 delete mode 100644 meta-oe/recipes-devtools/pocketpy/pocketpy/0001-time-include-threads.h-for-c11_thrd__yield.patch
 rename meta-oe/recipes-devtools/pocketpy/{pocketpy_2.2.0.bb => pocketpy_2.2.1.bb} (87%)
 create mode 100644 meta-oe/recipes-support/libgpiod/libgpiod-2.x/0003-tests-edge-event-don-t-depend-on-event-order-in-the-.patch

