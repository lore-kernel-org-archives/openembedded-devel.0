Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11616.1796296544917339103
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:15:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=p/NOTKus;
 spf=pass (domain: gmail.com, ip: 209.85.216.42, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so6003330a91.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:15:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296544; x=1796901344; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gs/HK1K00wGPvk7YW9bUq24nAIl3xlk5d86SKUBh7hw=;
        b=p/NOTKusDJ/vemO+zw2ZHcpw62d05zPhyi6jXzBeIxSKkefc+meDWgT1qllABbBTe3
         b4iF1KmHy0rhcVVzEbinuFj/fU1/VLoBA2Tp38T6M2sT8/84UOgkdQJYSZSUBYh2l2E1
         m5SmFDs4xRnoz3iPT93RmVMcLY+YVgsbB1gVIxiA99tc6Gf4RsL6C57X1zS8lRzQHMCF
         OkvYegyIrc7p7JsneWtHdF/4jE4+CkkBlHRYVCSiEhNcpk3B7h3f9NVdDyRQ65hEWVml
         Fi9SfHgd2OfQ/qSpMEoMjaEptCFnRhow6vD3UxBLz/3VyM0FnX375j4/x8DpZjsoOqNz
         DYJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296544; x=1796901344;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gs/HK1K00wGPvk7YW9bUq24nAIl3xlk5d86SKUBh7hw=;
        b=JeLQ17ln1/jF02dyJRSEGomB1XDuC3U7Ax/EKViRx90yZGfJ8PlvnRa8xAPq/qDo9O
         X9lmKWxx//t+HEzghlbuqOlVDkR0Oaeqh2QkjcUOsMrNLrnXSNcUmVpfzlWE5f4rlc8P
         kXsVLxksJdI4VAt9Dwr2oOhXkFdzU79Po35Aq77VLTRheMyPuNnxDGWIn8rGeqGXuh5p
         994d7dOMNGxCbB3VN5PwoVOdQ2c9/z3+BhO6tGhIotqZLs7k6pT1j+CCeJ0Vw18ALnQX
         k4WyTGTqukZ/duHyf3V/0ktRYOdE2csQDYbhF2+Z+RuTYfu43yNlY5yVHyEHe70LpX5K
         9rLw==
X-Gm-Message-State: APuU4Z+dYsljhA3u/znp+ph9eyzqikvnsL2bEmo/ktWPHnLJoMtkIP6c
	v+M3gPtzbJP14Ds3JV/drbxiUYQ1QUr7pS78rCiELdNpxtuSgbKFh4zxBwnFZg==
X-Gm-Gg: AZFdTZcxy9RZvZT6Hkl1nr7nmcpJTtYzAa7biU+vpzKWgHLNy61WLV3ZSMICuKq+Ep7
	p/LLTViwlH+NqCsN0acALJYrfz9I13AouYMI1rZVoKeptT551Qwa7oZJGWpiCHfhMF+9G9c5RgT
	pMizrdKA69IAiUQrXxyYuY/DhdwI8pWvkYMGbiI1TgUss0jaZlzFrVa+/GX+WuDPdnuOQ/1jxFN
	RiZAJm1DMnbVeOZY/penWQWjL4vuROvjIAJMSbVwW/IAKThHPYYRXdBU1bl9z0t6bvNAqJt3AMM
	zqPnM10dpHc6+800txT97t6mOKzBpFbDyT11GbfpHqy+JQxIp0L5JRvGNNXeRqY50U6p/MY/gJd
	CqVL0MV9Ubg0THKMGJznjU4enuhP47Mwl82w8c0BBsNh6Ph1Trigr6KwXQkyA6yoWhPALdPRFNd
	jSJNwGhLbZ7Wxwr4PD8lPNbmPXfjogjKUzcQ8xPkds6RcAfPP8RUUEVevKMI+j0cbt84DSXP8El
	p7f1HKZ+DV4kMsU9P0TDsDFU9XX9J1cRCJqgSId0jkqi2I6biQEEy31Oh28fN4nXCKBAvAOIVDE
	IiqOqWLpqeMw3n7pzQ1LV+2+qts7KMLQdmGaOZ5huDPnffrHIQctxSFMlLsabIP00+Gm8WKDClz
	InJrcso4iQCcJGnSbn1PE/w==
X-Received: by 2002:a17:90b:3b86:b0:3b3:fe22:2739 with SMTP id 98e67ed59e1d1-3b41c9c34b5mr42582227a91.54.1796296544290;
        Thu, 03 Dec 2026 03:15:44 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:15:43 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 28/95] libgpiod: Show the output of failing tests in ptest log
Date: Fri,  4 Dec 2026 00:12:59 +1300
Message-ID: <20261203111406.4182597-28-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:15:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133918
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

run-ptest wrote each test's output into a file in the image, so an
intermittent gpiod-glib-test failure in testimage left nothing to debug.
Print the output when a test fails.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 6f348d558d24459e547c1c3e812e7fe23299abd6)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 meta-oe/recipes-support/libgpiod/libgpiod-2.x/run-ptest | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-oe/recipes-support/libgpiod/libgpiod-2.x/run-ptest b/meta-oe/recipes-support/libgpiod/libgpiod-2.x/run-ptest
index eae172116f..8403102d4d 100644
--- a/meta-oe/recipes-support/libgpiod/libgpiod-2.x/run-ptest
+++ b/meta-oe/recipes-support/libgpiod/libgpiod-2.x/run-ptest
@@ -20,6 +20,8 @@ run_one_test() {
 
 	./$testbin > ./$testbin.out 2>&1
 	if [ $? -ne 0 ]; then
+		# keep the details of intermittent failures in the ptest log
+		cat ./$testbin.out
 		echo "FAIL: $testbin"
 	else
 		echo "PASS: $testbin"
