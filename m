Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.26866.1796175470858111037
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 17:37:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=0V0cTupI;
 spf=pass (domain: gmail.com, ip: 74.125.82.53, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5bbedcdbeso2378921c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 17:37:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796175470; x=1796780270; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tiMQNegVCx+Ebwtf/Cr4+JIewyZNVzcJpkZ0rGmWqjw=;
        b=0V0cTupIUIrROaa72zcUYNF5XUI+9xq/Y/sIG+ko2hO1oeki/Zpf3Fy6NVXW4gKwbo
         0U6uEa1vLmR+BDFAb3m1Au6e/bGintoTStW5ipnqYY0XNeh3t4EbYazsW/QqQbzutpgD
         L2CsL4aH/s1fqXdI8ywTDYAV/QuE1mAvMEIj7IkCdJ64cId5ADL4z4IgiTX1F9tQa4FK
         sFm7yYMTursPDIPSluuzIv8s5qNb/og2AiRumhNiyCgv0zQuYoMGv74o7WcUqAX4zPXm
         Y64zVXnBhbL72qu9SEHdOX7XrdTj8WRWM1tJy7m4pCvnjwdzwkYbKQ1oX7hIYF89g+d6
         pNWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796175470; x=1796780270;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tiMQNegVCx+Ebwtf/Cr4+JIewyZNVzcJpkZ0rGmWqjw=;
        b=qHWDzpQ78j51na+0dW5k/IX5ZhYMvk+WzXeOhEHTp/obqY+77HJlz7I9QMwJ1up2HY
         qqajfCzE9OPQW2gT6kBNvVqWQ4KfVywnrBDP8bYy6AvJrxCw3T7f2GaRsPRMrhtPiVwF
         79Dl+5cIolL1aZHwtlpdg+sAQuyoqr6UzfHiAR3Vf/mIp/Fykuwk3F9actWpWb12C1f1
         zlvnNFsrjmG5L95CLsAPJTAbyWJ6k14eQXEV26tzuFHmLi5W39ynWcpSE+SWSEAW6ukX
         ND3F3Ur4jOVbN/2gavYHasE+0M7bE2pINV4dlpStZeHENW1LwogdkExbrwmTYjywmjxz
         NjDA==
X-Gm-Message-State: APuU4Z+OdyAk/MSWIF1N1QtrIcA8ZimpYMtPFX3kAKT9DOG930OO+yYX
	l+9gxeGRNWDpmlvs0Q/moH5vBuYopRCbLUwN3aCPQct9jdlAg5tUa8QM+MAQowZ3
X-Gm-Gg: AZFdTZdU3UKeMAKd6UXk3OVVctUBV1rLcIT5jYl8090fwHjnOcd9yDjqc421qpHykyU
	gqIXlM6freAbF+k/dI2/kYc9sKiI45qS+7vtbVpHik2nL+aVh15qQ4G/7kru8tfW/X5w3c81lXU
	F9DKQqw2HkqM3VZQqiHlSxp7/2v8TTQ4rq4i/UeXh2NlznAAs+z6tus8Wsd59ByYk3zA+3Y+Wfr
	OcBOqz4Q+xNFCkFaASrli0yf61vW+vysTKeFL519GzfEn36M05qsxphDJ6UoBuy80clPpHz31ri
	1+wsE7FpQZE652ZpprZepBOjsiTRYRvT4UYhFnT7fG7uU8kZBdYWzd32wACmX7xyzorBvVXiRCN
	rduq827onXTh/vq1xcZMNu4fR3SAa1NZbjNK07cf1JCLAyofC3g+Do/iVAv5qTKn9aHBiSYZOJi
	B0WpS/63Y+hhiKoN7bCA4QhRvVCJq0xKBXlrcbaz23XHX21tSoVWvcRx4fe7Ocwjl3h78TPkkRr
	IJ4ZcCwJywRdF0BsQ7qoou7+UkQ4thGxMnK40zPd0cbiBMAA+KL9Ant1VZaQNkx660BL7mwJF01
	kZ4cCHZ4ftbLdg9aIUkOXed+aLfA/HyMS3qjyAeu8rD76BjpmbMt4Rjt4QPM1ZO0ZZwaIB05eq9
	2MR2arGMMRMg8cie3r3GXKO1weODvjayNdQhsDoRS58xCT5a3SXhZkw495xXWvaQQu8p8iEFa9M
	Dh1/lv9m0nt+EAr/fY0UokJBxivsXLurSFb8gL6XLbcv9mcino7OfORVu1rYcQMf48hZ2PVFsdd
	eLNZVP1jlHNcultsTygPydcEwrCsAs9iWuQVOcPgOiz6ngDBqBKh93yfSYNqusEoknkI5DGrJs7
	1/W0
X-Received: by 2002:a05:701b:2608:b0:15b:afce:62c2 with SMTP id a92af1059eb24-1b55691337bmr32703161c88.41.1796175470072;
        Tue, 01 Dec 2026 17:37:50 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55682d301sm91277738c88.10.2026.12.01.17.37.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:37:49 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org,
	Tim Orling <tim.orling@konsulko.com>
Subject: Re: [meta-oe][meta-perl][meta-networking][PATCH v2 00/26] perl recipes: add missing base, DynaLoader and other perl-module RDEPENDS
Date: Tue,  1 Dec 2026 17:37:48 -0800
Message-ID: <20261202013748.1713433-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015526.1956497-1-tim.orling@konsulko.com>
References: <20261201015526.1956497-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 01:37:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133796
Content-Type: text/plain; charset="utf-8"

Hi Tim,

Several patches still miss modules that are needed at load time. They
only work today through the perl-module-dynaloader -> carp -> exporter
RDEPENDS from the oe-core change that is in master-next, not master.
On current oe-core, perl-module-dynaloader RDEPENDS only on config,
strict and vars, and perl-module-carp only on perl.

Missing perl-module-exporter:
  05/26 libdigest-sha1-perl  SHA1.pm:8  require Exporter;
        (exporter stayed in ${PN}-ptest when dynaloader moved to ${PN})
  06/26 libterm-readkey-perl ReadKey.pm.PL:322
  16/26 libcurses-perl       Curses.pm:57
  17/26 libfile-fnmatch-perl FnMatch.pm:8
  20/26 libpcsc-perl         PCSC.pm:32
  21/26 libtext-iconv-perl   Iconv.pm:8

Missing perl-module-carp:
  16/26 libcurses-perl         Curses.pm:56  use Carp;
  18/26 liblocale-gettext-perl gettext.pm:34
  19/26 libnet-libidn-perl     _LibIDN.pm:7
  08/26 liburi-perl            URI.pm:46     use Carp ();

13/26 libdbi-perl: lib/DBD/File.pm:154-155 does "require File::Spec;
require Cwd;" at package level, so perl-module-file-spec and
perl-module-cwd are needed too.

Smaller nits:
- 08/26 liburi-perl: libmime-base32-perl in RDEPENDS:${PN} is only for
  the otpauth: scheme (URI/otpauth.pm), which is loaded on demand, so
  every URI user now pulls it in. libmime-base32-perl also has no native
  variant, while liburi-perl has BBCLASSEXTEND = "native", so
  liburi-perl-native can no longer be built.
- 11/26 libconfig-general-perl: the commit message says Config::General
  uses bytes, but nothing in Config-General-2.69 does; perl-module-bytes
  can be dropped.

Thanks
-Khem
