Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2352.1796090129804164604
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 17:55:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=Bij/i/xd;
 spf=pass (domain: konsulko.com, ip: 209.85.214.178, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f04244c3d0so86538615ad.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:55:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796090129; x=1796694929; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l8+RMtlrcUHMv3k2ol0Jxh2kSdB8nJlYex0dN5EvqJs=;
        b=Bij/i/xdg59bWcNg3Nd5ed/LR6Mj64Pv+4fm7DN88KgIvWvhtCc59altGKHBuX5KCC
         SaY3HK9J2ke9C7mbilBwqh/sv1Cy6NygOabrcyZsgcP82GSWb9i027G2w4Ass8QO4dXN
         JJoLZJ7yzJCrNY49h/fmhNb49kRZQCMjTO65E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090129; x=1796694929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l8+RMtlrcUHMv3k2ol0Jxh2kSdB8nJlYex0dN5EvqJs=;
        b=CfUFwu8N/c3lSGlFa5N+ujteo8ErEzhP8oAWrxlsl2SS4nnC3UtKKnlgs+lMyjQOuu
         NETmbdzj2HBKMTNJJDR789IRMqsn0tOtPdQ508V3OeAOkBc0hctcu06q+XlFZbiNxd1T
         ecdj1G2TgGEpwjHh2J/ZMp88tJppsYF2siGU+reySzwldSnquShylsC6GCrW97zql5NO
         TqZfwc74GCl6JRGpSvNxET0/I5sf+WDz9JSmDmhgyr+A4LPxnxeDpw/ES66okm66/EKY
         1ywfV88CkJB8HCyof4KgoPfPSfsH7Ae++JAfcfSbjsWQuBFAhzTvuK4LFcDxqDHF0CL6
         2oPQ==
X-Gm-Message-State: APuU4Z9E5AVO3Hpm1h7XJ/Hd5blMu38qZ3UvqDLL5GLKNiQVa7YgroIk
	yKsIEuWr0XUQtwF9iKl7JLzfnwG/39dqIBrG6/WbonUCiX3lNiFsD7EZbi8CJxn9zuEEBagEvmM
	5NwbQ
X-Gm-Gg: AZFdTZcElwmMYxjFjGNvgdvELH8phhteRUmeUcN0DEyVDdx6DcGXXX7xmmQ2IBYUYv4
	PhVK+vjL6j4ldiftkGLM4QTrTExvNTiBiZG0qc2UVX4GAfc7a2mQo1uMvDhZiBal6q9yiXZke25
	xgxzzQwsL5O9xwvZPz/U05sqUsSXEuL0PkdIRgVZkPRfdE3rR/EnQA++DAmj8NPdYQqYkiSiq6P
	3SETwHMz/2Zwe7X24flP6OJwH6C9jfvzk8Mc9x2Fai+jAawmSm//er2/YggwV4X4IIU7ZVsc+/0
	RI92pYyjLAaxYoqNphBYjQ7DF3gHxOxGSNwaVaEd5/sg+vK9JkBLHkU+reWXjniHD2RqAYhhJiA
	WNpUQuXIbeVtA1LLS38ZYUJqTzV4VGcNf5ZTHrSEq7YUxWD1J+KLZuHOe1PYSwcUG+zVUG+qYEi
	hPaU8MqoFj69sOvNjXOZ9j/b+LSKYzb5+PdN3JUmvFNvsvpeQaUEVUaMJVLZjHhB0ssd9XguB2l
	0FqeH9z9xlBP3F5MzTW/Bc4TcXnpmuywdfNzOc5MYGEKJJi+31DSzwutagOgPmCIcfX0lTCgP8T
	Ob0+/gp98LuTQ+E/z+9U4vaGOMae0RF1A3mXYhiWOR8+S+XqL1KXRITpIfgWswyVRAIC2I+4xU9
	h0esN6BUOZJ3Moy7XfCnGcyjXWEw=
X-Received: by 2002:a17:903:240e:b0:2ef:f656:2dc2 with SMTP id d9443c01a7336-2f03f14102emr364922795ad.31.1796090129056;
        Mon, 30 Nov 2026 17:55:29 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm36452035ad.30.2026.11.30.17.55.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:55:28 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-oe][meta-perl][meta-networking][PATCH v2 00/26] perl recipes: add missing base, DynaLoader and other perl-module RDEPENDS
Date: Mon, 30 Nov 2026 17:54:13 -0800
Message-ID: <20261201015526.1956497-1-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130171625.722642-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 01:55:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133619
Content-Type: text/plain; charset="utf-8"

Several Perl recipes use base.pm or DynaLoader.pm without
perl-module-base or perl-module-dynaloader in RDEPENDS. Some only got
them through perl-module RDEPENDS in oe-core's perl-rdepends.txt, which
"perl: generate perl-rdepends.txt with perl.req" regenerates without
them; others never had them. libio-compress-perl and
libio-compress-lzma-perl lose IO::File, IO::Handle and Symbol the same
way. These patches work with or without the oe-core series.

