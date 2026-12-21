Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.51247.1797864975647740305
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:56:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=SPEtdwOn;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38acbc73b74so241329eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 06:56:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864975; x=1798469775; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oJ6pJzgRm6kSoaZvLjz617QaA9GJeyNxAQuU402qb/c=;
        b=SPEtdwOnmQB4k69WfleC+R4QWe8IYIAsa2KmTDn7VNkUeAdtiWf37YnZ5Ka0CmqCui
         ggHLrpIXkwOEr5f4LnoQ71QUCyf9fGOPOzI6e5cPfwKmxmzyEI9dJ719d7mjZewD/UaN
         ohpabE/yXwFrHsu/Ngg4Pjm4VGv+r1cbm5dkVkGyhE9XbhAxYEl13Fv2duJIfb21lFQt
         VwHBq2nN4fgdcysS+EB2gdUDjP9V8ln182OtpumCRJQMUg70CPVmuzlHtTl49+B3fkqB
         k9Mlj4C1IA1nivr2qZa35/OBeIVeCO8fHZsjB04qwqGt4U1lcS1ostiOFIE9961XO+9X
         eQRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864975; x=1798469775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=oJ6pJzgRm6kSoaZvLjz617QaA9GJeyNxAQuU402qb/c=;
        b=r7bSWq3a85uyHTlqY9HnvpBEbIn/N3X7fM/94zsTLlZnAZ3Pf3vtolw4WPrw1tIwMN
         Oy4fxRwMDgPpiXXykz1CJEaHvqfgdLMwFF2mzVdt71uTRwXz6FqwOE5R/lFD7B2uR4ch
         fwbkOUocWmQWA9KKdBNgEB3yJbtiUTSHXsPYRsZG5EGfqEqi/RwdbY9Y0VAruHRu/y1n
         S3IkEZ9PpY6Df47fUEyT+QzzQXcIhTI5JTeyGzTvtWdhlvD+mgZ8ZcqZwZBv+TTlppmm
         pXZ75N3rPUV3xViGmvyFUuE3HLuqczjtCxeV0Pp6X4Ky2FgSQz9TkuC3CGi/16eXwxnA
         xiWg==
X-Gm-Message-State: AB4q+uFS8LyN+de80c6tTwgVwAgV8VFLShaY53yGh5uN5+aXJLeWEIiv
	m1HpZaHFmszOiTVgNi4Wl8ViTmfWQ4GI1bO8onJWczbuAtAzKaZf1OlnjSeb8T5EeITtYoJf
X-Gm-Gg: AZFdTZfUS9VllXRIZpsNRaCRCyGqHrNr7DLjpKPgvYw0N8rYfRiSEeDOHThmKIGdNVw
	j1ojJfOnZwjsy23u1W9BYnOYBtaYvjNO+wMiFaSU6wEJvDVmXd5Y+tH5t87KTNPmr2iD1UrFxQ9
	6ju247dzdeFHeXLDhD2NasAe83/i+8WCNfJVyh8WdXZcBg47elZs3jhyJASLiKpHF7MnrFAUQ2X
	aedRJSh6+7pcapq9dreiZudG+I0GJVMKfwJPOFagtUeAe2yoZZAkAJZeQBdWvGjUEwxi8IVo+yv
	ESk1PWlYNy2ipIxq5xEsfRb74t8+2459VdzIRnENDzFGLKosMnrquZfNXAd2/kWcK7OrIigbA+C
	K9Zpgdm6liUxhylaczEfEZgEEDm5MesrZdqBtOK+mm1kRiuMrCcny1CgQrrBHyps8uriiKb0XaP
	p7oCwf5W7tX9b3KaOh9NE3f2FmTh86wmWbPYMD9jLFrXfnUhOFzDMhtFFUydXMEK3fi6ntP6amh
	zYuSo8EK1woKYBRFdkUwZWQZpbKXHCiTtYo8HEn2gM9WdXmUW4D9dnTXerjyYTOp0jZd/3PpOMs
	kDkWoCYiXF6JyBAlime9H3GlGHzEmgwK30CUgDp2MN7eMkifba1lr2BPyCpPD1rpi1hEVsHGiU8
	K1furN86NHIMoFz17r/MpO2+NZcsTkZksIapnDeIekbYU+Hh2mLn5gXU2z2ec9Z3a3u2t45nWB6
	r3022cYcq8hSd1bQZWsZVKcz8lSIIWOSI9IUqLHCQSyfu+hut8zOmF9HDiSvJH15bF2x7MtgU1j
	njJMKN5zqmW++bY3yw/8XZisa9wByo0SQwqoiQRYQ43rBd6a4iCXSWqa5jnH/ZK0FaCfYxtIjlg
	Bvfq2mgXHZXuOlY4fpyCAmOzAA==
X-Received: by 2002:a05:7301:f25:b0:38a:37d:d600 with SMTP id 5a478bee46e88-38ad4b0160dmr243653eec.14.1797864975019;
        Mon, 21 Dec 2026 06:56:15 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c46ccsm24918177eec.28.2026.12.21.06.56.14
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:56:14 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 3/3] python3-soupsieve: Upgrade 4.1.5 -> 4.1.6
Date: Mon, 21 Dec 2026 06:56:10 -0800
Message-ID: <20261221145610.4042781-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221145610.4042781-1-khem.raj@oss.qualcomm.com>
References: <20261221145610.4042781-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 14:56:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134781
Content-Type: text/plain; charset="utf-8"

Selector matching fixes:
- :placeholder-shown no longer takes quadratic time with nested
  textarea elements (reported as a denial of service), and follows the
  HTML spec for empty placeholders, number inputs and XHTML newlines
- :link/:any-link match SVG a elements with href, :lang() honours
  xml:lang in XHTML, input/button type matching is case-insensitive in
  XHTML
- ignore= names are parsed like pseudo-class names; invalid names now
  raise ValueError/TypeError

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-soupsieve_4.1.5.bb => python3-soupsieve_4.1.6.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-soupsieve_4.1.5.bb => python3-soupsieve_4.1.6.bb} (85%)

diff --git a/meta-python/recipes-devtools/python/python3-soupsieve_4.1.5.bb b/meta-python/recipes-devtools/python/python3-soupsieve_4.1.6.bb
similarity index 85%
rename from meta-python/recipes-devtools/python/python3-soupsieve_4.1.5.bb
rename to meta-python/recipes-devtools/python/python3-soupsieve_4.1.6.bb
index 2a26d80725..21115afc93 100644
--- a/meta-python/recipes-devtools/python/python3-soupsieve_4.1.5.bb
+++ b/meta-python/recipes-devtools/python/python3-soupsieve_4.1.6.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/facelessuser/soupsieve"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.md;md5=74851a2f1e5c07496dcb452af6a6bf54"
 
-SRC_URI[sha256sum] = "ecf116ecab8a6e45683751760e7b0808a830695ee0323ccb297bb25cb2f40646"
+SRC_URI[sha256sum] = "7bf8e1f92ffd3fffa5ed6e6bea5522ffebb7ea54e1d50e53552f3f5973bd6290"
 
 inherit pypi python_hatchling ptest-python-pytest
 
