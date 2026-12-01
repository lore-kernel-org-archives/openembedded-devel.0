Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.21194.1796157118640554403
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 12:31:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=Ff36mXOA;
 spf=pass (domain: konsulko.com, ip: 209.85.221.43, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso2021013f8f.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 12:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796157117; x=1796761917; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m6C5yUWR7x4a02PTLcxzjoQD+l0XvIYipV4C6Zv4+yE=;
        b=Ff36mXOAeWDgnrEtv5zhO53pmWpRrZiad4ucRMzW0Alvj77ksmhXNOG7OuMB9x5YoI
         OQmbkgcMm7iVaFoPxXLf4DITy/cSssYKe3aXj00iP5ZXfhd4Ob5EMpxtI415TxgFimuo
         R/IO8V8tbERAgcxleAUmXLkhr4hJv9VtRoVYg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157117; x=1796761917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m6C5yUWR7x4a02PTLcxzjoQD+l0XvIYipV4C6Zv4+yE=;
        b=ULRfjy3Fx9SebCjkr+x79lc1Adnm6OzB2NMRJ1gnw2+zMOFR+L2gD/XwCtB4OHlozz
         Qbj/KQEw24RVGzOf2YYX7NkEw6FnnRw1+Q0UOcaKvzAKHmKifJHlwjQJszua7aq9XVec
         DSOVAUzGhSWa87ShK0NIKqWFsUuKw9+c1MQPoCGlXWJlwGdNINDSWgf9JHlL5aRkdjMc
         Z1dFRM+PKH8dDQpZY/nWC0gM/ZOns5kDbjdObSryT1sM7kt/vj4cDKkcSTtlQxPR1dYk
         ItZz7Q/FkZoD2SNoYFdjh8KkjxSDLX4TX+ru/KyQ9vflcPEwCJuWs5aunaxRSW44BXsw
         ePKw==
X-Gm-Message-State: APuU4Z+H/oLapPy93SrA51CpVUfKnO3b7wpgBGx5CUSbC13n8T/HXDv5
	gaj6dvfuiuvGYGBs76jUVqKkREglY9ogxjky2d9TeFwRxc8RTpJ3fYVgb8uNcanrLZjtjALvM4s
	JiT16
X-Gm-Gg: AZFdTZcwno3bxzw9/VYtp3T+DasQLrOskt0kYgII7WuxMtRbia6/Bwjcdc0dYN4Rwqd
	OGemm15Ny+HpQUjSI1pbcjGUPFtN1fbP0dtmuaK7SyNWhRJvyeWxUgRNw0bfFpCcs8Ix/qVFwYV
	Y6LEy+C23BkZ1e9x0GMWFzlWN5/DT7UTE9h6M53cnvxK7Er+J6EgfxQyD4kVdaO0kVGkHOWTCUf
	S4M80CEyEqkqL7ZL8GnOEsbsKu4He5m+8bbuD9TJUnVY5MUkkcX7r1MK17vgg75NgEkTO0vhQF6
	cBAlvKozECI3PP97YemjYddF4UdUUPPN+iMGZJJQxnICrXbK3l9FWckKtEX8YAjKylyIqjpz9ZF
	TB33TjEz5bBED8wV5YH7vGxlRtcrPCg2v1Ilpg7WWeeEM2WB+htzKKqvTWy9RX+WH0yVVCTaURY
	yfvmse3yVezS51k6oFe3XSoHEEokI80ivusdgrI4C5KlKpHmbxxn0/hptvyBBzhZPv+5XrF5I6e
	6BXbWR3j29ysylpIrWYsqdtb3B5oiMIzjznY9PPAaeVUcQjRYlNl77p6NHE8hqc9Mp719BCOUKj
	YtRQy6gGTZbDAjAmcfTGKqxinHFwDduvyF7eHotqP3pEkZdVJSt+rcO9fBMr2FEz9JYHEdIK0bI
	XWS1023vqEZJpHyBQ3JSATS0tcxfocV4jw2vYdIZ3u82G7ArCKoTHVg==
X-Received: by 2002:a05:6000:4b1e:b0:493:2eb8:e7fb with SMTP id ffacd0b85a97d-4abb6930039mr67527874f8f.41.1796157117015;
        Tue, 01 Dec 2026 12:31:57 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110d56sm73312377f8f.40.2026.12.01.12.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:31:56 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 06/18] python3-grpcio-reflection: Upgrade 1.85.4 -> 1.86.0
Date: Tue,  1 Dec 2026 22:31:33 +0200
Message-ID: <20261201203145.3954930-6-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201203145.3954930-1-leon.anavi@konsulko.com>
References: <20261201203145.3954930-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 20:31:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133769
Content-Type: text/plain; charset="utf-8"

Upgrade to release 1.86.0 with the following Python changes:

- Fix GIL deadlocks: Release GIL during
  grpc_channel_destroy/grpc_shutdown in Channel close.
- Fix ARM64 Windows compiler patching wit- setuptools 84.
- Fix the ordering of status and details in
  _NON_OK_CALL_REPRESENTATION.
- Raise ValueError instead of crashing when credential factories
  receive None.
- Added Python API to retrieve library version of grpcio-status.
- grpcio-tools , grpcio-observability: drop setuptools from
  install_requires.
- AIO Part 6 - Type Hints fixes and add Pyright for all aio files.
- AIO Part 5 - Type Hints fixes and add Pyright for all aio files.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 ...reflection_1.85.4.bb => python3-grpcio-reflection_1.86.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-grpcio-reflection_1.85.4.bb => python3-grpcio-reflection_1.86.0.bb} (80%)

diff --git a/meta-python/recipes-devtools/python/python3-grpcio-reflection_1.85.4.bb b/meta-python/recipes-devtools/python/python3-grpcio-reflection_1.86.0.bb
similarity index 80%
rename from meta-python/recipes-devtools/python/python3-grpcio-reflection_1.85.4.bb
rename to meta-python/recipes-devtools/python/python3-grpcio-reflection_1.86.0.bb
index 7ba5b56186..7da0160999 100644
--- a/meta-python/recipes-devtools/python/python3-grpcio-reflection_1.85.4.bb
+++ b/meta-python/recipes-devtools/python/python3-grpcio-reflection_1.86.0.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=fe8c552b7748e45c00ac55ac0257f6c9"
 
 inherit pypi python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "f4704dc50f5d971ba27a11b35c79b0ee9d5f4ff6ced9f232502dcbbcdf4e7298"
+SRC_URI[sha256sum] = "aa88def5a822544ce85bc2112a10e1629fe8a0b6d98b2acf9831501a013fac8d"
 
 DEPENDS += "python3-grpcio python3-wheel-native"
 
-- 
2.47.3

