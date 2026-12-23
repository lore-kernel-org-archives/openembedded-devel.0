Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3882.1797998926214433090
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:08:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=gZFfMfZ+;
 spf=pass (domain: gmail.com, ip: 209.85.214.180, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f775b08c86so8361625ad.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:08:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998926; x=1798603726; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PrLHWLRkd3NT3BnBSjFYw9wZyGWxDRjqc7SiyCYAOpE=;
        b=gZFfMfZ+t8bGkUjLq/fSIAPPChL2QwS585FaG8LnOrc+s4ECcEkkQI2sbJP/WJqtiz
         ZsEHVkOAw7trbLOveIWGXoDZD/J9bkw2FWP1VPnrnjmcRmYAOtB7Ht7EMqNu2DpvQrFD
         akEvXK8Wsmk176ugOecnh5ZD73XgHxTnj1tJfJ0w+Gje6KXNkPHpR13c44gt0RP0kTqu
         yaU23LsSRgsRoU4G4C0gOhzvF8T0t4/gy1e0RT/7bbVWOl1Kuj3jGcihSTDDx5V7uIMJ
         GLDL1v6Joezeth5xEbjlwcStTgqWUVjUkqmIIBAwNY1zThzbLoBvceJ5c5qxp9RPekb8
         X9pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998926; x=1798603726;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PrLHWLRkd3NT3BnBSjFYw9wZyGWxDRjqc7SiyCYAOpE=;
        b=DAPjyDtfQBoSH3mJFcfOdFS9Rb0W1L6i7rkOy26jkg9L8wyR5N64yLrD3jpO9+vWhj
         KVH3o450O5uoTGN13mmFWKSWiDAC0qKJ/4vfrnylljjOenyQ1U3v0oTFDLKXfqrhRnPr
         KqA9GhmndgUgx/sRYZpJL2O2a/E8Bw73+DTk2eQNtetXIrPPchhy96m77CqvCjX/qeJY
         eNe2knl13/geiFlZiinMeol8JTk/T4s4uaWDAf9qVxLMWswoUTKB2VQCG/mfeANWglct
         SxhutrHhaIkbE2QiX/aU2iG1EnjvX5uVxVftYgUVyt436ASaoxD3cMCH3OIVZfDYssGF
         ufxg==
X-Gm-Message-State: AB4q+uGjcDZxP3HmJaB1HzwieiIcUbAG5no4FTNc2rIHT1Win5XoRdfp
	6Ok6U7ACV1d/LMyB6hCB/jrqi27knqwPGnDsMn4BjYsnrkgyF9H9pStdTXsBUg==
X-Gm-Gg: AZFdTZcYMfgy94EXae8G7IA7z9mSIsyEXgJxAHRKgJf586/O13Xm7AT9DTfncEySDRa
	slSg0uXrGKfnIlX3JWrrzyd4a0pDDmsHnX4L3FyGinNUGt3dHB54uCgotWKT1la1YpB6kM1ZKOK
	b8C3vDPTn7/HRh4loNuoeWb13B1sByVToMJcZMReG87z+aWllMmmhScVE18ELvgsTH9iis/0DEN
	C6gBmu13Xfv+S/6gIIdKnlmBw3cL1zKettFsTy5V/3uaWB4rBuKnLRpfMpe3k9tjMcMJBVpMyR6
	YwLT/Z06mzs1etKkuFVgDctznhKIu+R+rasyA3kfqu8cNbjkWEmFU5YXJnZiOmygRq0hXJ9LmhU
	v9JtyAqP9duXTaZwaXtOAwa8Q52exe6s/uGHd2YvZ7B6UTAwtXt87AXcIv66mGrnxQ8Lmw8jlr8
	mBNqOvVnpllUZbXCvcXlGovhGq6IVr7i2WzvAYgJVWzSv4EZiTzSfFezRRWcGXg+GyvbnY5eJXP
	pArfNn84ziXXc7nZOHr/usOEDDTlqL4LPWbP+v8JQEzgGcFSdpBKKoro5G2Awe5GXLnIIVPtlJ4
	d1ugUADs810XI4sHYl8iYhW5rG1eOpp1zKF5HpmejT2O86gpOflA5O8M25X2BQTfzrTw1ozKr/w
	83u9e+9Ox9VK3GmeBiRqs2sqUyie1KcmGLCOYz7dtwq5t2w==
X-Received: by 2002:a17:903:1a0c:b0:2f5:3da8:ddc3 with SMTP id d9443c01a7336-2f772110505mr34196815ad.3.1797998925567;
        Tue, 22 Dec 2026 20:08:45 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.08.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:08:45 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 22/39] python3-dunamai: Upgrade 1.26.2 -> 1.26.3
Date: Wed, 23 Dec 2026 17:07:16 +1300
Message-ID: <20261223040733.814184-22-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:08:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134915
Content-Type: text/plain; charset="utf-8"

From: Leon Anavi <leon.anavi@konsulko.com>

Upgrade to release 1.26.3:

- Fixed: Version.bump() ignored the increment when a stage had no
  revision.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit fcdf16fe80b0d8a90b423a70bd1471b79dd229f7)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../{python3-dunamai_1.26.2.bb => python3-dunamai_1.26.3.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-dunamai_1.26.2.bb => python3-dunamai_1.26.3.bb} (69%)

diff --git a/meta-python/recipes-devtools/python/python3-dunamai_1.26.2.bb b/meta-python/recipes-devtools/python/python3-dunamai_1.26.3.bb
similarity index 69%
rename from meta-python/recipes-devtools/python/python3-dunamai_1.26.2.bb
rename to meta-python/recipes-devtools/python/python3-dunamai_1.26.3.bb
index 3059f65b8c..00d3198a9b 100644
--- a/meta-python/recipes-devtools/python/python3-dunamai_1.26.2.bb
+++ b/meta-python/recipes-devtools/python/python3-dunamai_1.26.3.bb
@@ -2,7 +2,7 @@ SUMMARY = "Dynamic version generation"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=059eed55dbfd3fea022510ea62c95dc1"
 
-SRC_URI[sha256sum] = "84ea45eddf9bb4b40df7610b1b22a03137365e6257dbf9d7b72128fdccca564c"
+SRC_URI[sha256sum] = "fe2f732186710ee5048044fdbef6c76c6afbb9ee7de4f6d00cf34256e9ec2e7f"
 
 inherit pypi python_poetry_core
 
