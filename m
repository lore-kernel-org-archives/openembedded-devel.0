Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2047.1796344066055787228
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 16:27:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=jz01v2iD;
 spf=pass (domain: gmail.com, ip: 209.85.210.178, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b3577deeb0so190959b3a.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 16:27:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796344065; x=1796948865; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U71FhXogAUXLtXFrp27KOvjfguCEcd5OqmX+DZmWp3k=;
        b=jz01v2iDJO6IPqnjJwBAgqd9rpVwrFqQQkxT+UU03T4IY9/nSzRSXrPCiquWHzVjxn
         bDGu1w4Bnqrf2O6SpCXZWzWZnw3JipDqlmdneskGUddmWddBKN77rYtlwZqs9PRMqWXd
         w4z4yKx7HyxZMIr+4DMpsaYZneF3y6SILrf+hgKa8gt6d3zGstrmoWHqA4Fd9w4dw19e
         nDAYsdEgecB3PqgQ3qasmil1NVu3yz0So6SOz+RtwlLTTRpM/l8vmbkPCT4j1xq3oZSE
         d/7vKBLb+2i0tjPI1Z6yiERONAwQuTvlzhM6j5Cuvy1mY/x+EX7Skx9dgdUYv/iWcf12
         QVTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796344065; x=1796948865;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U71FhXogAUXLtXFrp27KOvjfguCEcd5OqmX+DZmWp3k=;
        b=O4hueF1izHsgcwj9n0HLvG8rXB0bV12XgPgKmErCCYH0BmzWXW/jU/cxPqGlk21DBi
         l9Cmw0pqCSF751B08mbEypt1mUnHfAio6usWX48OoOXfMd3H7LkIcB73VvMA7dwOpME/
         bXuLP/OYHCtBDi7yfOahTwkA8HBnQcrp9t/JmXQthINqY4PM0M7vzdgoq6ezR9NLHq6w
         6OORMkJtMf2IWeNIoOf0L3jD8YDYg8C9keDnEzYwwfVJA7graqh2mzQvM8JcU6SawRGE
         flp61wh+0IOqOCwwkL4BhxfLxmVamFm6mzIxBj+By2IScHHYyJMFijT/dfnvvkrFQAwU
         Hbjw==
X-Gm-Message-State: APuU4Z+i62ZfpyDJ2dHE2UW2/XPUIUn8rstpTFo03ji64z8kg6lulaou
	sOWustylPn9N3yEklvWu3V1a+y9/1bP/mQb+5ez0crlwKuJXQOA/PZzUclyr6xAv
X-Gm-Gg: AZFdTZfTVs2MKOONm/4QzCDyFoXjJ/eOAc7/rq40EItFWGzQ+ukXuy8/FVjBgQ3f2qG
	lEQahOBJQeQnXuDgQXi2LV+ewFe3y5DORQ5C/g9+ywKTfCWrkdCt2cZJNfVJ++UmXiOYijV4czp
	5jPm3X3qcCeqUjhXo8QjAZ/IwDLkIA56mxGzE0CyS4Vc5YNfreXTalzFLkjW+Hb7nHFPOb1/l26
	W/pG9AfsPehcSMMq5nqrNHFpPzN76gbhdEDyYEAMB22tWhNJV7nUKBECENGi6+983QVBKzJD9Gn
	u4JcX1j9xtKT1b+4gd3a2xN1FIB8hzov698avDnTF+hf5ErMvzutceg7ECMmFwO4bqyMs4x9mP1
	cZyjMrXx8OeVqdnPRtUp3frrcBAJzpF0nBQzSflfz5OaW/ecAnn2UA7L+khBacj/iBGDFemgkp2
	Ga8YbYX9StcoSYm6iNkDQJUlMenOjAwd3DmckjUCDEV0CMfUyghJMo6ILiuv8W8X6646V0ygmQa
	rzLn9TezBko10TZExzmtU/9hHfECXFhwSW42Eue28U1aoTXRfVa14qz6MQhfdP+zaTOrxQUQIQs
	3DABySeihf9mKJNd6aiDl+lmjljsNkdiTbwCskrqgXLPpS+dCXpgydOUFL3wfGsHyjCJySyH7V8
	jfQpmbTy4Fy9BgO4QH5lFYg==
X-Received: by 2002:a17:90b:3d8d:b0:3ac:17c:6e89 with SMTP id 98e67ed59e1d1-3b5e0603ab7mr169062a91.19.1796344065350;
        Thu, 03 Dec 2026 16:27:45 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm6699486a91.0.2026.12.03.16.27.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:27:45 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [oe][meta-python][blacksail][PATCH 7/7] python3-coverage: upgrade 7.16.1 -> 7.16.2
Date: Fri,  4 Dec 2026 13:27:23 +1300
Message-ID: <20261204002723.1372667-7-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204002723.1372667-1-ankur.tyagi85@gmail.com>
References: <20261204002723.1372667-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 00:27:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133996
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://coverage.readthedocs.io/en/7.16.2/changes.html#version-7-16-2-2026-09-27

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit c771201a9018a16c8bed94da0cdeb2aefe3042d6)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../{python3-coverage_7.16.1.bb => python3-coverage_7.16.2.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-coverage_7.16.1.bb => python3-coverage_7.16.2.bb} (84%)

diff --git a/meta-python/recipes-devtools/python/python3-coverage_7.16.1.bb b/meta-python/recipes-devtools/python/python3-coverage_7.16.2.bb
similarity index 84%
rename from meta-python/recipes-devtools/python/python3-coverage_7.16.1.bb
rename to meta-python/recipes-devtools/python/python3-coverage_7.16.2.bb
index 6b0204a939..d5efa1b0c8 100644
--- a/meta-python/recipes-devtools/python/python3-coverage_7.16.1.bb
+++ b/meta-python/recipes-devtools/python/python3-coverage_7.16.2.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://coverage.readthedocs.io"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=2ee41112a44fe7014dce33e26468ba93"
 
-SRC_URI[sha256sum] = "f83981779bcf9dfa06fa0a8d4cb43e0faec1706328ce07aa3e7b665b4ac0f210"
+SRC_URI[sha256sum] = "ca64d9f1f384f151b9511bec01126072acd2f313439f8ed015a22d8790aab6fa"
 
 inherit pypi python_setuptools_build_meta
 
