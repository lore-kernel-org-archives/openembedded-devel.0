Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.26680.1796174759294508919
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 17:25:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=yQNvt45V;
 spf=pass (domain: gmail.com, ip: 209.85.216.42, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b439e37813so6641267a91.3
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 17:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796174759; x=1796779559; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/81wBREcR7qFySRPP4+6sjfqrlQ1VnE6MN+U/r17Vus=;
        b=yQNvt45Vb4JafAlbNVacfNCBKjjXj+/ZtsacAAgyQGemzF6T2BU/tK5s8ySTZ9LgAU
         3tIpdSY5dJDNthL7ZFev9VZUeKbojDQ0413mwoCMbhTDEs3FPsZfFE4gcpJvinBpjhI1
         f7O/HMHfkihmbfSwxFko3Yn+mGojVcC/AlrdXKd3kIgJYmyQ+ZLf/hUuI8rZ7a6KcM9f
         EA3xbGtvoxRRmkNdDe+EAx0+vFHCQdbC7E6PYiHFdx2xtqeKDOHkkoplSiMnKtuL6t0m
         vs821LfV3Uc83oFzXj00nVG5W1idcnZRop4VpBI4xYEbTCg1qYXARbtjEldNnJjBhMdp
         m/ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796174759; x=1796779559;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/81wBREcR7qFySRPP4+6sjfqrlQ1VnE6MN+U/r17Vus=;
        b=w2BO9Zjgnk2x1Uwm0oQ2JAccmyx1/m6aw1gQU1GczUqC4+YON3VIWRQtOwXyYYjjCx
         clc1iohYBL0QhdleVXtXm8p+aVQNVcmdt+fE9C3lCHij1iXbgpW3NbQv5k+w2B0UiQBA
         owRQ8VDNSiNLa3Uifr+YL40Spzh8VqenpC5VQdjkPWlw6oKZ4GpHxy1gyqtwG+LBK97O
         /so9gE+Ntae2xsPioBRHKaCcygMI5y9uiFOwNhGDXYbtmm54HaUvUvbrjN10eq7LeQ7u
         L7rrJD9hu1jcL2bEZ0PNm09IpURl6AOBuRAtblRdbTRlIpPYP7iWsAX+aUx109gTwYKu
         gyMQ==
X-Gm-Message-State: APuU4Z8IIPsvUb71G7ANIklNevedTc3fZmHMaF7FsIPiIvCBkdF8qqlE
	iWJVT5+08bB/xK39xr1ZkL2KTw8AYJgDfUSAq4WBu5+IntEotaS6SS8EucX9R5Y4UUwoVg==
X-Gm-Gg: AZFdTZeyMMzyGHsvD1qFWWb1FOtDvQ6Hpr9tFXH5ZkxRDwnH4+7/zOsZfd18N8JQp0p
	Zqr5HlI4eGrl/3t5neDS/7OtLUr+xyW5nzjD+5EmK5RHYMiv8T5Zwr00L/SBCDUHOWOwhPTpEwr
	Rvr5BgtmcoDDxcACssKs6yd9mzGO8aZoBXrp7W1lScyS+iyYmjTYxPrOiRQ5NWS9AE/P0rbC693
	GVNF7hAXo+4LITb/JXJ0ROrntilMaOtuAv5NC3APrzUVOmWNAuM1XQVa1Lf1VrSJls4nvEJ3xhC
	v7ffQi7LALWomVn91ZHDDuq8N1Fyk8tcw2yus4SwVwOH/frIsbzR9wKSpo7vCbBrcAsbjyuE0+P
	tn9KzjwMXIRleZa1x5aXZkxly04xeN4K2P6QqppJr+5BScA9HkK8tHRWzi57cEhm1tlmvjnIcIS
	NAsoQXgLfQhgCIDYG7lh/OFjgkiUDDkD+HGF2RrbQlGbs6Uw41qBDjvB5LGm7YeR9GyZv6Esy7x
	yoSsHv4/euC0r0C5TwPLpV/+rGAr2FqzjFiOHvr9op2dWT/HUCkSDfy5+Rf0/HQvpNeF6XA2uo8
	BG0y1puITXQ+oFD8vSupWyNpvEIkry948h6b/QDsGVHdrhWJv3imKuAlOC30mZ4=
X-Received: by 2002:a17:90b:2407:b0:3b5:728d:2d20 with SMTP id 98e67ed59e1d1-3b5728d2ed0mr7419485a91.50.1796174758623;
        Tue, 01 Dec 2026 17:25:58 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0a33fsm60875753a91.6.2026.12.01.17.25.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:25:58 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH v2 0/3] ptest for PGXS extensions
Date: Wed,  2 Dec 2026 01:25:54 +0000
Message-ID: <20261202012557.7-1-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 01:26:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133786
Content-Type: text/plain; charset="utf-8"

Run the regression tests of PGXS extensions as ptest, starting with
pg-cron. pg_regress gets its own package for this.

v2 follows Khem's review; per-patch notes are below the ---.

Babanpreet Singh (3):
  postgresql: package pg_regress in postgresql-regress
  ptest-pgxs.bbclass: add class for PGXS extension tests
  pg-cron: add ptest support

 meta-oe/classes/ptest-pgxs.bbclass            | 108 ++++++++++++++++++
 .../include/ptest-packagelists-meta-oe.inc    |   1 +
 meta-oe/recipes-dbs/pg-cron/pg-cron_1.6.8.bb  |   4 +-
 meta-oe/recipes-dbs/postgresql/postgresql.inc |   5 +-
 4 files changed, 116 insertions(+), 2 deletions(-)
 create mode 100644 meta-oe/classes/ptest-pgxs.bbclass

-- 
2.43.0

