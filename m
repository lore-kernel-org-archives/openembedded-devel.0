Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25833.1798440293963868331
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:44:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=A51V/IsJ;
 spf=pass (domain: gmail.com, ip: 74.125.82.50, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso6710052c88.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:44:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440293; x=1799045093; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ckk18GBMkOYbJHDvFjOqf7Y+jvYxBgn9OJUilZ21jPc=;
        b=A51V/IsJ2dDE5Z+Ge7xlie9LakHtzypP1f4g9EECUicZf203+KA7p9gGCkkaMpAw3N
         QJbTb+XBgJwFgAV8oovr4d6bcJzjsgzgl7OW7gJOqyBvoqkGKn8ducRHgnFEcZiVuhFf
         5w1p0dJxQ7XO/G31Ba9tms2Dc1HlUGRPPPE0S1z3tMUBpjsrgBScrVTeu7Y5x7ilGo7S
         A7oYSipsi0noRH43SXLz5M5eSmfMkdb4qUQEFXefRQlBWP1oKZxQMtd+hDzFzKGx56f4
         bsTkruZLbwAHNI7yr/mN+5x6/yOW0lT+dQ5rIgSUex9Uf/sKP/kogDB+2HQcaAyaI1d3
         T+Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440293; x=1799045093;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Ckk18GBMkOYbJHDvFjOqf7Y+jvYxBgn9OJUilZ21jPc=;
        b=J7AAJOIT4I1QTEhwRbYD6ArGADkgUNh9FUQR816Gj1AM2BIkvsw8/vLwiDogbPYcqP
         eXJc7qQvuWGmFBhV9sVtRKW35xx9ff1fPna22qtESHd51cepG+QjTnq4l97xU4rJod1L
         ZRuNGzpO/zuz43nSkhs/8Y3qHfyoMjIQdrAGM1GhSsAxTefn4rO16A+2LXIf257QauOY
         qg5TdD0tRuJS0mtxsAlRxxoCIvAawmESyz0xVduesEMQruaFhsdJETDNaytIF8syqYPA
         JAxvISioxBafgHGp4jcywqZUTPZ82eQUpHy4OGZ5D1/p7HTIrH7UypiRst2+GzLnDopk
         u4lw==
X-Gm-Message-State: AB4q+uG6YOvbU2kRNmytQ01KG/iSyvUjHOvb34/GJ5PzU9HtK9atBvTh
	qYgxu2fMpyMXCofm1ArZOJWNJiiUoMNNTi/GlR9YiZvTsrxUMsm/368QLnEZxxhXJCM=
X-Gm-Gg: AZFdTZcNLzVGHY5ywvIsWDPu7DC7csw8pVlQfFVsXSWn8rH8+KbFo7Vrq33hSYUz5Yv
	rHVBwD/uF/eoisCxZeRhJ6uPbQIhT/DSyCX5e/crF7bve7pkfewapo60ntMogsmLx+b3cO/jVs5
	TWOnkfLMXgCISCX82APzgqKzCsW+qk476RLABRHitunSMQZPtpdANDu1Ok49rawQqoetEA7Yaj7
	bnfMesVFEqWGmZFAHpRw68m5Z5erDmQ20h5ichGwu4Yv2Qi3YhAV6c39+34ZwvTsSxOSvBYK9Pj
	qVO1DvtoUKn8TkGgCiJoL9dmakNLnE1OctoWehlBHgzCjdX4B4nSi/IvCeEPLWg/v989FDo2kIp
	gUaZa63GkJkSYAoxDgj2vtmmCmsHYm7ORmdwQjDMeEcOI3wpCPK/cRDqE0YbqoEoUJNxevWrb6P
	vKpanq2ZzbD0iEH1FLs35k4VCoT43pAJFt6i4qEIVwWA++ciA1Ef2KuYtvnMVcippjBSWa+BXfB
	CmXG63yxojOjNUOzokIWGqIbRLAtLCMSedGBKdOuYREPKQEIxrNb/jhXR03DhkZ6fE7OLd0KuUN
	nWnjCJmUxDe6fGoRlU5ntCPazqqGg8CZ6Xu9MVEvVzcl/4pfQgUBzY/JVKSYl35QG0CTvqE3QQX
	h6Zmr+a/03g4A4JwGVPNRJ3f3v6+TGzM/XzE3eA3VSyUnbjNkAg1WckuzLUzmAct8oT6iW12CcN
	34lWnrSB40brewQyOnw0Qo9nVndR6OhQxowOLaT6cwnolGxo3a44dDBfL6S5Z14bukHaYe5FQiP
	Mdzcy/HNnSkzmkS1CMhEjicKECjqJC4fWOnea4wB5unCpK+AuI9jvqpVMArhMoC62GFZw+LZP9f
	tb5JYa8667uJkkHD8g754+4t7Q==
X-Received: by 2002:a05:693c:2d86:b0:38d:5509:3528 with SMTP id 5a478bee46e88-38d55093983mr3388983eec.24.1798440293313;
        Sun, 27 Dec 2026 22:44:53 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm41934468eec.11.2026.12.27.22.44.52
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:44:52 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 03/19] double-conversion: print the ptest results
Date: Sun, 27 Dec 2026 22:44:32 -0800
Message-ID: <20261228064448.1120267-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
References: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135094
Content-Type: text/plain; charset="utf-8"

run-ptest shows the output of ctest, which has no PASS: or FAIL: lines, so
the ptest log parser finds no results. Print one for each test.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-support/dc/files/run-ptest | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/meta-oe/recipes-support/dc/files/run-ptest b/meta-oe/recipes-support/dc/files/run-ptest
index 9240a3f851..6ec0ea52a6 100644
--- a/meta-oe/recipes-support/dc/files/run-ptest
+++ b/meta-oe/recipes-support/dc/files/run-ptest
@@ -6,8 +6,9 @@
 # Count the number of failed tests
 NUM_FAILS=0
 
-# Run all tests using ctest
-ctest -V
+# Run all tests using ctest, and add PASS:/FAIL: lines for the ptest log parser
+ctest -V | awk '{ print }
+    /^ *[0-9]+\/[0-9]+ Test +#/ { print (/ Passed / ? "PASS: " : "FAIL: ") $4; fflush() }'
 
 # VCount the number of failed tests by checking the LastTest.log file generated by ctest
 NUM_FAILS=$(grep -c "Failed" Testing/Temporary/LastTest.log)
