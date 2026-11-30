Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.37446.1796058993520454224
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 09:16:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=KgS0Oanl;
 spf=pass (domain: konsulko.com, ip: 209.85.216.43, mailfrom: tim.orling@konsulko.com)
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so4097071a91.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 09:16:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796058993; x=1796663793; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KanBaWnEjc8ZuhXVt/uy5GOMUAtpieKwXTUfGJAPVls=;
        b=KgS0Oanl+bdXaUPkQnGHhjFN80TzBKfU6FRIWqN0fcKDeHCNlWvUJyVacP8ZbcO0aP
         WQwSISnr7BAAYxj4EU6TXn9x4vDN9gFAkQy/cRS7SpTbTHIhoTgWVWZ9tjVPpI8j0/TD
         sTI21GbMIp3EVkgEQnGFqpj/UxH3c8+a4nLLk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058993; x=1796663793;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KanBaWnEjc8ZuhXVt/uy5GOMUAtpieKwXTUfGJAPVls=;
        b=sa5JpcdPwI2wXiEyLkpYcRIf1giJO1fktfeqiWKfE3fFSxCKAwkGyEf+4WPs2nYcM2
         rryTCSP7bMGp7MXqQSEGEH+XpWmjQ428WfrFgVoWBq0MOD1ORjIw/4EWRMHdDTDVU7Fk
         o6N9ZMaiDq1BULOEiZzLkvzRME/ry6BOdQ3je9xoI/m1mt/VqdVbYgfZx3UT1lIvzWpm
         5Jjj9+k4FhA30JJ3ti0Cn1vs+4u23KJsv6+fFgG7Rc3qCGEQPGasVH7+6EAkIAphCMWA
         kttH4gfdSxsnhADXU6AvNW7lH4Xiz5sp4/LtMDVrW4E3A6/clSLMoUJZxgT/SpOnrZQw
         22jw==
X-Gm-Message-State: APuU4Z/pOdb+b28lo9gzB8mDlxTPyrEaDLB6nzUCJoU/v4xTcnVOysqI
	1MyFlcILmKCAbaGV47jRD9UXdJB6k645Jyc9aRhq5fTZ6kG3D9RKAfoj8qyrJPjpo1mfpwRRlAl
	3yhdP
X-Gm-Gg: AZFdTZfAnG/H2UKJlH1qjnKs2UsZCgaZldJyrhjQIYQNVPtrWTEJFIlrNa3I6dR/h42
	SPlpPKRhqP8bdYuwd3EE/12d2prrkCaRxAhWlt4yqnPe9ClSoY1AnzeatBxm7pP/2vIC0Vej033
	yBN/UEAmdX6H/sR32LzLGzaxjyQ6tJy5V+y9IVCvWpD600VaAW4xNhMtskzh/JhwpIKTJ+VRyTc
	MlsrdFbwD86iLK0zBdD1vbgoXLtxeAtW/L7XVQBxNMVL/Ls5E22529mhEfuF1ci3Zqsr8DzUjBp
	O/zqC8NvJMDOYBYfIchm87bqfh3ZYEQ89vtQaM4QQiOjTHjU11gw4dekI8hO7oRlvxIC300pOR+
	xIBkxKWN3RmPPLpexIX5bazfCTpKOF/N3CB0We1h35mmxZMJ5QAQA3ZY2bEH8HJ5+tdiDZmkR5h
	n0ZZYT7KLBffI4cZuALhEsULKfGk4rzk6lKC/Rd6whVob/xP0kTS/jrsXisCC0AR30ty4o3wlN8
	D8DeK0p0S9QWXbZIB0KrYQiTMWx/NJQn6YgF8G2/f6PoWI3BPTmA4wNOe6PD/Vcq2r+knT+RpAK
	XTr2l2jjlOeASapBcjfaaQ0Aw0CCX4rCLhWC9kVQbveZAJK9NMbrYAJ3UZr4zL6VCg3q8m6NMBu
	UiRM0ZAphzuA883SHdRF60EMMXWU=
X-Received: by 2002:a17:90b:164a:b0:3b5:a3:442f with SMTP id 98e67ed59e1d1-3b500a34654mr18060386a91.41.1796058992658;
        Mon, 30 Nov 2026 09:16:32 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm56414452a91.7.2026.11.30.09.16.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:16:32 -0800 (PST)
From: tim.orling@konsulko.com
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 00/10] meta-perl: add RDEPENDS no longer pulled in by perl-module packages
Date: Mon, 30 Nov 2026 09:15:28 -0800
Message-ID: <20261130171625.722642-1-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:16:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133575
Content-Type: text/plain; charset="utf-8"

From: Tim Orling <tim.orling@konsulko.com>

Several meta-perl recipes use base.pm or DynaLoader.pm without listing
perl-module-base or perl-module-dynaloader in RDEPENDS. They only came
in indirectly through perl-module RDEPENDS in oe-core's
perl-rdepends.txt, which "perl: generate perl-rdepends.txt with perl.req"
regenerates without them. Add them where they are used, so these
packages and their ptests keep working.

The gaps were found with the perl-rdeps QA check from the same oe-core
series, plus a scan for packages whose dependencies lose base or
DynaLoader. These patches work with or without that series, so they can
be merged first. The last patch only replaces tabs with spaces in
libdbd-sqlite-perl.

Tested on qemux86-64 with the oe-core series: the libcrypt-openssl-rsa,
libdbd-sqlite, libnet-ssleay, libauthen-sasl, libnet-ldap,
libterm-readkey, libtest-deep, liburi, libdigest-hmac and libxml-libxml
ptests run. The only failures are libnet-ssleay-perl's network test
t/handle/external/10_destroy and libxml-libxml-perl's t/12html
(ISO-8859-2 conversion); neither is related to these changes.

AI-Generated: Uses Claude Code (Claude Opus 5.5)

Tim Orling (10):
  libcrypt-openssl-rsa-perl: add perl-module-base to ptest RDEPENDS
  libdbd-sqlite-perl: add perl-module-base to RDEPENDS
  libnet-ssleay-perl: add perl-module-base to ptest RDEPENDS
  libnet-ldap-perl: add perl-module-base to RDEPENDS
  libdigest-sha1-perl: move perl-module-dynaloader to RDEPENDS
  libterm-readkey-perl: add perl-module-dynaloader to RDEPENDS
  libtest-deep-perl: add perl-module-base to RDEPENDS
  liburi-perl: add perl-module-base to RDEPENDS
  libxml-libxml-perl: add perl-module-base to RDEPENDS
  libdbd-sqlite-perl: indent with spaces

 .../libcrypt-openssl-rsa-perl_0.41.bb         |  1 +
 .../libdb/libdbd-sqlite-perl_1.78.bb          | 26 ++++++++++---------
 .../libdigest/libdigest-sha1-perl_2.13.bb     |  3 ++-
 .../libnet/libnet-ldap-perl_0.68.bb           |  1 +
 .../libnet/libnet-ssleay-perl_1.96.bb         |  1 +
 .../libterm/libterm-readkey-perl_2.38.bb      |  2 ++
 .../libtest/libtest-deep-perl_1.205.bb        |  1 +
 .../recipes-perl/liburi/liburi-perl_5.40.bb   |  1 +
 .../libxml/libxml-libxml-perl_2.0213.bb       |  1 +
 9 files changed, 24 insertions(+), 13 deletions(-)

-- 
2.47.3

