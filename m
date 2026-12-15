Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6941.1797372285608580110
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 14:04:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=RpqoBAGT;
 spf=pass (domain: konsulko.com, ip: 209.85.128.44, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so7980395e9.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 14:04:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797372284; x=1797977084; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vSPfGTj2tUhEtpWUkp3XA/NWENyIqBBZ8y8jXDZN/K0=;
        b=RpqoBAGTA2JsFBuHQvonDBSH/BccoW6Q10XNpbjceszWVyA1VEyO6cGeuVFb6OxToS
         YcyeKbDszd6JPPE8EbXkTWSXzL9zSVoR7zYR16+CNdzd6E5b9oEJiAzLcj8HOzPolZv9
         LmpAQPYuqInwKXiJt4iL5aCsCCTHU12jUsN1A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372284; x=1797977084;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vSPfGTj2tUhEtpWUkp3XA/NWENyIqBBZ8y8jXDZN/K0=;
        b=LhkklfCzd7j2+a6RawqKemtdy3+SDIdUyeffQ4DAJjP7SYIuLVDwcjoYN20xZ1R/9X
         +526bUkuSII/4/aUBvtbZ8hTXydlgLjP2jdgb+z9qB1cs6Y/SozdNv0k/TSYa5Jzt29J
         iKjOwHWUwcntBZRSfq7R1S3xS1qA76fz9flqS0jmtfBCiALInaBKJlwPqykQPGQjllZq
         iiZc0n1vUNdQkjy/TOie7AeGDRJCMBM9mbX8ucN40zLVJ1dsPbt/wgRT0pSayAv56/Kt
         ALMrxvBRce8efnWM6zYiDl+KE/5aZM13CZazbPZSatQjgRqrgKcIOAXGeZ3z7W86vcWR
         7ygA==
X-Gm-Message-State: AB4q+uG2LA+X/CF1zc5ksMhakkQfW9Fq26+/5dL3u5+B+b1b2wX9YR5c
	c+LIIl8yvCOc4vavBPFJiD3pQyQ78jex2uF0EL5qGjM8VFWoX/5jfnDwvl/Qihe3HySU1dOVSwD
	B/dsB
X-Gm-Gg: AZFdTZcNSaEqFaE76UmuRf+F/aCxp/ynkjGTG8Zpq1voReGm0kC/mxlyay60AgkdHxM
	MSQR34Mf+gsClbDnV5eMP594BYlkZu2vhbNMLYRJ1Ct6vcGHnWW+5LYPUtB9NBpDtlPKMfUCilt
	MLXlX4ibXuwoRAq7tU0Yt06Bmd3Km0sky2esRJ9giVxhUtOli/hrsP4c8IYyrRD49cO1zq9s08x
	BUP+fnZRPjETlohh+toksZk1aeUsyfhLDPhYOFhJVLiOfGrjR+ZeaO+2+vSPvmF08KWJLvcr0DC
	Crl/QSsRt26hqGVr/FBqBWwHrOdgdvu7DGYpZzd1e4WvVKN93ja6TQJh0pbG3rwD+JO9Hta7lgd
	DSy+qu7BpnjsGcqefkYiTOV1S9GOwjcszMfqYUrg7sDA3T7JGOoY1toQcoARjW7LP0NifFslZ5j
	PRUGlEncEIgUhvZHHhLWG9Urzt6mbiH01KEv/n2QgyZoD8FbXNMIGMXLdn+c3oyhjnFspIBHyoJ
	8vLiEazTypkPx7MmkstuhHNgmVZEq9ziFmVgmV8ptJp2TZAti2WG1PE/A8PY9Sm54LWVwrecB3G
	gRNGABlzigR2wKcD11RwleKIwjMdm3RAhZlO09v84kp+8dJRkZbox3Kzw2D0KF6yEI+ERnq0qch
	ZUidJLMcOD3RK+Pa5xFmrtTL8LDJw/Z7heFdwzjNuATPnLIQdRbHz8KxbSG9BH0mXPNW9tai7jk
	c=
X-Received: by 2002:a05:600c:628c:b0:4bc:26ab:abc9 with SMTP id 5b1f17b1804b1-4bd936b1ef4mr6339465e9.19.1797372284128;
        Tue, 15 Dec 2026 14:04:44 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5cad0e11sm1224864f8f.56.2026.12.15.14.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:04:43 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 03/21] python3-cmd2: Upgrade 4.4.3 -> 4.4.5
Date: Wed, 16 Dec 2026 00:04:19 +0200
Message-ID: <20261215220437.827542-3-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215220437.827542-1-leon.anavi@konsulko.com>
References: <20261215220437.827542-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 22:04:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134489
Content-Type: text/plain; charset="utf-8"

Upgrade to release 4.4.5:

Bug Fixes:

- A secret pasted into read_secret() with a newline after it is
  now submitted by that newline, and the newline is no longer
  returned as part of the secret. The whole paste is taken as
  one secret. Newlines before and after it are dropped and
  those inside it are kept, so a secret of several lines can
  still be pasted.
- read_input() and read_secret() now remove trailing newlines
  from what they return when reading from a terminal, as their
  documentation says. Before, a pasted newline could be left on
  the end if the prompt had no key binding of cmd2's for a
  paste.
- run_script now reports an error when it is given a directory
  which reports a size of zero, as Windows does for some
  directories. Before, it took such a directory for an empty
  script, printed nothing and set last_result to True.
- When ppaged() detects a legacy Windows console, it now strips
  ANSI style codes before sending text to the exte

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../python/{python3-cmd2_4.4.3.bb => python3-cmd2_4.4.5.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-cmd2_4.4.3.bb => python3-cmd2_4.4.5.bb} (87%)

diff --git a/meta-python/recipes-devtools/python/python3-cmd2_4.4.3.bb b/meta-python/recipes-devtools/python/python3-cmd2_4.4.5.bb
similarity index 87%
rename from meta-python/recipes-devtools/python/python3-cmd2_4.4.3.bb
rename to meta-python/recipes-devtools/python/python3-cmd2_4.4.5.bb
index 2cf423fdd4..4d8656d613 100644
--- a/meta-python/recipes-devtools/python/python3-cmd2_4.4.3.bb
+++ b/meta-python/recipes-devtools/python/python3-cmd2_4.4.5.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=f2a861642858e0858af9dd4e4716bae0"
 
 DEPENDS += "python3-setuptools-scm-native"
 
-SRC_URI[sha256sum] = "6153a28f9b019f31c8fc784b18489edade5852609c913cf5fa36d179bd581a63"
+SRC_URI[sha256sum] = "b521aaf09b3c46c7eabfb4208369aa27f5d8c8cf819b0b830427b78f53ac7d0e"
 
 inherit pypi python_setuptools_build_meta python3native
 
-- 
2.47.3

