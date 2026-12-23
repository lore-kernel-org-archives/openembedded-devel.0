Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3899.1797998910335759033
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:08:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=lAEIc0k1;
 spf=pass (domain: gmail.com, ip: 209.85.214.171, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f712c0186cso9493135ad.3
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:08:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998910; x=1798603710; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wMaX9lB23Z7VIbWaNgCkPeHrvjSjFJCFbWKuYuF/8HE=;
        b=lAEIc0k1qMnKZ4ErduK4dBQZNpqF/nj7krtrfmywjD2TTDQL9Nfi2+toZW2zMrkn0b
         ht704vJh94GSqPdI+YttFDj6BCgKEsuD7rQsKMlBgwBagK7ggTVwJ5d6jyR8BSrI2saP
         IfJ+d6pac4TX53nvs8HW28yUB1dpIRTjtjiqo3ZfaZ6+BYeNBkMi6C4Ev7fCBatplxTv
         Rb2UkfhsjX5AUjpwA/W3D0kvLw6fpUuwiVU5iLi5eAzWhbATr5VJInEFKgDWNukSuOD/
         MwXuZlvEPmeRsatC0PSY2YTLsx4OV4nNOjbSelmEQrX9scp+UO7EqlElzzvsyGisYZXY
         iTSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998910; x=1798603710;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wMaX9lB23Z7VIbWaNgCkPeHrvjSjFJCFbWKuYuF/8HE=;
        b=cPyvVcGh02RJQTU6dPyTkzbjQfueWNl0ehtU9FbRo67/XduSPgrsDpOR5pd4YMeN7d
         /tudZ614dRIB8t73aNZHhra38ny5Yq9qA9bhfZS/TaImpFV20fGfFb3JyDDs5lwGFWJs
         pXha8s9p+Q4OpqvpWRpkRd4BDqZ9WZQcX2dsKG4bqMzFksbE5An2HB2GNPgVisSZsKv8
         E3xtSBG5X3UpjJHOGntEY6Z6L950IzfB3oYRovV1XKz/1QV/VpXHVsB/ow//AwCRULep
         oI452YszOGr/QeqHw6Sa7MVIVdEPLSwg6RwGN/Et3IKL8H6NwwcAaIvYRO/UkuuMr3FO
         qrHA==
X-Gm-Message-State: AB4q+uHWdVB1Nbt75Ng1V4uZ2bCSSZPafVP+YbOTO+iT0eL+wOz8MJ8k
	RtzlfNerq8LZfndUxW4kh7PpN5pC2J99U4byAxnTSrQxMUXWhKEwh32jGbVltQ==
X-Gm-Gg: AZFdTZdXL7ZlxtS4moAesDLhki9F06tNX16Hn9dYWjAV032u1R6/spuoDw3JesNAan4
	ejLIorgZJz2uICXjIQ/29TLjnsVZ4veHNYOqtak96kwM9KWfcq48d8A/7BaoEkdrQvvhAl3o6z8
	kxRpVDwe59mpFVw/BnCtBk3u5YF50IJ3RU6yaA0EnVK0vSNdNpzjPCOKH7jxs0qWRtArwSrGsDp
	2RNzobD0Y7m+CGB3V8kEbT/JuT2uD0HKMfys+YizYELTexZXsYzm7v2+/RyF3VGCOpz9yXKrvvG
	De5kvYczfLnR/mDL/RzdjZirIr5ZmkWhB9uB3V7tGLLYGWBTJMYxgq8rTAA5tm6N8LIvxmQ7XdY
	k1S+CzG8/xGO8IOaBQxGPBV2qALK1xjMOsf/3vFf70dDUwrIpuxYJWM2SnNYH0k3C5c1IvBuObo
	XUsjy4zM6Akz9pmQjn3OFVK95gbK7BvnCQ+uLBYjBO9KG+MKk0P4DA3duqt4R1goQprZddX7O9a
	iqA6BmUJgwJVOuHPxHf/9Jp/rcmjiHnQKHFVt4cZp0itDDKlN214nGAhsDEOaSK9tDaSnaVvGCc
	cQwS351uThN1NraBKz7b3E7SPQi6ncOco72NQn8GVFLExJQoQYwkhSdmPvos+wPYqCa6X2kQEIb
	hkB3kXQ2ZkKrANYSVDiHIzXh0HnWn2JcGjRWXHToTZESGkQ==
X-Received: by 2002:a17:902:f687:b0:2e6:913:57ed with SMTP id d9443c01a7336-2f77228e312mr38177615ad.14.1797998909581;
        Tue, 22 Dec 2026 20:08:29 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.08.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:08:29 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 17/39] python3-google-api-core: upgrade 2.19.1 -> 2.19.2
Date: Wed, 23 Dec 2026 17:07:11 +1300
Message-ID: <20261223040733.814184-17-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:08:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134910
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Bug Fixes:
* Fail gracefully if could not import rpc_status module

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...e-api-core_2.19.1.bb => python3-google-api-core_2.19.2.bb} | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-google-api-core_2.19.1.bb => python3-google-api-core_2.19.2.bb} (80%)

diff --git a/meta-python/recipes-devtools/python/python3-google-api-core_2.19.1.bb b/meta-python/recipes-devtools/python/python3-google-api-core_2.19.2.bb
similarity index 80%
rename from meta-python/recipes-devtools/python/python3-google-api-core_2.19.1.bb
rename to meta-python/recipes-devtools/python/python3-google-api-core_2.19.2.bb
index 84b384e8ca..1e690cf0bf 100644
--- a/meta-python/recipes-devtools/python/python3-google-api-core_2.19.1.bb
+++ b/meta-python/recipes-devtools/python/python3-google-api-core_2.19.2.bb
@@ -5,7 +5,9 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57"
 
 inherit pypi setuptools3
 
-SRC_URI[sha256sum] = "f4695f1e3650b316a795108a76a1c416e6afb036199d1c1f1f110916df479ffd"
+SRC_URI[sha256sum] = "ca07de7e8aa1c98a8bfca9321890ad2340ef7f2eb136e558cee68f24b94b0a8f"
+
+PYPI_PACKAGE = "google_api_core"
 
 RDEPENDS:${PN} += "\
     python3-asyncio \
