Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.30119.1798694629622268088
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 30 Dec 2026 21:23:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=so/jTFJz;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38abd922fc3so12327142eec.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 21:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798694629; x=1799299429; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=irYFku7dApjdgRogjDoZE3UUkXUfvCnUxuCa8hRZFWo=;
        b=so/jTFJzCrVYFQJbIJiC/ukz9WdfT/3uu6eEuEsyAjn4A0Rn3A8BvfWm8wlkFWyhts
         55Z7TDDfXbZBMFfMwwc+0EdngBZxVHfEc0jvD48aRyTopzVPzKJGls9lpe8sdumatFWH
         cMVFiF9WxzgZG79bGscd6Z20s85hI6meuwfu9p14o3A+6WsBd3Jjq7hG5F0daSAhbKAN
         4Mqnh27ZBIuqn/OVjJ/7cDqoQvUiQMAU0UH7whqg8LUR0kJvdk7swdTAAnYf9NN+rYcL
         OyWw0LT0TQPYCOiGmuVt+fLFXUspAuYvx7jiXRuN4z5SVrk15yk645TgAb1LLjlidq9S
         R7pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798694629; x=1799299429;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=irYFku7dApjdgRogjDoZE3UUkXUfvCnUxuCa8hRZFWo=;
        b=F552+wHtbHXh+f9GVcPfyB5NxcVYlWlqnOCWNF4L6sDZDEOIhfjhegrundL5WspNhZ
         aShjFyrdDIGkjQlzvhxJIHtPoonoS5QLfRWpLC/3UF3YbOmov1V9gFvkqYmN+M6hJrpz
         WVqDIAnkLYY/TzDnR+01BMLncfVZODPh3VfDXtaMHOnkYQ6xjlPYzuU+arJyo3pW7z8A
         NeesZDirQY1j5awjK9/Qk1l9Ut7luSN9h2om7nwo/g9EJcaAiKUwsYMnlb4/i8mc1Bkj
         0xKyHLjDshp5MG0WXaMrgjqPZmcBFzQ7xAWxiev3edt//YmBjJV2uG0W04LsNIew0IoJ
         6mmQ==
X-Gm-Message-State: AB4q+uEVGXP63N9qQlwv7PnR2xvIEGUHR7Av7ev3VFaD6pX2Gn8UiLy8
	0RGOMS5OhvIh3E7DBrPpu5n7SAi+N7RfWOd8K6PTZhnaidNMOMC8cg/5wYmeKNfhfPQ=
X-Gm-Gg: AZFdTZfg6efJO+Zq5mYM0Ap7AK7qgQoJRJOLuEtHoEgOokf4C600iLxucdbjkQupc5x
	Mev95Q0Ha5q1PZGAD7whHMX8cy6SisRyzlGfbL3pH5D2ayLni+GZhi/TMuYUetD6R/LdJWKK6dh
	xGvSfuOqRftUNoeKDkGB3ZqfbY78COvpXGeUEa+IQo0lE1i/LdphyRnGVxSNm1LDTnwsi78SnOh
	Np8O9dGCpC2yuAUtQSp1woENSJ6sichOCYKtYs9vbfzv4RPxgb6ku252C6HwVc9Idz/qk5FNi4i
	8Ib+obm4lQ/l7LAWMEeEH5es+FyHjmoVZnAzaKk/gkGZdgAt+2/Lx22aAh+e/vuoZyCfGvDmRtR
	Oy8NOQXl8rHJ3SXqQtPK2Dm8qR0Rdode/edxmDvpRjxdIstf2osUnWFrahNf5WLFpn03Kbji5rX
	k1jbeB3k9dfRKuvD7OzLt7/XNwYPc4kfq+0Y//N6v/WWOWF3gAx/2Nqi2/i2NF2SnogAegU3PQ9
	FNoZB0JuuCth7IRg2qKD4EF+Ay0Zfe4IFWwQoRXP1S0ogOFDSa0hUAiw3BXXGwhU0NzYtU9k0Gf
	tgOJ1XRzMamKcb3SLU3qkWbiFsd3eByfxHL84gv2wtMaEKD34TjibVOOGXYduS+Q+StmaCt5zFs
	UDiyVI2hXzx7CIPBti70ZNB2YiMeH6x0Zf4jvW7hXY/zxWCS9njhs4eye+9Vjmdi7QrSR+b84S0
	Z8OsBreKKvoAYugPxStfOmrKk0tz8zXas4ryhbtU9K0e70X2xizQ5wZXt188NI/YiLL1z3GQht5
	uNjkiB3RMVL1m1x5kQKWzY3Y0Uk6EPglk6z8GdgNBB0C18rcqQ6Ilmp97AjQrBVdm95jp0kBsrh
	P/lkzOpz3zatHz7u2q7In58FTfoRGiqREiXLWg+uJ8LsGIU=
X-Received: by 2002:a05:7300:dc11:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-38b181e7552mr39457470eec.3.1798694628691;
        Wed, 30 Dec 2026 21:23:48 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm66857791eec.27.2026.12.30.21.23.47
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:23:48 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 0/2] libgpiod test patches and grpc 1.86.1
Date: Wed, 30 Dec 2026 21:23:44 -0800
Message-ID: <20261231052346.1581252-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 05:23:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135187
Content-Type: text/plain; charset="utf-8"

Update the libgpiod test patches to what was merged or sent upstream, and
upgrade grpc.

gRPC now has its own default list of TLS signature algorithms. Ed25519,
Ed448 and ECDSA P-521 certificates are not in it and no longer work by
default. python3-grpcio 1.86.1, which is already in the layer, does the
same.

Built for qemux86-64, qemuarm64 and qemuriscv64 with glibc and musl. The
libgpiod ptest passes on qemux86-64 and qemuarm64 with both.

Khem Raj (2):
  libgpiod: Refresh the edge-event test patches
  grpc: Upgrade 1.86.0 -> 1.86.1

 .../grpc/{grpc_1.86.0.bb => grpc_1.86.1.bb}   |  2 +-
 ...s-wait-for-each-event-in-the-gpiocli.patch |  2 +-
 ...-don-t-depend-on-event-order-in-the-.patch |  9 +++--
 ...-wait-for-all-events-in-the-index-ou.patch | 39 +++++++++----------
 ...-wait-for-the-rising-event-before-th.patch | 13 ++++---
 ...ts-don-t-expect-all-edge-events-in-o.patch |  7 ++--
 6 files changed, 38 insertions(+), 34 deletions(-)
 rename meta-oe/recipes-devtools/grpc/{grpc_1.86.0.bb => grpc_1.86.1.bb} (98%)

