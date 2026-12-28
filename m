Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25835.1798440296666273321
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:44:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ZYgAiqWb;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3282db206d3so7849237eec.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:44:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440296; x=1799045096; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BQ6aHnni8ytLuJjJFX4RflYkQYBXuTaFC2aeQL1XxWc=;
        b=ZYgAiqWb6hYZs7Nx4dRwKP4HKMn4zoyrlM7X3rxH0K3he2M1h4hOuYFClmd7U7pS1d
         LRo6e/agQq1koA0Sph0kdDajYibj3im4mzwKicHQjeo7HLl9P/hNBN4nUgZvLEKh88nw
         A784k54lhhlqFBF8dSPFAvmroZT2m8F77jXECzDpE3IKFKCkyh+zDmK5inDhmcLarrL5
         AeMPmgegKuLKX/P7D8pUhUt/322VqhmZ2sREEJk6XlUpCvDCzAENvUGOeDpoyad9ZsED
         lZb+8hfflvysYUB8hXdBNiNd24iC00MkQ5fsbIlNual/egnM/NMYY8mwEQ4KNBDm8WH1
         GYvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440296; x=1799045096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BQ6aHnni8ytLuJjJFX4RflYkQYBXuTaFC2aeQL1XxWc=;
        b=ehg9uOoVZzPzLgqLeJhh4skrT+8ti3/a3b8a0Kiro3XI72r6tRyIhGW/7b0NLMvMhb
         Mdqhu1nJDYA0Zi9xgWPw+BMd5L3xbpQaXEoxh5ocwuk75mFB3IZWvEw+HBuPxS8mIAyB
         mHfSYy7hbKBHqZOphVIOYJFtgZy0BVuj8VutMLCn5bmjnYhyL5RUjje6/pwEX12uB17C
         QiG49jSNkoy9Z1xYn8OWb+NVhcJkixqsfIse9/YuLQLXyFNQW1wdT8xRVoMdlNhS4Ahi
         AQMsFLSZ1f5/qTCe8oGw+vyeam67audNZbq9WB7qxL3sipTsMp2J9fm4bUDIRyWZRJj5
         QlUg==
X-Gm-Message-State: AB4q+uHxClL2VTGULR4VUP+lTDTw5mTI/8iahvo+fxoOrYSQ6Z2r/p8G
	ATgGKfC08J9hwaBv+P3WLJfU9vzugYIC1I9ehaf2kT2xAf1a23VDRWB2R4TZquxaHis=
X-Gm-Gg: AZFdTZedADop0gqAaKcazFC7pN3K+31guIzJvSUMD0kW4veUtVXviy03PtAiT5UBFcS
	HSp6qFRH69idVqVV3F8QnXXoQ/P+9H0aRFGtqgyO4UEBTN6cqM15xWJ/y/QcwI8VKDVFR36FPRS
	5euxgSGlydpcwMmebcNPlb4JB9eRLOtHnUf0nEXDqceBwUU9llsECl1y8J6Y08bp7QKK3bNtW5H
	YP4uP6aNbIfWPUWT5WlRfgjpOmLokQQMuS7AaMKQswq7w08mX41hynNBoVEOoPUdchJy2OMdZ8A
	iFi+K+RkhA4m0AcnNo2UAOb6BnE55LrRY98VefpLvvGuodV4CLMYLI0gy4Pt9oy8mMSi3oSdUXF
	uokrKKpz1gBvXCiCiD2bC8IcA34rBWyUl9uXbhgubvksYmpYTQS3yQ04Z4ivH1te+HCMXnn8jru
	n9pyZ3CD2HbZE2f+Qt3Up6xfBAvNAW6AeSs/WYb7cHecUjK9rr9AMi+hxT0s1mMDzsE+9nP1zZj
	+oEFRWizBo9I+3jwTSwPQZx7R8aWkRKVH0uXyL8DVcKZazl4R/gNk80Vit/BQoe2mZzdUHIjrUN
	IFyouNi8wElywWaCFrRi7tJ3tUnk7HkjT1mM/3HlkTJmblr4hDWsr8smzmhoHVSIBcyC1Lk/JYO
	HLdb4EiXDP7GxR2YVNOBdcuD35xO5NRExOCnUIALonMqpNDblRYhxbI0OCgz2AvGq+fA7bYEvm1
	EhF6zEK9/4erQXuO+90gSOtPNjEZdRFm/XdWzRzGW3VJ0XtUkH0tuTO1RdimtwT0f4gtb4me/h+
	um9c3pmZ/X14V11C/iOkd1tax3UJ8rw/1rlncN7A2sV/NNAiqki/beYnhUa1ubqdpVIL2i7qURX
	V1Ufa1mlEScj+4P1U8V6rRRLRQ==
X-Received: by 2002:a05:693c:2281:b0:38a:c470:1ed7 with SMTP id 5a478bee46e88-38b181eb94bmr29878560eec.1.1798440296046;
        Sun, 27 Dec 2026 22:44:56 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm41934468eec.11.2026.12.27.22.44.55
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:44:55 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 06/19] bitwise: print the ptest result and enable it in CI
Date: Sun, 27 Dec 2026 22:44:35 -0800
Message-ID: <20261228064448.1120267-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
References: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135097
Content-Type: text/plain; charset="utf-8"

The test printed nothing when it passed, so the result did not show up
in the test report. Print PASS/FAIL lines and add the ptest to the fast
list.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/conf/include/ptest-packagelists-meta-oe.inc | 1 +
 meta-oe/recipes-extended/bitwise/files/run-ptest    | 3 ++-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
index b4c6f42651..b68a814092 100644
--- a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
+++ b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
@@ -9,6 +9,7 @@
 PTESTS_FAST_META_OE = "\
     asio \
     audiofile \
+    bitwise \
     botan \
     canvenient \
     cjson \
diff --git a/meta-oe/recipes-extended/bitwise/files/run-ptest b/meta-oe/recipes-extended/bitwise/files/run-ptest
index c29e1eaddc..bd9edcaf5f 100755
--- a/meta-oe/recipes-extended/bitwise/files/run-ptest
+++ b/meta-oe/recipes-extended/bitwise/files/run-ptest
@@ -6,6 +6,7 @@ bitwise --no-color -w b 0x42 > test.out
 # Compare expected output with actual output
 
 if ! cmp test.out ptest.out.expected; then
-    echo "[FAIL] Test 1: Basic bitwise operation"
+    echo "FAIL: basic bitwise operation"
     exit 1
 fi
+echo "PASS: basic bitwise operation"
