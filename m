Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.40146.1796066815614307007
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 11:26:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=rg89YLSJ;
 spf=pass (domain: konsulko.com, ip: 209.85.221.54, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so6724748f8f.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 11:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796066814; x=1796671614; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i9UzhMtQfal/wwU8dvTePaCKFtDZXlfb8PI7iBy1/N4=;
        b=rg89YLSJLBJbGXG6thfrRzO65HLXc5HhkqOe0SbPGVHBAHNELWFncGSGQdrgHlXEnY
         GoOVRg7UuZgI0/9fLxdMZy6eb8yA19yPIAHdIHpnVWylfc8JNndr4Yt0FJT/kZ8U22+o
         F54lI6GOX5LzPivZrDpj7lJCWQ6ZtaDebzA5U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796066814; x=1796671614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i9UzhMtQfal/wwU8dvTePaCKFtDZXlfb8PI7iBy1/N4=;
        b=ThqKB9cKDl7IOr010LxwQY2GkLehBcLpwCDvRp5/6cPb7CaLzCyvPbgfuJZgjdmqHf
         1DJfkfHNR4RshfoZu5lPTyk1XWs3FMtijxuw9z7aEOSJSlVdjZ9qcodSDE/4X6GKxbut
         Bg01VFJp9dAn5KIu7sD0QLj3CbPA4MnXBt6728fciearFlXPu4EuS/9W9KUqrvo5kpQY
         MH7BWHjxZoRxQpbSnqDHikz71M0z8w461eJaR2m/afqHnXuLoTNYIBnfYkWbMMylIqxD
         md5yJiSHbgc8YoRr3q1JN5meqM+b0NvWNSc656677wme1Xn35n2xkoriKfEfKJWb1+w1
         +hOw==
X-Gm-Message-State: APuU4Z/9J0thrAZU2wGQYjMkBv2iEEugUhsY04r52PQR1PMfvnX1cBnU
	DmVYsoB4Q213AljkAxEiFNFwBcRQw2MwByXOVVoguYSTI3jO4BZ6Yk7ryEMLgqux+uuEWncHsRr
	or4H9
X-Gm-Gg: AZFdTZdmX7yIAgt6wYgLM1DLGS6726y5CsvYxFy1buiVpPQ+6sJKcCMkcFhjTl1nu0Z
	mwa/igcInDPV9WcyeN0g85/n/Y4LmbfY3UonXGBn4GlJBr6dIoG41XYDwSFpv8g3/+UG7oveIzi
	HjAbWqTlj63s9BetZRbje6m8ZXFLRbUe/fZgOeTPXaF71NperCRoj33pg1pIBcPRtOp9Jhs1fwC
	25itj0FU5HpvQd4c7V1tB2RlM8x9S9Z2gpDFnZqRkzCsRd+k8zca/FvFnyL4dSlpZEzJyVID+/b
	M1H22b2eJdRPpHhP6iTzuKM2SkpEtCad+vlCcNGareDCAj8iOwTs+VHlrJ4e+mCi2AGkPEgo/4b
	I/2Mvhk6NyGzi5lK5ZV9lLEiJIubjvLsbh6BCWOHuxVa1jJlaXBHyhFphq+KAdDefIyQ07+V7W5
	5mCLgMcL6l0jMSTwTvWcyPkbiIHrNZlCOE402PzGRFybNjfWSVMvFVLECMBnMml/5Fv3qgLPWbT
	ZPGK7mh94Hp74wFaA2leffPAW0kJ09kVBObToD63iX8uF9USMhzWkTSdZc6pfiKQPwq+xlEE/QL
	v9gefsHICip73QzR02kGg7VwwMR3JRa3UjdyWUDmBZZ9ulS7l57GAhnNc5t2pvcjuTteMsUoBrU
	e/zXuTX+J7983twwremrqP3C2KUqQ85kbOgbe5PlR/lODba1gGfSTydBsuXZhWplBSetaPekS6z
	U=
X-Received: by 2002:a05:600c:5303:b0:4ba:4928:8aec with SMTP id 5b1f17b1804b1-4bb88807d7cmr643241505e9.9.1796066813353;
        Mon, 30 Nov 2026 11:26:53 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1017576645e9.12.2026.11.30.11.26.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:26:52 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 2/3] python3-coverage: Upgrade 7.17.5 -> 7.18.0
