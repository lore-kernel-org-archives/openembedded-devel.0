Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11825.1796296559674344080
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:15:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=aCV/deus;
 spf=pass (domain: gmail.com, ip: 209.85.215.173, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso6245173a12.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:15:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296559; x=1796901359; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XLd5lWCDANQbJ3ALOhdLgK4tjuh6svaO1+RvP5nBAdk=;
        b=aCV/deuswADg77Eatnn76l/TwTBzkamEWMp1iyCWyCPqedtK1xYEjIX4Qs8C+HGtQU
         RQRIUhoJF98gYc9cUL+RbL1IvUGpMoswvrn5xhAjtS7AyTU0emWU0Ur0XYA9gymIG08C
         41eiG4WGOHTqsCSNCIsFYyrdPLuqkOl9ByFYWxVIrubMUVI5gFqykUdFk0hm8omycSEV
         piHOjFpbA7RlSNP4iY6Dpas1t0aHDmUzPwLy++EyLq1VODj/Tp1C2EozvsZwXNnqNGqi
         M+oqIbyy6YD+GkJDZ1FuMHs5VX8FyOtQqc10byylGfPVeI7mHlgSElHzNJM+mKEnUj5N
         IS6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296559; x=1796901359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XLd5lWCDANQbJ3ALOhdLgK4tjuh6svaO1+RvP5nBAdk=;
        b=eyQjVziWGK3qIdIDV5ifcXEwIjjUP8cyi5xpGpb4T7v6NHQIuSonLkOcHl2k8g94Sd
         NF4QVl/JqOfJdcW6BzRRhZiDc4NKCZjw3NF5hSwYvglkFifW7C/47byhGwYvwjMpUkjo
         Nn5BfURdiwaIDTnLwoSL15bfU3wahNqd7dYm+i6PxQRPPKQ+uslhDAPppSvaxdoJlj23
         t2ipviNBxjnHYXdb0CnmWdNnuXvhs9d/4aaK9PjFU9dp/djn/qlWAY4RIMcGPKvWNAuD
         tgcvopPm8xtlZFqu7J3CtShFc4tgIFjcJYf43DntN/wmN1HldRPc5x/wdnFRSXvdz8In
         khMw==
X-Gm-Message-State: APuU4Z9sxNYiopyrTpYAXe3ncJTFnLGh+IXAQhpaOzxDEtATIf16emUe
	eoxxxkwkmKwE5y3aaQPjkZwz2c/dqZFTLdfiRPHHS40wkO3ytZfGQAkNswThSoOr
X-Gm-Gg: AZFdTZff2Jj0cWQee5+wphIG5f3ZJH3BQA93SAQGnkoo/keDiQWwSjO6MQ84EPndH4w
	xuyhhsEMsGoAlcTePd12Qz7AR1WdldCzUq6uqUYwZVLXbitbpo/9O/F/sD0vxa+NJxCccxAE8md
	+iwJ+NrmBhw8SCj+DTKypq9JA2XfkVEYJuwdpVp496lLMnVv0Uq46jbOUNwx8Iq7SinDxRBqclM
	DvZVOzggwmKueJPNS/tabCh7A0CJpXnRq/62FfIsOTnJ2qKaY5fsrHMhStSr0SX9GHyugZqGjTq
	OwT26JcqT7yuDlf0raT4kRVJtInElCrW9vwc0Iut+gN/Ces+vRGz6lqD7BYjBWyhxRZGDw26vQA
	9/kuJ5mb8bIfPQG6k61LqX7zYQ0ccOcM2K0ZXzZvZ7uvG5zc3w0hSK2ACd4RwU73b9KXUMYZAV+
	C2aTJTkCCTZkgyZihhprqbp4oDCofe0xAoDF5Je/1E7nmaIvluxXDWQ7hg078pxAaDWYM2vgNfa
	CprcmfRJV7aDrq8HrTUXsvvOMJbAmAUBc8w7aTpUAoPdT94dwdpi1CNhbuXF+wdT3I7BZKpVwAc
	Ad4Ipk8GBmYGryrtmbgBK8Ny+hwYxrRkeALaQ16HqTJzOg3yJbl9PdjmbyNIm+0BrTnQEXWZcMb
	huM8c1QwcIe/8rsHKoCQk8g==
X-Received: by 2002:a17:90b:2f47:b0:3b5:cf2c:bec with SMTP id 98e67ed59e1d1-3b5cf2c0e65mr1131971a91.44.1796296559094;
        Thu, 03 Dec 2026 03:15:59 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.15.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:15:58 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 33/95] libstatgrab: upgrade 0.92.1 -> 0.92.2
