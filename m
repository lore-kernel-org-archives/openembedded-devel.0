Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.30244.1796191582573754446
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 22:06:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=qpDDE7x+;
 spf=pass (domain: gmail.com, ip: 74.125.82.51, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b59dfe466bso6092560c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 22:06:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796191582; x=1796796382; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TKnomMNmuJfUSTCJ1f81kehpAaOq4KoQ6cgOJEG+i7k=;
        b=qpDDE7x+xYfsKmvIWbM0XGcdnuVvYxTN19+V7wZ2S+dmxhNYfH+PCMRq2Nj2cnWEQn
         8A8uOnGRogNKN5fYqEFBG4S8pR3JdmqENMY2mrJztVPELFUM13Guwxq7nb7lEk43l9/1
         7ybk3SUfrGqPFUpp+CwFxb18RvOgmdmK5VqMzVf7kdSWvExEGapX2LI1QgnY7hqPXUJc
         xoKGIiDDD7CRvsvkRLsSIxzykMFE7rnVq9WJa/P0gvC382oiMrw0tHFnCP4pD0YX7oLJ
         wtXfSUrwPg6JQ/2nNQ8UDw1ORc/VAntGuO3jbruitwbL+/N31vsJRJJ494PcMHG1OMUx
         zDxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191582; x=1796796382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=TKnomMNmuJfUSTCJ1f81kehpAaOq4KoQ6cgOJEG+i7k=;
        b=MLylrd19lLCSi5nQVkftdoafEvyXUaaplnEel8Jx0yvb8wLsuSXvTlv1xVzHKgAvJo
         J5UN/iZzk+N7K6MSCZM9dlmAeVN6wq0ODTznG6grYmDeHcKYuXiENV7qhnkau88g2dPm
         g786BlAk7PBkkHOdEXbCvRXvPcs/FgL5qH4W67kMSOEX87MBKi2v6yLyI+F9hWgFD0Ry
         iI07dRApROQdQSakJW0i9nzABnq0LgVkKFN3/prQUU/ARTGqI+BmcqUYopuVD+5x6CFZ
         ZpGtXUOJMc7pKjmyjjRKDUBaizzTExPGABi/wnrLdeBeAvf3+aaxOowDZShXtyUgdiWO
         JeAQ==
X-Gm-Message-State: APuU4Z/B9gm8P2YVt6I25Di4mO9nnFw3v8/y9b7vo+rxlEkIORc2LDR1
	dp4M9VyrHL+gcGPwvHpoc3Sa9K0abqDUnAiMXGDGbyeBT9NYMi97B0npGC0dVa18
X-Gm-Gg: AZFdTZf4QvCDkc/9iQ2+HYweNtimiTwGS80kLjKJ3OxeaBaC9VhQpTpp2c/XCu1N8tT
	RmRWRFpx9mVsKjRlCOPv9P9lvIvt1+muBi+DR0n7U5+nw6oqKtLzo0DyzxVu/x0BX0CvVHStUBD
	sxAeNRBXI680ZajwkczX80Yyj7Wu6r/HLiJ2cCWmmVCNiPa9ivq9WkrGqcjmExniCVCtDOui9tV
	HnnIc2J4I6zbD48TUaMqEAloJQ8OZffNsEYGLo0jgiWF2+9MhMud+mMW6776SUMyU0eAIDCsBVE
	G7dD57FztrbwpX10Numr8VviPmZkOE898hYStWC/AdQoLL5Lakl1prsyAVihEs/uM1nx4/1GdP/
	SXXViEGmmNnFMbYaNe54BtE6luKve0Qij2+Zd2bKo3PIqkOAWFgggzb9H1hQWxKXlpWXbwsXANl
	vy57JYA+sIT9qIH8lfWw5EYTEvnMlcGUuAl3ozSvu3zHR0iV8t9+WD/Pxr7eH69KyOKA5Qe7i0P
	2lQ2b092tXMJ9ohV7c4HaF3E7MxUvTsbCqrGn8Hf5cwZUMxAQH34x6oJr/7pdjLwP+R3pmCO/MD
	SQWq6NV/YEXCkC6uY5lnTGI4iSONvXn+E1m2YT6tYHj2nVufhuRcAINUnYSeCh6cTKskUUAsNHo
	oD33bVCWaz5T4z1phOuD7WtbyDoc+thvyh82BczkOedcgP89hqBpaC123wM0n8W9Jx56rUU3M6R
	zkcleQDHgwxM+GKy4Mo9oqVsnfT6uAlLuMz43OBZfCkSRCemPcREbEZLMcxx5C42+42oCdcCEm3
	ZrI8TmuJWaJQUeLkXzRaqGBLuccQhMcyD+gDjzt/IiKnXbRxCuCjC/PrOVCBEo8PktsmEUMY8v4
	ML1h
X-Received: by 2002:a05:701b:2315:b0:1b5:9f79:cbf5 with SMTP id a92af1059eb24-1b59f79ce27mr13991370c88.35.1796191581898;
        Tue, 01 Dec 2026 22:06:21 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm90498541c88.8.2026.12.01.22.06.21
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:06:21 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 09/12] ttf-ipa: Use upstream's compact version as PV
Date: Tue,  1 Dec 2026 22:06:09 -0800
Message-ID: <20261202060612.3378528-10-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202060612.3378528-1-khem.raj@oss.qualcomm.com>
References: <20261202060612.3378528-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 06:06:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133819
Content-Type: text/plain; charset="utf-8"

