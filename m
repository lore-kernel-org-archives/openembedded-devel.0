Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3827.1796794224189414821
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 08 Dec 2026 21:30:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=i/9VPOsm;
 spf=pass (domain: gmail.com, ip: 209.85.215.174, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cde4b4e936fso884885a12.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 21:30:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796794223; x=1797399023; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qSe9yRWNaSzcWOrIBtKyGin3+XTktWUu9pLo3baO5/E=;
        b=i/9VPOsmAYgsFSk5bd71TXaDjDBP70QUO14DzgPJP0dRJ5Ko/WNpU5EUY406MZJRQZ
         BH7v8Uoy4/fvHPx1YJepXGT2L7f9wW9EitECuAHTW8nJ1OIv/YIn8IXbIyWRpV9HW6W4
         Kgy5uFtiIm3/pgBrGBBFEgi46lsQmrAp8ezzuMUOrQV18uq6fU4MQh7TAQ2W00vGjVaS
         RpipZrMLFBshSGV7/CUGHcjawKnlLXQABzZm5Y1cQjHR30sh2hafg3axUYR4B7lzW2u8
         oY8e+RXXNsrLOsYOmqcLUVITzQaATlKH1ztmKYSv4dL69y7qyg0bVoYI2qVnp7rcjpjH
         eAuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796794223; x=1797399023;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qSe9yRWNaSzcWOrIBtKyGin3+XTktWUu9pLo3baO5/E=;
        b=d35UzYoGuf/a9N2mVwsBWD/rX2wcMQQOUMab5i794jdl86CrZr7kG/4yG7MG44QKc7
         LE/0DEikP3n7FzP+aeC+JDNWz29A2oA7GtmVdP2KarNRtJxVwgNIpIP6m0Vj8r8XJwjx
         B5MHhyRGz09KdN7iWx1N4dTjVf3FYmLS4t7aPPIwUGpH3LzLL0tB7N6wlJzhyALKqw69
         OO2PX78W1nIt8cz6R0keZ03c4DcXr/6X5SkzxSawGIXMBMrq+ZY284CMC9m+NtYZAmMg
         ouYrTWfKQmnWSrZ3M4yDRANetQOAo1d3jJw6zqz6xanv4oUIK6TaTmGy1jVKkUtY0Fg1
         D+0g==
X-Gm-Message-State: APuU4Z8XwBkKL/dG51NxkMkR93hIkupQzpeQ1+zplCU1QO8EjQ67oldd
	mty9F6w2/F0VUxGNt4y5mAv5jtbEaAsWzFpZfyFvzxVSXpxonOUk9D8FLU37N0WL
X-Gm-Gg: AZFdTZeMB2VkHNE3JerCU9wAw5Ip2MlNxIJlEDCLacseRpnkru3XjAN7U/eh7K9JIVg
	sWPwjwMBanBHbxiO71uKyEiVAAzDKAwA33T9FDzVmMfc7Fuybp55nH0ov23PwZANj+2KB+jiWQg
	iDq+icofzezsnkPITAx29+JhCr85Aj5ZgRZmb7d5xVy+uUxZUlTl9pK56gj5nahQdMswOcwSgyz
	BhTBvJnj0xBoaJVSibT+niF+AOIVk95eCwahsd0QJSDLRjT1iWIjekenSXKX2oX4nT9lT0CL9BC
	AkNyMDrcJuKGy6RVnNrL0se5gR6Ojyk6KAqhyPNb/x26+W1Sp65+N/j6npeww7DNwyg42tzLI8A
	H1GFE2vxmZ4Qp1Owlei8hlTcspx/mb3Jfn7cWrX9u7aP/5lBp2fZx8hIg7f8nGR0lFJ+4zAzOma
	KBYaIUzVKahBHTcGAPpD62sdXwzWxhnowjNwpKCS4pzH9nxxxMrYvYo5mK/+CDGX9WoLzqOJJ2B
	F4F7Tb1vj/nFnM/hSXIcFeJSAU/xQRLHzHz+3OHNSkH0dOBF3lDAtHl2hzGg5csOPpw0TkSdlJc
	FSr6B6YRpgyus0OZBnu0Un2byXT6QbTEjBIS0t3ggECsE4t/Q8iFwp8TuVikzRw=
X-Received: by 2002:a05:6372:4592:b0:3fa:2f3c:b00c with SMTP id adf61e73a8af0-41ac544f877mr4570105637.24.1796794223502;
        Tue, 08 Dec 2026 21:30:23 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474d865sm687521a12.24.2026.12.08.21.30.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:30:22 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH v2 0/8] PostgreSQL extensions with ptest
Date: Wed,  9 Dec 2026 05:30:13 +0000
Message-ID: <20261209053022.7-1-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 05:30:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134236
Content-Type: text/plain; charset="utf-8"

Eight more PostgreSQL extensions built with PGXS, each running its own
regression tests as ptest through ptest-pgxs.

Tested on qemux86-64 against PostgreSQL 19.0, with glibc and with musl,
and every ptest passes. I have not tried qemuarm64.

Babanpreet Singh (8):
  hypopg: add recipe
  pg-hint-plan: add recipe
  ip4r: add recipe
  pg-ivm: add recipe
  pg-wait-sampling: add recipe
  postgresql-hll: add recipe
  plpgsql-check: add recipe
  pg-repack: add recipe

 .../include/ptest-packagelists-meta-oe.inc    |    8 +
 meta-oe/recipes-dbs/hypopg/hypopg_1.4.5.bb    |   13 +
 meta-oe/recipes-dbs/ip4r/ip4r_2.4.3.bb        |   13 +
 .../pg-hint-plan/pg-hint-plan_1.9.0.bb        |   23 +
 meta-oe/recipes-dbs/pg-ivm/pg-ivm_1.17.bb     |   15 +
 .../pg-repack/create-tablespaces.out          |    5 +
 .../pg-repack/create-tablespaces.sql          |    5 +
 .../recipes-dbs/pg-repack/pg-repack_git.bb    |   31 +
 .../pg-wait-sampling_1.1.11.bb                |   14 +
 ...alternative-expected-output-for-musl.patch | 1071 +++++++++++++++++
 .../plpgsql-check/plpgsql-check_2.11.3.bb     |   16 +
 .../postgresql-hll/postgresql-hll_2.21.bb     |   17 +
 12 files changed, 1231 insertions(+)
 create mode 100644 meta-oe/recipes-dbs/hypopg/hypopg_1.4.5.bb
 create mode 100644 meta-oe/recipes-dbs/ip4r/ip4r_2.4.3.bb
 create mode 100644 meta-oe/recipes-dbs/pg-hint-plan/pg-hint-plan_1.9.0.bb
 create mode 100644 meta-oe/recipes-dbs/pg-ivm/pg-ivm_1.17.bb
 create mode 100644 meta-oe/recipes-dbs/pg-repack/pg-repack/create-tablespaces.out
 create mode 100644 meta-oe/recipes-dbs/pg-repack/pg-repack/create-tablespaces.sql
 create mode 100644 meta-oe/recipes-dbs/pg-repack/pg-repack_git.bb
 create mode 100644 meta-oe/recipes-dbs/pg-wait-sampling/pg-wait-sampling_1.1.11.bb
 create mode 100644 meta-oe/recipes-dbs/plpgsql-check/plpgsql-check/0001-add-alternative-expected-output-for-musl.patch
 create mode 100644 meta-oe/recipes-dbs/plpgsql-check/plpgsql-check_2.11.3.bb
 create mode 100644 meta-oe/recipes-dbs/postgresql-hll/postgresql-hll_2.21.bb

-- 
2.43.0

