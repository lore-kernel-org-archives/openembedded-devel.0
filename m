Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17765.1797503756116206373
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:35:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Q58fGfzk;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a18d15c4cso873214eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503755; x=1798108555; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WBIJhzaYoWLBYjwTjW1EaKtqAtm6AgJeqXxgX9wVD14=;
        b=Q58fGfzk8U0QcSXcMoQW8sFvIV63Q/8PUI5Gt1qX/RDe2e6TGGxVjGy2eFBjnPiZfa
         V26hsXSZvAfLwinlzCcm6LdI089dWJslO+NTBkRIevbOYLYyhnZue8+UReMpBycsZwxH
         38DFnHEMMqRmipYg3M0d4ogffov0lgBKxk2+7DYvTzysS2X4u7fQ7TgJnDY1Q3hyPfaG
         LLjkyX/qocVRVIRe27i/AaEgelVhAzQe8LFOOKOxsn3Ni6znvBrsYWqmF4lzPg9ZoHNn
         +fKB1Co+bC8+/B9PGq1AMUptEp/aff0zRpynnos9NzoPqPjQ++WKCTMme+6nHpI5Uv3l
         UQIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503755; x=1798108555;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WBIJhzaYoWLBYjwTjW1EaKtqAtm6AgJeqXxgX9wVD14=;
        b=xpkUS0dXR8T76Hg3VYY/tVKUgU09eGzKq+0ODm5t6OmhhX6hLRxpH6WiXkbHZPrLYV
         QAvtqi0/aP24eDiolrqlWLtRvpZ/4eKCXcTCZLfDgLVxtKItuZKiyBHtFSmbtupZ1XLM
         sBpVqYAVtGFLyVyy3lAuU2r1USeFkFW6vD4bCfgHrAs64iL/aNROLWLKFry2oENsG8tN
         37ldvpiWWc4hivaqLS08AMNujcHMwXHAC5xnh7ZGAoKc16/Ka4YEuG2YDnm9+3oKTbje
         WUckw9r1b1o3Jl6auWXcop/5/ehc7YExcMyoVgJ3UyIwFX2i9EI5dm1zkQxA9BK7hZyB
         /FCA==
X-Gm-Message-State: AB4q+uH4KHDjZ+8z7TGeh65yBrDRpS7Or0/3JlLnEBKRvPn69Iq1QF/f
	cKO3dMn3fumLWqQm/G1+pLBsvzDoyIqUdIQIgLuLoMo5Tle88NnmY18//8IC0HXA8z4=
X-Gm-Gg: AZFdTZcND28SysbfMFbObn0R4D9wkQuyzeuxEiGz+ucysu5ZirMyBB2CQdMKVn7gb7X
	0sUIV2I+ruYJGyPAREGMkskgDR3biQxub8HGJPFH4kVvMJcP+jPIeD3yBERy7Cb0UXuQioLGnSo
	9CMmaoH37ht68WpJ6Ll1dmIT54qSjGTeG0Y4j2DCPE0m7+nBgIkJAirEAolbr5l5RM322p6SnKt
	W/bK5b7FIxLTuYlrK+REAtNAvfXQdcrFI6tdXXnlQCxBNoBaIwY0NV6L8VTwJyRtgKd0GdFMHOB
	Myo7+3T84kJvRs/yB5yRqf8fjnqcGEQPCr2tFNXR7BErIrGeF2xzXlleqaZUnvo8g67dZhwDgXg
	ghyr/rN/bS6GDzPAELkaaibWy7QX4QqWTZN/nPY7vF2TLgpYo5qbHk+iF9cdmGSZ/mvfhhOsrVC
	2cSTu6XoOoWEIoohcIQvPrBoD09JWYpG1QGNDJt2E728CMSOK9HBK7LCLBgOg96kzd4aAjfCouC
	uJ90BJ/KWSTQEIHuC+i0IBfbnqdKWHYz2ePNh0GdBwCB2nXb/70oe3xecrYAQyZjv+ImMOYA3kd
	4j095Buqa0KuPJProR0O/Umyc3bdP60gwD6iQgAV3c1llxsPqCdvrR0zTutdBgBV6a9PIbQHKG6
	QoX9ccYh/5Qmiu2xjF6uwYIuXGsfG0+neBSZlgRoSJEPTUkRGDrKkBkX4uIoykuFQfsDjHKAWzG
	MBsk3XaGfaXjo8hY9vq5EOyccZ0v636Owbu8Jivekh6AUdqSkvBOQHnIQZE4BaNJdUaD7RfHpyr
	4M1YUQ74ZVMU8ynqodyAe0evmCYEzS5EDtFpERoXD0cEAeesCTTrh2sEjrbeRUEQ/9KfZRUvGnr
	bjgC6AJ9GA3SjYTrOUvDVtfdBA==
X-Received: by 2002:a05:7300:a194:b0:36c:a42d:9bc9 with SMTP id 5a478bee46e88-38a72633c44mr1498975eec.25.1797503755417;
        Thu, 17 Dec 2026 02:35:55 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a684182a8sm6008358eec.25.2026.12.17.02.35.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:35:54 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 11/21] tbb: Skip test_resumable_tasks in ptest
Date: Thu, 17 Dec 2026 02:35:29 -0800
Message-ID: <20261217103539.603366-12-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
References: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:35:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134554
Content-Type: text/plain; charset="utf-8"

test_resumable_tasks intermittently hangs on qemux86-64 and hits the
300 s ctest timeout. It is the hang that led to the per-test timeout in
the first place, and it has since failed twice more in Yoe CI (glibc
qemux86-64, 141 of 142 tests passing, whole suite taking 715 s instead
of about 290 s). Reruns of the same build pass, so the test is flaky
rather than broken.

No oneTBB issue or fix covers this hang. Open PR
https://github.com/uxlfoundation/oneTBB/pull/2163 fixes a deadlock in
nested waits in the task dispatcher, but it is not merged and not shown
to cover this test. Exclude the test the same way as
test_scheduler_mix, so that it no longer fails ptest runs at random.
conformance_resumable_tasks still runs.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-support/tbb/files/run-ptest | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/meta-oe/recipes-support/tbb/files/run-ptest b/meta-oe/recipes-support/tbb/files/run-ptest
index d2681a7174..6a634e69bf 100755
--- a/meta-oe/recipes-support/tbb/files/run-ptest
+++ b/meta-oe/recipes-support/tbb/files/run-ptest
@@ -4,10 +4,11 @@
 # anything other than Passed/Skipped/Disabled (Failed, Timeout, Exception, Not Run) is a FAIL
 # test_scheduler_mix hangs intermittently on every architecture
 # https://github.com/uxlfoundation/oneTBB/issues/1281
+# test_resumable_tasks hangs intermittently on qemux86-64 under load
 # --timeout makes any other hung test a single FAIL; without it ptest-runner
 # kills the whole suite after 450s without output
 # --output-on-failure keeps the output of failing tests in the log
-ctest --timeout 300 --output-on-failure -E '^test_scheduler_mix$' | awk '/Test +#[0-9]+:/ {
+ctest --timeout 300 --output-on-failure -E '^(test_scheduler_mix|test_resumable_tasks)$' | awk '/Test +#[0-9]+:/ {
     if ($0 ~ /Passed/) res = "PASS"
     else if ($0 ~ /Skipped|Disabled/) res = "SKIP"
     else res = "FAIL"