IPAfont Ver.003.03 is published as IPAfont00303.zip and the download
page links it as ipafont/ipa00303/. PV 003.03.01 could not be compared
with that, so the recipe was declared UPSTREAM_VERSION_UNKNOWN. Use
00303 as PV (it sorts above 003.03.01, no PE needed), derive SRC_URI
and S from it and check the download page.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{ttf-ipa_003.03.01.bb => ttf-ipa_00303.bb}        | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)
 rename meta-oe/recipes-graphics/ttf-fonts/{ttf-ipa_003.03.01.bb => ttf-ipa_00303.bb} (74%)

diff --git a/meta-oe/recipes-graphics/ttf-fonts/ttf-ipa_003.03.01.bb b/meta-oe/recipes-graphics/ttf-fonts/ttf-ipa_00303.bb
similarity index 74%
rename from meta-oe/recipes-graphics/ttf-fonts/ttf-ipa_003.03.01.bb
rename to meta-oe/recipes-graphics/ttf-fonts/ttf-ipa_00303.bb
index 457603008a..7ebd510b43 100644
--- a/meta-oe/recipes-graphics/ttf-fonts/ttf-ipa_003.03.01.bb
+++ b/meta-oe/recipes-graphics/ttf-fonts/ttf-ipa_00303.bb
@@ -6,15 +6,16 @@ LICENSE = "IPA"
 LICENSE_URL = "https://moji.or.jp/ipafont/license/"
 LIC_FILES_CHKSUM = "file://IPA_Font_License_Agreement_v1.0.txt;md5=6cd3351ba979cf9db1fad644e8221276 \
 "
-SRC_URI = "https://moji.or.jp/wp-content/ipafont/IPAfont/IPAfont00303.zip "
+SRC_URI = "https://moji.or.jp/wp-content/ipafont/IPAfont/IPAfont${PV}.zip"
 
 SRC_URI[sha256sum] = "f755ed79a4b8e715bed2f05a189172138aedf93db0f465b4e20c344a02766fe5"
 
-# Ver.003.03 (the last IPAfont release) is only published as unversioned-directory
-# zips named IPAfont00303.zip; no listing exposes a version comparable to PV.
-UPSTREAM_VERSION_UNKNOWN = "1"
+# PV follows upstream's compact version (00303 = Ver.003.03) as used in the
+# download page links
+UPSTREAM_CHECK_URI = "https://moji.or.jp/ipafont/ipafontdownload/"
+UPSTREAM_CHECK_REGEX = "/ipafont/ipa(?P<pver>\d+)/"
 
-S = "${UNPACKDIR}/IPAfont00303"
+S = "${UNPACKDIR}/IPAfont${PV}"
 
 PACKAGES = "ttf-ipag ttf-ipagp ttf-ipam ttf-ipamp"
 FONT_PACKAGES = "ttf-ipag ttf-ipagp ttf-ipam ttf-ipamp"