Found with the perl-rdeps QA check and by loading every module on
qemux86-64 with only its package and RDEPENDS installed. All 57 perl
ptest images pass, apart from libnet-dns-sec-perl t/10-keyset and
libnet-ssleay-perl's network test, which fail without these changes too.

Changes in v2:
- Fold the libdbd-sqlite-perl indent fix into its patch (Khem)
- Add recipes that were already missing base or DynaLoader, starting
  with libcrypt-openssl-bignum-perl (Khem), plus libio-compress-perl
  and libio-compress-lzma-perl
- Add the other perl-module packages these recipes need to load
- rrdtool: package the perl bindings in rrdtool-perl, which was empty
- openipmi: install the perl bindings in @INC and link OpenIPMI.so
- Prefix each patch with the layer it applies to, as the series now
  also touches meta-oe and meta-networking

AI-Generated: Uses Claude Code (Claude Opus 5.5)

Tim Orling (26):
  libcrypt-openssl-rsa-perl: add perl-module-base to ptest RDEPENDS
  libdbd-sqlite-perl: add perl-module-base to RDEPENDS
  libnet-ssleay-perl: add perl-module-base to ptest RDEPENDS
  libnet-ldap-perl: add missing RDEPENDS
  libdigest-sha1-perl: move perl-module-dynaloader to RDEPENDS
  libterm-readkey-perl: add perl-module-dynaloader to RDEPENDS
  libtest-deep-perl: add missing perl-module RDEPENDS
  liburi-perl: add missing perl-module RDEPENDS
  libxml-libxml-perl: add perl-module-base to RDEPENDS
  geoip-perl: add perl-module-base to RDEPENDS
  libconfig-general-perl: add missing perl-module RDEPENDS
  libcrypt-openssl-bignum-perl: add perl-module-base to RDEPENDS
  libdbi-perl: add missing perl-module RDEPENDS
  libtest-harness-perl: add missing perl-module RDEPENDS
  libxml-filter-buffertext-perl: add perl-module-base to RDEPENDS
  libcurses-perl: add perl-module-dynaloader to RDEPENDS
  libfile-fnmatch-perl: add perl-module-dynaloader to RDEPENDS
  liblocale-gettext-perl: add missing perl-module RDEPENDS
  libnet-libidn-perl: add missing perl-module RDEPENDS
  libpcsc-perl: add perl-module-dynaloader to RDEPENDS
  libtext-iconv-perl: add missing perl-module RDEPENDS
  ipc-run: add missing perl-module RDEPENDS
  rrdtool: package the perl bindings in rrdtool-perl
  openipmi: fix the perl bindings
  libio-compress-perl: add missing perl-module RDEPENDS
  libio-compress-lzma-perl: add perl-module-io-file to RDEPENDS

 .../recipes-support/geoip/geoip-perl_1.51.bb  |  2 ++
 ...penIPMI.so-against-the-OpenIPMI-libr.patch | 33 +++++++++++++++++++
 .../openipmi/openipmi_2.0.38.bb               | 23 ++++++-------
 .../perl/ipc-run_20260402.0.bb                | 19 +++++++++++
 .../perl/libconfig-general-perl_2.69.bb       | 13 ++++++++
 .../perl/libdbi-perl_1.656.bb                 |  6 ++++
 .../perl/libpcsc-perl_1.4.15.bb               |  2 +-
 .../perl/libfile-fnmatch-perl_0.02.bb         |  2 ++
 .../rrdtool/rrdtool_1.11.0.bb                 | 10 +++---
 .../libcrypt-openssl-bignum-perl_0.09.bb      |  1 +
 .../libcrypt-openssl-rsa-perl_0.41.bb         |  1 +
 .../libcurses/libcurses-perl_1.46.bb          |  2 ++
 .../libdb/libdbd-sqlite-perl_1.78.bb          | 26 ++++++++-------
 .../libdigest/libdigest-sha1-perl_2.13.bb     |  3 +-
 .../libio/libio-compress-lzma-perl_2.225.bb   |  1 +
 .../libio/libio-compress-perl_2.225.bb        |  6 ++++
 .../liblocale/liblocale-gettext-perl_1.07.bb  |  2 ++
 .../libnet/libnet-ldap-perl_0.68.bb           |  2 ++
 .../libnet/libnet-libidn-perl_0.12.bb         |  2 ++
 .../libnet/libnet-ssleay-perl_1.96.bb         |  1 +
 .../libterm/libterm-readkey-perl_2.38.bb      |  2 ++
 .../libtest/libtest-deep-perl_1.205.bb        |  3 ++
 .../libtest/libtest-harness-perl_3.52.bb      | 13 ++++++++
 .../libtext/libtext-iconv-perl_1.7.bb         |  2 ++
 .../recipes-perl/liburi/liburi-perl_5.40.bb   |  6 ++++
 .../libxml-filter-buffertext-perl_1.01.bb     |  2 +-
 .../libxml/libxml-libxml-perl_2.0213.bb       |  1 +
 27 files changed, 154 insertions(+), 32 deletions(-)
 create mode 100644 meta-networking/recipes-support/openipmi/files/0003-swig-perl-link-OpenIPMI.so-against-the-OpenIPMI-libr.patch

-- 
2.47.3

