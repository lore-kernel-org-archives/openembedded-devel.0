Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.493.1796519029426552225
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 17:03:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=gCRkYXu5;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386c336eab8so3948767eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 17:03:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796519029; x=1797123829; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iOL7y00klTEdqkbn2z1gNiEQovqBG1K9484GfRjroKw=;
        b=gCRkYXu5WnqchnYtCgplLe2mnrtdl0r/bKsxu3Sgm7Zy7/aJXdUy02RVHkPHBnrMC4
         pdJ/hPZ7AErg7wRduGa5uyje81pcwaRpELTiZv5xwgEMDlX/RTgZYXxcnzwhb8qX/jav
         eiTBH4FlmukFnOd10jiBm+XbDDuv0d3ALxvflvv4mJzMD5Wor0R3JdSU2wmK/cpwe9Ik
         wVzLvomYkzamw4vPLGI/I2gNI1qMFzTpLvqwdyTrUxrj5qO0n4c6Em9AHFIENgdqOFNu
         vWuTcMZtZD63oRNRcX8g8t7H456V4IobTKUbbHv99giiJOoineSU+2M9ydgqcIAcYh2J
         yolQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796519029; x=1797123829;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iOL7y00klTEdqkbn2z1gNiEQovqBG1K9484GfRjroKw=;
        b=tbaN04gqVECbjNIQeHT7N8X5yt9WIE4u/r3/NlL3LAPb1xqwt1oVC+CK/9cwtOf26v
         MmPMXFaRQQfH3KSS0DAx1VoeDbg4bunliK0dMXluPrp6lAqvGMopWhGLB+J1KLCQ5meg
         JJeKzKZF6s0h32H/C7mbe4y6joo4R2IJwE2gY2APGIaMG+GG68oWBCHTjNTICGmR0Ucr
         H3FcviQz6kzq6CzZUN+4JFxWc5YC0ova3zQDfaUMi/VVypfbl7mLrwi4fBOz/5X7Ncrz
         ArCvdLRmOGy7QEMm64aWf6ZDL+NY6H1HchjY8/GjCw6ZqxeoRgK1oOH5ddXGeaCv1pKO
         WMoA==
X-Gm-Message-State: AB4q+uEXPoeSRBIT+G4EHBorifwW8XPvMWArWiVakn7TznK/++IBt5Ej
	F0xJu+VetQJSXH0p52FbxKXZLCWBSpax0tWHi1d+4q36CIrvQC7nPUhRRVGR4xslcZu+Lg==
X-Gm-Gg: AZFdTZcpJl4sknclM2FxgI4Z40O6HgyMlyEG71LxATiLgo7EJycCpQylo+tbU2duKB9
	LRp59lT9RwktGTE/6TCILfhswsLw2mTG/Y16Xwbrz8EbbdxynQAkE/gM9c+X3eJW9EMSM3eKIsA
	P8rdrE7xrEsuMgyxWeWgSjZoSFoWM0HUsjg/pBzO79hLLnHwPlitPxbcPJTNvPhfTninAxnaR2J
	2xOpMVOb9BImOCLXCIHJ4iHVxX2NR31D6M9dzawOV1647wxjv48/HJPnLDTFFX5CCYT+3StM/wd
	2IktyU/1gWpbP0IfLinNeYqNF5uFLvDvL3lkbP5+o28/BHVPq3/ydugn9cEBLHfresvegagsIyN
	vVbkKAFHRibWvydyKeuhzkpeFVakfEmSrybQ88kbqSwingcAwcL0w/IAn+cNcb6mXGjKmWnkkPY
	qDQOdR1B5s4nAD8ZDbzeE8ayESuB+uyk32k0TmAyc/ck29X69NsBTUISgnKltlEWqNuY5CDYM9B
	5NrmcpZWw4SNUY5D4W70SO0ccGb7DWFEcNN5Gx41wTw8kTIxqrhC/vkiqdAYPVJfOAZPlqAFey8
	halm9vSOcwyQHV5lx0EBYW2/p1lwjW0VMq0lD91nLoNd/iCiDOCd2wN9PMPk2+31LN8IV7V49qz
	s+eKsXl8vOrIX2Lf0crkyk1zZxsuMHxCswpLRTNilv0Hav0F+/u0JnqQhwi6FCTAe29/znUP+t9
	Za1Enmc9LAjg8XsGQBzuUUE0JLlCyo8p72C4QDP1/7tlOUzu1aEf+FvS9q8zjZy8spJpToo/ft9
	gfW6IuShwO/FtZr9IotHedKsATOaobXE7Y3sNOWc+jbXN33P0lMtr2hSefIQvqxxqCsnylmNBZ0
	s+s6
X-Received: by 2002:a05:7301:4691:b0:369:f17d:efb with SMTP id 5a478bee46e88-38742d3486emr8966590eec.10.1796519028750;
        Sat, 05 Dec 2026 17:03:48 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm27247724eec.11.2026.12.05.17.03.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:03:48 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 1/9] python3-a2wsgi: Upgrade 1.10.10 -> 1.10.11
Date: Sat,  5 Dec 2026 17:03:37 -0800
Message-ID: <20261206010345.1254213-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206010345.1254213-1-khem.raj@oss.qualcomm.com>
References: <20261206010345.1254213-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 01:03:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134118
Content-Type: text/plain; charset="utf-8"

- WSGI: a bounded readline() now waits until the requested size is
  buffered before returning a partial line, fixing truncated reads of
  fragmented request bodies

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-a2wsgi_1.10.10.bb => python3-a2wsgi_1.10.11.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-a2wsgi_1.10.10.bb => python3-a2wsgi_1.10.11.bb} (87%)

diff --git a/meta-python/recipes-devtools/python/python3-a2wsgi_1.10.10.bb b/meta-python/recipes-devtools/python/python3-a2wsgi_1.10.11.bb
similarity index 87%
rename from meta-python/recipes-devtools/python/python3-a2wsgi_1.10.10.bb
rename to meta-python/recipes-devtools/python/python3-a2wsgi_1.10.11.bb
index 5833b13401..d8b49a572a 100644
--- a/meta-python/recipes-devtools/python/python3-a2wsgi_1.10.10.bb
+++ b/meta-python/recipes-devtools/python/python3-a2wsgi_1.10.11.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=e10d05d29ec6d8be8bfc503683f1bc9a"
 
 inherit pypi python_pdm ptest
 
-SRC_URI[sha256sum] = "a5bcffb52081ba39df0d5e9a884fc6f819d92e3a42389343ba77cbf809fe1f45"
+SRC_URI[sha256sum] = "a0e9a63d8120138cdaf63548a6cb4ea477d82bd8037a37ebf7f69448f5946653"
 
 SRC_URI += " \
         file://run-ptest \
