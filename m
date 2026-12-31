Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.27002.1798678721942118816
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 30 Dec 2026 16:58:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=RYl7KTGn;
 spf=pass (domain: gmail.com, ip: 209.85.214.176, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f7607efdb3so68258855ad.3
        for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 16:58:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678721; x=1799283521; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v21g9o2INRywNmAbdyNhHcIvcX8SY9pC5O1gdziu+4g=;
        b=RYl7KTGnZnQ59qmbV7o7Fj42dDj31dwoFHecxFUJ0wq7eorrQw1Ugualp9SIaL8dkI
         N4gfuzopg1KdSasXlzsIHUDPKqHuuQQrbelHUwJD1TTo6fwT5yMM5IKxDjdlSfAhHy/c
         QwwOTnhKDpQCdJ3tc+Nsw7kAV31D/OnhFTm+EM7WyEQQPoY02zL/S1ST08Ea3d+AQzeN
         JYxCb29VQzu2hLb22UvQGm8Nvbnfi9sK07+rog2Z5G+IqtvQvMMwSLX381wLRex4aeL5
         gOVixCFZNOJWpqgHZZNAqNu/smwRR1GqxSUPeRDzTBJwL/Jenfsgo7nUb1hHLnE3Jiht
         z4aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678721; x=1799283521;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v21g9o2INRywNmAbdyNhHcIvcX8SY9pC5O1gdziu+4g=;
        b=dWA7xT137ZrPgJ3L6ZFGRC1FG7XeKKLVFRD60c84vH2NZH1HlP86ugkSOH8oDgPXLz
         Pzq+NW1B6pTPqfjJcEZpuQyJVeYL+dxDZPbatWvN1xK0Tnxeukpb15yb8j3dHnHmAJ17
         EapqupDdBdB8pWWvWxm+PWjp5RlSIoTkjX6XVnQS6mW200KsnzB5154JohR96UMweU2k
         v9dxBzPaeH9D59LN4J/eDfJYkjuUsRf2PpNMKpqaYc3s4AMflbT5Z6t/3C0sKMqERA1S
         UtipKkd1svDNSoWYQcRZYNcr0CglklhazlanQcECS3X66Z7xVZvf3mAovdWmQW+UHmvt
         1iBg==
X-Gm-Message-State: AB4q+uFe3rAkUS0uNWrzbf34FRpwMmYnVZtajX9MbhWr1bksAksVB+As
	nmIheNA0ndcZRZKQSLzy3wz06CmXhmd+cGPFhagSZznJ/LbePkJD/BoNGn9vPaS6
X-Gm-Gg: AZFdTZeg3prPUXNOAFIeXjDAREgchHKkJakStrFGQLnwvYaZ7Lw9L2atp608QenDzWP
	TT1comQ6zDmCejiU3vK3wWm3xKuGH4S/qre9ITbHch5/LsDkuGLBcbKlYhwqKUA1l42ojqK7kU6
	Fg7QOGYY88dJyea4bHyal8UcLkEYhNOWyH9hndd00Pm7fB8iDMTElfZIzWn8gKU42ZktvsQxfT1
	qaBcG7s3U1TgAHxX2mCy9JICJ++KOYhZDbhHqndFk3Nbj/HFY4tiWuLixua7Mve5Xkw9Vvcle7T
	nBRxJMtHqbiziYLBosVYldOSm9F9CRgnQn2G3u44n5La/sQ7zFWNbaQOiP9KyPOkANcTnO9kXlL
	3OeJdGGfbCQj963/birgsheJjPyyZd+8NRxg20v8v8xBFVcr086Q0ztp3TBxJ2lLHKEUIqoT0TB
	N/mOk0JiSjAeocUjlo5Iaf6guCw/O/UOv0b/X+VGbsxAJjA+e6wKyR9wo2lunl8vbwzXw80Ruql
	HIYReaKQcfQpkUyWf44R1hziFdjXIQEbE/A2qFwgwLAHYOY/qjczaj9PkMTVNLYssgj9SUyWOVm
	mosrOt3Utp9wcX7CMwwMTm+hDkdRZ+5QmoTFlbKpYq8FCNgiN++N5XhdMHkJreWnNk+WjaNLiN6
	+5OsogPiMeHwGf46g89uwvYaLXjwT+jXfIdvrVyyit5tYrsz8hjLqQgtAt2KL90DRpQ==
X-Received: by 2002:a17:90b:3bcb:b0:3b5:4f49:b828 with SMTP id 98e67ed59e1d1-3bbbb7d1171mr23015818a91.67.1798678721230;
        Wed, 30 Dec 2026 16:58:41 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc659bf16fsm11954337a91.4.2026.12.30.16.58.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:58:40 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][PATCH 7/11] llama-cpp: add UPSTREAM_CHECK_GITTAGREGEX
Date: Thu, 31 Dec 2026 13:58:08 +1300
Message-ID: <20261231005812.2017834-7-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231005812.2017834-1-ankur.tyagi85@gmail.com>
References: <20261231005812.2017834-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 00:58:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135180
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Fixes:
$ devtool latest-version llama-cpp
...
INFO: Current version: 1.1.1
INFO: Latest version: 20261001
INFO: Latest version's commit: e0539a27f08ac2d8f400110f8bbda4ce2e174abd

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 meta-oe/recipes-support/llama-cpp/llama-cpp_1.1.1.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-oe/recipes-support/llama-cpp/llama-cpp_1.1.1.bb b/meta-oe/recipes-support/llama-cpp/llama-cpp_1.1.1.bb
index 5be2a1954d..5a9cfc6f29 100644
--- a/meta-oe/recipes-support/llama-cpp/llama-cpp_1.1.1.bb
+++ b/meta-oe/recipes-support/llama-cpp/llama-cpp_1.1.1.bb
@@ -16,6 +16,7 @@ DEPENDS = "ggml"
 SRCREV = "1579b02545274244eb159d204218d8dfab37baf0"
 SRC_URI = "git://github.com/ggml-org/llama.cpp.git;protocol=https;branch=master;tag=v${PV}"
 
+UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
 inherit cmake
 
 EXTRA_OECMAKE = " \
