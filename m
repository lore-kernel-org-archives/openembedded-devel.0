Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17156.1797695888396024961
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 07:58:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PbhKYXwM;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a456f1491so8826466eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 07:58:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695888; x=1798300688; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Se8HxxIHsxtBIzZwM+XQ5KGrVudMSH7+8p0ADpeupb8=;
        b=PbhKYXwMNbmDazdBxvP+jLvogmZFP393KqaOV+sv2hG5OCjb+Me1OASxusbn4/S1NU
         fSQcAL7BcARXE/eME4C3firuDg8vtmbbqQmUUA2LW2q8742Jo5oC5s4Wh4x6x/gxmZZk
         gHJWxILk4/4+JAK35JXqQ4AtN5KZTYUhvqqlAyFGKHEizf8rWHlSQbRCcXlxOs0/UN25
         uX3ios73Tm3GcPxGQNo7LWbyfZ27iHfLV7EQY6yHwKCmCRxCr4jup0AOkFdpQSIhUcrE
         7Wewbbe7xuy9aC+lCz6pmyhoTEoe8EIul1Qj5TRSiW2HaZ/88PhQzODBrJ154KUYsO1A
         WPTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695888; x=1798300688;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Se8HxxIHsxtBIzZwM+XQ5KGrVudMSH7+8p0ADpeupb8=;
        b=m4MIG6kqk/I/OKXxVYiCh1PdXJgL6c7vBezBCwxrSumKTghrtnbUOJFXlxyY9WoCpU
         errfqFr7OGUSS2dhu4px32/TQdHrYv3WiozM+R4ppFIJEfdkJF0vBawuo1RBqxTVa5TB
         +Gs+6hh0GquhWWOF0DpSv4tohswaYEB7Gj26ysVNLLaYaXzsunwZ7Icr5rT0TzRlBVj9
         2SByn5DMXyHP+GFQ3oQdbBN0JTCpACZDN753pPf0rL92ogYPtexfZah8H8dYb3K2cujP
         yw6oss3BWCbeQ6U5kVVCWRxqeuuEHXcfmXiJPTAd9VlVD0gIRZwZ1z8nGpCc0eWNjmvD
         Ox3A==
X-Gm-Message-State: AB4q+uGYfdDNWtx2sgAXcnSw1wjhJd6wbXVgjV4vTeiUSSrHAnWHSYYi
	wSSFUlNSzS4S3Z3hG9WyRy4XAhncofqbaA+iUIQOkbvwA8fwQaOAL8YLjQm/UnLVbYE=
X-Gm-Gg: AZFdTZesmn7TdN+cP+SqcoJ8Qocq/G8DIt7UMOnOVNTbLohBTf79pzjZnpsSBhZTgYu
	qmPrYbKj43ZtYfOKc6dAPc6WOLFQIm0E9Zfs9UI8BJFh0dsYJw4hzyASGGF8T5G92ye85S+OJhS
	uML5N22favp2v0r5X493k4bju+b7SkwUJKmGzM8TY6UAQonQI+0+VCs2o3Lo//9/4wGG1IxBZHd
	v5l8k1mpVdMLXQxuq43XLRdGUC3pReD3nguroneWqTZxzrTDGjue/mr1RIJgWgYhXi0UVi1a9z/
	bnd/8JH0NGsG4h/F6JzWilBko8mJMlDTxj0vntftKDiD4jlVGAosgEOTfkF3RMpCpfmAnJacQnF
	Wz2YosQGgtQ9SkiN/SbpvAchIBdT7qk5VSuv0gH7Ogi3R4FKB7TB8i9K28qiei8HhDY6IvgBl1i
	ZP+F5L7vs0vovKy/wS0Bh25L7VU4e2zOZHt0z9MCArIbeYfvRVSLyr/giGtKmLzrXHZtrIPOc5P
	o6QkEz5pxEB3wkHSycVLr32941C2Nd22cHa4jghbxjIA9Pp0AiqZdUE2v6riJXeyzS3p8VdyTcK
	xFyLIXT3UQPKbVx0s7zUbLmI6hjKYXZ70V/j6TO9KF9KcIrIHDIBOcZdDA8g7eW+QsbUMVj9sED
	yXsBrgdrGXtbUO2yCSvCtCYEPM3ykC9CovjkOGFZXHsavPCjLe69ZiPBMtgClLbKze6ArtfeDXB
	d5eirF9KQgLKCZPjHR0VzqDuvnm44/laX2YpWnMqHKf6wL7LAa4OPpIEfya4qW/DsnhpYDRsXvZ
	sZglNhUnHjBx02dct6u9aSihbnBxmLq/NnjXymH1WEvCdL/jjxL4TEnwNSuCq0eMcXggxdrnjUX
	6+4Gk30Qi8HyIBq/hJt2k3daUw==
X-Received: by 2002:a05:7300:50a:b0:389:ade8:b005 with SMTP id 5a478bee46e88-38a9a01993cmr3265443eec.9.1797695887688;
        Sat, 19 Dec 2026 07:58:07 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fe9dfesm6904089eec.2.2026.12.19.07.58.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:58:07 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 08/13] python3-regex: Upgrade 2026.12.10 -> 2026.12.19
Date: Sat, 19 Dec 2026 07:57:52 -0800
Message-ID: <20261219155757.423015-9-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219155757.423015-1-khem.raj@oss.qualcomm.com>
References: <20261219155757.423015-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 15:58:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134721
Content-Type: text/plain; charset="utf-8"

- Fix a segfault in regex.compile() when a group containing | is
  repeated many times (issue 668).
- Fix an uninitialised start position in search_start() (crash or
  garbage in Match.span()).
- Fix hangs with a repeat followed by a full-case-folded string and with
  a fuzzy repeat of a body that can match the empty string.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...{python3-regex_2026.12.10.bb => python3-regex_2026.12.19.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-regex_2026.12.10.bb => python3-regex_2026.12.19.bb} (80%)

diff --git a/meta-python/recipes-devtools/python/python3-regex_2026.12.10.bb b/meta-python/recipes-devtools/python/python3-regex_2026.12.19.bb
similarity index 80%
rename from meta-python/recipes-devtools/python/python3-regex_2026.12.10.bb
rename to meta-python/recipes-devtools/python/python3-regex_2026.12.19.bb
index 8252920a0b..a3a1e5a45e 100644
--- a/meta-python/recipes-devtools/python/python3-regex_2026.12.10.bb
+++ b/meta-python/recipes-devtools/python/python3-regex_2026.12.19.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=7b5751ddd6b643203c31ff873051d069"
 
 inherit pypi python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "85c33bab61df950b78b0084d72bd1ef636da68aaab453bd7a9852d3cbdb98c0f"
+SRC_URI[sha256sum] = "a37cc60c211acc3964e62acea22188636f90c6d4a017e0b1adf171219f7ae724"
 
 RDEPENDS:${PN} += " \
 	python3-stringold \
