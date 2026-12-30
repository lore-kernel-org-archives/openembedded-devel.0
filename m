Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.16010.1798641177045535298
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 30 Dec 2026 06:32:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=LC1L9xFI;
 spf=pass (domain: gmail.com, ip: 209.85.208.51, mailfrom: t.f.g.geelen@gmail.com)
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6d695597f12so5319064a12.2
        for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 06:32:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798641175; x=1799245975; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0fbqP7BJRPrhL8yRoxVfKOgqB5sEjYG/rLYt+2mPFLU=;
        b=LC1L9xFI1+/TEjknP7GEBzeYAod3UE67xKhdB2UP0cJZeKMZNZEk8Uk/Xai0xZdVF9
         bNoiwSeJZMomcnw8c6Mp/JQsughjmjXOAXOXS0IPHWgVzPRj7yV5IqEysxUs2lzmCaSR
         FskT8wluan0km8idy2JWERleHSEitUgakaLNWKhrTn2KQLAigP3zYc7VLLt8OAaKKw3X
         A3pIE8QYnmJVUwOiq1cKJxEfkCN7Wy4xppXxrlXRqRYnS+fd+TZYvFLKWImXKggq3iPP
         UhpU/2/iH7iU8idZU7SVHZ+VTJeEnOYoB33oCItQM3U8SpPSnkX6DC7TcdoXmhInME/l
         HRJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798641175; x=1799245975;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0fbqP7BJRPrhL8yRoxVfKOgqB5sEjYG/rLYt+2mPFLU=;
        b=DSMoHuHEAgRSLARE8WeiikLSt0DPQOySt5fpB5YHTn+In4NGpyXS1lXSe/OiAvyKp2
         r5dRR8R/80hfDBtyVHuBnMvlswhtX+Nz6y9jtIjjZEDrFgpFqWBByIhd6B0DC6e6E8CZ
         XSJ4A6bfLzQZCSDpH0peDaeA/R8Az2QNjFerQbLQO2V+4NbfrnQDyKpL2H09M8KYTLuU
         QkvC4eMRAAGXOswOUi7p+FPd6qsXcmeh7WrJz3gISRYqyr9nNG/GUHatDSiOQ3eAUbjg
         LTYzFDTPXa+djC/7HM1FTiMgxo/cHlo2q7w2XsLmDn1g1riU8PPchKLgd/sMCPBbl7B8
         TwiQ==
X-Gm-Message-State: AB4q+uEIHDakPRmgk/6MHTDngq4D9xYjLudpI2ezpA65T2PHk1G6vniO
	OVOO3bPBgp2A1dPsV5FQApSwaAmxZveScRZNw2baJTCtRiZ8KL/Ni9ObK08adA==
X-Gm-Gg: AZFdTZd9QnMIKiw/GEVLU9Z31obDbUwrkats0ISz4yTS7qq8/Ibsu65+7qCzN72M2NY
	+54/AyMGHrYQIp1bpuLyV7jbiZfqwmdAbS+BLyDX30e/a5WuXKYU75TWEVXP0b+7q1/MspBU28k
	3DOOzR1amUKHkPxpwYxVlSWRc+bPJQ009uuqqYxQ0NYyLeGPmbf9GMSjhZeTPKRgw74DVPRUvgY
	ezswIMIiRTpjzbvRM+h9rbGEYNf2uNkEJpOxl2k+ka2BQdwKl9GonBlnDMIB2w556APzogn2khk
	zgsmFsyKzosLsD1v82h7bwUkic2EBIsU2aYXeu/yX/h1Tsqz4kB4+ovjh4p26aoxTMYeE53xjpw
	DeDzDwaAuy1+yVZ7b50ckK0i4X0ZoJdS56v7r/GGgSY3auc5qmA+4rr+Pc5ftPDsL2bZ8wCMom7
	Gdr1hRVoovVXcgzj28Z+fJTdPsLO0PrUHQq+rIUfNDbT9+OZ2soGOODNS6ze0lLHrhcdRVTacwN
	7gd+mWpqueEnS0oNUjzhz9eUdFVwAtJTFmswEjLnAp927ceUh7+gCv11gV/NNk7F7h19sEx4ax5
	SnNMBQDp25jlGnguefZ1CmTThVhV0W/ys4REZCfPN4dHVGLhAkBRxOnkG9ZonCpuA2YXc1V+3y/
	wKfTDXAdtg633KhWxBseBM1w48TTkKyqz9vJ+FWgDoMMUtYA=
X-Received: by 2002:a05:6402:c4d5:20b0:6d2:bbaa:a75e with SMTP id 4fb4d7f45d1cf-6d2fef259c9mr9369763a12.13.1798641175167;
        Wed, 30 Dec 2026 06:32:55 -0800 (PST)
Return-Path: <t.f.g.geelen@gmail.com>
Received: from control-center (21-174-98-95.ftth.glasoperator.nl. [95.98.174.21])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6dfc85045f2sm1451233a12.16.2026.12.30.06.32.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:32:54 -0800 (PST)
From: Tom Geelen <t.f.g.geelen@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tom Geelen <t.f.g.geelen@gmail.com>
Subject: [meta-python][PATCH] python3-isodate: add ptest support
Date: Wed, 30 Dec 2026 15:32:36 +0100
Message-ID: <20261230143235.3446795-2-t.f.g.geelen@gmail.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 14:32:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135171
Content-Type: text/plain; charset="utf-8"

Signed-off-by: Tom Geelen <t.f.g.geelen@gmail.com>
---
 meta-python/conf/include/ptest-packagelists-meta-python.inc  | 1 +
 meta-python/recipes-devtools/python/python3-isodate_0.7.2.bb | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/meta-python/conf/include/ptest-packagelists-meta-python.inc b/meta-python/conf/include/ptest-packagelists-meta-python.inc
index 8d34e31e63..7435ddd2f2 100644
--- a/meta-python/conf/include/ptest-packagelists-meta-python.inc
+++ b/meta-python/conf/include/ptest-packagelists-meta-python.inc
@@ -66,6 +66,7 @@ PTESTS_FAST_META_PYTHON = "\
     python3-inotify \
     python3-ipy \
     python3-iso3166 \
+    python3-isodate \
     python3-jdcal \
     python3-jsmin \
     python3-meteorjson-orjson \
diff --git a/meta-python/recipes-devtools/python/python3-isodate_0.7.2.bb b/meta-python/recipes-devtools/python/python3-isodate_0.7.2.bb
index a87373ddd4..4ac1c433d5 100644
--- a/meta-python/recipes-devtools/python/python3-isodate_0.7.2.bb
+++ b/meta-python/recipes-devtools/python/python3-isodate_0.7.2.bb
@@ -6,6 +6,6 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=0f15bda312de78bcdcac1df0dc536f48"
 
 SRC_URI[sha256sum] = "4cd1aa0f43ca76f4a6c6c0292a85f40b35ec2e43e315b59f06e6d32171a953e6"
 
-inherit pypi python_setuptools_build_meta
+inherit pypi python_setuptools_build_meta ptest-python-pytest
 
 DEPENDS += "python3-setuptools-scm-native"
-- 
2.53.0

