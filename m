Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4684.1797971907560805139
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 12:38:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=IB1/KdsX;
 spf=pass (domain: konsulko.com, ip: 209.85.128.54, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so11192575e9.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 12:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797971906; x=1798576706; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XMNOwz8xrtn+vtUx96YKneqGL2fEZF6Rid/cIiofH1k=;
        b=IB1/KdsXUbqcOPCVJlaisOa+vNTwdtUKIBgIPTUiDSdu6TINUUlsI+gwMYQydk33Oo
         7o32K+C6l5VhYIxcFiWGb48e32F/w3wZiJPwJbLZlArqRh+5M2ikn1XG6qe/v0DECnO7
         rSPg4DVZBI/Imy0bCEq+SSHhA6RyGXpk7ymHE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971906; x=1798576706;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XMNOwz8xrtn+vtUx96YKneqGL2fEZF6Rid/cIiofH1k=;
        b=sEk4a1I7p/C/qp9msFOkkmpDY7gYAOUjY7yGHdYYReDc3LNfLKgaNuvU6J7KNd9Xq3
         /yCDLzkOBc+wjP3vXEUhTYXLBLAs0Qod+1YKd2zj1Yz0EMcQ3XUg4EZvcpBF/qjmSqRw
         2QCVRIWFdCnLzSnmm08X2Ul5Uc0+vrTMvcmuVKdWd0K5aYO4uwPW1ykmOcDtyapcMsnD
         TiI3UWWE6eJS3CAxVQ7VasypcZ57cb48DnXAepfTsU6DAfg4/o6BrUBe1cywpLFDrSi2
         eCY+rbjNUPRFaZcPV+3UrAaEBKzEuYz3tHIgXnIatKWntueGYI+cFm5b2qVLce/dVEAz
         Qv9w==
X-Gm-Message-State: AB4q+uEIQS99uTCTuf8YnSWQdHeyUHFeqsTBvNbE6oJ5EZngp9GGUPzu
	vMO5BGxnbx4HxlCf75RMng0NoZWKOZw2ZnFzzfTN/mr5dxWzq4uIMyS+4BzT42dqihHd2FHFfbU
	hNomw3PI=
X-Gm-Gg: AZFdTZe7RwNdwa/2HLwzlvCg2LERayKN9422+ltbJB+kdXKV3itz275HV41SUo3y08S
	mzOQNJhWapGZcS+XvgoLsOLyQ9o6ePX+ZTRTutKBK7SlDSq3mfjKjY5REOJPu2a/M7GFx3FKet7
	Ig8Gg6cIm7te3dtYy6kX8sU8RlLNWOJe9o4lGfP+sqkL9Bifd1CqfP2+okPX9tZ8LTESBQaoa50
	AowWB1W4hW6ggV2b7X2DeqCEU2MVn2nmG6GOTWRMqgzCXxoS3npxjOd2Qqs4fay5R0QEoQp71ey
	4D3he7XisQwBGdDC7Ud0D0XPkRTyyjHberbdyZdGP+XvrJ/gVjAzWJkKiQ0DYznpV4GXofIEIVy
	e54vPwDA+EgRKQpWbDiwQacLYtRBhISW20FIISU8narK3j03eH6NrWsMV36ZsuekDo4NlbnvQkf
	6uzlFVjIULZJmh+q9bGQF0QzqCUV2nZhFOmxM7BI3eFPW5IuIYkwDyDIsgQTAPLUZ8mIqeXEMSw
	ooMQwkyAw8+rUq9YaZOAo/RFX1H7PDA06gXrX9s1LQvesBIaGqt9i4T2mn0tMtIq6odZ3s3WVwm
	MuL2M3AV/gUapy0zhrpFmg/JuiJM4HgcV0m8W2Nm8iB5Ri8821DOLoS125RYe1yBeHvKJggZ3OC
	SnOWQ5Z0QDQDNOxtB/ywBYIaz9lhCuMAHjN8Aw6a2Mk9r6bl4BqCYwgsEWWwE2EkAybF0gA7a2k
	0=
X-Received: by 2002:a05:600c:638f:b0:4bd:cbc9:5205 with SMTP id 5b1f17b1804b1-4bdcf8bea62mr57074105e9.32.1797971906087;
        Tue, 22 Dec 2026 12:38:26 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm309528915e9.5.2026.12.22.12.38.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:38:25 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-networking][PATCH 2/3] pure-ftpd: Upgrade 1.0.54 -> 1.0.55
Date: Tue, 22 Dec 2026 22:38:21 +0200
Message-ID: <20261222203822.1885633-2-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222203822.1885633-1-leon.anavi@konsulko.com>
References: <20261222203822.1885633-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:38:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134882
Content-Type: text/plain; charset="utf-8"

Upgrade to release 1.0.55:

- Virtual quota accounting is more accurate under concurrent file
  operations.
- The project can now be compiled using `zig build` as an
  alternative to Autotools.
- Fixed XML attribute escaping in pure-ftpwho.
- Fixed PAM response indexing for conversations with mixed message
  types.
- Fixed per-IP connection limit handling when the tracking table is
  full.
- Fixed fakechroot build compatibility.

License-Update: Copyright years updated

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 ...ove-hardcoded-usr-local-includes-from-configure.a.patch | 7 ++-----
 .../recipes-daemons/pure-ftpd/pure-ftpd/nostrip.patch      | 4 ++--
 .../pure-ftpd/{pure-ftpd_1.0.54.bb => pure-ftpd_1.0.55.bb} | 4 ++--
 3 files changed, 6 insertions(+), 9 deletions(-)
 rename meta-networking/recipes-daemons/pure-ftpd/{pure-ftpd_1.0.54.bb => pure-ftpd_1.0.55.bb} (82%)

