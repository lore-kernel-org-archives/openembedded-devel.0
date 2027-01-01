Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4180.1798774277917400022
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 19:31:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ztK6iiN9;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a3a7cb097so15953555eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 19:31:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798774277; x=1799379077; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=P99aY0ZXpgUG48C8hGHISFEFBi6LLQwmVSBYKoPSC4k=;
        b=ztK6iiN9egshwYquCEP79/4HjZfzO30rxu+dEoIXiBLSIyGYOikodPZFCD8O366lgb
         v9gPyIR4wdGpqaGvbRS2L9+7sW70sFMR4LAzeeLDxNZtqYq+8D050yKED69qxi8eJQeu
         PnzK66RUQmIiLWtuzxwR8NWynGVyz7UYOpSjH9kIO6iIdXBs+ckMcpXb1WkofoMWwbxi
         PS0RDA0mLGwEihDI5Qs12NFR9nUkCimIi3q//0Dp+XMYfZueixq6/uasmlBYGZcbJbRt
         W/zKSYvL2YqKPGxY+UBLrinQj07mBDi5gOXhEaRMkriIQ77iQ2DNeSd18P5ypRvVS8Oq
         Y2Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798774277; x=1799379077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=P99aY0ZXpgUG48C8hGHISFEFBi6LLQwmVSBYKoPSC4k=;
        b=AKZjLN2U7nYFM00Y0KnuKkYIj70aQHkkuLSGIV7e/xeZA1214IUuOZ5yM5scGXO+SM
         tzDeknZ6triQjTi5gkA62uqYck+z2gmXqEQpO7Ohw76Cb2CibpqMcpYs1bEnGD2HyGAR
         7BBEwenJYBBO69Smd9KdHDiesMIShnTou0tCJBHf0lSUT1cN+Fr7HG5KVyRsnonE1NFf
         vNYbgvGib+w7V3tvWLY60pexdPPYGbry+vhXWnc3moa6WmfxgNiZsFoZhIiafB2SjnMF
         bK/RbGJtcgJMC7f2bwxs45/WiBuMKqPaWQZAyAsvRWREvzq9KU7gzzBZGM9WfXr0epi5
         5aGA==
X-Gm-Message-State: AB4q+uGHfPQm1fL7VqM7eg6MIlPS/4d++XKLFlyRJOxjCDjsybOUBfpi
	tYd3w2sr6by6lkGIIq6RhGGhJXlJYax8KIwiEHWiyZ1W03RHI2YVPJR3YB4iiL0+xOY=
X-Gm-Gg: AZFdTZfRbmMgh6JbThb1q9oss+neO42EObG+8QUxHw20V6AwtWFqG/TJBUms6LQsbFn
	VOOzxPCNq44cH7YrdbndP7kXdnDP7dRiezNCu4PyTvHucBK5pj43aJfmV/hjwSAPjJwJ+pwZX7M
	a542caUYj19erlLqk3YdFHNjVenbOdNwTteE+6EbSVNA4Ew+PSdwpTdkutLbHtRt/UBWAvWfjUs
	4nXs0SX/ckBI2yOJbJWPEzXyeGCfcwlp9m0hDF+msoNB02k72gzbhnKgZfUuuZ/57pb5lAn9vOa
	OOc2gRYHYXd6BQ6kfbCHQkYQTRuiJwBxRDhqpx1tGLsuZfUQCXsOrLXJ0X9pxQWGDHFP2DZwxoy
	nttphSMlWa2tCPAf3MwKTjDUala4lAA63GJ//Izu6g6i9H8IhhvZuFFt5Y9v8gcmy9Q5MEjz5HR
	TDVTNXMlqbSNNc0C+s9S8W1sdtbG1vAgRk0cRDBNBkjZRkGDAuCsDePqr35hM/sZZ2zZ8IPwCsz
	LLIFMXsd8lbyz2H7Sd/FqLHF0eHe4qa9RFwnhq7QfJl3iiYt80LfxhZUJeh0YCYTgCackxn96kL
	yI5/4/OgDTm1hKKpiHP5ux2KCTk5kI1maHYWfeSLqmxCuMYDu8ljc+jILrSfS00LMX8QUrbM9S3
	h1iRT6LZMZ40GR+eOvC9gZ87JQun1Gi7/uk5YWOz4tjLc3SU/yRFZwWVbyaalNSf5l/JiNzXlb3
	ueL8Va6j1BIvLMupv9phmXLKlNe0da9dn03ZLM2ircfwtt+e0MGx9s+LV+YgBIRAxxuRtTsPIm6
	VAAMCl1PrfGPxeDjq4YEZJeglVqVoU4q8/a/Z8tCJEAnvlwHZEsbUbvwp0bs8Ldt5skQnLcvpcv
	mXhGdpa4tqgITjlzk3xJAEWgkQ==
X-Received: by 2002:a05:7300:b58a:b0:38a:24a7:4340 with SMTP id 5a478bee46e88-38b2794c2e7mr47672633eec.28.1798774277191;
        Thu, 31 Dec 2026 19:31:17 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm70817359eec.7.2026.12.31.19.31.16
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 19:31:16 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 1/3] python3-canmatrix: Upgrade 1.3.4 -> 1.4.0
Date: Thu, 31 Dec 2026 19:31:12 -0800
Message-ID: <20270101033114.501451-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101033114.501451-1-khem.raj@oss.qualcomm.com>
References: <20270101033114.501451-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 01 Jan 2027 03:31:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135244
Content-Type: text/plain; charset="utf-8"

- fixes two regular expression denial of service problems in the DBC
  parser
- supports nested and independent multiplexers in encoding, decoding and
  in the DBC, ARXML and JSON formats
- formats that cannot store such multiplexing raise
  UnsupportedMultiplexError instead of dropping frames silently
- CanMatrix.del_frame() is deprecated, use remove_frame()
- DBC and DBF import applies the defaults of GenMsgCycleTime
- new generator for C code, which needs jinja2
- cancompare can write its report as XLSX
- many fixes in the import and export of the other formats

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-canmatrix_1.3.4.bb => python3-canmatrix_1.4.0.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-canmatrix_1.3.4.bb => python3-canmatrix_1.4.0.bb} (78%)

diff --git a/meta-python/recipes-devtools/python/python3-canmatrix_1.3.4.bb b/meta-python/recipes-devtools/python/python3-canmatrix_1.4.0.bb
similarity index 78%
rename from meta-python/recipes-devtools/python/python3-canmatrix_1.3.4.bb
rename to meta-python/recipes-devtools/python/python3-canmatrix_1.4.0.bb
index 24997b5561..0baba8ea11 100644
--- a/meta-python/recipes-devtools/python/python3-canmatrix_1.3.4.bb
+++ b/meta-python/recipes-devtools/python/python3-canmatrix_1.4.0.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/ebroecker/canmatrix"
 LICENSE = "BSD-2-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=bb3bdbe015537f08812c87d93670ea1b"
 
-SRC_URI[sha256sum] = "2df285180c716b574f036d9ea3a6efedea094abf6e155ffb6fc26c664edac738"
+SRC_URI[sha256sum] = "8bef3b900a27d05042be7580362f019fe2ae99c6af899cd398da348932f6f154"
 
 inherit pypi python_setuptools_build_meta
 
