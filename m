Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.20875.1796156222192243071
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 12:17:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=hK1cfp7u;
 spf=pass (domain: gmail.com, ip: 209.85.210.182, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8a07078200fso6462361b3a.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 12:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796156221; x=1796761021; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n8RYBZF1Z3+r1TGaZ7LHrdS9yo6smAJf9x7ZRomUpuU=;
        b=hK1cfp7umakg0RTvq7PFHC61Ax7HlAX3LomFFi7J6gy7bV7ztcsp1Yv9onxgSURkcx
         aV36KRMwo04TA9ikt4HvicXgvtlnLWqP07gDL9MzqdDcgKyhrRFhzpJl//7jHv6cJIRX
         VT0W8GTmjzoA7UYGivh7T+xU48ZSsmyMv09kksT70XgloqYF9/t2zeadajQIxIuYF5jM
         nF6gI/8HuMaiVagTqPWieppp6Wz6J9Vn+V9yaEN4VGfc/0w+W9bbdBaJKqNG8JMZdo2+
         3j1IHyD6Qf8X/05kHp99L+AXELKTd1klpASU+71cB414xB4YjGDLWxWR4YUX32TwKgvo
         wkzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156221; x=1796761021;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n8RYBZF1Z3+r1TGaZ7LHrdS9yo6smAJf9x7ZRomUpuU=;
        b=JUqsTj2cGqOHjFtTgFUzMK66DEt26tW+pypbfgEsBgVjNmMY1o2DesKmdOMICp0S22
         4DMjAtLTIG/M4UZYrCSOdtnAAyP+UoPzV1YoXQ8iTWrI4lddDajJZeFJzy9xTc4MUpKE
         mUCLXWEBElL1mlFFagD8OWGvyXflKX6AqcNbua/G5sko+GUiyirB45txg29mKtTEoK9l
         3Q6wqtuD0u+0Y5WkgbpC/efNZqWccFHh3K9O7zxdyfClsH59TuqChfeXckFXK7b9BiGz
         9Ao+4kBSf034HWGpe76aZrayVDeTsNDJmiaD0vNuyuUmhsEQOsv5W52gjLEoL3rKDnLK
         SY5g==
X-Gm-Message-State: APuU4Z/RwMUTRknLPQvYNGpJKJnZHuFHSGOrgD23EsAc9YWgQ7L6HUzc
	nCk0krr05AzuJ8+hPZ/kApV7CngRzARVsElRIPzm3JKxr8CtFG0uAA/eUWNkWFQYyGmwJg==
X-Gm-Gg: AZFdTZdl2y2eaRksGwAjpdXNEPtPAcQhxuC4ZbUkIyFBy7W5nhdap5FCp4NqwA4wT/j
	zTlKz9PZL0NUHv1V/T8uKa+InJZGxjgD7gPQ1TQSIzGE7M2cAKeeKoepgpMkUIOAgt/7ktbZHUm
	0RXsZ91TSOULOWjzH8cBOrkRS9UNq3ldnSfKZK7PkgHmVH4T/6/IXzlBe8GZB0fceXGHJTcFbHF
	290ZIAvVNVXQc4W27eQ8nAntIT5hfsuKMdOhyIf8Gjrl0bsUErMDB5z9Erzeoq36BbTsfsO5t+b
	EtNirdJcD3UY6c0t1nNydgNxlnrbRntLcJcHV9cljISU8Rad8RteEFuYzvHvrg1XoSkY9wlmSEQ
	GybMDWYCVgLhATTqtISln31kIM78CG6RIQcz7pbqks8TaSRRxsgunifHPf2G6X5yL93wGV10Mr9
	MaG8QRMQFEir2puE5ihqxRzM6Kx2E8chTHXiflitBAz742OsT5Pr1qMuPtHOK655SyZUdzd9BIH
	+GbQ8Q1W3VnyMgaTC47yA1dQ8Fn6gLwJBRhca1JoOHzdSgh20E8+1YaNNFPRRukeidrVF4oh0rM
	OhfnI41TiLH5f8OtwZf/oeJrOwxnzTtKPmJj9NOXFh4vxFlHgWVeZC8V5r08a2k=
X-Received: by 2002:a05:6a00:4189:b0:899:55e9:880b with SMTP id d2e1a72fcca58-8c87bacb423mr37630298b3a.14.1796156221464;
        Tue, 01 Dec 2026 12:17:01 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87334890csm20571597b3a.33.2026.12.01.12.17.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:17:01 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH 0/3] ptest for PGXS extensions
Date: Tue,  1 Dec 2026 20:16:57 +0000
Message-ID: <20261201201700.7-1-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 20:17:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133757
Content-Type: text/plain; charset="utf-8"

Add a class that runs a PostgreSQL extension's own regression tests as
its ptest, and use it for pg-cron. pg_regress moves to its own package
so the ptest does not need postgresql-server-dev.

Tested on qemux86-64 with ptest-runner. pgvector, pgaudit and orafce
will follow once their recipes are merged.

Babanpreet Singh (3):
  postgresql: package pg_regress in postgresql-regress
  ptest-pgxs.bbclass: add class for PGXS extension tests
  pg-cron: add ptest support

 meta-oe/classes/ptest-pgxs.bbclass            | 97 +++++++++++++++++++
 .../include/ptest-packagelists-meta-oe.inc    |  1 +
 meta-oe/recipes-dbs/pg-cron/pg-cron_1.6.8.bb  |  4 +-
 meta-oe/recipes-dbs/postgresql/postgresql.inc |  4 +-
 4 files changed, 104 insertions(+), 2 deletions(-)
 create mode 100644 meta-oe/classes/ptest-pgxs.bbclass

-- 
2.43.0

