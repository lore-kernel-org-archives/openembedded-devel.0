Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.34437.1798721627286435004
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:53:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=t1nkBtsf;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3282db206d3so14123507eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 04:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721627; x=1799326427; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mApo8WZJm3r8XG+a7zZyphFSTtvVkZrdFbKUqH3TeZs=;
        b=t1nkBtsfQkkPzQKc4pUNnliEtVzE44bnNSLR6LSTNdwARAMSQdI+MvwPdv77jjwWXZ
         PFopYQGsP8c8qFG7Os3P7IpNwWSp/jNWmjXp7goXjN77toslI9bLGAiz+DM8YcIspFGH
         J2O7NKldVAjPQl2c7H0wRUOhlAMCxuMCOnnhqlG0VzgnEbVgQk84LfHLk8xqiLQ7rfJC
         Lrhbpb+dXHh1ysbskbruSjfzaxjduwSAZmBIyIX9cuO9QkQE29zJUtzu8Fqouy1iysjk
         HIxYDh/Bz5patS2vaj9hoX56lRPE+kPj6ylfR7NC02r3CWjJ3KigPv9w786tAlIx5DOA
         Shkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721627; x=1799326427;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mApo8WZJm3r8XG+a7zZyphFSTtvVkZrdFbKUqH3TeZs=;
        b=nU628pZJ73xm8PLZzUvjCAzixAFywJo+VFPjivGoM6Rbhv9VICVB7vHgrZidlW6UfV
         HTvh30g8lHFSzs/RK6bJCA96PVS/5vZ7mycdus10ErPx+6O00ghEor0S1k2PUsuTPoJm
         rnOzXZIC+HCqFh4ZpwynSCI4NtHJMQcfpThNOIqvMXpdt+kRevKhXQh3Nu/ddkTkvNvu
         PLf07qh63w2aq+d6Or+5pfGtvRFooPID7mKCErG7zhHztbZxhtyGWMNWFjkNLBqCfcfA
         tkCnwLN4VTTgerBcucKoJvNNGamROPhvFeaz9VTlRFnwujg85b9sjLU3/hdPsGzWHfvb
         M9Gg==
X-Gm-Message-State: AB4q+uEzCheu938fv6eVxDoPg2qo1jl5Gs9qM8voPmvdNFukV1y83+IX
	ILG/c/JWs9tYOBEdgQ3fiwn85CsVX5Zg9dcksea3x+J72jjmW3p2MDdGYuDGUCJoqk0=
X-Gm-Gg: AZFdTZcnMd19Joj4MkQQPWTeLgrd3TxQk0UJj+DO2sf4P4EN5GH4tHz6Y6yqsgK4XUU
	bwezlYU7FI5VYIt/WEwySx0ASadPk5RSsnDQ3dLDpSxxyQdfF2uqUmE9PTUTBIQJT710h3IdKB4
	b5PSUeRk8THGDnUOtX/1nVACSLiqKaAb0TJs/YpxBiUD457aYXiIx0tRwZ7NZjpUrIbxPc4Mc27
	TsfI/7m6da4wNT6tObKMaK6HfAvsO0EG4FHthbIn1bUzbVuB4iALubEfjXLbVPqMfexqg90pm/2
	ZlMND+5uzXJXGA19x/QWefXD7R8wi4sXxCpGmBfvl5vIZzP6jZk2Gc6e/F3FQkGqUe/UrusOgCw
	6gydv8xiKtjxvy9tinEVUiSJA+poJQxW58KVm8C7nCBfO782yu0LYMNn4S0P79QdcGlsZa+nyHK
	XpLpTeNAeBcqqFhkiAg4AsapYL0cmRefnh+Wt14osR0jzlGghXwonvrL8xqp6ho6GIap4KdSqc+
	toGUa9/IJ6PCkGvRVUUbunIpX1VxnxqiMj8GiTPa5opNU9m8pq5ntaQOIsMgJ0yhEK8b8Nstqs9
	AAuLe1zzm4B/l9mlEIb/2fYka45QgGYa0KBaDhQnBoa9DLXbDNXaaMzjkCaepYqFtCugIMaHURW
	haksjxUwjPOUOlycJKtCDOdRHv+XswWOEqCxkMx3NqI9DbN5Pb69rAxOBPZmBO7kAQgCQYM/hM5
	Ho11+evY6AOjO9HvxvLMVrbdWQTvo8un+IbvBgIyuRO6pp9QlMgkjUfD5WcLSgvL8hfO4cFi7pV
	zx8EDT3h0X7f5Awre/9Od3ZxXiMqEx115V9W33VBBYNy2x0km78QJS5FidjIHEaVGFEWCfJn4dJ
	nKaCOguT3DZCjHuTLfEFl9+Q6w==
X-Received: by 2002:a05:7301:3c04:b0:38d:5778:aa58 with SMTP id 5a478bee46e88-38d5778b581mr16678675eec.18.1798721626603;
        Thu, 31 Dec 2026 04:53:46 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm65395548eec.14.2026.12.31.04.53.45
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:53:46 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 10/13] python3-svglib: Upgrade 2.6.0 -> 2.6.1
Date: Thu, 31 Dec 2026 04:53:33 -0800
Message-ID: <20261231125336.167904-11-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231125336.167904-1-khem.raj@oss.qualcomm.com>
References: <20261231125336.167904-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:53:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135231
Content-Type: text/plain; charset="utf-8"

Fixes five denial of service problems with crafted files: long chains of
gradients, text in cloned <use> targets, long runs of spaces in url(),
large clip paths and dash arrays used by many elements, and images decoded
once per <use>. Gradient chains are followed for 32 links at most.

Also fixes a TypeError for nested <svg> elements without bounds, a
regression in 2.6.0. Python 3.10 is no longer supported.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-svglib_2.6.0.bb => python3-svglib_2.6.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-svglib_2.6.0.bb => python3-svglib_2.6.1.bb} (87%)

diff --git a/meta-python/recipes-devtools/python/python3-svglib_2.6.0.bb b/meta-python/recipes-devtools/python/python3-svglib_2.6.1.bb
similarity index 87%
rename from meta-python/recipes-devtools/python/python3-svglib_2.6.0.bb
rename to meta-python/recipes-devtools/python/python3-svglib_2.6.1.bb
index e24278ff39..01b6203a5a 100644
--- a/meta-python/recipes-devtools/python/python3-svglib_2.6.0.bb
+++ b/meta-python/recipes-devtools/python/python3-svglib_2.6.1.bb
@@ -8,7 +8,7 @@ LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=b52f2d57d10c4f7ee67a7eb9615d5d24"
 
 CVE_PRODUCT = "svglib"
 
-SRC_URI[sha256sum] = "5b8cb5ccde74b19eb5879dafe26e0046a71bef64571f4665618009fdf3757a29"
+SRC_URI[sha256sum] = "dcde864e6869a965d10a1f7aac37813c0fbbcc4a46e08d8ffa8bbf5d4dbaafba"
 
 inherit pypi python_hatchling
 
