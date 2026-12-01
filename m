Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2363.1796090156083861483
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 17:55:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=bmy3bLCV;
 spf=pass (domain: konsulko.com, ip: 209.85.214.174, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f06ff94acfso53363525ad.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:55:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796090155; x=1796694955; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IxaJPb9+h7MQNnaLXBoB9TKI0Yqd8taKJvj/e2hj1Z4=;
        b=bmy3bLCVqnZX1qBuzbXpjNc6bQbCZNZYHT6IWNhA2Hb7/STzhceuIdIvBZfmbiLACU
         5UD7JRSBmZ/H3wPpcr37JFk5PpyXFbq+wIfGnb/jqw7Hilkcz0SGgHA+rSLZIyhNE2sR
         n3ftOWybiffMw0xLfQgXQGhsQ41FsIbkRkCPk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090155; x=1796694955;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IxaJPb9+h7MQNnaLXBoB9TKI0Yqd8taKJvj/e2hj1Z4=;
        b=Ix/riHJR/9Eo5mOWMoF2Xw2Z0ea4dVXGCkc44/eUZ84wyykaocH4BJLDQH27TNtGA1
         KnY5sTZVqnLAKUHFPkiZq7v/2QCLE+gFOvwuuN9YabXe5hxpM6cejiO8zJ9yfG6vvBO4
         gb8yyqncrVXgxeMmKxJm8itse+zKWi65cFnYCexZouRvSKq0wLdIpMEYPuOn7xC+jS4P
         KlIXV/n1njVlwss0Bi4GfExezddTmMpwrBcZ7HCmBdUNgeFeDXXzpTqWue/lGUNssF2+
         6goUVdbtcO+HBYgVQ4AhePFoahraUoZjuUqvE0sYnvvDcZ/1RseAFVyJs3el/kFkSxdw
         4wmQ==
X-Gm-Message-State: APuU4Z86EZQGESFIYsV5NYT9oS67WlbJZZX6xX2cBX0q6MZTb7B9xg6G
	AVgdBZ05qwMoupYG5o26yUGJsKDm+b6doqvhWOab8hihh/dDd4qM1sOFAc4vnzocCSw9fafdx10
	dHkNm
X-Gm-Gg: AZFdTZcTophOIowb6VWvmWKSvMpLlhebMfjJ7wFs+kEg3ZBMpxiTUTZS8broCDolD9o
	auI1TiCJQQ0cDY9QXfgHHxvZRVv3YdBY1b+uKpj+Ulr1EEzlDJUei9/qM+reib3MByWgCaiMepB
	9sMi2ecWNP/xMSRVAziW4rm700Iocofu0wlVqk5RWjXZXzuwedW4UdPBsKwn/K+RQnNKs5X779j
	cSw7aSiyF5pYbfbENbkw1Z3Lv2457q0ANzMLKCWFAgg4gbxh5LnrxhhxJWijB3PtOpBv5ZydPN5
	8kFJmJb4MdZeTO6mSToaznn60VOloMkNpD2EvpD5EmX6nhZjdpeemIk6iFdZlp3gOxPB0I0UUSV
	z9SYV1jTshcWc0KamjkYmt8ngv2lrVgAISBUnA307cJSWnWAL83watxDG5HrJt++N8UTftDO+K8
	k0X+J36IAubGIsA/4Sukvy4r3gAm/eKblG1utTJpf9LExxqudEGvONVtnTOskUT7tqPLUf71Kwk
	TmeTDwsbc2T6vXfPj5IWKeZ4XK0qRNxFmrzMBFeENdqvZ1mvv9SZjxWQgSsbfPw1uMugsIDw2MP
	w2SCE8WQ9+ugQk+ySMLE4QhPM7/KDkFkZppy5vnduJFw7in7LUR69Ev3EowVhzzUV8zQFK53rcs
	pLZMxf0xgHUyWbf90Dss19vpwkok=
X-Received: by 2002:a17:903:b0e:b0:2ef:f9a6:1e5f with SMTP id d9443c01a7336-2f03f144747mr337141695ad.27.1796090155469;
        Mon, 30 Nov 2026 17:55:55 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm36452035ad.30.2026.11.30.17.55.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:55:54 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH v2 14/26] libtest-harness-perl: add missing perl-module RDEPENDS
Date: Mon, 30 Nov 2026 17:54:27 -0800
Message-ID: <20261201015526.1956497-15-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201015526.1956497-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
 <20261201015526.1956497-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 01:56:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133633
Content-Type: text/plain; charset="utf-8"

Test::Harness, App::Prove and the TAP modules use base, constant, Errno,
File::Basename, File::Find, File::Glob, File::Path, File::Spec,
Getopt::Long, IO::Handle, IO::Select, POSIX and Text::ParseWords, but
nothing in RDEPENDS pulls in the matching perl-module packages, before
or after "perl: generate perl-rdepends.txt with perl.req" in oe-core, so
the modules fail to load unless something else installs them. Found by
the perl-rdeps QA check and by loading each module on qemux86-64 with
only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../libtest/libtest-harness-perl_3.52.bb            | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/meta-perl/recipes-perl/libtest/libtest-harness-perl_3.52.bb b/meta-perl/recipes-perl/libtest/libtest-harness-perl_3.52.bb
index 47c6409bdc..edc3b608e6 100644
--- a/meta-perl/recipes-perl/libtest/libtest-harness-perl_3.52.bb
+++ b/meta-perl/recipes-perl/libtest/libtest-harness-perl_3.52.bb
@@ -35,7 +35,20 @@ S = "${UNPACKDIR}/Test-Harness-${PV}"
 inherit cpan ptest-perl
 
 RDEPENDS:${PN} += "\
+    perl-module-base \
     perl-module-benchmark \
+    perl-module-constant \
+    perl-module-errno \
+    perl-module-file-basename \
+    perl-module-file-find \
+    perl-module-file-glob \
+    perl-module-file-path \
+    perl-module-file-spec \
+    perl-module-getopt-long \
+    perl-module-io-handle \
+    perl-module-io-select \
+    perl-module-posix \
+    perl-module-text-parsewords \
 "
 
 RDEPENDS:${PN}-ptest += "\
-- 
2.47.3

