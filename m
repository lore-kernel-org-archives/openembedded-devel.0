Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.47239.1797848315718885186
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 02:18:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=l5ZivDJE;
 spf=pass (domain: gmail.com, ip: 209.85.215.174, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so1928655a12.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 02:18:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848315; x=1798453115; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FmnVoy9eHxe9WA7uwbSODDa0yCHYjr1RWX8ON6uKSfU=;
        b=l5ZivDJENVrynJMD+7z+xCiH33qM/vXhnOzY2zZdBQaZ+SGiOnqt2ielzTT7TxBwzH
         06z6ymN86J9H8EK7trf2S5CMGkXX1nOn4ApuNFeIZ1/n1zEE80XZeCiS0F5lNGzs8Bnv
         /TUVVhFIwkrcNy6R+RZ1izfF/JeDbLqG54h3VA4hGa50t9enRPo2ZdYF36jBBDNx98F3
         BjF2D/gWEQRLBk2t8OlBqfSmtdd499+zK8JBAVZ0XDh4/IQ9lhKJIeNHszVH6IcQk2+c
         /ubHrERN75FEVXxRhoupGXwOny4fLy/vuut1ZCbGFpv3JgpVSieWdYvFOgRrMLby2kjc
         YfYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848315; x=1798453115;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FmnVoy9eHxe9WA7uwbSODDa0yCHYjr1RWX8ON6uKSfU=;
        b=mucHJ3ghnCfmDUMtuzsYYft+4DU08dYWZFbTXWnBC+uJZDYnV0a6I3Zri5rzOw8GMd
         hg94G4UdKMJqbOcFipwVenszrGvbASFxqWmL8k4R/SttITiLlAJgHWZ1FqAXfkaZ1Q2o
         QvZGuYfer60xPm6Ma1ZfLCKHeaysT0y8+2wcYzK481hAp6L+swvnTGCzKMB/Grfbz3zz
         1AuAm2qkrdBlzdfTLzMhxKAixsyCs6Ie5cwSVuVrcY5TzndB7NDs1qX/P1RtFkP4YFS5
         2tQfnMqi5m07FbG8HLTdSjFteFqSE7joIdepNJAWY76d0eV0BNqrLBWLhduU+F2JwAe5
         FTSg==
X-Gm-Message-State: AB4q+uFEJGiSZ7Ph//A2MKqqO3Xv+/ANVZb/Ud2N/W6wkaKVik4TZMAP
	p7g8c0R/5YPDM1GGnuVlLpz9PeDg0GBLQThCiIpQJ85GutiN4XZVx1vkW+coLA==
X-Gm-Gg: AZFdTZd+qGFIUupy3kjwfc6+Tsdj3KKxReoSQIXrbFetSJQNhevxLhyzec/wJg+D238
	RplMZRwygfkhnh1y9WYLCusFCtKQysgIlU3bd9xTwmEGVX8yO6UhtMTD2ZuXbzspqIYcVffWE+R
	lFQVXYKp0dhV0+ZLOY+v25anXp5ZbwV610zTHB09vFQap/i0V5FazViRRrQiAquvkhC99jcTnke
	SnJoGI0qYHruJb+WSz8uzdoMohvgrv7JmusO+Kg/rGPdCJPQoluECOu3cBDxJfiqzE3WC/UV4P0
	m4le4G+XF+e1ERBRb6dCF2xvp9R2/ElAgVwstYJtJKVrXE0PvzSOeqUwveh8LoZjfQkWR7sY1D0
	pR29gTQ3icxd9uH75i+SLJIyJbPefYy6nPtysqwV5xtOBwOjq9shTGlfO2JyyrCFgVygEPniKH8
	ZLw6+FcUlsRcdvD9BHs2G7xR4oI4p5RnmMXCZguOQ30ZooNzpIAtitf64Mc8bSwD1X0GuHtZJZn
	JLkp1F9jJGbINxjZOp1WvJPD5BBHZJ8iicj3VPFAdZ3L+Vodlqmrjzo4qosrQyX+EP9K1dXn1GK
	ON1EaI9SrcMSKhvMB9YnDpXyDuvcHI5Tod2KUh4bU2gNOpVOGJCXNUZx8TI5Sry2a2pAwHOG2ts
	Nwl3wGIxjhxarPSIdI8WUm8cCVn2Be/A9EcZitiCOguxC
X-Received: by 2002:a05:6a20:10e1:b0:40a:50b4:2a4e with SMTP id adf61e73a8af0-42cb6ea114amr5172478637.34.1797848315059;
        Mon, 21 Dec 2026 02:18:35 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm5374566a12.11.2026.12.21.02.18.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:18:34 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 19/25] postgresql: upgrade 18.6 -> 18.7
