Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17964.1797503789863102450
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Z4r1sv1X;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386bd881d39so1193431eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503789; x=1798108589; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gkl5hN/NrFb4kG8M88QW177mebtCbs1BfHsg1Pd1YqQ=;
        b=Z4r1sv1XivoVn50GgBT4pb4fSywOR0QZfE6qKgfD9346V/kRltmTizpVMauw+Id37K
         ze0QZtJLCgiRFR95cOukh//NHhS1sOoQQzc8thBIR7CEfFvaFDTCb4FL7j3Xt40F3baE
         4bJ6dMpUfyaFKKly7no1OWxI+6bczeaUYQupm6UVlODKi4C3uHjfuriCPt1CXOThOepJ
         sXqRTZBx1zIrK43wilRBPQJHQVCtbvwwoH/FeRWE4Uo4Mo7lDmA+ng+dB69vwRhETHS/
         VVK2t7amk2UUtgXe2UANKY82koQXdhgqJolFC4N6yC8J0njKIie/Hmn89wHQdDD2fusF
         nL1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503789; x=1798108589;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gkl5hN/NrFb4kG8M88QW177mebtCbs1BfHsg1Pd1YqQ=;
        b=HqqJlZyxCTayqDgDH7wAW5pQFVQgri7neF5bq1lyNoBZ0bdhApO20DPqLLCVNKreGK
         dr5ygjbcyUVkeG9AI+OPZxtZBACbiTa2NkZouJEGULYSDc9cUQ6tlapGtFb3vBXYxmiG
         oD2ZGn8IlnaEoS595ZXqSqWS/QSo61sddWViqExVUToafhs7HHimizS/81S2oHcuFdy7
         q9erKuFU9EAFKpVuzdu8qSlEECLctHz+XR3xTUC2ISl9W3j1Foy08BP4XIJd8en8x5u/
         A0XfkHKOuweydJ9SeFCoZ86E5OBQ42ickU//e48iIj62dPAXUijU0uhHYJ5HjVVZNt23
         Z16w==
X-Gm-Message-State: AB4q+uG0mcENUhIWeryvBwOl7huRWqtXhpPq+wTw5LhAT0rcfaAfoZdW
	+EsTCosStM0+LRuMq9eGZo4OCcREm1HUT8VbYPxqebDLU6N82XtBwTgk2YPbKhhM1cs=
X-Gm-Gg: AZFdTZf+5NHSfFmxZslnpQ/BAPyTWOOLm3P+6zuFmZanjQssN1dfrayHqfRTronf6/y
	vMKbjCLWWmhMikjF40z8pRRK/XxYVgru73mTShb8eBcRfSddM8P63qi8anuFU04/u8rQsj0InbN
	7USfoODIuZ6Dk688EZ+ByvP1NlQGI3aPCZsTbwJREgNJnqcY6RNNJY2fwHzdiKB36FB9ok9+MVg
	2jUT/y6N1V+BNmvHxXztFCGHWBzAj84sCy6V9jqK0nfG5MDG+yedA4tnQbz4/RCYLC+iPdT3fCi
	4vr7MQIGLk4MaxpT87xWBVBHEvFUdtFWtBYhW+MZXk9Y8DKW/94dWYiMmZYaaEG1T6z7VilTFX4
	Oh7S/MiyRsKVXubBkE/82r7ygSw/kuXGQ/zvIr9P8wyuTR78Suq62Bs0vBaGJO6VLieifYbvcEX
	NXy/hrXrH1yBtoF7CRC5yhikvZioECWgsT+wKMN+v4c7TObqvH3aoE4yT80OkX3WUZpP2XmrEQU
	dAXvP9bA2YrpLyyEUiMnIRkk94vAID/KujTB0H3O0HDR3fDuYsYN4oMVGyi8dakcwH47v+uqxJA
	7EpVACOuzLyS2smRnn5rXEVtu2je7ylIqRoWpca6MW2Mr7NuDhDlssFg/V80DydjMKu1728l19t
	YG6t0ph9af69SPkWKwN6DFf0MpXyCLvGKWmdMovojNHISbtdmmevWY2keopg/Ez2L+xxyqPnRud
	jS7aKbjftdSw729pPFJzlZQ6EUVT0HLBtwY6u7kymAkxZ0NkiUVyIDEWuHeTS6RNGITp4LlsFZa
	kOiBbOmbEFRJWNRmdOpDSnoLqG9Ty36KU+5tQMSkqmjTXQTWDZ2mc5E2Wh2oQMHGncfDGCwmrHO
	JG/hqsKQSovfqqqEMZxe/nJKdQ==
X-Received: by 2002:a05:7300:5793:b0:378:314:4042 with SMTP id 5a478bee46e88-38a725b3236mr1840675eec.14.1797503789148;
        Thu, 17 Dec 2026 02:36:29 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18801033eec.11.2026.12.17.02.36.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:28 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 15/30] python3-multidict: Upgrade 7.2.1 -> 7.3.0
Date: Thu, 17 Dec 2026 02:35:55 -0800
Message-ID: <20261217103610.603544-16-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
References: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134581
Content-Type: text/plain; charset="utf-8"

Bug fix release: update() of the C extension is linear again for keys
with many entries, re-running __init__() on a proxy during another
operation no longer crashes, and the pure-Python implementation rejects
None or other false arguments again as the C extension does.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-multidict_7.2.1.bb => python3-multidict_7.3.0.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-multidict_7.2.1.bb => python3-multidict_7.3.0.bb} (94%)

diff --git a/meta-python/recipes-devtools/python/python3-multidict_7.2.1.bb b/meta-python/recipes-devtools/python/python3-multidict_7.3.0.bb
similarity index 94%
rename from meta-python/recipes-devtools/python/python3-multidict_7.2.1.bb
rename to meta-python/recipes-devtools/python/python3-multidict_7.3.0.bb
index 9ec7ea3eec..d1e7892913 100644
--- a/meta-python/recipes-devtools/python/python3-multidict_7.2.1.bb
+++ b/meta-python/recipes-devtools/python/python3-multidict_7.3.0.bb
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=b5e9e27554f71f0f132919037cb967b2"
 
 inherit pypi python_setuptools_build_meta ptest-python-pytest
 
-SRC_URI[sha256sum] = "e8af3e6f1bdbc31fd762b094133b478b89988eaebc63cbe82b1d9e3bbd15cede"
+SRC_URI[sha256sum] = "585b872616cf8b13fb406ade703174f8adc7787e947e2819ce7558cb6e56ae1c"
 
 RDEPENDS:${PN}-ptest += " \
     python3-objgraph \