diff --git a/meta-networking/recipes-daemons/pure-ftpd/pure-ftpd/0001-Remove-hardcoded-usr-local-includes-from-configure.a.patch b/meta-networking/recipes-daemons/pure-ftpd/pure-ftpd/0001-Remove-hardcoded-usr-local-includes-from-configure.a.patch
index c213943d53..b86b1cdec8 100644
--- a/meta-networking/recipes-daemons/pure-ftpd/pure-ftpd/0001-Remove-hardcoded-usr-local-includes-from-configure.a.patch
+++ b/meta-networking/recipes-daemons/pure-ftpd/pure-ftpd/0001-Remove-hardcoded-usr-local-includes-from-configure.a.patch
@@ -1,4 +1,4 @@
-From a45e086661a3eed29193546c525998d7525ef6d9 Mon Sep 17 00:00:00 2001
+From 9df06e08de6d13488eff72cdfd74355b78a5f1a9 Mon Sep 17 00:00:00 2001
 From: Tudor Florea <tudor.florea@enea.com>
 Date: Tue, 4 Aug 2015 02:46:39 +0200
 Subject: [PATCH] Remove hardcoded /usr/local includes from configure.ac
@@ -18,7 +18,7 @@ Signed-off-by: Wang Mingyu <wangmy@fujitsu.com>
  1 file changed, 16 deletions(-)
 
 diff --git a/configure.ac b/configure.ac
-index 62768c8..efaeee5 100644
+index c169680..31fb3b0 100644
 --- a/configure.ac
 +++ b/configure.ac
 @@ -97,22 +97,6 @@ AX_CHECK_LINK_FLAG([-Wl,-z,relro], [LDFLAGS="$LDFLAGS -Wl,-z,relro"])
@@ -44,6 +44,3 @@ index 62768c8..efaeee5 100644
  CPPFLAGS="$CPPFLAGS -D_FORTIFY_SOURCE=2"
  
  dnl Checks for header files
--- 
-2.25.1
-
diff --git a/meta-networking/recipes-daemons/pure-ftpd/pure-ftpd/nostrip.patch b/meta-networking/recipes-daemons/pure-ftpd/pure-ftpd/nostrip.patch
index 90244cf096..c46d771c2c 100644
--- a/meta-networking/recipes-daemons/pure-ftpd/pure-ftpd/nostrip.patch
+++ b/meta-networking/recipes-daemons/pure-ftpd/pure-ftpd/nostrip.patch
@@ -1,4 +1,4 @@
-From ed60c2ad3a7ed9762fcb6a304c7f60544606baef Mon Sep 17 00:00:00 2001
+From c8ab85ae22cbe2fd601bb936841114e810524646 Mon Sep 17 00:00:00 2001
 From: Tudor Florea <tudor.florea@enea.com>
 Date: Tue, 4 Aug 2015 03:07:01 +0200
 Subject: [PATCH] Don't mess with CFLAGS and LDFLAGS when --with-minimal is
@@ -15,7 +15,7 @@ Signed-off-by: Tudor Florea <tudor.florea@enea.com>
  1 file changed, 2 deletions(-)
 
 diff --git a/configure.ac b/configure.ac
-index e578b2b..3874124 100644
+index 31fb3b0..bf7675b 100644
 --- a/configure.ac
 +++ b/configure.ac
 @@ -415,8 +415,6 @@ AC_ARG_WITH(minimal,
diff --git a/meta-networking/recipes-daemons/pure-ftpd/pure-ftpd_1.0.54.bb b/meta-networking/recipes-daemons/pure-ftpd/pure-ftpd_1.0.55.bb
similarity index 82%
rename from meta-networking/recipes-daemons/pure-ftpd/pure-ftpd_1.0.54.bb
rename to meta-networking/recipes-daemons/pure-ftpd/pure-ftpd_1.0.55.bb
index b0c568f703..1376c15413 100644
--- a/meta-networking/recipes-daemons/pure-ftpd/pure-ftpd_1.0.54.bb
+++ b/meta-networking/recipes-daemons/pure-ftpd/pure-ftpd_1.0.55.bb
@@ -3,7 +3,7 @@ DESCRIPTION = "Pure-FTPd is a free (BSD license), secure, production-quality and
 HOMEPAGE = "http://www.pureftpd.org/project/pure-ftpd"
 SECTION = "net"
 LICENSE = "0BSD"
-LIC_FILES_CHKSUM = "file://COPYING;md5=384872cb5bfd3a52956dc3743ed9fd48"
+LIC_FILES_CHKSUM = "file://COPYING;md5=ead8761dc950d2ee72fa095286a32084"
 
 DEPENDS = "libcap virtual/crypt"
 
@@ -11,7 +11,7 @@ SRC_URI = "https://download.pureftpd.org/pub/pure-ftpd/releases/pure-ftpd-${PV}.
            file://0001-Remove-hardcoded-usr-local-includes-from-configure.a.patch \
            file://nostrip.patch \
 "
-SRC_URI[sha256sum] = "dc9140420ec44f7829579591ff378aa6396b4604b9c6aeae847368e0f35bd7b2"
+SRC_URI[sha256sum] = "a732d80ffd43826b39e6fee347ce3effc03f4add59a574a7eebd12dc520aaa27"
 
 inherit autotools
 
-- 
2.47.3

