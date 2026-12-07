Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12792.1796634904490670541
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 01:15:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=dJJtYEvY;
 spf=pass (domain: gmail.com, ip: 74.125.82.50, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b59dfe466bso3694452c88.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 01:15:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796634904; x=1797239704; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lmt60bIv2OLPTbWSuoAffYbj1rvxWb4gR7QgSLKgHtA=;
        b=dJJtYEvYAm8LKDDjCfloAUuLDSILCgbJnPAXClg+dIdWf2xnl/6HTZc4s1PP0vF08w
         kEY+WwzlQD9rQ+kJ2Dul9aqdOqgF4W6T05L2H9gJi+nYRQIifqCZOZf3R4EL58+SobH6
         uRZEA+cScmTBHGhqxL0CkSF+LNKEMvZlj5QNYwjLmc/sjLhWtxFSPn/rWsnmjhQpuCfm
         ZAXqTcX2WdAar64hZeCcVkrrcY9SUL/OsBeNpgsrmahK8dW9DVv/MqoyAG00YDrg4pe3
         1gI9mOnok8xTk3HKQryDMl5Me0ljiRCGKTMmwoC6R8IzBQOXBtfu1xbBaEuXCxvdTZLr
         127g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634904; x=1797239704;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lmt60bIv2OLPTbWSuoAffYbj1rvxWb4gR7QgSLKgHtA=;
        b=BUoI3b0Yo8VBP5qmdOZYZxmsMVT4u9p/SePO77uHDu1aGNo4QYGY5Fv6JFtApNpmAX
         fJ8tYpk73KFzShYIB+84t+DY1r/Q+ljH+3ObXO38AFOmQ7cB/VVP0sLBs7i88+TrhCXA
         gpVhVc4wpPK08tALGsgh+YruryekXMd8HSNwZ9u3EVrNkTEeIZEx5NE5VDTBJ5Jv4u38
         +IJVOmSgikklooL9uwPIXSWWXghyhJRQw3GqZ/8k7UUnXTgYELeAz/61iBIGNCtvMUeS
         iC62+HsuOruXOPymZXJBYHyRGHVC12zOH21/CKC7mAndqxjcDzDvT2SK5JOfmIicdGDb
         oTnA==
X-Gm-Message-State: AB4q+uER9OqsqqeUgAvUbOy0Dheq1mlZGlmVWW3sArki5XUtwhlucFnN
	qESdwBPnoJBxteb7b7aNq+FoXd7k9+GtT9Ck/yA1p7iGUU5dTQIdjVLBvoslquFfJo8=
X-Gm-Gg: AZFdTZe6OCh9KYk319xegBuNCWNp8kJ6hDmHCyobZ8LqfOIHGVW9BFuM23IzpZJ8MeA
	bPJlWVJbWLnsROWKgkAjO3ZFivAEsjZ5uBmUsizJV6HAs3fziTy7+aV93vcUoOGnWBvXs/SY3CX
	UmweCvfc/D3M1v61u5PH+qMJInn34P8ePCpyNO7Esbi/oPcy+BqCBJRAiLTI+lLWx4YhgPWLBdw
	SXqROzivwkIJbZnAbaQXq7FlWyUUa+RMAx+9mfoQA+fSZ6tr45StOx/02mkIokRADHVSAMWOxmE
	poJ7V90aJ7EcdvaNP5pbZpcN/iqXUZ6TIU8DwIDaIja/akZXt+bofLYlek/gdmtnrR13fqE7BOa
	gBOqY6WwLrYH6aPYyjkcsx/MwNDWcfK0SPQ1hfIyv5jdFQWUK1kaLH+i5SuXq8aFriv47FN1h+5
	r37Ahe/ZUZZIKfj17MliIiIUpinwYI7x/OeXLlNkxeee6szjpotOy2A4/IGYgIL6QGRaldXemtu
	QMFuzVjFl4deGTSZjWb2yglGz2rM7geV4FE8W3HCtzj5IH4GQIeo5qftNUHAEF/jysEWEPZ6h/4
	ceJgqjPLkauwcxxBnz8+/QbekPDa4gNuC1x+gIWb/RDHKq8ShrloJf3moKaqqLd+P15nhYLV8Z7
	b+fdk9fzzy2ZrmQK4bUa/PtZ70j26TR74yUaPiVdHARA0tY3nwuCG3OI7iDc1QkKGhwwpHlaC3G
	cy+eBvz0a+eQBSZg81iQCO8Ea3+wwCTnYPlP1A2NmjUHqELkx4lOTAmxAG/2I6bPIhBAX0bmk1f
	f6lbB7WeOXIiMy2iOYGn25idyQFitpHZR1E0nZ6U9pyNDwoeh2KNgMxUZOLDOykXi5FrFrhKzXC
	qmB4
X-Received: by 2002:a05:7300:c8c8:b0:386:ea31:7123 with SMTP id 5a478bee46e88-38752153975mr9493087eec.25.1796634903697;
        Mon, 07 Dec 2026 01:15:03 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm40022168eec.20.2026.12.07.01.15.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:15:03 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH] tbb: Keep the output of failing ptests
Date: Mon,  7 Dec 2026 01:15:02 -0800
Message-ID: <20261207091502.3768299-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 09:15:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134192
Content-Type: text/plain; charset="utf-8"

run-ptest reduced ctest's output to one PASS/FAIL line per test, so when a
test failed on the CI (conformance_input_node, test_queue_node on qemuarm64)
there was nothing to tell why. Run ctest with --output-on-failure and pass
the remaining lines through, indented so they cannot be mistaken for ptest
result lines.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-support/tbb/files/run-ptest | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/meta-oe/recipes-support/tbb/files/run-ptest b/meta-oe/recipes-support/tbb/files/run-ptest
index 9db7dbb542..d2681a7174 100755
--- a/meta-oe/recipes-support/tbb/files/run-ptest
+++ b/meta-oe/recipes-support/tbb/files/run-ptest
@@ -6,9 +6,14 @@
 # https://github.com/uxlfoundation/oneTBB/issues/1281
 # --timeout makes any other hung test a single FAIL; without it ptest-runner
 # kills the whole suite after 450s without output
-ctest --timeout 300 -E '^test_scheduler_mix$' | awk '/Test +#[0-9]+:/ {
+# --output-on-failure keeps the output of failing tests in the log
+ctest --timeout 300 --output-on-failure -E '^test_scheduler_mix$' | awk '/Test +#[0-9]+:/ {
     if ($0 ~ /Passed/) res = "PASS"
     else if ($0 ~ /Skipped|Disabled/) res = "SKIP"
     else res = "FAIL"
     print res ": " $4; fflush()
-}'
+    next
+}
+/^ *(Test project|Start +[0-9]+:|$)/ { next }
+# indent passed-through output so it cannot look like a ptest result line
+{ print "    " $0; fflush() }'
