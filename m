Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.39844.1797098372402393075
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 09:59:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=bMb7oyLW;
 spf=pass (domain: gmail.com, ip: 209.85.215.176, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so969868a12.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 09:59:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797098372; x=1797703172; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L4+9ur/Ik40NSUzBaeijkc98ZehNNkCByqMPQ+yufC4=;
        b=bMb7oyLWFOJ6cP830p9UWMUma5z00AmQ3WNvc1FM+R9nB/cFXImw7risr2igiR/Su8
         9XvSAoR4NlX++Bc7T4jdw2EkuyMUfccZk1JBk4TMg6sqIFfMUlhVVSw+TQ3xoGh+L5wl
         KdUzMu6Mg5nT+f6ezFtrSYifaOQOE7VSO99M7eH69D3PYY0dQQZhNN1H94Dts4lLD5pQ
         l7PedNAwu38E0uAugdn3UYLiHP+2ovf/DIabKNtbvx9eY7X+3XIp8kfshMIyGK8kQJjR
         Ca3E1NpjKKmae128jhAaKUkuMBoq95JMPozgTj+K4KG6H9qzqYrSoi138bMrBCA+fD43
         8f2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797098372; x=1797703172;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L4+9ur/Ik40NSUzBaeijkc98ZehNNkCByqMPQ+yufC4=;
        b=RghBSzb9TJJ29TaPB0+QHI7aSCpiU/v6rCbzsNqIjhucR5AUsALh0gQpMBCkDbrExJ
         WyESeRnADx+danpKHWxqzIKGL5wtOzk0CyX5CvZzpQg6TAehFC1xr++eJKYYdwLAWUcX
         lLLXhiLt+uORno5LxlcuaFUhi8Xd4/okP0kOHVRixypH4eah+Ei1qzk/KuxHRryUz3pu
         GsejGAm544wBfi4flbhvN53l9Oe4hyY0L2C+pwniFGrpMIdOEXNxYSgPnSbhyOth2O5O
         v4v+ucwUd9YsSipN2aVCl0MjJ6coOCDJq4BosG/JWdMqqthIVZFOFs0fdQfoVtUfM7xF
         7DCw==
X-Gm-Message-State: APuU4Z/hABszFlB/J4aO8uQwLs/D7gAeusEh9DpRR842xTN5+fqOGG/a
	Zb3JwnxrX42xdCYFkYcjxkVCB6tiBraBy/rV2a36WUNLw7GKprpTBnDZwNCAgwnf
X-Gm-Gg: AZFdTZelZatN0zqFJW/g8ceFRV0iHbD8UKRYKcwBv9dk5KpLzJ4nMVomKxCaWp/ofGy
	p0/AfbLWPiXdLmppjz6DiNWnpOZTY4Dj8JIwfkvw4WahUKiviGRh9nSTWnzYHxHqBW1L+cLg9hI
	qAgz/50IHUYk+aTX5B/CwFlY5CiR/PhTHiocV2P6hvtcDPua6I0zumPjnPLxH8/OOnLHnJQCvt8
	tDnyCnYrAaR+w8U31of+6eSwv3db15WSeZCcVSYLOBOsSGZ/cu8y0MI+A7kNXLK6RoT4fwyxlfV
	IdgAwA1omlbJQwiWHndq4rLGdqYIGsvJu1iOoPFyVTnN+QqJ1wJUQ7eyLOdqbgRW9IXLSZaI8Lo
	GXz61G6eTn6/CeUwJTAaLv3q3/lViAQij+y2wW5VYlbHvF0OfN+PDDAZSnW8wEzn6Sw0u/ODbUs
	FLokVXOEeMMNKgBzy+McCli0lS9XSPAwStBGn0qS2PDq7baXwOOlKlPGw0gMpt3X5/AkHWUWkA2
	btuUlNyCwjYXMGObvhtGj2MgssPqjsBHGQgW7/R3PHTUYiBtoQKTKG3np9n5c0WoPoScsqxWkwc
	9C5zKx5P9D1Wivzmq6KxsZkZNb9Lj1/MZBmfiRmaVIkpIxwLYNtagxtwUouEoXF1
X-Received: by 2002:a05:6a20:a113:b0:41c:1f8a:f228 with SMTP id adf61e73a8af0-42342217114mr1357333637.62.1797098371692;
        Sat, 12 Dec 2026 09:59:31 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c5b8casm3739521a12.8.2026.12.12.09.59.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:59:31 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH] llama-cpp: add recipe
