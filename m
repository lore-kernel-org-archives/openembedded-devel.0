Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2641.1796841264721425184
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 10:34:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Uc7R9J7f;
 spf=pass (domain: gmail.com, ip: 209.85.215.171, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so390940a12.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 10:34:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796841264; x=1797446064; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=imInGKf/MhTSceZBcre6czcbBSqTGjZH0JqN6z1snHU=;
        b=Uc7R9J7fZZq+IFJ8oAxnRoJ7lXVvJdi5Lccm7WMLmXUjT0RWdD8wNKL89hLsSPoJMJ
         bt3+6X6yC0CbLxGD8yEFni+RwdapU1DXNkGU6in8M/GS5PHNbMAQ1mBEEU31tMN1Kddq
         WWCU//K8s0hCzKtAOtv8ouraN+UF0HXlhmTTaKRU3GyVdr823euGNQLJT1GivqpRemS8
         RJ2VlHzatTZ8qGa0YlG8AFaGZhbFBTG/tRGA41N5LNHVLbmOCHTr26cHrBV9bEb5daM5
         +qEBEr9spQEsHUNwX1mRdOtPjiV8JiSHDneC6zj/sr3w2pUQZYZKT2/qxnRjaPGx4rly
         2kgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841264; x=1797446064;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=imInGKf/MhTSceZBcre6czcbBSqTGjZH0JqN6z1snHU=;
        b=A65MCtXGWopGDGvDsdcEQ/nmr/PxrYQEqlSzz0PxejB2xB934C4r/Y437z+lpEfyrm
         DqlB0bL8YwtqZuHrpg9mSxVDI+Y7l/pOx8/qaA5k34WTDvoHIEh30aQbrtoD/Pre8c32
         HywOEM21PTmDqCrS9r9SG7c0vjyws9/kB0J1cX8UYgL5f5ssNPeubY7gz80nBQhrIjz7
         fpTlo+v3v9Akl124wrS6kFJNLuCniAkxVuhT3Dqm5n9/qfv81UorQNKrqLwwpGm3Sp6C
         XdFTS4APrFcOkceMRtL8aBjEMa/FTBBbzqoesZhRgprDTi0/rgkBpVfk1+CUHc8TzpZY
         9nSg==
X-Gm-Message-State: AB4q+uH2eeud/uiipP5ovbF0bqtTBMfh10F7shU/tu6o0ggY7wf1/uPA
	oVlXLP65CYQRlTkj210UID1PpNhEnjvUzBeon8/HOdtU6BgfqqNHSVEiblOvtQ==
X-Gm-Gg: AZFdTZdfgNG4EDSza4j+HRKOEWc4619QL1agazkH/3yGwxa3QLZQoKWsiRxKjpUQL+9
	qfRYTP0e8y1DhQ1++Rl4szjwJ+kHAQ+8jxfIP3fm1x9qo/42JfA7KrjfvrhISXoSK4WGsxZlFN2
	9WFYGghNu64gADfm3w73fdfIf2Ab0DgHKa350nkFR4AEhhhf4T//Ihd3vphc8lT0KECc3Rzp3ic
	xS1p43UxkdmsyDOaMKnQPGZ8shr8RSnfaBq//u5neo089OZmpVPkUXBBBoND8MthC43zwdUkIww
	ANpAZM9+Oq51Z6YklGqZ4r4+EdiGtJS8Wk76AVA4BZxwDfViI56BRP/Jc41irv+wy0eKdgApfkJ
	K+F587wkKSB/v0M28YhzVTwOenJhWDKcCT3iUkma+5thRLNv7tRpsWCYYCHity48qeB7iaD2/Ls
	GiBansLz4FJKF9RPs/Gd70OaKvqXNGs1Db1Py9SGivuJjvhhMm2dT0lnfMhUiqm8iI7AST13fN6
	Tj+9e7t3HYMJoCV766o+cwO53XNnpRwXCGDjOVeMJpx4TGk/BJ/JG+VNDkU2MH/gjkSfhQmSP3O
	WdSZQsI44VT8buPBGLQdjSGhzDbatbnw8my2n/6XWBe08ElGIuEZZFqjoQ==
X-Received: by 2002:a17:90b:2ccc:b0:3b0:accf:5c66 with SMTP id 98e67ed59e1d1-3b86f50ab18mr3423734a91.49.1796841263755;
        Wed, 09 Dec 2026 10:34:23 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([65.7.19.138])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f5ee83cbsm2230911b3a.0.2026.12.09.10.34.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:34:23 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH 1/3] ggml: add recipe
Date: Wed,  9 Dec 2026 18:34:19 +0000
Message-ID: <20261209183421.7-2-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209183421.7-1-bbnpreetsingh@gmail.com>
References: <20261209183421.7-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 18:34:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134261
Content-Type: text/plain; charset="utf-8"

ggml is the tensor library behind whisper.cpp and llama.cpp.

Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 meta-oe/recipes-support/ggml/ggml_1.2.0.bb | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100644 meta-oe/recipes-support/ggml/ggml_1.2.0.bb

diff --git a/meta-oe/recipes-support/ggml/ggml_1.2.0.bb b/meta-oe/recipes-support/ggml/ggml_1.2.0.bb
new file mode 100644
index 0000000000..731d563854
--- /dev/null
+++ b/meta-oe/recipes-support/ggml/ggml_1.2.0.bb
@@ -0,0 +1,19 @@
+SUMMARY = "Tensor library for machine learning"
+DESCRIPTION = "ggml is a C tensor library for machine learning inference. \
+It is the compute backend of whisper.cpp and llama.cpp."
+HOMEPAGE = "https://github.com/ggml-org/ggml"
+SECTION = "libs"
+LICENSE = "MIT"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=223b26b3c1143120c87e2b13111d3e99"
+
+SRCREV = "4b326040f9303c302abf1ab9703261be2286b167"
+SRC_URI = "git://github.com/ggml-org/ggml.git;protocol=https;branch=master;tag=v${PV}"
+
+inherit cmake
+
+EXTRA_OECMAKE = " \
+    -DBUILD_SHARED_LIBS=ON \
+    -DGGML_NATIVE=OFF \
+    -DGGML_BUILD_TESTS=OFF \
+    -DGGML_BUILD_EXAMPLES=OFF \
+"
-- 
2.43.0

