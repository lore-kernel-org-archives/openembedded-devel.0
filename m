Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6996.1796974417140182323
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 23:33:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=JUz69GjG;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3874cf36e63so886908eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 23:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974416; x=1797579216; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q5JdG8tWdZ5mN9eCXjzJ6V8VWaghP+kDqQo0/gFz9YQ=;
        b=JUz69GjGhGSyswWspTSuyD23Pv0x/s11vQijLCq4VM0nmEVCoTPBCu3D4OF6d5lueu
         9jkDtWpZjUgyKsnzCvv2dnPOAQ3zCW3QLXkeFC4pfjPdGdjU8XnYXSFx6+zU+z2UOSqZ
         iUIiQekEfvXTa4ygrkfR5qpMqruobRvGL1xWWm5Ht+qLj/Ij7f4PCNhCPmPRWhTqXZnj
         WtJl+sgn4MQNJ0ao0vh3pGqhA7kf1byjVuvbClgFcVpxETC7qqWPCWeNKFfJyW841GUu
         2QEk3mbzC0Utw8EhAY/9YVMta5aRBxVQS1IKwi170D5anMhgeD5UgKOVRvQTJLS9P4Ew
         0k8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974416; x=1797579216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q5JdG8tWdZ5mN9eCXjzJ6V8VWaghP+kDqQo0/gFz9YQ=;
        b=xFe4ZQRdPre0xZGVwInaT7nzvlKvShdBAuR5q/OONPis/ld4eqx4na/5T5fK20CS0v
         QF2px4YdpjMmHLW6dJFuOgEdvBnyWwr+JFVRRkOcflYiyo2+vf3CE2q1a14wusqUl0lg
         8hjM8+KO5hsT0KWUgv5pymkAv8STlu+FwxShrrV2skucTX6r3VgvpA4AMNkjLU/tRZli
         iMNw2BdHltTHAxx0jwBWMYrBVikin7C8U1mTmb3FFYovDl4sgiETOpPL73CdGY9vVDXX
         WNOUUeaCVlAinK9G7enWfd6PZPVxn7CFPcbsEwZTCfuWawq0vrbmwzbIwM7OSYXT+mZb
         EoOQ==
X-Gm-Message-State: AB4q+uG0rrLBzBt6EDoLFPtQPanhDtCB89Cx9kgdk7AL9jnKZ4iohOp+
	vfmxa/U06V2QmsGLnC05xtU0qyCKkGrqZC/ScYDly6kstXCTI4A6bg/a5kzvpecbrdzusA==
X-Gm-Gg: AZFdTZcPwjJ3KTHZxUurbXRtP5ituMa5oaDhwtC0xhi3HHszBclKi+STF1uGzf0da43
	gfZrw2CFZTV9/p7JjlQlsQOBIIKx7GefnR8K4oUIWPGordfH1sT6WBn7CMVy87iuwznLfHiCW68
	ovfLiB9MuUgExe5ZEW1LZSWqqeiZAYzXj/O/HdzTzdsQJoFa9slFTlxZzFbmkY+dEw8mUZ6fyD+
	RfvjPHT5frjhvU9yXsG16uV5bzdGwfusNZgFY/edBIedRCc1mAknu0o0ahhIkeFBeG+aSHbbZ2x
	i90Zj9Ig8EBQMomL87qFMMuSeul+nI0PaFSAiOXzSCjmgzMcrp21IFDXXzRQzqFgCX25xB3lcjF
	BEMetK1ef4DUfdvLzi2CEYduS+NVem5KrCczrDAJmcUDK92OtMTFOyWZxcG5MYVBZbx3KA68B86
	YB0m6djuvaFb6TFqETbPD/Ig0OsQVnvVWSTuXYPknbsRl1LdjV8++W45JA6Rk0GW4RWNPg28Bhr
	Vfz5Ai4VF6U7Il5XbiB0zEdb/7q3+dTllYEsPTcw/pqjHw7exU4HYa/MfJzYoIZt1I9gyKSJp3i
	mKL/L606U0WcGgtaGC6Kbc0O+MiP1qBYd28rAY0gpItqIGrsLoqoi9XJCliiA4KHv6b04L3iblR
	73MRTdnD24rAOyfD0yn2jRUKoBPZeJ1gcFA0SAr2XICTtuQKtzaruKYivm9ISmbrktqSyunW61t
	j3PlR5xIUCvesYcWYfbi12bcdXsgqo3gsGFyJ2BtHHNIFXbSdD0531Ah8jgaMHzEtWkAKCxzBGe
	z82+oxpsrw0vhMUy1oIqYeD5Ixu/9OvWPfd1lxUsD5LA6+/FzMnm34LViipxdJrr1dnu6n3RW00
	jO677SzHyMF4APMZpitMc7xoKA==
X-Received: by 2002:a05:7301:e2b:b0:386:a816:ca16 with SMTP id 5a478bee46e88-389e3623316mr1797097eec.15.1796974416423;
        Thu, 10 Dec 2026 23:33:36 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77b9345sm3324908eec.24.2026.12.10.23.33.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:33:35 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 1/6] python3-distlib: Upgrade 0.4.4 -> 0.4.5
Date: Thu, 10 Dec 2026 23:33:28 -0800
Message-ID: <20261211073333.2956062-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211073333.2956062-1-khem.raj@oss.qualcomm.com>
References: <20261211073333.2956062-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 07:33:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134329
Content-Type: text/plain; charset="utf-8"

- compat: add text_open(), used instead of codecs.open(), which is
  deprecated in Python 3.14
- database: read top_level.txt from .egg-info directories, report each
  dependent distribution once in get_dependent_dists(), prefix the digest
  from get_hash() with its hasher so check_installed_files() handles
  non-default RECORD hashes

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-distlib_0.4.4.bb => python3-distlib_0.4.5.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-distlib_0.4.4.bb => python3-distlib_0.4.5.bb} (84%)

diff --git a/meta-python/recipes-devtools/python/python3-distlib_0.4.4.bb b/meta-python/recipes-devtools/python/python3-distlib_0.4.5.bb
similarity index 84%
rename from meta-python/recipes-devtools/python/python3-distlib_0.4.4.bb
rename to meta-python/recipes-devtools/python/python3-distlib_0.4.5.bb
index 0667cdba3e..89fc41915a 100644
--- a/meta-python/recipes-devtools/python/python3-distlib_0.4.4.bb
+++ b/meta-python/recipes-devtools/python/python3-distlib_0.4.5.bb
@@ -6,7 +6,7 @@ HOMEPAGE = "https://github.com/pypa/distlib"
 LICENSE = "PSF-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=f6a11430d5cd6e2cd3832ee94f22ddfc"
 
-SRC_URI[sha256sum] = "ca4175b4ac7f71223cc30ed7248c45d2b38c2439d8ee6e498ab67ed63cf3508d"
+SRC_URI[sha256sum] = "0e40821787eb8831fad1a5a240bc1492f4b206dac47b2f6307576109a6539020"
 
 BBCLASSEXTEND = "native nativesdk"
 inherit pypi python_setuptools_build_meta