Date: Fri,  4 Dec 2026 00:13:04 +1300
Message-ID: <20261203111406.4182597-33-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:16:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133923
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Bug-fix release:
- Fix buffer overruns when reading process command lines and when the
  number of entries decreases between samples or grows from zero to one.
- Fix use-after-free and double-free errors after empty or failed
  statistics refreshes, and a memory leak when cleaning up user stats.
- Initialise process session IDs on platforms which do not provide them.
- Fix virtual memory usage calculation in the vm_stats example and the
  build on OmniOS.

Derive the release tag in SRC_URI from PV and anchor the upstream check
regex on the release tag.

License-Update: COPYING updated to the current FSF text; the FSF postal
address was replaced by the https://www.gnu.org/licenses/ URL.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit f0b46ebc467003e9ce09f48b2d1e02609710fd93)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../{libstatgrab_0.92.1.bb => libstatgrab_0.92.2.bb}      | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)
 rename meta-oe/recipes-extended/libstatgrab/{libstatgrab_0.92.1.bb => libstatgrab_0.92.2.bb} (77%)

diff --git a/meta-oe/recipes-extended/libstatgrab/libstatgrab_0.92.1.bb b/meta-oe/recipes-extended/libstatgrab/libstatgrab_0.92.2.bb
similarity index 77%
rename from meta-oe/recipes-extended/libstatgrab/libstatgrab_0.92.1.bb
rename to meta-oe/recipes-extended/libstatgrab/libstatgrab_0.92.2.bb
index 85d3853f4c..89ffd9b4ac 100644
--- a/meta-oe/recipes-extended/libstatgrab/libstatgrab_0.92.1.bb
+++ b/meta-oe/recipes-extended/libstatgrab/libstatgrab_0.92.2.bb
@@ -2,19 +2,19 @@ DESCRIPTION = "Utilities to collect and visualise system statistics"
 HOMEPAGE = "http://www.i-scream.org/libstatgrab/"
 
 LICENSE = "GPL-2.0-or-later"
-LIC_FILES_CHKSUM = "file://COPYING;md5=b234ee4d69f5fce4486a80fdaf4a4263"
+LIC_FILES_CHKSUM = "file://COPYING;md5=570a9b3749dd0463a1778803b12a6dce"
 
 DEPENDS = "ncurses"
 
 PACKAGES:prepend = "statgrab statgrab-dbg saidar saidar-dbg ${PN}-mrtg "
 
 # don't use the git tag unless docbooc2x is available to build the manpages
-SRC_URI = "https://github.com/libstatgrab/libstatgrab/releases/download/LIBSTATGRAB_0_92_1/libstatgrab-${PV}.tar.gz \
+SRC_URI = "https://github.com/libstatgrab/libstatgrab/releases/download/LIBSTATGRAB_${@d.getVar('PV').replace('.', '_')}/libstatgrab-${PV}.tar.gz \
           "
-SRC_URI[sha256sum] = "5688aa4a685547d7174a8a373ea9d8ee927e766e3cc302bdee34523c2c5d6c11"
+SRC_URI[sha256sum] = "ff559fcd4da75a4023af986c02c52ad51d4b68ae83fc0c8c461026126a8ebefa"
 
 UPSTREAM_CHECK_URI = "https://github.com/${BPN}/${BPN}/releases"
-UPSTREAM_CHECK_REGEX = "(?P<pver>\d+(\_\d+)+)"
+UPSTREAM_CHECK_REGEX = "releases/tag/LIBSTATGRAB_(?P<pver>\d+(_\d+)+)"
 
 # Perl5 is for tests only
 EXTRA_OECONF = "--without-perl5 --with-mnttab=/proc/mounts"
