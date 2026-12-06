Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.703.1796582660859299142
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 06 Dec 2026 10:44:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=txFB7EUj;
 spf=pass (domain: gmail.com, ip: 209.85.214.176, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0414c1062so15086855ad.2
        for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 10:44:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796582660; x=1797187460; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zgmc8UNkdRImtyEt7Yo0hVz7DjsicismIkf2PmqoTPs=;
        b=txFB7EUjxGV+XVlOojzU6sTH6hvovbef489VjBdbM3PT7G5zUGihHSvaSB1jXJn5Ng
         c8LB+zRTFOLL9fEbdIowipJo76XN0212RWGYn5gOweabSC3HrTmwLC8OSFAHpAXQeEfY
         b4qWk1rDxaPaMMqMlGI5tptTWtFrZje84V17oI2Rrwha6Jth07lngv+DkXfTB4Zvmir7
         PSPvVprV5ZJgm5C+SQz7YdpGrpn/H8QilGSJN19YPjWsTvYwXGR7K8NDGkDuLcf5k1qV
         C4BJKJkE0Pf5Is3Letopgk4MUNJmvQ9DYRFYesQ+9gqfnbwgAu4uDMUzADGTi/kqx6iZ
         Qzkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796582660; x=1797187460;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zgmc8UNkdRImtyEt7Yo0hVz7DjsicismIkf2PmqoTPs=;
        b=uJlSTVrBkEnXpDK85VJmof9A4EmaxFyF6BFRc/G0nEusMBMzHDEpnAAYMgt/6A30i2
         zz1MHyK9lSgA3mmpThocT2qpcVq92v/gTHtje33pP02hDGgqW18IYwbZts01N7ispBLQ
         aW4GvX8OwOBh6EWBAhADXpXxVKBYwY6yjXi3UWAxsQUaNF/k1hEYf0GDB1YijMX5ja1j
         a6TRvc++jyjWwJzcxNM+ZuLYWCFk2QXbVvJl0cqDAn9McDEFkOMxIwii0Afjuz9n2ON3
         pJq6k8FmIF6is+xRM6Z8MiwdrELdIpRQ0TvOcIZNhFx5xtoLV1PMa615R42Qw/XDnztt
         6YaQ==
X-Gm-Message-State: AB4q+uE5ChuYol7s1q/mG56HNWEpD56CUPJ+cDYPti4EXlXMZTmvXTQT
	7GGikl1uuZUy92CdqI23qsG8g7OJhZto8rVgAJv1KLdPZ8dYTEXB1OK4k/uSIiFU
X-Gm-Gg: AZFdTZcmiuwLrSb23nlGjfhi7z7YW+rx/HQ7uJ7EWJU6tDobBMx8bVZdkF7jGfaUNLe
	/U9cn/DBnsHbnT7xb0lvnnUhWAnHGkWioOngP9in86LkfHg4jbtHGwQ741N+zOJWNCmLS3fqbOj
	flMq4c3syV4X0MUmxAwbOIfATif3n4FoZesdRt+vnwr2s5PurjIVJ4m5rvAZVRLw7kqguPq7mdA
	V84nM6wPfttoKYHJyQ9ecG0xKsHlJS/CXMuCOlHSt2pkCrC9ce9JWi2hnnYfQ7zBlsyDQvTFvQz
	o8+qQg9vhPLHWx/G08g7bwhCsZG4VKtvyBEu9PtsosdtAMW9FnPn/+XWBBX+35csrniegEj5Wba
	wH5dNIXu3Vq4WIHB8ontxDs/FmaZDa5bgeGZLGDBNuM7HvEqaGPas7x3ZallYty0VNA83gBlGvk
	caX6pVTVdrgXARhn2U8JEaOCO2da7kU0MA+uv1PYYPwXF27azhGo2jl4ilx8WtM54otokyDGsOQ
	WifqJHbA0F4XbVAICIYd7A9lXPR8meMAJfK5MWlXUSwGVLwh3XK4jKYneLLrznb96m1tqLaWLmQ
	hSFmv/pNaPe76JCqw2PjTPe3BkKecfBvUzNdw7SwQqUzTqBZ17JHxQ4LSqB5kICpsreKiELMMwM
	1RP+B2AVA
X-Received: by 2002:a17:902:f688:b0:2ef:e5a3:e5c2 with SMTP id d9443c01a7336-2f1b9d1b135mr78920015ad.0.1796582660216;
        Sun, 06 Dec 2026 10:44:20 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c626sm36011495ad.35.2026.12.06.10.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:44:19 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH 0/8] PostgreSQL extensions with ptest
Date: Sun,  6 Dec 2026 18:44:10 +0000
Message-ID: <20261206184418.7-1-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 18:44:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134152
Content-Type: text/plain; charset="utf-8"

Eight more PostgreSQL extensions built with PGXS, each running its own
regression tests as ptest through ptest-pgxs. A few of them rely on the
class changes merged this week.

Tested on qemux86-64 against PostgreSQL 19.0, and every ptest passes.

Babanpreet Singh (8):
  hypopg: add recipe
  pg-hint-plan: add recipe
  ip4r: add recipe
  pg-ivm: add recipe
  pg-wait-sampling: add recipe
  postgresql-hll: add recipe
  plpgsql-check: add recipe
  pg-repack: add recipe

 .../include/ptest-packagelists-meta-oe.inc    |  8 +++++
 meta-oe/recipes-dbs/hypopg/hypopg_1.4.5.bb    | 13 ++++++++
 meta-oe/recipes-dbs/ip4r/ip4r_2.4.3.bb        | 13 ++++++++
 .../pg-hint-plan/pg-hint-plan_1.9.0.bb        | 23 ++++++++++++++
 meta-oe/recipes-dbs/pg-ivm/pg-ivm_1.17.bb     | 15 +++++++++
 .../pg-repack/create-tablespaces.out          |  5 +++
 .../pg-repack/create-tablespaces.sql          |  5 +++
 .../recipes-dbs/pg-repack/pg-repack_git.bb    | 31 +++++++++++++++++++
 .../pg-wait-sampling_1.1.11.bb                | 14 +++++++++
 .../plpgsql-check/plpgsql-check_2.11.3.bb     | 14 +++++++++
 .../postgresql-hll/postgresql-hll_2.21.bb     | 17 ++++++++++
 11 files changed, 158 insertions(+)
 create mode 100644 meta-oe/recipes-dbs/hypopg/hypopg_1.4.5.bb
 create mode 100644 meta-oe/recipes-dbs/ip4r/ip4r_2.4.3.bb
 create mode 100644 meta-oe/recipes-dbs/pg-hint-plan/pg-hint-plan_1.9.0.bb
 create mode 100644 meta-oe/recipes-dbs/pg-ivm/pg-ivm_1.17.bb
 create mode 100644 meta-oe/recipes-dbs/pg-repack/pg-repack/create-tablespaces.out
 create mode 100644 meta-oe/recipes-dbs/pg-repack/pg-repack/create-tablespaces.sql
 create mode 100644 meta-oe/recipes-dbs/pg-repack/pg-repack_git.bb
 create mode 100644 meta-oe/recipes-dbs/pg-wait-sampling/pg-wait-sampling_1.1.11.bb
 create mode 100644 meta-oe/recipes-dbs/plpgsql-check/plpgsql-check_2.11.3.bb
 create mode 100644 meta-oe/recipes-dbs/postgresql-hll/postgresql-hll_2.21.bb

-- 
2.43.0