Date: Sat, 12 Dec 2026 17:59:30 +0000
Message-ID: <20261212175930.7-1-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 17:59:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134390
Content-Type: text/plain; charset="utf-8"

llama.cpp runs large language models in C/C++ on the ggml tensor library.

Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 .../llama-cpp/llama-cpp_1.1.1.bb              | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 meta-oe/recipes-support/llama-cpp/llama-cpp_1.1.1.bb

diff --git a/meta-oe/recipes-support/llama-cpp/llama-cpp_1.1.1.bb b/meta-oe/recipes-support/llama-cpp/llama-cpp_1.1.1.bb
new file mode 100644
index 0000000000..5de2698d42
--- /dev/null
+++ b/meta-oe/recipes-support/llama-cpp/llama-cpp_1.1.1.bb
@@ -0,0 +1,44 @@
+SUMMARY = "LLM inference in C/C++"
+DESCRIPTION = "llama.cpp runs large language models in GGUF format on the \
+ggml tensor library, with command line tools and an HTTP server."
+HOMEPAGE = "https://github.com/ggml-org/llama.cpp"
+SECTION = "libs"
+LICENSE = "MIT AND BSD-2-Clause AND Unlicense AND LicenseRef-PD"
+LIC_FILES_CHKSUM = " \
+    file://LICENSE;md5=223b26b3c1143120c87e2b13111d3e99 \
+    file://vendor/hash/xxhash/LICENSE;md5=13be6b481ff5616f77dda971191bb29b \
+    file://vendor/hash/sha256/LICENSE;md5=9023e9d96f2f04557d35e682b39ffd60 \
+    file://vendor/sheredom/subprocess.h;beginline=6;endline=31;md5=2f28eeefd99ea31587161405acf5ecef \
+"
+
+DEPENDS = "ggml"
+
+SRCREV = "1579b02545274244eb159d204218d8dfab37baf0"
+SRC_URI = "git://github.com/ggml-org/llama.cpp.git;protocol=https;branch=master;tag=v${PV}"
+
+inherit cmake
+
+EXTRA_OECMAKE = " \
+    -DBUILD_SHARED_LIBS=ON \
+    -DLLAMA_USE_SYSTEM_GGML=ON \
+    -DLLAMA_BUILD_IS_DEV=OFF \
+    -DLLAMA_BUILD_TESTS=OFF \
+    -DLLAMA_BUILD_EXAMPLES=OFF \
+    -DLLAMA_USE_PREBUILT_UI=OFF \
+    -DCMAKE_UNITY_BUILD_RELOCATABLE=ON \
+"
+
+PACKAGECONFIG ??= "openssl"
+PACKAGECONFIG[openssl] = "-DLLAMA_OPENSSL=ON,-DLLAMA_OPENSSL=OFF,openssl"
+
+PACKAGES =+ "${PN}-cli ${PN}-server ${PN}-tools ${PN}-impl"
+
+FILES:${PN}-cli = "${bindir}/llama ${bindir}/llama-cli ${bindir}/llama-completion ${bindir}/llama-mtmd-cli"
+FILES:${PN}-server = "${bindir}/llama-server"
+FILES:${PN}-tools = "${bindir}/llama-*"
+FILES:${PN}-impl = "${libdir}/libllama-*-impl.so"
+
+DEBIAN_NOAUTONAME:${PN}-cli = "1"
+DEBIAN_NOAUTONAME:${PN}-server = "1"
+DEBIAN_NOAUTONAME:${PN}-tools = "1"
+DEBIAN_NOAUTONAME:${PN}-impl = "1"
-- 
2.43.0

