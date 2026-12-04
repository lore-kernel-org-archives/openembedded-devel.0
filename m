Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2046.1796344061192290318
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 16:27:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=I3QzXMka;
 spf=pass (domain: gmail.com, ip: 209.85.215.173, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cde5a7d7849so229015a12.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 16:27:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796344061; x=1796948861; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=48sPa29x/FUPICf/hB2O6NAoX3N1oi9qH/E/ci/HRHY=;
        b=I3QzXMkaeiAA9GAaOOgwSPQPj9E5hSzVYVo4aMCkG2Y4nsK4N5Ox9rZ/bTZBW5MnaT
         x3OCQ/zlBpfk1RDQDHUvjccpgy3XWG4xjtSK4XvcogNVXwNZollueCFRXF4dqm00z0ZI
         LG5doRqAxOgcIeNXLnAmjl06z7GEARuFC0wXK4Ip4zIqaLPxMESKq5vEOXm6f6znHRrE
         hMKPAf0gem0pcpmIty/cpFXauTXozl2nhe6ELqdgMob1hXBPdHNZxfTOY7xT+OAh7pcy
         2SBgal7hFjFsgh8GhtuUxmTwn3AW6zkprTs1xPspxT/o0+jtmFt2HcR8Z1enFxZPvjuS
         5Qtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796344061; x=1796948861;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=48sPa29x/FUPICf/hB2O6NAoX3N1oi9qH/E/ci/HRHY=;
        b=byTkuJ/nKCzRTEy+ZLDzeeCvFGDGAmyCxMM/D6JxjVfdXV+017f4W9qsKCAXq+bcxE
         jlMUqPsncjswVe+prbj8iNR2ox8XfUcIXQgJPEk1ABzvJl2UeGPxoXkt8HRVSaXYQIVx
         vdvxCguseSvwhGR9hrioCos2V0HGgqR9CQ5KxVxsp01cYCcavrle/M9Q5M3aKOla3WhH
         qLwAMS8G9NM6McEvIFxA2AcoEZTHC1St5mcICBJR3BRQ7lcpPhF0YOHp9U8ePDeyMtV+
         gvgqPaz6YnowwWrDZqH5mj07MKXZFxkgCKSfbHpd/FU33kRZDNCXX+uznhj+xi0M6DzK
         1okw==
X-Gm-Message-State: APuU4Z+JSdIwZwCKYcKKf2GBh+27J6uaH9mb0WahD9L6I2S6ospPQnKV
	27zMxSm2d0PotncxlYVQzFEHDrj0/Z5E32zSr81hSZY6J621IFNUcW28nPfMJg==
X-Gm-Gg: AZFdTZeCX3Y4ZZfeHhDmw4kDNV+L73BVFOZrI9rRuQ9Rwpm6QIksc0GW4lMz5wZyxZ0
	xPRh8fvuZo/rQLdm3CxczfXhDKo2mZZChXiF+gzEBUfmENdT/SGE5UHycZfg9og1cOVpK2V7Il6
	Z1HcddY4zEbWER5DkXaq11Hqj81snmyhcK6aYUOGVNae+c1LVNFqoWhz6nsAZwv//7VO+0MRLQ7
	ck0BLEeOeMQF8y0xssgfRJcgxbGuyOI+UDAgNztwG+IxQMOmodVN1uQ4rlf2yBB1I7RvJxZCTL2
	qtJT/93193v568HbOE+ejI7HXsdei+YRCp9no+lOsYsiNnoJ3NO/X18TTNio3g57i6Ttxhw9dra
	BNCyUKAoS+dvfa4u969A4cETpGcwTvsbB4il0PZpCLs5jhhmOjeE0BC57lEB53TXjMD5u6PqLmw
	ahgDAd+iEQ0kuG7m96DH+Fw6G4aXSpExDiwlDMwpJtnIopDAeerL5b5/Skrw9D1NI8LTjGInEMw
	7d9oimmdqKLjTp5u9Lsf3RKPT/jjyzusmq4Qb3YNhcZPVODjp6r9s7FpViMRnQqAN84J2WHulYG
	65qameqqb3Jt57uHwQCy66YPrgdzk48u7x5ZqzccgDTI6KNcrN7w+3u6EFTzWKH+RmZzzxQsg7Z
	Qp2QCiH+b4uAJwY78a6UfKbG5GSh2sWdTwKSElEuYv9g=
X-Received: by 2002:a17:90b:3146:b0:3a7:250:333e with SMTP id 98e67ed59e1d1-3b5e0692ca5mr177377a91.11.1796344060546;
        Thu, 03 Dec 2026 16:27:40 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm6699486a91.0.2026.12.03.16.27.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:27:40 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 5/7] python3-matplotlib: upgrade 3.10.8 -> 3.10.9
