Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2596.1796091102677988866
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:11:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=PK80MSHq;
 spf=pass (domain: konsulko.com, ip: 209.85.215.175, mailfrom: tim.orling@konsulko.com)
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cd69954c755so8031776a12.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:11:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796091102; x=1796695902; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hagrj/nEg9KTbLGMJ+XMZFQDhzj+bHEneQDUBAeVGrk=;
        b=PK80MSHqnB9z/9bYFwHu+js2dJjfdI9acmqylGpREfhzNMvn5dWWaH3kqyM2qaqmYC
         JqkdsfBA2qBDuUILGzFDfYOjIlVUaLYA20ZQtkg9HWz6G42Msqo/X7Ba+DXUM4nC5BTq
         IVO5VSJKxTSm6e6B6mc00wNySfsILF+9usf0Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796091102; x=1796695902;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hagrj/nEg9KTbLGMJ+XMZFQDhzj+bHEneQDUBAeVGrk=;
        b=pmv9AC7I5YOcNLHnlSfjq84Wv3CXXmPPBpCgh2V2kLr8qtsy4f3kasdsN2ddyJLsqB
         K46bEZT/chfBX0xnM005l/YU9XJ9OjMAKBpGKGvYeR3xIyo7nmiNtJBc8w4VwzIj2VDi
         XP3Hcv+nAlPIYE4zbdLVJlJIDTC0EAzgFa8plSJmmAfNaUx1nGIyrf3UqnKoxjEAQ975
         e+C4X765BixcBT+pIlz0Jr5xcmcpv8smPdRMSloZWe1PR7uFCEqz3gZhT2zEpxGvS3Cs
         DLe7/kMf9otchEIyun/k6ZAF5OfzvxGzqHucBOjZtdvogo3+wkNEU7C/8kcoCaeptwf9
         vjEA==
X-Gm-Message-State: APuU4Z+/Y435eH5GfrEvP7oZwaousTz2abBFLSXbLDElX4nA5Os4CsUa
	Jsqj76FS95iLTLY68WKr08Ic1uc/ma6l1/l1BKj8X9fwVAe/7HQAsc/NPR5aIG2x2djFlYf19hQ
	shJ9P
X-Gm-Gg: AZFdTZcUgcA63VfHYJZqQoBn+8ZGlL7R4z0D+11gfg/DxlHj5WO3e0AyRnt7+m3JVN9
	hs8+T9Qj1tiV43g8TVScpuHH93gD/W7NgYgi72SvkbpeX+FzKL6jAQPZH2U7XUbW8NoTW0fMEYB
	9LUMcKjHIW4QcBU8iZEsk202to9CwVFV9fA41+Sir2LyrXBtZrxuVvnyzbYQj+CwVmWqvHkkYUb
	ahpF+JkCPPCoEhCAvQ7RooryOw8FgPArgVbFXSMABaaPmiIGMzkFQFnv1xDBa0unW3fwnUHqOYY
	IVuJo6xIEuLTlTwfpwKmoamGxajYO0XzvKaB+rYFwxvlbHdyAncdjpQ2MZHc9G+6u4Sqx+6gdqu
	b+2UW9gls5srcmSprFBehD0JOwoItCoIGcG9jmLBgdcBY6WD9RD6xLyn0Bfl4tKE6OCpMrLjH1f
	2ty8STBaglToZ2yzDamDihvinKqjMjlXdgYssz3p6f1d2glWmC5kpiMLD00L+lf4SEfGa84gJJF
	PRULqBOe5RLwpvVloqtj7jBbOtn8M1QHks8thtSa8SYH0gAmmjFcTb4FURhw9dnWc3cFaQ7uDJB
	5LX1jhYP9lHdGI5GAtatoLK7KJVy7505lJfFHiZCiVJI82UUxbI9FOEBvXd0W6sOBHuFwrG7mcY
	LCN6UFDAFbVQL5rfja50TR40SSYfBHa9tTlyMM56l2obSJ6aP
X-Received: by 2002:a17:90b:3d8d:b0:3b3:b704:118c with SMTP id 98e67ed59e1d1-3b41cb4f321mr33003750a91.65.1796091101995;
        Mon, 30 Nov 2026 18:11:41 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdea2aed207sm12556789a12.11.2026.11.30.18.11.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:11:41 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-oe][meta-perl][PATCH 0/5] perl recipes: fix modules that fail to load
Date: Mon, 30 Nov 2026 18:11:11 -0800
Message-ID: <20261201021139.2312947-1-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:11:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133646
Content-Type: text/plain; charset="utf-8"

These Perl modules fail to load on target even with all their RDEPENDS
installed, or their ptest fails:

- Curses: Curses.so is not linked against ncurses.
- Chipcard::PCSC: libpcsclite.so.1 is loaded with dlopen(), so nothing
  installs pcsc-lite-lib.
- Authen::SASL::Perl and Env: Tie::Handle and Tie::Array are missing
  from RDEPENDS.
- libunix-statgrab: the ptest misses Test::More, and t/00-load needs
  -T on the perl command line. With both fixed it passes, so move it
  to PTESTS_FAST_META_PERL.

This series applies on top of "[PATCH v2 00/26] perl recipes: add
missing base, DynaLoader and other perl-module RDEPENDS", which touches
the same libcurses-perl and libpcsc-perl recipes.

Tested on qemux86-64: the modules load in a core-image-minimal without
perl-modules, and the libauthen-sasl-perl (15 pass, 2 skip) and
libunix-statgrab (3 pass, 1 skip) ptests pass.

AI-Generated: Uses Claude Code (Claude Opus 5.5)

Tim Orling (5):
  libcurses-perl: link Curses.so against ncurses
  libpcsc-perl: add pcsc-lite-lib to RDEPENDS
  libauthen-sasl-perl: add perl-module-tie-handle to RDEPENDS
  libenv-perl: add perl-module-tie-array to RDEPENDS
  libunix-statgrab: fix ptest

 meta-oe/recipes-devtools/perl/libpcsc-perl_1.4.15.bb     | 3 ++-
 meta-perl/conf/include/ptest-packagelists-meta-perl.inc  | 2 +-
 .../recipes-perl/libauthen/libauthen-sasl-perl_2.2100.bb | 2 +-
 meta-perl/recipes-perl/libcurses/libcurses-perl_1.46.bb  | 9 ++++++++-
 meta-perl/recipes-perl/libenv/libenv-perl_1.04.bb        | 2 ++
 .../recipes-perl/libstatgrab/libunix-statgrab_0.112.bb   | 7 +++++++
 6 files changed, 21 insertions(+), 4 deletions(-)

-- 
2.47.3

