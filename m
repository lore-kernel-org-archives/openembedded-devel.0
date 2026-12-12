Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.29922.1797057940240019518
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 11 Dec 2026 22:45:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=JVDPmNha;
 spf=pass (domain: gmail.com, ip: 209.85.216.50, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so719750a91.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 22:45:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797057940; x=1797662740; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jYCoz9mE8rQcmx5jI/IIBRKW+L4ZYGjFktJu6ppjogs=;
        b=JVDPmNhanlJcRstnWDZ5wBTUGnD++FPfwJvi/eAqCc1wOOTIhxXcnU3Md/l1ciKPyI
         3b9hpsFOxP6ImVWbjXlN5bhIikiG9RTv3qnKnS3w6/A0NWcKSe1nJqH8SQ+QPhflRPkR
         3YtyEDuycwaB4arv6cp8ztNNUmH1bSwoq2wbAmuF0j04ISUWjXLEossOT9UNV1BQiam0
         r1j0Us1kYZPM9Uu/NijaWYr2IzYAkEnfR256awMIzGG9gDuuLAilMLfvqiFlO48LMd9l
         pMp9e+QXeUmHj8imysCVhDz9cwUjjDeYbmoWT30ZFhX0kaOhgJE1o6gngsBzyX+k9gm4
         W5sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797057940; x=1797662740;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jYCoz9mE8rQcmx5jI/IIBRKW+L4ZYGjFktJu6ppjogs=;
        b=EyUKapXFmkBCxK2DBRxREeD0RjYUICT7g7qnA+hHgNe6l46hoXCyrLlWuH21KeI9EY
         mKGqoaCPPaNlgM9Ai3mmzVZij4RX9pvWYBy7bZA8wSrcbeMcXizB7va0pvcDyjI1LP1w
         79A7x0UBUGXk1AxCbWkqyn78M7J5qcxW2gsnn1Xa3byTvawNNR1wbzQ3b+/Qlfa0gNTp
         fAFV1W4VXq6d3Ab7Dh9NN8rE177vbT37aRZpDxala8uTCGmzT6mGL2oCjfKIPt0Xu5SJ
         /hEbZxZU+BIOGXwIngp7Y2yfNP/GTcmpUTetFhWbphRDKL6R+9VdnyBKFF90Db7OyuNE
         oLhA==
X-Gm-Message-State: AB4q+uFXCoLPEcbfJCRC8D6vX7c+eg2rkvFZ/vUMmd91MoTagHtzSPzk
	N+C/lWDdasD6Qgp2VtJ+EGgphBj4E2BV5NH+sgHwwcXjQgFHewbJB/CfMEkK3A==
X-Gm-Gg: AZFdTZe2yjdyV3Txix+MPOv1goY6w0xYUDez4bvb9SLxbu3v3UJ9wfhyrCQg72euXCP
	jWW9aczohOohiqa5u0kqW+TMZgOOsYdcrWRvyShgx0ooTHT9G0I8ZX2jyNH96nmDl73viAy8V/S
	4KjZZCDGybiXJ/hBj8ypUqtZklStZ2inD/iaxLh8Q7WLEWBpgWMbQmT6odCs8g/ArYMN99HkOiu
	OeIy4GevGe06Riove/sQi+D/PGI0C1Gs0862q4cal27MorLDeOVCBSdCCgRMK8xaZR8UxZ1zEnB
	/S1koDObGffeVy0Bt6mobcjSC2bjgRlLgq7qy/YTsmduAyqJbrhhMWkH51oI77wQdQnNpgORL3O
	XL+dRz7DJ6vk92pj7zi0CxuNhQmxx2d1PU/FTwIBUik3tv3k7JfJmBLbaUDHGqPNKdNMyPD7LGW
	RJnlQYXaHUUTrNR+tEB8YzlgZieotEpYHT8g4dXgtwar95vjZU/PeA9Ttd0MqhbN9v+++rhFv7r
	gy0eekpvjj5+P6EJB4ku/T65Z1DOOGIdW2ABkc64Ez3rWudnEbe8nqXydIUBjLelZtsYOlvlpTm
	HQznHWKN4u66ghOaYxGB5ZzozQyCKoNUUpRrYXqBQOMgmCut/cbajQ6TR6JlpSf8zDU+tkaGXel
	Z8MfVOBFI250nZcfnaf7tJVGz
X-Received: by 2002:a17:90b:442c:b0:3ad:3e8:12 with SMTP id 98e67ed59e1d1-3b8e0713addmr635359a91.48.1797057939630;
        Fri, 11 Dec 2026 22:45:39 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.216.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8d710a0f4sm3413936a91.11.2026.12.11.22.45.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 22:45:39 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][PATCH 4/6] python3-grpcio-reflection: upgrade 1.85.4 -> 1.86.0
Date: Sat, 12 Dec 2026 19:45:17 +1300
Message-ID: <20261212064519.2037385-4-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212064519.2037385-1-ankur.tyagi85@gmail.com>
References: <20261212064519.2037385-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 06:45:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134353
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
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
 
