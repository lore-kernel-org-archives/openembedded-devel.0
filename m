Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.26848.1798678730771836981
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 30 Dec 2026 16:58:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=MJjda8xF;
 spf=pass (domain: gmail.com, ip: 209.85.216.43, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bca4bb8f23so1436564a91.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 16:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678730; x=1799283530; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z0bI7b8/YrPljyYj/ZcMhFHsAw7fptERI59Dee0cW+g=;
        b=MJjda8xF9S/3dGm09PbYZYIt1av85Ujd1KT4agIRV+yoKgFk6iiaKzp2s2S3JMOTgL
         2pBNQpNecxL+89+w53ycPQ4pUMWqbUGI5Qk3LQEN8cwDcJpdR+XSYSYD3EiUI9yyUSlJ
         jmRW+6Dzwy5MoKBCVcWCnWdG97lMuyrnlK9NMZCNyq5lG/CgmmbntwytTMvOtnhmtSOD
         d9sD7vXFQb5ZUvMZGmpnAsIyZSLI24ICpo+wQM3osAigTXtVWVmUj6FEq2L2lmT4KQvW
         AZlnn4ocJMqgZhZ9LeVyqvvqaXPCr2iXixDpWpHec9vcJID75PE6i4u7dmiEH1Anb4Yx
         9S+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678730; x=1799283530;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z0bI7b8/YrPljyYj/ZcMhFHsAw7fptERI59Dee0cW+g=;
        b=erMpGDl7TKWcuMjiB4AbXh/0E1xqqK6zWZnhRhWo6y5RCWv4IYKiQIhbqxD6mdPNc1
         vFmbRukG4ww5gQJ8aDsP1E9B//7QtYCS1uweHK8onzTP94HF4ItdDFj1eef5tcjMYVFM
         990pg1AZHjn+1J3jE7BokPGbTdDqNaSxLG9fMxVxqlrWaqusr5TpLlBNWfvyURwFFXaT
         I86xl+LhyVqSACvtl706dKzJoo+cPW4o8DJFu5EsO23wOzMEz8HyAakiXeyMDx9+ypxe
         rCNXDcC1CtTsImPlumMDddOEIvKQD/bRE12zzAS6tlRa7YlPA9th/+LkY7gwOfQuCU6c
         1iPg==
X-Gm-Message-State: AB4q+uF0JSFQLm04S9+FaPu0DSCelM0sEi88+4WAOxAG0Y1+MsnZMKlf
	cNCyuCTpyn7g9iUO6jA2Tpq+RGTrAWl/GedSjXzpvcMvOX+b6L/yOfI5tfHMCUJQ
X-Gm-Gg: AZFdTZdiUhdmwm2con2lhyIra+vpx0kMblsFvz9eYbsauxjE6yGpxza1X6tBUb1Tk0L
	7r1ew1kyz5YaC5UfPgNYk6Z9cUGzbWeI5vakGeviC+uS2/8YRTaVz2ANsR78d3HEZ5lMVsaYfJB
	pJcQFzvN10sRtxQHGvjr0EE+EZju5yOzwiqz6HetKy8MWmTCV/BLaGGYwmzWmSgscckjDnNPOqi
	XRuR/hSCIvxo52iIx3ND85+e8u6qAlhOwvokmVJuS9m2uZteqw6CK5QAOHBByqsLHlPHA6veg62
	3fMmpuepf7tYklhAUGacKSeTD9KT/f/ZZdAQPMzTY5kfbgi+ZHw0pTGkUyr96nm0XgU/W6ZpwJa
	8bwvKupKzAmYQvfNHYqWZemXKkHXFYV/NN+ozCPpJHl7+SL0BXBJaAyNXG+ZMeYGo20K2bf+Y+G
	tr8yA8OGiRO/KUDZXd3PHVS2i+JLw8mKGFiFe1kZ0dnvjYiWbRYrEkQMIhCenn7c46RNb0wuenk
	+nul+IC4QLg20bRoQK5pSWGNhNysJ3QJ6sUZm3JAIrEUhsnF6q1BZM3iuDOz9GQrNf8TtA3tC/2
	tzIs2Y5lAslXCsQts8f8EXZo99ZIq2HTjw6mIwLKp6vKp5VzYnPbb+r+EVY7MkPKWBmxWkhYw8W
	pkfZu5nI4AuLTcC2RAJGol+hOIvTHT/RY/xeQBemRC2O1Ftdjsst+Gw8fDea5eXqojQ==
X-Received: by 2002:a17:90b:3fc3:b0:3b0:9409:6969 with SMTP id 98e67ed59e1d1-3bbbb484e95mr13899655a91.19.1798678730153;
        Wed, 30 Dec 2026 16:58:50 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc659bf16fsm11954337a91.4.2026.12.30.16.58.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:58:49 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][PATCH 10/11] gnulib: update to latest git rev