Date: Fri,  4 Dec 2026 13:27:21 +1300
Message-ID: <20261204002723.1372667-5-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204002723.1372667-1-ankur.tyagi85@gmail.com>
References: <20261204002723.1372667-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 00:27:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133994
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Refreshed 0001-Do-not-download-external-dependency-tarballs-via-mes.patch

Changelog:
https://github.com/matplotlib/matplotlib/releases/tag/v3.10.9

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...1-Do-not-download-external-dependency-tarballs-via-mes.patch | 2 +-
 ...ython3-matplotlib_3.10.8.bb => python3-matplotlib_3.10.9.bb} | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-matplotlib_3.10.8.bb => python3-matplotlib_3.10.9.bb} (94%)

diff --git a/meta-python/recipes-devtools/python/python3-matplotlib/0001-Do-not-download-external-dependency-tarballs-via-mes.patch b/meta-python/recipes-devtools/python/python3-matplotlib/0001-Do-not-download-external-dependency-tarballs-via-mes.patch
index 144bfac185..df1eb6f256 100644
--- a/meta-python/recipes-devtools/python/python3-matplotlib/0001-Do-not-download-external-dependency-tarballs-via-mes.patch
+++ b/meta-python/recipes-devtools/python/python3-matplotlib/0001-Do-not-download-external-dependency-tarballs-via-mes.patch
@@ -19,7 +19,7 @@ index 763362b..74ecb13 100644
 +++ b/subprojects/freetype-2.6.1.wrap
 @@ -1,10 +1,5 @@
  [wrap-file]
--source_url = https://download.savannah.gnu.org/releases/freetype/freetype-old/freetype-2.6.1.tar.gz
+-source_url = https://download.savannah.nongnu.org/releases/freetype/freetype-old/freetype-2.6.1.tar.gz
 -source_fallback_url = https://downloads.sourceforge.net/project/freetype/freetype2/2.6.1/freetype-2.6.1.tar.gz
 -source_filename = freetype-2.6.1.tar.gz
 -source_hash = 0a3c7dfbda6da1e8fce29232e8e96d987ababbbf71ebc8c75659e4132c367014
diff --git a/meta-python/recipes-devtools/python/python3-matplotlib_3.10.8.bb b/meta-python/recipes-devtools/python/python3-matplotlib_3.10.9.bb
similarity index 94%
rename from meta-python/recipes-devtools/python/python3-matplotlib_3.10.8.bb
rename to meta-python/recipes-devtools/python/python3-matplotlib_3.10.9.bb
index 8489b91402..2f0cfebf46 100644
--- a/meta-python/recipes-devtools/python/python3-matplotlib_3.10.8.bb
+++ b/meta-python/recipes-devtools/python/python3-matplotlib_3.10.9.bb
@@ -22,7 +22,7 @@ SRC_URI += "file://run-ptest \
             file://0001-Do-not-download-external-dependency-tarballs-via-mes.patch \
             file://0001-Change-types-for-width-height-to-match-definitions-i.patch \
             "
-SRC_URI[sha256sum] = "2299372c19d56bcd35cf05a2738308758d32b9eaed2371898d8f5bd33f084aa3"
+SRC_URI[sha256sum] = "fd66508e8c6877d98e586654b608a0456db8d7e8a546eb1e2600efd957302358"
 
 inherit pypi pkgconfig python3targetconfig meson ptest-python-pytest
 
