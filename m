Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.30606.1796191580924311793
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 22:06:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=UrlPTVjF;
 spf=pass (domain: gmail.com, ip: 74.125.82.49, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b546061d58so4795306c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 22:06:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796191580; x=1796796380; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WwZbocLutBkOuK8qT265yY8ud1l36iyOU3AqbNZaRW0=;
        b=UrlPTVjFGqUFYGmPUuRUWdRIHpGv8bKhbxCCF3U8Th6YZwbalnhBR8WupN0sq36aim
         Oyx7t2HFWFOImKakkkgJKwxOGKxXaiLGHrsEWSyvKWOU3JfX+yOI5b9MDXDrnGUyqtCq
         ydJzQpCwLks1UFhvDDwHW70KRX+YrBsNnueZ9mT0q8jODhG7JlFHRqj5/pHl7/1NDoIO
         hZZzUsMy7chU5SAuVaMS4bZnt65exFmJLUdYgq10t6vszfSA9MbHGIm6utPQpHz6CWPz
         +iVB2h3R4zeqFq6oXr9GWr8Fqu/dVH6d1nYsVQO+QDo4cQL9Y3d8IPSr4hpdFyMsRZfP
         QdzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191580; x=1796796380;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WwZbocLutBkOuK8qT265yY8ud1l36iyOU3AqbNZaRW0=;
        b=Z/4eBg1eGzqqDV7CFzDbsZSOmZKhUcDvGBKWk9HEmQ4htKfbZ4j35AzoM0UdH+R3P0
         IKOcx07wYvAzjjsnPqmqUMB9twDv7O54H9ZPKpVhXBdNLQhKEWXVt+FXtIkCeec4UsYD
         oqzYoWLPNyNAXPqdt3maYhLMvC2J9xKjrNkX6B1aNzcP4So1fLat3/qln0HSU4qCIl3u
         uSoXPlVZR1Kv7PhW5aXgbLrmyCbzrbeOaJ74vfTyevtDt5HBbeW8gWczaGHAAVkmT0C+
         QUEBrOohP/eV3rKykE8RQWXkO14+skt/sDCr5fQuW1djww0JHAOgV775FvuyzSTfN5qu
         hGLQ==
X-Gm-Message-State: APuU4Z/xkWjNjJPWnKXSVD8oUmPm2bwm7UQ51dT7Xr16TL44XPVVHAhR
	4oeTyN1/JW+h/J1Svf8jsQ7Gpso8j9wobC4g+71+lrsTfY0cqYE0PVuEqb2CWxvp
X-Gm-Gg: AZFdTZdoKJnnpUdRVHHmXYxS3k09cTGWIFYFBB9MEGaoOKkRYTGJlO/bdG6+oxL30fu
	lpqkJcr9s7jBSX8FwMonO805CKfHstpoRBNhkOTWUe3iv4Eb3t2xB6P7uXMLeUpUtraz5v10qxJ
	AzTBUQe4lqgikm962wD54P5MDlq+WYwLm1ZjEVb+LXx2/QjdBiFw/iCZLsbuyaoaV7zaJrOQGq5
	Q7VEk0pR6UUTa4EPtHzqr2EqRLdOe8jOMahVI4Zkrao4bTvynXv6RrV0Zz+Qxb6y9Kg7ij/AfGl
	065dhjMML8Mp1DpC/b3za60g6mIoT9gzR4mDatSYk5ceTSUpRpYurdDTpP2RWBvjBfO5f1L7gqH
	UF+ATqAZlGbwjjgViUfj94ym0zn4uT1UrkcNZ9tv6QAjLBld6HyQmaslpQJctkZj0OidEojiqDP
	TYEliv/RdhyYhLtFpmI3DLyqDfFEUcqpby7q3AgCeZxLVO6bkEW8R8W9Jx+mmUmlD5U++6pkxtI
	pCrO6Eu4GmLGDvSC6AD9CoZNGbdbDCSIPOyZDrbseNqeY7XpkpuwvnIpUObg4tIFbz9oLOR6Qo5
	8wAfpZXrDJXQYZwwPaoIlvA2TKDofw+zj2k50jlTW5PtudhImBNw8e7Z0+BfxG4ALbjg/BzST9q
	YfdgQElbvc/+NFwWSO7rN1zZJs/U5bNolpQxP2+G3CCRLdw7SD+dNvWlSJuUNMILoF8v/MZG7jr
	kSEb4L8v6j7j4keBdRe2nghq3OfkYMq57Sul97rrwshlFn/di6GITOOhK4STf2mhrsaztrfbAG8
	pxh02mq6xWkvd52pQytdhRwfrYN70iF/xW5gmM9R2CuCGYSOT4lcgdWeuRzkjZZnqEzb4n9DozU
	6kgocUwMEEXckEixC5XJ9jJRlXI=
X-Received: by 2002:a05:701b:2706:b0:154:e9d2:d741 with SMTP id a92af1059eb24-1b5568a12f4mr39187901c88.8.1796191580077;
        Tue, 01 Dec 2026 22:06:20 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm90498541c88.8.2026.12.01.22.06.19
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:06:19 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 07/12] libjson-perl: Upgrade 4.05 -> 4.11
Date: Tue,  1 Dec 2026 22:06:07 -0800
Message-ID: <20261202060612.3378528-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202060612.3378528-1-khem.raj@oss.qualcomm.com>
References: <20261202060612.3378528-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 06:06:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133817
Content-Type: text/plain; charset="utf-8"

Upstream changes since 4.05 are backports of newer JSON::PP into the
bundled pure-perl backend (up to JSON::PP 4.18), and a test fix for perls
with core bool support.

Use the plain upstream version (4.11) as PV instead of the zero-padded
CPAN form (4.05000), which sorted above every newer release and forced
UPSTREAM_VERSION_UNKNOWN; set PE = "1" since 4.11 < 4.05000 in vercmp.
The upstream check now uses the release tags directly.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-devtools/perl/libjson-perl_4.11.bb | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/meta-oe/recipes-devtools/perl/libjson-perl_4.11.bb b/meta-oe/recipes-devtools/perl/libjson-perl_4.11.bb
index 56fa7f2c1e..1f9286dbe2 100644
--- a/meta-oe/recipes-devtools/perl/libjson-perl_4.11.bb
+++ b/meta-oe/recipes-devtools/perl/libjson-perl_4.11.bb
@@ -11,12 +11,11 @@ DEPENDS += "perl"
 
 SRC_URI = "git://github.com/makamaka/JSON.git;protocol=https;branch=master"
 
-SRCREV = "39bc0e567c202762a575fed2844ebdb941c3ca09"
-# Upstream tags are plain "X.YZ" (e.g. 4.11); PV mirrors them padded (4.05 -> 4.05000).
-UPSTREAM_CHECK_GITTAGREGEX = "(?P<pver>\d+(\.\d+)+)"
-# PV uses CPAN zero-padded versioning (4.05000) which cannot be compared
-# against upstream's plain tags (4.11); the regex resolves but vercmp mis-sorts.
-UPSTREAM_VERSION_UNKNOWN = "1"
+SRCREV = "2e2812bb38a143ef2e0a553104c0a58a693f8ca7"
+# PV follows the plain upstream tags (4.11); PE covers the move away from the
+# zero-padded CPAN form (4.05000), which sorted above newer releases
+PE = "1"
+UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d+\.\d+)$"
 
 
 inherit cpan
