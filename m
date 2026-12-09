Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2642.1796841265204724501
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 10:34:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ORyr9ZTr;
 spf=pass (domain: gmail.com, ip: 209.85.210.173, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e0fb8ca55aso880849b3a.3
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 10:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796841264; x=1797446064; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RSyuQXZrjVDD1poDvXhXAMhKqQmK9Yigato/I4s0PeA=;
        b=ORyr9ZTrR/kBNK3igysfW9r9R19TNiShKnpOdLoJS2j3U8+xSXRhiKTMJW5Th5stze
         PxvwAdO+Yf58PQEWc/ltDfYeA3Mh8Jki6QeXwPgaCgewXUVCSt5DmjUXD2e6nVaNlyIV
         vh0891g0TvqqzWjc4Z7LElpq0DVxqaWP1j/fjekfaB6mcB57tCzmg4dk9s6Oz8hn7eE0
         JM0kcxQKAMoRywOsJr6GIwqD066DoV6fff9ZL+RxOxrwBjhBaZacKlCqXPnVQD8YNx5P
         xgCt/KzyFWSzBOnDx6xh0XhAOEcQNBXkBcJrtowoBDERBjdSKX+ymvZWQt5vAlUQBQ1p
         W7Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841264; x=1797446064;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RSyuQXZrjVDD1poDvXhXAMhKqQmK9Yigato/I4s0PeA=;
        b=x7nmlNIX+kRiKDe8gzSwVd/ghuj1yh5DEZbnDgKkcjHiAkizgE6bY5ix3OQzMrRaYC
         JWFpQ0HUv2MvfWosQuo3J0DvkJIYY4MER8mqME0xiDCXm2JcuUNdCzzDhfIoEyGGB5vg
         jld2RxweTJHp58vwmGvc8uY9/jjGG79qOZ13J9ksmT8ax/5IAFjHox592pmHP5vOn84k
         o3jhh2OkKBAVowruUpqgcVLd/DbN+aibG4i7C452DRNk/2v5wPiemh4xbvKUj0EXpZmY
         hbLVxvXa2aUFGEeYtJ2kwg/+DXOwV9/KQgzcs6SarG3EAv+V6Vjp4BECK6IiH5BXAiT4
         FEBw==
X-Gm-Message-State: AB4q+uHGLU2HQZ/JhavFGnU2UJAVU5GfnrYst3hCbHeftckfppiHph+C
	wnsiUZLnruBkQfjy24llWpxm2ToxPYsfX4clpWD6WPr2PrpDa6RZYGK0AmxNFg==
X-Gm-Gg: AZFdTZdFwjzaRIK2T/IEnUgPa++GVaFyKwb4JZcX0zWXZMUp4h/vmApmgZ9NUuEcrvJ
	S4GUuSgRCSkkk6JCEIc38bktHwWM0LLWBqN7nygtcKgExmQgIdrsTF/u9j8ybUeEfH9fyt5JbZ5
	h8peI+cFqnX/miTPBpS2dhnp1BfNrYYKfUC7kQjCFX/tvdT4JcIIRGtP4Hv5JQ2s35uE041+n/A
	9GIa26O1lHluAUbIfsH3r5iPsCB3O5KiGdURCTovntgYaxqR1IWMXSAGXY4Eufz3s0XKmZVILZF
	tURWXB0jyy5Xhgb/GVgg+VWT68lEwJOm1Pjp9AkfII0fo++WEC/y1+aRCYEFzf4wY0Bp4a3LtVB
	vP2h843F5/cMMlukAX448KiKmFeuD4GmXzSStU+LpVlmKB0McLHhPl5Y33kQ5WQ9dJDr/jDHHr8
	AGdwjwYjm2u4sdP682E6VxPrLvEzyTmQ/JYA0DmaLoAD8XNhc7AmCg47EGfNBX8Z9uyqT1Hf+Xg
	27YX+8xmjZd6pO69/kqJIGvqQkOZIeMAvx8GgvXg7JgIgwIrBsoVmMRJHCUuJYXoEKoc8zJMlE5
	T3ugQH2eRhU+W5LQzZlc2tDxGRpjHbDXVQvZP/JCEpJ1MisCUZuGVhNGHW2e7h6CzYgsLHzAPgT
	dnn+i
X-Received: by 2002:a05:6a00:140b:b0:8e1:4377:87ec with SMTP id d2e1a72fcca58-8e4ff5dee31mr4163146b3a.27.1796841264322;
        Wed, 09 Dec 2026 10:34:24 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([65.7.19.138])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f5ee83cbsm2230911b3a.0.2026.12.09.10.34.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:34:24 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH 2/3] whisper-cpp: add recipe
Date: Wed,  9 Dec 2026 18:34:20 +0000
Message-ID: <20261209183421.7-3-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209183421.7-1-bbnpreetsingh@gmail.com>
References: <20261209183421.7-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 18:34:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134262
Content-Type: text/plain; charset="utf-8"

whisper.cpp is a C/C++ implementation of OpenAI's Whisper speech
recognition model.

Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 .../whisper-cpp/whisper-cpp_1.9.6.bb          | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp_1.9.6.bb

diff --git a/meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp_1.9.6.bb b/meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp_1.9.6.bb
new file mode 100644
index 0000000000..6b2767c3a3
--- /dev/null
+++ b/meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp_1.9.6.bb
@@ -0,0 +1,35 @@
+SUMMARY = "Speech recognition with OpenAI's Whisper model in C/C++"
+DESCRIPTION = "whisper.cpp runs OpenAI's Whisper speech-to-text model on \
+the ggml tensor library, with no Python at runtime."
+HOMEPAGE = "https://github.com/ggml-org/whisper.cpp"
+SECTION = "multimedia"
+LICENSE = "MIT"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=223b26b3c1143120c87e2b13111d3e99"
+
+DEPENDS = "ggml"
+
+SRCREV = "96ec4d9823e9d0211944172da35f9f29134af990"
+SRC_URI = "git://github.com/ggml-org/whisper.cpp.git;protocol=https;branch=master;tag=v${PV}"
+
+inherit cmake
+
+EXTRA_OECMAKE = " \
+    -DBUILD_SHARED_LIBS=ON \
+    -DWHISPER_USE_SYSTEM_GGML=ON \
+    -DWHISPER_BUILD_IS_DEV=OFF \
+    -DWHISPER_BUILD_TESTS=OFF \
+"
+
+PACKAGES =+ "${PN}-cli ${PN}-server ${PN}-tools ${PN}-parakeet"
+
+RRECOMMENDS:${PN}-cli = "whisper-models"
+
+FILES:${PN}-cli = "${bindir}/whisper-cli ${bindir}/whisper-vad-speech-segments"
+FILES:${PN}-server = "${bindir}/whisper-server"
+FILES:${PN}-tools = "${bindir}/whisper-bench ${bindir}/whisper-quantize"
+FILES:${PN}-parakeet = "${bindir}/parakeet-* ${libdir}/libparakeet${SOLIBS}"
+
+DEBIAN_NOAUTONAME:${PN}-cli = "1"
+DEBIAN_NOAUTONAME:${PN}-server = "1"
+DEBIAN_NOAUTONAME:${PN}-tools = "1"
+DEBIAN_NOAUTONAME:${PN}-parakeet = "1"
-- 
2.43.0

