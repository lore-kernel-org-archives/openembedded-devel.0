Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.26837.1798678704986674306
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 30 Dec 2026 16:58:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=m99Vtjwo;
 spf=pass (domain: gmail.com, ip: 209.85.216.42, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so4786028a91.3
        for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 16:58:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678704; x=1799283504; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IMBkpxezF9rCiga74/c3kgaDov0yZYB2Qppc6PULVSA=;
        b=m99VtjwoG9p6xPjKYz1YaDDUW7yL52cbA/bWRZIv2Av7sDaX/XRkt4M25tzik+MoY2
         rKjLX3ePnJhCgnbvpkiO6XOS59x8sMokh2IDZb8ZE19aCFXZbV7GEF02FVmagsUs6vxb
         WCdz6L1N1H04GRi6iOs3Tde4PnR7yQ0Y/yOafB9pjusvxTXMm6i439/hY4JJubSyauZj
         eoQv8H6DdbqxImE4vaI9ujoVyW1gf4vW0qT3nS3mhH+mbHOKJtfbZR/dOersdbk6Wu5X
         mZtZRu7mhjU9A6cDBbS4n9U6lLsZqkrMTKZsl0pF5HqImTKw0NWYoksaW5HSnRRxCbpP
         95mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678704; x=1799283504;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IMBkpxezF9rCiga74/c3kgaDov0yZYB2Qppc6PULVSA=;
        b=JwpeinmfeC2wvIzjW9nvirF9GJ/liNnQFbUkpuGVzgIffnAjnvCNbG5iREGWrByRmI
         5EYXTrtmmjTLFEIUeMjFqmIa2Ty08jAfTnUD6DtG7fD/xkH46Or3q6fKMYSatNoBGMr5
         BAu7nAVwAIoUDMZj2KVrIneMbhdaOXwGCW/Q4ky0LVO7poWefUjBE8M0ATEusqKxIdge
         TmuObzQPraOPIteTOD5nLcdnJk4WQlJeJm4fHc8iO+fQqSxZ8A73WUViVgmgVoSqaFk9
         sgdM/LlCPqJkCyaMKgmBP0LVMtp9RlXEyy4nnSNq4usiwEk3P3u2+Spl7Ca+o1R2a7ZI
         ZNHA==
X-Gm-Message-State: AB4q+uHaHtXpQffc+KPwGwrTiFd7su6sGzvW75U/+NhZg3MfxoL9IXER
	HpGjTjiBWeVzCOdOu6xbNxfbc01lgqshUypmulDHPWo0KFN47c9nAng+jnwvqClp
X-Gm-Gg: AZFdTZfsEu4Dq98jinewP8uEB1ASyzf1j5AI5ILIDKardH5P+Av/j/t4SrFdRJDslNP
	wWhQkuuooDRnL2h4BV3GZlDxjOZtg0EE5qajXIfO45IR+SXBnqTeaXcGHod6ErRzUhIrpAorgQe
	8eseqmAqmSledQQ/3QFHjwYo4Kv9I0rwJNJ5GhQy2K+tH+uRsXuqQa0x+3Wq7FfoSHt14O0wPUm
	07hKwpndPX9NtfIvLaqpCgOifVKqMLazO1PCDVBwQ2sc1rkujCwdaPY6svydSehF6B+75aYX7FK
	lhRIKCs3d90+KZEiXwKJPqCar+2vQmijMHnqLqITZRkyY7+7cPeL0poOc40RaMwAy2ZCKMKKKDK
	C83BrgnXocPUZJ8I2yNici2mE76CNF0VzjBg37UURN1Hh/VdjASpih1mEOd3ObstxAagQBsxRDm
	KdeRVxGtBYbXvH+/pjuE4Lspow8H1q3lGPwmldKoaoFglpBzq8oNp1bc3dwQFk7U5GXIDHr43xO
	sh1B+tcryyDAHfK3ItDm3NYcUIAQySVsi4lsb4NOHHozD9plNb8avRye69/WyXfzIwJJDM3hloo
	DrQqP6WS72+pzdD48lSfhqwUhrkb4Tg114Qq2a3XfG9dBEZLMMcIQyK3GauDY9InJvw79FCVK3N
	AJwmGhXeMK/ZoQBipug2riuxXW/Uw7PgtdD1M7YZxJS7bnn8=
X-Received: by 2002:a17:90a:16cf:b0:3bb:d76b:6795 with SMTP id 98e67ed59e1d1-3bbd76b693bmr16111067a91.10.1798678704285;
        Wed, 30 Dec 2026 16:58:24 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc659bf16fsm11954337a91.4.2026.12.30.16.58.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:58:23 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-multimedia][PATCH 1/11] gerbera: upgrade 3.3.0 -> 3.4.0
Date: Thu, 31 Dec 2026 13:58:02 +1300
Message-ID: <20261231005812.2017834-1-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 00:58:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135174
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

This version includes changes to the configuration defaults, generate the
default configuration with gerbera --create-config and merge the
additions into your config.xml file.

Changelog:
https://github.com/gerbera/gerbera/releases/tag/v3.4.0

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../gerbera/{gerbera_3.3.0.bb => gerbera_3.4.0.bb}              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-multimedia/recipes-multimedia/gerbera/{gerbera_3.3.0.bb => gerbera_3.4.0.bb} (97%)

diff --git a/meta-multimedia/recipes-multimedia/gerbera/gerbera_3.3.0.bb b/meta-multimedia/recipes-multimedia/gerbera/gerbera_3.4.0.bb
similarity index 97%
rename from meta-multimedia/recipes-multimedia/gerbera/gerbera_3.3.0.bb
rename to meta-multimedia/recipes-multimedia/gerbera/gerbera_3.4.0.bb
index ca54cf2315..d7809efc32 100644
--- a/meta-multimedia/recipes-multimedia/gerbera/gerbera_3.3.0.bb
+++ b/meta-multimedia/recipes-multimedia/gerbera/gerbera_3.4.0.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE.md;md5=25cdec9afe3f1f26212ead6bd2f7fac8"
 
 SRC_URI = "git://github.com/gerbera/gerbera.git;protocol=https;branch=master;tag=v${PV} \
            "
-SRCREV = "28361d9e22812c9d7042a85b355a17c8f8495217"
+SRCREV = "e2a70aac1bccce076f800c34191404f2411a634a"
 
 
 DEPENDS = "pugixml sqlite3 zlib fmt spdlog util-linux-libuuid libupnp libnsl2 icu jsoncpp cxxopts"
