Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4355.1796376379010565495
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 01:26:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PpgxjnOw;
 spf=pass (domain: gmail.com, ip: 209.85.215.179, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cc751eddf25so334267a12.3
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 01:26:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796376378; x=1796981178; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PxiQxvi+vXbSTvzYRDGPrDEoCSJy5NVINuSEFIiFoGA=;
        b=PpgxjnOw8Rhc8ifFDbUke+5/Asu2aJmtyo4o16AWxuEKuojTVSk9YfjQlqUcYC8K4a
         i+sosng1RNAl5jRLjE2kuzb3jAqTG1Nf/VgRilHFRDszGCdNSP8ZtYRsDhrMmwI88hlX
         Jc8nTIhFr/LLlAfbQD20Cmc43skbajtPMaRxmUNN2siD2MGVZTQQ35jocjZ6WnWczbQL
         n2MRqAJp4tQb2EqYTtAn60ky4YMtoyf3/0LrzWRUfxQoNH46aNC/N2FR03Eb/neGwVlm
         N6l6OGQp8JuRXDcg7gNpLc8ZzPygqp5mSkNQWhk3x6oGXjBNKhRUftBsAXOHOUS+eb64
         sOJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376378; x=1796981178;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PxiQxvi+vXbSTvzYRDGPrDEoCSJy5NVINuSEFIiFoGA=;
        b=cdsbLxQ1ItlVZhcp6tdYjEOp0uA8xRQfE48QEE+xB9+CiTBuvjCUF+AYHc4K/2gs5C
         Cmo4kzP5be6siot/1B7TNmQIKMwrxA9Qr8WfuM88SymJLowNaoDl8fMGyV9KmBYtMvQE
         fhr3BJ9tFyMCKi1Ao4xwGW+fgeOfzm5Q7cL7RNZzqoISEdZuk4LNQ5b+AH10mY1fSn9q
         mmXKbcNjHpZ1lOJ409bTzv2+aUQBJUrRWUwgSAuVRdjuK0rnjlFrkCBD56DfwhXryzX6
         Qs5GDs8bGzmyAHgdcq6l77TGUBeZ2i2Su+5PmcaDOKP/PberuAPNhO8jn45m0oHVUOov
         k5jg==
X-Gm-Message-State: APuU4Z8aWG4DfN6gQzDSck3M4BJB05/1SC2dc2yPYCpPsC3noAmPwjAL
	w2NH7CQZ6WHJUhXD14kgJ3dpjBFrVwDISEptLFaVHr2d/+W9ouQ1sp8jklhv8vFl
X-Gm-Gg: AZFdTZcNNV+In6dNnJ8Lg3lvZUxmdw5HbmpkEEepYggt0tzVTVWlgAU8QLZmKvLpkik
	ZBomEcBvb3Yz35AFDwXnCIVpmwZZuQTXeD2iuloJdmXqF2sOwzgwKF6/OQreBR2DaKPY66aAZvT
	Y9iLywyoK4hjOUylO4SK7U7Eegx3cDp+GUquLlbcvojHzGI2QjZBQnNO4ziPssGsR/7uWsB2zzd
	6wlkioKAWwFqx6G7PBRV4pk0L3VdAyyv4zkzZx0zuTm1e2GNEl3vkJZGE115HO7wAFvu/LCSrQX
	Z37wkxosUBk22dH/xysm0PSTwfR8xuYTPdz4nylNU0Ne/4VcosZkBwOpNTFxRXxbMWNQ7FzWkpm
	9ZBEimtc0wKWHMPHiQ2fjlz6jycKRxbOCnJ/HNs6l+9SV09+myCy3dJ7YbRJf4pw78Jsd2C0tRa
	TbqbUj//g1LXYbVcaJzYN/xVA2z1ijdGyUY+NCClXtZDfl6AGW7FCWPQU8+g7/8QaJuti92iuJ9
	gWgPk8P2Q4WOHhTdVF5tXnPpcLAzFfSWraYm5sOm0xzV7M4BWopOYkzNz4foe0pOwZAyRq4HfTw
	ZobmAsGdrVr/RCYKLDJQAKyEbg3K5kbcKTolpiw/rWybYhhBfj4TMd8SoYhscUtvlxfoFEDCGM9
	Zes5O8GHxEKjj7RAcSHhzZa1pG7KURWlo26BunKh2/+k=
X-Received: by 2002:a17:90b:2882:b0:3b4:fd89:5f54 with SMTP id 98e67ed59e1d1-3b5e0684d44mr1183842a91.44.1796376378056;
        Fri, 04 Dec 2026 01:26:18 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm8472029a91.12.2026.12.04.01.26.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:26:17 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [oe][meta-webserver][blacksail][PATCH 1/10] apache2: upgrade 2.4.69 -> 2.4.70
Date: Fri,  4 Dec 2026 22:26:00 +1300
Message-ID: <20261204092609.2479561-1-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 09:26:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134017
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

- mod_authnz_ldap: Fix crashes in 2.4.69 reported on Windows
- mod_cgid: Increase limits for number and length of environment variables,
  URI and arguments
- mod_substitute: Fix an integer overflow that can happen in very special
  setups
- mod_cache: Do not store a response whose "Vary: *" was set via
  "Header always"
- mod_dav_lock: Fix a heap buffer overflow in dav_size_indirect(), which
  under-reserved space for the stored key length field, written as
  apr_size_t but sized as int

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit c61d7f4e640783e7c4658f9a9605435037bb566a)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../apache2/{apache2_2.4.69.bb => apache2_2.4.70.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-webserver/recipes-httpd/apache2/{apache2_2.4.69.bb => apache2_2.4.70.bb} (99%)

diff --git a/meta-webserver/recipes-httpd/apache2/apache2_2.4.69.bb b/meta-webserver/recipes-httpd/apache2/apache2_2.4.70.bb
similarity index 99%
rename from meta-webserver/recipes-httpd/apache2/apache2_2.4.69.bb
rename to meta-webserver/recipes-httpd/apache2/apache2_2.4.70.bb
index fba4667bd1..f34d622495 100644
--- a/meta-webserver/recipes-httpd/apache2/apache2_2.4.69.bb
+++ b/meta-webserver/recipes-httpd/apache2/apache2_2.4.70.bb
@@ -27,7 +27,7 @@ SRC_URI:append:class-target = " \
            "
 
 LIC_FILES_CHKSUM = "file://LICENSE;md5=bddeddfac80b2c9a882241d008bb41c3"
-SRC_URI[sha256sum] = "c5e6ebc66e349b87d7fc6916ae7cc2a808ed348003de134cf9e9d89d3e2cc73d"
+SRC_URI[sha256sum] = "1eefd7dc95836c5872894ce8e6a37f773d5a6764f0766869d39b8bcf0b1bafc3"
 
 S = "${UNPACKDIR}/httpd-${PV}"
 
