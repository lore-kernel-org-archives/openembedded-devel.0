Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.38703.1798270093113713870
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 23:28:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=bsFfhrmg;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso6269548eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 23:28:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798270092; x=1798874892; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=f1Ike5MUsdOklU5S7mi7FQl8viOOy9ZBAQWKJfDWWaI=;
        b=bsFfhrmgZ6pPsoZCTUMAWUP2polfI/kSnSX+Pb965QTvZ2dKpjMDlabhNYAUuW2g2h
         i4Ql7gk8wCU1CQpf6rY+5vhmXzmbRBZ1wDAivmtcFF54iam+3127fDF4DnMWPFbzbcFs
         ILmPqa9Lrqyqo7yT6JjLTWX47Y/gpCiQh4fLcz5qDksg7RqLJYBZVxmjk8ZQg/+EiDWt
         aVpXyJI5LxqgCEyOfRv4VyCgj3O8E9veaaL+9vv7OmahSuTfOph3WQAEfJUK3gvme1qr
         fF/zJtoayQKqcJe7FBHGptBGtOL8ufX1ARLHB54nSWyClSod+bgU+60Ul0FufLV0DuMf
         8AEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270092; x=1798874892;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=f1Ike5MUsdOklU5S7mi7FQl8viOOy9ZBAQWKJfDWWaI=;
        b=Mn3YbfiFo6LgCpay2xYjkpItVMNqMWwgNUPB5CHH/LN5Msn0GCwh+J0lyJ41PEF6kQ
         qHwyBoFtiHZ+JxOo//PvvBHoPS/0+CaG6I4W+hts/qU0q1ChqDQ5tDDmEvI0wMw6e2J9
         TxPvVimhTF04L6VXVLWkQTrrigoNRmbjXBZBuY/aCsgbqKidum8zVYuUeabpMxrrST+m
         AszVWbKfokmBf0ZzNodW6lAZmLrnDOn46WofSAaOMb50tJ+c7KezgtWzJvKgimvyEmo3
         MtCGolIdgvEGsZSey4YsclYHys24v7tqY29wNRTAChwITKTSDdsbkcQZa2u1v2AQ8cEt
         ZhwA==
X-Gm-Message-State: AB4q+uE00oCTjzY/1UGJgiTPtNb/7fpkkYv3ThG8+OtOOnj4AAcIqtBV
	6bPYIQqBOAixA9R2IpS/hp35GsZL1sGlqsdsxYnzLeYi5OUz6CfC8lBXRau9n5hqhVw=
X-Gm-Gg: AZFdTZffAHQFSGHAluUyuH41SAzR/sYRoL6FCkYKZb5GgaaqZ6uOlurpWYh1PocI4g5
	tzh/fx1uknH4n4W4NpZM0cs4ja6TXMiZJwbW+l47ziE2OVGNFG3UC0pcQzrI/fCcZqpiWRzz6BK
	ghtGQ3OFvaUj7jGOfdW99XOFm7X/fF1A0ZCvJxfNADWgpviWg7drIbr1vgdecrasve3GByBee0z
	H7UhOLoMLDqhWD9rLs751TYbe7o0iSMOZzIWdZt9ezsXlD47BDGRda9aFr7y03jpcAFZH7e40Q6
	MjHTJT0aDrT1XtrrbTn8x1nQjyWSAOStnXWSMiEupMd3xB0HJY9V0mzhwQp5N9wfSwcpgscD5Eh
	t8IHHUnO/YOFuoS9Hc90kknhfrQLFzQJcfBFvnZSbZjL6iq1LQkWjlN30D/G/onizTuSp2CjtvM
	6cUdHWelOPnQ60JS2mkD6hP82bVOUBxVy5cfCIbCeAu/zDtKleKearXZBnglu8uLAH1nOV0HAc6
	ZdXoAwZspnW4ZyLF92lq5NDXmF8jzDmPvNfPmvkrTxLQ5oK2uw06tuyeRxLfS1WVFkGwnCXBFl3
	9ItpiNYY5kUZ4Iroxtk8jEwznTnYR+xsCrlGra5RXKNrAFkZnQNhJLk+4SpiK+Du4BuFkObXqAq
	AQ+gRvC1x/INgF6JbcnW4iurbsppP/Lf+K1xDxcOUPVmabKgxVEo3p6U/oQJ1spk/w2hTVn8aUW
	LBCnMOJcox9GiSyThmIrpsPT6/Y1fPkCApIyXUYPxxHH7j7qbTcSSrXH9G+D1975+l5dIaMMzsP
	oJQSy0rPQMDjZZkkFDitewn7PmQ8uHQVcmJrOY2N+5dvVygXZi92B6lVWFU0yxt+K0+UJxdY5mn
	K7x9W71xrRPuASj7kp3y3gzB8g==
X-Received: by 2002:a05:7301:e81:b0:38a:b47a:1a2c with SMTP id 5a478bee46e88-38b2789b702mr21320953eec.17.1798270092396;
        Fri, 25 Dec 2026 23:28:12 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm20604021eec.7.2026.12.25.23.28.11
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:28:11 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 11/22] python3-pika: Skip ptests which cannot run on the target
Date: Fri, 25 Dec 2026 23:27:48 -0800
Message-ID: <20261226072759.648047-12-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
References: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 26 Dec 2026 07:28:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135068
Content-Type: text/plain; charset="utf-8"

Skip the tests of the release, changelog, documentation, example and
benchmark scripts, and one that needs ssl.PROTOCOL_TLSv1_2, which python
lacks with OpenSSL 4.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-devtools/python/python3-pika/run-ptest    | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/meta-python/recipes-devtools/python/python3-pika/run-ptest b/meta-python/recipes-devtools/python/python3-pika/run-ptest
index 786883c877..5131eeac74 100644
--- a/meta-python/recipes-devtools/python/python3-pika/run-ptest
+++ b/meta-python/recipes-devtools/python/python3-pika/run-ptest
@@ -1,3 +1,12 @@
 #!/bin/sh
 
-pytest --automake tests/unit/ tests/misc/ tests/stubs/
+# skip the tests of the release, documentation and benchmark scripts, and one
+# that needs ssl.PROTOCOL_TLSv1_2, which python lacks with OpenSSL 4
+pytest --automake tests/unit/ tests/misc/ tests/stubs/ \
+    --ignore-glob "*/benchmark_*" \
+    --ignore-glob "*/docs_*" \
+    --ignore-glob "*/release_*" \
+    --ignore tests/unit/changelog_tests.py \
+    --ignore tests/unit/run_examples_tests.py \
+    --ignore tests/unit/tag_release_tests.py \
+    --deselect tests/unit/connection_parameters_tests.py::URLParametersTests::test_ssl_options_verify_whatever_the_protocol