Date: Mon, 21 Dec 2026 23:17:29 +1300
Message-ID: <20261221101736.2032361-19-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
References: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 10:18:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134750
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

This release contains a variety of fixes from 18.6

Refresh 0003-configure.ac-bypass-autoconf-2.69-version-check.patch patch
for the new version.

Changelog:
https://www.postgresql.org/docs/18/release-18-7.html

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...03-configure.ac-bypass-autoconf-2.69-version-check.patch | 6 +++---
 .../postgresql/{postgresql_18.6.bb => postgresql_18.7.bb}   | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)
 rename meta-oe/recipes-dbs/postgresql/{postgresql_18.6.bb => postgresql_18.7.bb} (87%)

diff --git a/meta-oe/recipes-dbs/postgresql/files/0003-configure.ac-bypass-autoconf-2.69-version-check.patch b/meta-oe/recipes-dbs/postgresql/files/0003-configure.ac-bypass-autoconf-2.69-version-check.patch
index a874db39ff..0eeefe4f2c 100644
--- a/meta-oe/recipes-dbs/postgresql/files/0003-configure.ac-bypass-autoconf-2.69-version-check.patch
+++ b/meta-oe/recipes-dbs/postgresql/files/0003-configure.ac-bypass-autoconf-2.69-version-check.patch
@@ -1,4 +1,4 @@
-From 1709916e66485e9220526fbbefcdd5dd45acaed6 Mon Sep 17 00:00:00 2001
+From 868e7b81e1b67f48c7f4ff0559a8d8bf4fa3efc8 Mon Sep 17 00:00:00 2001
 From: Yi Fan Yu <yifan.yu@windriver.com>
 Date: Fri, 5 Feb 2021 17:15:42 -0500
 Subject: [PATCH] configure.ac: bypass autoconf 2.69 version check
@@ -14,12 +14,12 @@ Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
  1 file changed, 4 deletions(-)
 
 diff --git a/configure.ac b/configure.ac
-index 3081ad7..3a0fc92 100644
+index bcaaa1e..e2299f3 100644
 --- a/configure.ac
 +++ b/configure.ac
 @@ -19,10 +19,6 @@ m4_pattern_forbid(^PGAC_)dnl to catch undefined macros
  
- AC_INIT([PostgreSQL], [18.6], [pgsql-bugs@lists.postgresql.org], [], [https://www.postgresql.org/])
+ AC_INIT([PostgreSQL], [18.7], [pgsql-bugs@lists.postgresql.org], [], [https://www.postgresql.org/])
  
 -m4_if(m4_defn([m4_PACKAGE_VERSION]), [2.69], [], [m4_fatal([Autoconf version 2.69 is required.
 -Untested combinations of 'autoconf' and PostgreSQL versions are not
diff --git a/meta-oe/recipes-dbs/postgresql/postgresql_18.6.bb b/meta-oe/recipes-dbs/postgresql/postgresql_18.7.bb
similarity index 87%
rename from meta-oe/recipes-dbs/postgresql/postgresql_18.6.bb
rename to meta-oe/recipes-dbs/postgresql/postgresql_18.7.bb
index 278d42ce3d..5fdee985e4 100644
--- a/meta-oe/recipes-dbs/postgresql/postgresql_18.6.bb
+++ b/meta-oe/recipes-dbs/postgresql/postgresql_18.7.bb
@@ -12,6 +12,6 @@ SRC_URI += "\
    file://0001-tcl.m4-Recognize-tclsh9.patch \
    "
 
-SRC_URI[sha256sum] = "555610c24d53e4316da5b7d3fc25c279d96856d5e0e23ee308c328c5fa881d9f"
+SRC_URI[sha256sum] = "441dfae4280cae3e0425e5f876f80559fb0731c140f1aae22b3e5a54d0411bfd"
 
 CVE_STATUS[CVE-2017-8806] = "not-applicable-config: Doesn't apply to our configuration of postgresql so we can safely ignore it."