Date: Mon, 30 Nov 2026 21:26:48 +0200
Message-ID: <20261130192649.2042324-2-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130192649.2042324-1-leon.anavi@konsulko.com>
References: <20261130192649.2042324-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 19:27:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133591
Content-Type: text/plain; charset="utf-8"

Upgrade to release 7.18.0:

- Feature: [run] source (and --source) entries can now be glob
  patterns, for example packages/*/src. A pattern is expanded to
  the directories it matches when measurement starts, so monorepo
  packages are measured, and their un-executed files reported,
  without listing each one. A pattern that matches nothing issues a
  warning.
- Feature: two new methods for plug-ins to use in their test
  suites, as requested in issue 920. The Coverage.get_plugins()
  method returns the currently registered plug-ins, including
  disabled ones. The CoveragePlugin.is_enabled() method reports
  their current enabled state.
- Fix: lcov output now marks functions as starting on the first
  non-signature line, fixing errors about "inconsistent" tracefiles
  during combination.
- Fix: XML and LCOV reports now honor the report context filter
  when calculating coverage.
- Fix: when two source roots each contained a package with the same
  name, the XML report kept only one of the same-named files while
  still counting the lines of both, so lines-valid disagreed with
  the <line> elements in the document.
- Fix: with [html] show_contexts enabled, re-running the HTML
  report kept pages whose lines were unchanged, even when the
  contexts were different, so they showed stale contexts.
- Fix: with the C tracer and branch coverage, an error while
  starting to trace a function call (for example, RecursionError
  from should_trace when a new file is entered near the recursion
  limit) left the previous call's file in place. If the exception
  was caught, the function's return recorded arcs in that other
  file, which could report lines as executed that never ran. Now a
  call that fails to start records nothing.
- Fix: missing branch explanations for exits from a finally clause
  could incorrectly say a condition was always true, even when it
  was false while an exception or return was pending. These
  explanations now describe the missing jump without attributing it
  solely to the condition.
- Fix: if a directory for the data file or a report couldn't be
  created, the error was a raw traceback. Now the error message
  names the file that was being written.
- Perf: line coverage reports are faster when many measurement
  contexts cover the same file.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../{python3-coverage_7.17.5.bb => python3-coverage_7.18.0.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-coverage_7.17.5.bb => python3-coverage_7.18.0.bb} (84%)

diff --git a/meta-python/recipes-devtools/python/python3-coverage_7.17.5.bb b/meta-python/recipes-devtools/python/python3-coverage_7.18.0.bb
similarity index 84%
rename from meta-python/recipes-devtools/python/python3-coverage_7.17.5.bb
rename to meta-python/recipes-devtools/python/python3-coverage_7.18.0.bb
index dfa2ef2d09..522428b6ac 100644
--- a/meta-python/recipes-devtools/python/python3-coverage_7.17.5.bb
+++ b/meta-python/recipes-devtools/python/python3-coverage_7.18.0.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://coverage.readthedocs.io"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=2ee41112a44fe7014dce33e26468ba93"
 
-SRC_URI[sha256sum] = "4f41d35b798714a2e79ec2097d6b03c92cd3b7de58e422fce7a1ca2c0c25b276"
+SRC_URI[sha256sum] = "dd7258fab7dbc3bedcc94d6e9d4431408e390f080687b3463dbee3147715867f"
 
 inherit pypi python_setuptools_build_meta
 
-- 
2.47.3