Date: Thu, 31 Dec 2026 13:58:11 +1300
Message-ID: <20261231005812.2017834-10-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231005812.2017834-1-ankur.tyagi85@gmail.com>
References: <20261231005812.2017834-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 00:58:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135183
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

random_r: Fix compilation error with CFLAGS="-static" on FreeBSD.
vasnprintf: Support pad_ourselves with !USE_SNPRINTF.
setlocale: Beware of new locales supported by Windows UCRT.
localcharset: Improve support for new locales supported by Windows UCRT.
tzsanitize: Fix possible compilation error on native Windows.
gettext-h: Avoid stack overflow in pgettext_expr with huge strings.
vasnwprintf-posix: Fix wrong placement of padding zeroes on musl libc.
havelib: Add support for MSVC.
havelib: Recognize the *-*-windows* config triplets introduced in 2023.
mcel: fix missing wchar.h dependency
linkat, renameat, renameatu: Fix dependencies.
issymlink, issymlinkat: Avoid possible compilation error.
netdb-h: Fix test compilation error on native Windows.
safe-read: work around Cygwin big-read bug
host-cpu-c-abi: Add support for MSVC on Windows/arm64.
setlocale: Fix conflict with gettext's <libintl.h> on macOS, Windows.
backupfile: fix infinite loop with unreadable directories
fchmodat: require AT_SYMLINK_NOFOLLOW emulation on glibc 2.32-2.38
regex: fix another build_range_exp double-free
regex: fix double-frees
regex: fix return value on allocation failure
strtof, strtod, strtold: Fix sign of NaN results.
file-has-acl: Remove restriction.
findprog*: Don't use the empty PATH as fallback on most platforms.
findprog-in: Use a default PATH like POSIX specifies.
findprog, findprog-lgpl: Use a default PATH like POSIX specifies.
nstrftime, fprintftime: fix stale errno upon field width overflow
nstrftime, fprintftime: fix buffer overflow when padding
nstrftime, fprintftime: fix unsigned underflow triggering huge memset
carray-list: Fix a counted_by constraint violation (regr. 2026-05-03).
array-list: Fix a counted_by constraint violation (regr. 2026-05-03).

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 meta-oe/recipes-support/gnulib/gnulib_202607.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-support/gnulib/gnulib_202607.bb b/meta-oe/recipes-support/gnulib/gnulib_202607.bb
index cd82f37626..1f5311cd09 100644
--- a/meta-oe/recipes-support/gnulib/gnulib_202607.bb
+++ b/meta-oe/recipes-support/gnulib/gnulib_202607.bb
@@ -11,7 +11,7 @@ SECTION = "devel"
 LICENSE = "LGPL-2.0-or-later"
 
 LIC_FILES_CHKSUM = "file://COPYING;md5=ef5bccbf6e492f82800e68bdeab302eb"
-SRCREV = "bad518fc4268ca1cdae0a9f5385b2bfd8a0486c8"
+SRCREV = "759ee417b13a0fc643199ddae197da9c3e208fb0"
 
 SRC_URI = "git://git.savannah.gnu.org/git/gnulib.git;branch=stable-${PV};protocol=https \
 "
