Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.39013.1798270096869499748
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 23:28:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ct2yRTfN;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38af265f23cso8305784eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 23:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798270096; x=1798874896; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TDmWdwEeL82Y/+AHHcDRDDwZzo8n/Y6xBhbi0ZFKioI=;
        b=ct2yRTfNqb4daqE5YU2lCwYG86k8bmN1ttM5gE0EZ7QXa1D70l/b+1MctOfRFzN3zN
         dR+1mMG1Hp4Wj9NVHVt7vM2eJfepCgv6KLWm9n+PVWPaPdNaKq0rd3wGoz5Qkg0OEhUP
         GSYpRUGoGwOECUA1/5Iujtzba0AkPOyAxMh3LArLshgfCArizLLOPOjfkM8wdj8CQJG4
         nJTOSLDt+pPX//DPQm8iFuDR+04KrrUddp0pLzuYslaZGj9K0T6613uRK/4CbsTFrakv
         +AOzEJmgU/lt/Ij2DUiuwRtguZBlCx7Ns07BHZ/h3g3QxRicKU7Px6gzZ2jSXRZNsVcZ
         6fDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270096; x=1798874896;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=TDmWdwEeL82Y/+AHHcDRDDwZzo8n/Y6xBhbi0ZFKioI=;
        b=PM+VNGhVp205nQGnU5MMwhxSqvD8qNZDA2dTJ23hwqyFEeH6JdV97eQgR8N72ZYh3r
         AGMXQW0IZl9UVVH4g/jBYmd8lqWzo0j4AG5ind9ZI1hvpk1gybsses5o6VNFEJ4Y+IIt
         W2Vq7c8RRUqo2+GcCx5w1gTUhZFm9UzZpyXHajocQczkzI/6vboWjCK1IduZRJT/zcg3
         JrZIHLpNG9EbD8e+bGAIFH6ZmqVWt4a0/DFWYx2+Z3aYwHL0uq5nTWxCztw9E/Daul0U
         fl9YGbl4lHpXz5DdnTCLQuZ7FC8cfXpA2/IstDmtuzzpDM3M6dOT228y6LVpinuhMZRh
         fh3w==
X-Gm-Message-State: AB4q+uFQTWw6bbRw/bxM3yNBxvECG3vz9SZbspk24GzaBPON+BwSC9xU
	y1y6hPcHvWb/teHtxmRswlUx15X+/YIEex1K4LR+hZPuZM9xRdSpOkDpsDkQoafJp3s=
X-Gm-Gg: AZFdTZd6NhTugu5o7UhpfdngJZ7uoIUdx+AEPL0vS5znATFYi6LOGoadqWEPe52yx9d
	LqGmLwyQ100dBr4Rl7OxcDWvBjXXGMBJhg1fAGvx+PIvgreer25lbyLfm8g3qbKlieFzCzW5Ccb
	RWkuH96ZxjzO9o2rqkbfm0TrD3l6kjR0uXvJczR2i40hdxmtrXGE2kTktwwI0CeGi1wa8byoKpf
	WuJ0K8kX3x/vnigTa/zevOrJGxLDpT5nf6TXH37oPBs9Ewa9rEdiD9UR7pKaushstVuPPVnT8Cc
	KF/R9QtWrxJ9nX4KymkX+cNYAanTTqFePlvOPyrsn1bKmu5K2D5fcXcXJUloBUS1obIVXeTNeoY
	/b195tICOXm0FAmTw71JjIt47KTTQM3T2ILir8EQbcO598W3UnEPiX8SwG1AnLChef5/zWUsPhA
	nFkZBfx3j/+GG9hArT8+ysgOYWNQV3c/iFW98y3NKb+NGIsoALI8iUP39aSXrMHfZeeqmjcIICy
	X4IXKvk7lo9znAWgnL0tu8dsfhyVxyLg2katOEbjPq0NtKGFTuliZ2ORAb5Y8J0BCoPiBuK1+dq
	hX/coKlS1YqTYD0xYHtk+HOszpOwzl/BnAXehWSKHKyBDCVF8FSXpVgDza1b3tkofbNmECkIGgv
	MekEsm8faMc9526w47FhWdhn4axbI31nYZcvKe1OWdyDbFttzEvMdLxBqWhIWZKdJh9kRv1lMho
	6SlII8h8uFvQoY9t1PE/Jfx/pGdbUoaJ02fLOU8KK4Xsqof4UlN/5RM3qIe/hcg6LWtdPrGS1/q
	SbTl+/gjx/Ev7oSu/C8T6HgJm/rsYWf8OtGrVklp2SzwdbqW1l3cCiN9RKVOhHhlK8XnPAiHoQu
	FVzkHPmoJUeRQcTi7dqPNUmHBw==
X-Received: by 2002:a05:7300:504:b0:38a:b962:e61b with SMTP id 5a478bee46e88-38b1487af2bmr21116213eec.3.1798270096153;
        Fri, 25 Dec 2026 23:28:16 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm20604021eec.7.2026.12.25.23.28.15
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:28:15 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 15/22] python3-pyee: Fix the ptests
Date: Fri, 25 Dec 2026 23:27:52 -0800
Message-ID: <20261226072759.648047-16-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
References: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 26 Dec 2026 07:28:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135072
Content-Type: text/plain; charset="utf-8"

Add the missing test dependencies and skip the trio tests, as there is no
recipe for pytest-trio.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-python/recipes-devtools/python/python3-pyee/run-ptest | 4 ++++
 meta-python/recipes-devtools/python/python3-pyee_16.1.2.bb | 7 +++++++
 2 files changed, 11 insertions(+)
 create mode 100755 meta-python/recipes-devtools/python/python3-pyee/run-ptest

diff --git a/meta-python/recipes-devtools/python/python3-pyee/run-ptest b/meta-python/recipes-devtools/python/python3-pyee/run-ptest
new file mode 100755
index 0000000000..95e109247d
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-pyee/run-ptest
@@ -0,0 +1,4 @@
+#!/bin/sh
+
+# there is no recipe for pytest-trio
+pytest --automake --ignore tests/test_trio.py
diff --git a/meta-python/recipes-devtools/python/python3-pyee_16.1.2.bb b/meta-python/recipes-devtools/python/python3-pyee_16.1.2.bb
index 1bb759afb8..1eafbc6360 100644
--- a/meta-python/recipes-devtools/python/python3-pyee_16.1.2.bb
+++ b/meta-python/recipes-devtools/python/python3-pyee_16.1.2.bb
@@ -5,8 +5,15 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=b2b1cc8797dff32cec5d783148fceab5"
 DEPENDS = "python3-setuptools-scm-native"
 SRC_URI[sha256sum] = "4f5a310ecb8200aa9c35ee9332c964ab3eb241f1572e7c259fe7050f5c9a62b8"
 
+SRC_URI += "file://run-ptest"
+
 inherit pypi python_hatchling ptest-python-pytest
 
 DEPENDS += "python3-wheel-native"
 
 RDEPENDS:${PN} += "python3-typing-extensions"
+
+RDEPENDS:${PN}-ptest += "\
+    python3-pytest-asyncio \
+    python3-twisted \
+"
