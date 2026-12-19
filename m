Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17415.1797695891907233563
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 07:58:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=e8BP6rNK;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a456f1491so8826570eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 07:58:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695891; x=1798300691; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ljwtd72zyf9bw15/X2N6v1MU4fv+eGqNSBQwZZZIVto=;
        b=e8BP6rNKkMKndWrr930nIkXq8sxwFYU91Nlc7gYQ+xo2BNDOB4hcoq/ny91MipdffM
         0pXqa8WeetNCxvBMznyR/syDs3UDG3R0hjQ09MxaJQO1BFQ0xUWINE7m6AA9NgIL43Uk
         HEbACso6bwrj0fORBlsAL+hNeMWjwOAxXZ6pprlaJykd0mReuZGCQ2rSaR3LjFsqPq0A
         /qE69jjWbHIVMtJebeFxVRTHyaDBRITm+Z/GtkLiIxWzajw6VBaTmwZYwQMm7wsz357M
         7HHEv99zdnYV8V6GFUZlCqWdnw9vt6Nvv9AP2yZLzYQSEoeLMteMCbTSR92cFcutWray
         6kWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695891; x=1798300691;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ljwtd72zyf9bw15/X2N6v1MU4fv+eGqNSBQwZZZIVto=;
        b=LGaRv8tDsgscB2xK1EPY/27s2XMgm5/xD+Qk21ZSzsBmmbwpsV/hoC9CJ+FfRiMGwd
         BQPTgOH/1MSfpBBzaqbmj0J6PiYgY1295VegUgleMbXqhd6oJtmyeS7Xe4GgMtORCP4v
         iE18XeaWr1hsLzLh67SP7QRZxHpkwOL3HrwAIYE0diNTaVkvM/OQoWmd/q2Mj0JDZ+vg
         ScvfhYCFudGJ9Eo8rRKnoPHvC7XIu63O5HQvKmmuRBcONAfknr9fcsOPs0DWX1j+IEgE
         jHpuFn0DPjbhj4UNepC3eFX15KdsajjdsYFhhftubF/VGF/yv3QP9lQjKElB2QsHKEYx
         uOXA==
X-Gm-Message-State: AB4q+uGtHY+blvsTPjajVPotzfk/bkZ/JAchlygimIFaMu3vTfBB6SLL
	8ZFk0YNlDmya2QgHsDSApMBuqRVLmPTWIz2vTRFsnSnjf35Z/ck9BeYaKg2gJfQAGNc=
X-Gm-Gg: AZFdTZfPvE4OiYVH+JVxFQU9qUQRlnw+vVgoFi6/PKpR2wvjHf+tSBq2BYJ51CLLq/v
	qYys2sWG8FE5cnSevu9AmtWXjxj2AIsKJKx3ZgBgIEmVNkCn5LB84WRFKEX1jBlBkTFLP38PLoS
	TCvw9IU5i0EuPT+bQPXvHz0y0MqNykZjyt2BxKMWEyaRuG+Lt5KWVTXq1M+JxUIzdq60UNFeggP
	6q1MCL2Ifeo30XZORytx5N3p9uzln2Eg+Ts13UbSvezF9K/1AF1TDkClJqT37HNTaJ9vQ65Hlk/
	AuMr5cwocoxtZf8l4sN6UkocLF8kZY4eKbKv36kG9BOABuD3C0SmKdDbQIdxqaob/726+DRJ4N4
	Flh0MwPsors71UXKZcu48GTGvhMuu8R4/+tCvKupXrbBxXaQ8XhXr/ShfTR6reYSsWbmmYABXIt
	aCP+mWSxJcuAylLAKdb3bQPGMxrA40vlX5qWDdK+zTlP1eluzLBAwQx4OMSyUDjWsEviy77P8Tv
	2NqKzek18k0H0Ogk8xUBVsv2kakR5ofOE7gLPP6fktWvQUdy+CrLKusLRoEvYGStGzMu/3oI9yh
	MU41yqe4/qs3PTZIRxZfxKcTLWkVFXRbUBnPUKfR7gMPX0hGZDVQRB5dhWc+Rp3KPgCxjyYbH5g
	OLDsuKxbC/oLpBXGBWk/kiEW8kejZD2Dsy9FbSvAaSvZkeIFr9lW/vDyqxlZ1dAXz1kikiO8e9u
	TijXYgFJngsh8hqezaa60D904+4bl+zEvWCRj2OWBqYFI/NVCgzXL+uBUafNTJbew3YmPdE0uR/
	x+St9+PHc49yLKc5c2AdD5zWLVDxKffCqxW3fHodYpjNroGVUiAkjx0NuSqv5foG5G4Xz19l99o
	LamE2Tj7b2/jgEyjzeD7khJRnQ==
X-Received: by 2002:a05:7300:30c8:b0:38a:68b2:729 with SMTP id 5a478bee46e88-38a9a0a6880mr2764473eec.25.1797695891262;
        Sat, 19 Dec 2026 07:58:11 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fe9dfesm6904089eec.2.2026.12.19.07.58.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:58:10 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 11/13] python3-tox: Upgrade 4.70.0 -> 4.71.1
Date: Sat, 19 Dec 2026 07:57:55 -0800
Message-ID: <20261219155757.423015-12-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219155757.423015-1-khem.raj@oss.qualcomm.com>
References: <20261219155757.423015-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 15:58:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134724
Content-Type: text/plain; charset="utf-8"

- New --cpus-per-worker for parallel runs on Linux; TOML ranges can
  count down.
- Security: mask URL credentials, sensitive inline flags and secret
  environment variables in tox config output.
- --force-dep now reaches the deps of existing environments;
  install_command keeps its {opts}/{packages} slots when built from a
  TOML ref/if or an INI generated environment.
- INI: environment ranges with surrounding whitespace expand correctly;
  paths with spaces accepted in deps options; a change_dir that cannot
  be created is reported as an error (exit code 1).

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-tox_4.70.0.bb => python3-tox_4.71.1.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-tox_4.70.0.bb => python3-tox_4.71.1.bb} (93%)

diff --git a/meta-python/recipes-devtools/python/python3-tox_4.70.0.bb b/meta-python/recipes-devtools/python/python3-tox_4.71.1.bb
similarity index 93%
rename from meta-python/recipes-devtools/python/python3-tox_4.70.0.bb
rename to meta-python/recipes-devtools/python/python3-tox_4.71.1.bb
index 43192280fe..672a9ba1b0 100644
--- a/meta-python/recipes-devtools/python/python3-tox_4.70.0.bb
+++ b/meta-python/recipes-devtools/python/python3-tox_4.71.1.bb
@@ -6,7 +6,7 @@ HOMEPAGE = "https://tox.readthedocs.org/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=11610a9d8fd95649cf8159be12b98cb7"
 
-SRC_URI[sha256sum] = "d08a8a5d0f21687d9c31ebf94ad3b95e896e5102c94d10c660139c5c5bb42cf0"
+SRC_URI[sha256sum] = "edb1f1c35f37ad6a8e67d3ce0cf9c06d176da33bf1b6e1f1751e502b8e2a6d20"
 
 BBCLASSEXTEND = "native nativesdk"
 inherit pypi python_hatchling
