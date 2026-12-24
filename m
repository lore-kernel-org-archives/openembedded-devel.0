Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4827.1798097491682078950
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=fn/DUlrT;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a2a394335so3592790eec.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097491; x=1798702291; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ML/2yNij0yArCJ9XbyZhzvUcddJmVaJ0xZn0lwSrMOo=;
        b=fn/DUlrTbJ9CPeXUSRN9AstdlIG2xBEB68k+BAWPgEwx2tJVdNYRuIjJVo/NvTqqNE
         jwUidcfYxBF55guLPAPXm+vMrrZSmYe8e0q6QHbceuPl8DzbOt5usw66/136APIKLa0p
         FJgc9cVpTuaw7+DXSAwGbd+0ck2a6KYlDD9Sh1xFtsMz9M2VE8IuV25iqRzZzvvWlh9l
         QUsdCDil3QhaI3TMWB/5t67Qk388uq/c/WhBY1KN9oTR9pO6ztW1qIchX2jW0uJ5R5vL
         SI0auT5PpvnBxDUMqbT6RKpotsokrbCuaDrl/+agzu8gejuURc3dEKTqY29GCkExKrBd
         /WWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097491; x=1798702291;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ML/2yNij0yArCJ9XbyZhzvUcddJmVaJ0xZn0lwSrMOo=;
        b=KHxXoDyZ1L1r5wESIjevNXbSupVzjP7IZeqMNmIiUcN2ET5v6a/y+gG+gtD00gN0Yo
         Ohp93cMJtyuIEls7fSkbLdy9KsMSARfkDo2T3BxsCZMvuWzb2CleSVcQQj7FPIiiSw5m
         UrWEt5T655nCUQ9nHetBufmf1N4MxRwzc5chTGjvX1idz2NO8MeQqEXorrS7T+rrpSIx
         TvlmFV2oqUIFQSvDHz9+vc2y341j80xbS9ncGGqLUqEAa17y6npoepa9JacSfAEA2IDW
         h1B1nimUn3u+0iMe8XNwMsGkR4t7ZeIJkF7kLHh7N3A+vqpVE+Bx2gUTkD9N4NtqYGnn
         kkUg==
X-Gm-Message-State: AB4q+uE7XjWwZabFnwO7ZYnE4DPD5UfiMNFxCDSwOr3EZ07kEXElXY32
	F7fOGUm/RydtuJ2BPWmoAzDMl5LehSMFt6lGNUld/GODAJVBAcQC7WOFnLdeI6XtUT8rP99V
X-Gm-Gg: AZFdTZcdG/wmBmvWQFP6lW9zhKsXiv4s0v/SagKhBpCgpqaqYBISskjcSazxlbZcgY9
	IUEyeHsQKAtR43no8BcT5FR+WElST5TbkGkxomq/wpxIU/4z1Gb2DPPReTHdWgTz7QFZXQ9uLOA
	WuWdAIPbYorpU6z1a7InU9QEl6gzMIwDOGETNlI6wrfFWZNH3J+2V/L2zUSH9LuIY7CWhEDMj/W
	ySFTfNE0hui3tkpJMI+UXtdW7nzpzJMpt8/gUL2q4ePdsvuiM3u0oZsGOkWMWVEUju1TaTzwzIp
	X6RIZpbbS5hL1NplUcZ/XCbA/6LF0IMN15Bp1vwRYH34gBdJUOLhDaivkemV0RrtmTlRigp8uKi
	TJOnw/B8laRsfue6u0mJ6Q9NC7LPhRr5dusc9YBWkK2mamgvaBz4Wajygur8uKBuNwfBZslxNxe
	zGJQfFSfZRUmzcYos8KPpz0q5lwXJiIdmX5VnqjslcIwcFXm8ImepEsW4shtuKGv1FOtm4/PSCK
	iC0fo8PjiEfV2T0/Sp0XX0QZi5XzbGANX5rD4gZbwGIHGQ2pmYy6vKqzCNdBfN6coiiZDmEoVYz
	Ubi/0Il4KDH8dg/hlfmM4Ns9VupjbkgUjeq4IAc1WfXmGY3gkOOkXNpAoC2t+wXdY2woFwHBD/o
	Pir07lZEbRYqbeJSB+qvgfyes00zdoy8AuG9aXGvkv2lUa15tfIRURfJfpY1Ly9Bt6tpcOYiOS0
	w53awR9HKKLEIhEf+4MTf97MWurSGiIgzjl9hDqopNyaEUJhkIDCAw/nDPaxuQlqGAhHJDJASVM
	HUSOVoZeol8PPnJxZ7HFko8+S939XMDKCnadieJM+NtlEvYiRj5u2YHYajgkuEt26yGPAAtOTkT
	2z8lrYOhzypa6asCk2R9pD5N/G8=
X-Received: by 2002:a05:693c:2293:b0:376:37a2:87f3 with SMTP id 5a478bee46e88-38b277d405fmr11097102eec.31.1798097491060;
        Wed, 23 Dec 2026 23:31:31 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm24235196eec.15.2026.12.23.23.31.29
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:29 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 03/10] python3-texttable: Upgrade 1.7.5 -> 1.7.6
Date: Wed, 23 Dec 2026 23:31:15 -0800
Message-ID: <20261224073122.706846-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224073122.706846-1-khem.raj@oss.qualcomm.com>
References: <20261224073122.706846-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134995
Content-Type: text/plain; charset="utf-8"

Avoid setting the column count when width validation fails.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-texttable_1.7.5.bb => python3-texttable_1.7.6.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-texttable_1.7.5.bb => python3-texttable_1.7.6.bb} (74%)

diff --git a/meta-python/recipes-devtools/python/python3-texttable_1.7.5.bb b/meta-python/recipes-devtools/python/python3-texttable_1.7.6.bb
similarity index 74%
rename from meta-python/recipes-devtools/python/python3-texttable_1.7.5.bb
rename to meta-python/recipes-devtools/python/python3-texttable_1.7.6.bb
index 3dc76e1d2f..3adf1ea0f1 100644
--- a/meta-python/recipes-devtools/python/python3-texttable_1.7.5.bb
+++ b/meta-python/recipes-devtools/python/python3-texttable_1.7.6.bb
@@ -5,6 +5,6 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=7a97cdac2d9679ffdcfef3dc036d24f6"
 
 inherit pypi setuptools3
 
-SRC_URI[sha256sum] = "e6f02c0b32912b8537f64a7e12cf49cd6c32b98751e952f49f842260d0792ed9"
+SRC_URI[sha256sum] = "a14b81555cc1d2fd6d1f4179dd2853d574d15dc1cc96ac038250074e331dd11e"
 
 BBCLASSEXTEND = "native nativesdk"
