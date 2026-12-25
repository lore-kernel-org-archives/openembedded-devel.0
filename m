Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.33406.1798233561841788888
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 13:19:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=mIJcqPnJ;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a3a7cb097so7217568eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 13:19:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798233561; x=1798838361; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fxSmNhjYVYpykdqBQXZdL2v9t2GAQnKUsledL7u4OL4=;
        b=mIJcqPnJJxPVluQzckFk0pccz1R9fRklUyQCqxlUSguwnkoC8HRfogNX3DaCUvrhV8
         VaBfvW5dHGqCEwiFoy8sxAl5liKz1U4WK+ZmzJ0TJCU1lqmK0GM7zoKBm3TP4DpRvn7A
         /fH21HLXfqZO/v84KHuG5bKGMl0p1mHwMiNwFI+6FGcmLBxhUK3k8Tdg6Z47LelTFfoV
         I7ttutECxckSFMYjj+Hu6r3U8ZO/IAOGNa498PeeW5XmRmm7lMsDfj5qFIY9OJ5kFub8
         59nDKWtpzfHzoDqQXzOfLS+1ev6T7EJt1nY+3SgDwK9ug5Si3nzNZ/ed+ywS92O+kalI
         vtNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798233561; x=1798838361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fxSmNhjYVYpykdqBQXZdL2v9t2GAQnKUsledL7u4OL4=;
        b=zONZt6dA/dG7HY+5Sa5xErXY2SX0uUlLL9v+ahZHl9cq/W8KMvuXBf0kO1DhlGdAKE
         6Qh2iTYrEnZ5x1z9FJT7NJ5oZeOa4mAYuoMYzVEk9NdQ2tcDYP8ofKXup0fU79bh9XQK
         qKJYNHzzVrriDHn5bmLlVWhkEl83m2ST5SwHuJuXUQAhStiyf1KfzPpYaV0aEVHh9FpI
         8/zbra4enCOAWAWjZFCvXOIKfJuySeqsK6a4Qic0wO7CZWn3ngX6aL5GMK8wZNgzs7je
         rpIpVmC1ucXoC8pk3gOAZRog5dSt2HqqgzTrqgMBxBnJCMfzcSKN43Y+eX344EXWcgUp
         +rvA==
X-Gm-Message-State: AB4q+uF4dTxZmXNxI1B8K1DrtDObPLUaYvWqYcDmQMvQHGpRkQhVilHC
	2cgykexs+775SAz5dcrrGW0SiTkAzZE0rCqAL159QVxmhL1OU1DCYDBtSBddTHPPuKg=
X-Gm-Gg: AZFdTZeZWjoKS7yRMHU8e0UgYhD/ctdf3QP46OgxGx0hXunEQRwuo936lqQZdHIe9Jw
	hjFmNu1/aeUalAh48J/OGaIFIDFlFytJPePXkJePy7ScKKMxctAWC7gHtd/XZy2lTkr8fRfD22x
	vAmccqmY1izqFF3doKXno49kDnh180wPcuP952ufIhNZYlctX227EeLj8p1PYEawTRs5hP5j4DQ
	mCyR3+SopEmw/AC8jJX4BtynqBjVIV+oTVuD+V8Wum9uklyjH8Xvod2FcPXofLhfD0CenGyoh6t
	CqG1S97utkhTnH6xKXHD6Zroxr+14kJ6rdgSU2nJrbndlV8S3gGpA9t3aA03Lb96JV49HzVpdOm
	CXhrK0kYbV4iuZUZbXohThGxyy6TLMjxEy29bMH0QX4qXOv6nwNQ//mximBd3irN9QOXRHfqD+m
	v2T6xiE7tiKDnf9KqxhlCdMz2IfD0x1TSXkfYgk/UB4XdHOSwPECVhyi9ssG3Vr3w4+W4svqOwm
	giOMiPbf+AnsEXavFl7xHz97YO01+Nxa+haYY1FOSyvBLMrZ25lmvgvhOu3qUyy7VQyqPl6LXAG
	832LjMZw9uN06+AJDgxbAjEk7tYjr0APysXDW6RLcUm+rlVAs122SdlzRR85oefeRAGYUEWae6I
	55Zlp4b2Z2eI6cUiXZGUD76MuUGh9CwVM45kkCZZ9IGl5bi2uf9yvyaiRkFsN8+o5dEymjHbffO
	LAmgFK732qgtpWWrAdsxwwe5QfENx5HZsBovPhHuoHvzqNehrsxV3B4hKrA+WD6XBL1ZCsfdFue
	xFSa9ghXnW21jJR5HOeQBfQpZB3vY7g2i1xJJmveQ5bGyJQ0Ymp0klu9ahTq9yQOfcsLUhueO9c
	lD5k/jY2dkfE5grUjzFLqwyZbw==
X-Received: by 2002:a05:7300:1825:b0:38d:d54:5cea with SMTP id 5a478bee46e88-38d0d545ebfmr12676354eec.29.1798233561104;
        Fri, 25 Dec 2026 13:19:21 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm18896281eec.20.2026.12.25.13.19.20
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:19:20 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 4/7] python3-puremagic: Upgrade 2.3.0 -> 2.3.1
Date: Fri, 25 Dec 2026 13:19:11 -0800
Message-ID: <20261225211914.3868265-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225211914.3868265-1-khem.raj@oss.qualcomm.com>
References: <20261225211914.3868265-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 21:19:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135050
Content-Type: text/plain; charset="utf-8"

- HEIF, Adobe F4V, iTunes M4P and MPEG-DASH files are no longer
  identified as Macintosh SNDR
- JSON files with a UTF-8 byte order mark are identified as .json
- magic_string() accepts text as well as bytes
- .f4b lookups return audio/mp4 instead of audio/x-m4b
- fix a crash of the verbose command-line output for directories

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-puremagic_2.3.0.bb => python3-puremagic_2.3.1.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-puremagic_2.3.0.bb => python3-puremagic_2.3.1.bb} (86%)

diff --git a/meta-python/recipes-devtools/python/python3-puremagic_2.3.0.bb b/meta-python/recipes-devtools/python/python3-puremagic_2.3.1.bb
similarity index 86%
rename from meta-python/recipes-devtools/python/python3-puremagic_2.3.0.bb
rename to meta-python/recipes-devtools/python/python3-puremagic_2.3.1.bb
index dfe7abe0ad..cf29771a5a 100644
--- a/meta-python/recipes-devtools/python/python3-puremagic_2.3.0.bb
+++ b/meta-python/recipes-devtools/python/python3-puremagic_2.3.1.bb
@@ -5,7 +5,7 @@ HOMEPAGE = "https://github.com/cdgriffith/puremagic"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=ac85ec1f210835a5806bc00df0be30d7"
 
-SRC_URI[sha256sum] = "b54e4a69dd37c50bacc879380f132382ab4e9a935529628c8975abcc73e10640"
+SRC_URI[sha256sum] = "9952f4aaba65e90f6fda5c99badc0c4c20dce475591ba2c7eefea616cc950915"
 
 inherit pypi python_setuptools_build_meta
 
