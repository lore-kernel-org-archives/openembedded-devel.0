Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20835.1796157128840513183
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 12:32:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=ksiVoWht;
 spf=pass (domain: konsulko.com, ip: 209.85.221.51, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e47347279so7510957f8f.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 12:32:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796157127; x=1796761927; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=elcFPHW7aXIQOIBGHd1t8Ri1e0k59V42rMWkDIzWnYQ=;
        b=ksiVoWhtRwlzi4VoEizj/kboUleaL5jDAHH3LDolZsJbvfxrZ9IamRqncLjQNt/Kun
         MIt5XLpg9DV1RoqFIHi1ByBojDveeGG1YwMilXVEW+2nyFSbiSasvOYhfrL3KI0c/f5u
         +zcETkDZ5qMKoThf9832qOhqHt9rpD4axp2uE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157127; x=1796761927;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=elcFPHW7aXIQOIBGHd1t8Ri1e0k59V42rMWkDIzWnYQ=;
        b=bDsjkUwNMqcKpl4DAnn5MtY4W7KmGZKT2aNfuQqCGzKxwY88qZfTOt0f8kYe8OSKc2
         8JOpnn3kscUZED+xnPvI237SQoDb7BblOQ0xc8RI5D0U41OgY1hik92wy929iAlItguK
         FlW0j89P7PgrPPvr6ExYTKynD+qSATYVhVUanZC3VfzDrWwojKdcgdJ7PC6PV7dpqsmt
         4PEqNi9oLWM5DMmtyek/o+URtNW50T3fZ3V5E6OA4WmuRdcGrFPoBSevhAsf24IvyyHx
         sttZo7R9V0EOZVDIfXISbr02Fqk4mWzpsBK6jL5VnNqf1hCN8esng1WzFcCuItnsfHfl
         j2/w==
X-Gm-Message-State: APuU4Z/pfQ8b4YxQr9C6Pll5QV0Dyz9QscUzLcVdMYLg/QUgn0HkkbLL
	nqQGpv9oLnVd9CFZVIW32uLB2E+9bIU0c6suOpftfWRQkirAp/vG/FUrHkuZP+OR9KR6geLKRyL
	87FJy
X-Gm-Gg: AZFdTZc74KiVdufm9p2oyJsfSalnILmBs7nywZp8eg2Jof5FYwVEGXI4wNbI/3FeNy2
	ZceVrIjslTnSkOPTTATUAkpaUhX7cHMkicJeTy+qRTJgx/Ml4bLAzjqyMIpcGfhjLcxpREuQi99
	IToUDJJYMf95kAObRRlYtOd+xQxS4AzR3WtHEBz0iEgrlAJI9EW9udAtnxhgjCNpua2TOjoZhmZ
	qECaq9QcHvMeUR8lv7fnp2ojTLrqXByU5H8Ipy8/ivNNpvqxSkFadhxOyAe51mlzVAChPU2YOiw
	Gg9A2Wu9QnxcAF45eISO9BKUvxPF2fgPy7mGEG4vq/PnsnWZFf/aj3X4ykhRMwRoUjvXt5YJ98j
	+RepFgwgMXvpZFU9c00b9dP0lcZRUVWUX4T2bg+KrPN2GHdDL7FcIj9AxQWnA4kXcFPHsrcrUx8
	brPGtxdZGZ1qKaFJ3veu1JCoRa1z3QmfjBXUcxfZ+wnWO/8zLtcgsrpx9WL0zZTF4SvBpvrFhqR
	5GWjN+PqGpWsQHjJ2EuuFg8QAv6i8KVyll1kPBAmuX/aEUyRfhjaqXK7uslhAZGTDU3+MDP9IFm
	0j1bD6ItBSzub5RyfnPa0+Kt/FZNk5c5Oro89HBJCJ972yKJjeLkKVsF9TGkgLR468Ew/AHEXLv
	1e8+WJ94sePq1Kdbi+G3JzpMpM+aIYoj9/SMNvhwQKg5ThTOssggxLw==
X-Received: by 2002:a5d:5888:0:b0:490:a481:7ac8 with SMTP id ffacd0b85a97d-4abb532ea79mr70690506f8f.29.1796157127133;
        Tue, 01 Dec 2026 12:32:07 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110d56sm73312377f8f.40.2026.12.01.12.32.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:32:05 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 12/18]  python3-opentelemetry-semantic-conventions: Upgrade 0.66b2 -> 0.66b3
Date: Tue,  1 Dec 2026 22:31:39 +0200
Message-ID: <20261201203145.3954930-12-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201203145.3954930-1-leon.anavi@konsulko.com>
References: <20261201203145.3954930-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 20:32:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133775
Content-Type: text/plain; charset="utf-8"

Upgrade to release 0.66b3.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 ....bb => python3-opentelemetry-semantic-conventions_0.66b3.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-opentelemetry-semantic-conventions_0.66b2.bb => python3-opentelemetry-semantic-conventions_0.66b3.bb} (84%)

diff --git a/meta-python/recipes-devtools/python/python3-opentelemetry-semantic-conventions_0.66b2.bb b/meta-python/recipes-devtools/python/python3-opentelemetry-semantic-conventions_0.66b3.bb
similarity index 84%
rename from meta-python/recipes-devtools/python/python3-opentelemetry-semantic-conventions_0.66b2.bb
rename to meta-python/recipes-devtools/python/python3-opentelemetry-semantic-conventions_0.66b3.bb
index a5bfd9b413..e6e9759225 100644
--- a/meta-python/recipes-devtools/python/python3-opentelemetry-semantic-conventions_0.66b2.bb
+++ b/meta-python/recipes-devtools/python/python3-opentelemetry-semantic-conventions_0.66b3.bb
@@ -5,7 +5,7 @@ observability framework for cloud native software."
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=86d3f3a95c324c9479bd8986968f4327"
 
-SRC_URI[sha256sum] = "7da5f1a5dc4383eb66711d4d3d3e71824d9403ac1559fea021cc103c1a4c4976"
+SRC_URI[sha256sum] = "4577d01d9310ac84eba75eee1a5d8ed8ba98c5381606b5eed8d463a095971fb1"
 
 inherit pypi python_hatchling
 
-- 
2.47.3

