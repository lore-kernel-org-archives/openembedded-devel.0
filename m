Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25849.1798440309241383290
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:45:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Lgv1hvTV;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38adaf3b69aso5306734eec.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:45:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440309; x=1799045109; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ngtvJIqRCngzvZCGpUhGh7bQiKjkjAum6Mzp8R4l+kw=;
        b=Lgv1hvTV9jcWdPwnlbWgfzQPwZzVmdKxkZ7bmTXXYqKD7e8kjQqCWobJB5nvCw/n/N
         tWPE5Nltg41D5D8ibkLi/ImVhnUMkzfsYCOTBaYkJ/r1hyl1NnO2QJTTGhplTrXoYJY8
         oy1c7lxjogjHF8egHHrQi84oLKQgYcy9oxmo2uZ+C23hjmPTnx7FqQBtchx+opzmw2HK
         aT2rSrhMhjLWZCu5ji8IzHzMj2qqWya+Ith/1c2mSUMaR9WCcrhC0bmzcFtwobp4LczZ
         odVsI9Gno4L5iFpgYDyMVKkoll+yGuJk7l2pmqfMd6mOckp1tyaahQworTowcv6wsmya
         +7Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440309; x=1799045109;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ngtvJIqRCngzvZCGpUhGh7bQiKjkjAum6Mzp8R4l+kw=;
        b=qNDyeP3mIuOl1KLAsTxYvQ9XOmywiS84Jl/TT/5N91I8btpMlHfDDDQKRp2ws1cVtI
         30keXkNzFdULKWEM35ACFUiRQ/I8osTQJCsToDbWotGGxkmS6kseUJmH8aFYjQ+vnB03
         EkE64vLiCRUGSe+W6IQtvijrJruegoj99qVKF/xtkeeP/u0FiQFNbN8Pql4gw3WsgklT
         nE8OmgMS6AdEcbwbOTAOwT0miDSDAcuNqbZ2+j0dpNg1DdobjBxAeIi5mLfSBEOlblnE
         Ooh7+vcHCBprgZ6I5q+m4cPsiuiuNyNuPYgPFUjOVGqhK7PyiUPezpf/xH0thgjr9/2/
         d2Dw==
X-Gm-Message-State: AB4q+uGM4XPmASOAdwxieQuvxemQyjYSn0hDdK0CEhaDm/7CBrOd0LAM
	ckO/C/a35IkNwCJAKH/zkk+Jba1v3+1BCKKW3+F1/lVdQUoVJDH7JX2df6BJcJ8yit0=
X-Gm-Gg: AZFdTZcXk/Z5VmS1pu6PLSK4bMFUHE5LpChvS77+cqBHaWyvnCx/CIovvwXH8J72Qbz
	3nstcjYtcWgSwJGVHrRSEqzCFWfwrs/sWR+gxPjNU0VrkDTx76Tm8BH0RtoWl0hqojUUBDJFr3W
	Edn5IMtP87Pov4/JHuCFsXQxa/3Cf4nek4yVEpYmJhvceGhjm6b0vK9FeQwxDraL/V7U95Gld3s
	YBqsjP6pu9NcqdyIN++fWbgBhZmAxUTwaK+wRORfDT8zTNWIMvGzUhxuf8/N9c1ZMKuczuKvk+8
	wEiNOV8UYm4wX2bG5PUCkV/6aMybLztPr3/zVCIhQmp6rUank9gPUhFecM21oj3nFfl4OwMBVp2
	L3NWvFrLaWNmWxje2UVIkXclm75ldXS4jq1G0q1Y5TjrIT9K53LQy1CIekxuESSzn0t/mRG655Z
	CkfA/Bd+T3VPOxsA6lzJNBNEe5iT/WG7oPKqQCNhw7/jIkdT3e3lv8KzbsV+NDA89OSBYLwaiDQ
	+1fLgtUmR+y28mWfL10vz+lDFpGiJQRiJAOGUGxJPI7PnW6tGO4E1OwSyVq6WldAK3caDHPfUnl
	gvzP4y6IvQmfrndCFL1Ax1QmYU2B4u1NmYw9B6iES2EeLWCXJVV5ZRGFYUyBWXaMmfir0PdcJR2
	Q92QGAmoGH4rFmgNDgPYOfoXEDrkg2F3FHOHAKOLvnixt/Op1Q1BkFoKC7gmny4OqeEbLiO/GfU
	XLt6mGGoyNKtY+DxmDuPoSRI9fszHHZbX3GhF3XNWIIH8qF+FucrZ0M/xBuOKwTU/CHVEXRSRrw
	t3YHeNk3yle+8j+4dvMrQy2noc4PqE3oe27D7m2Z1FrSDm2dnCGPZd60SAmvo889WgCHpNOvuEt
	APR9IU2I/6m7+TM3kD2joSuQ+DbJ8dpk+fwHx9rdh1hZAWw=
X-Received: by 2002:a05:7300:3241:b0:386:c960:278 with SMTP id 5a478bee46e88-38b182ab6e1mr29622333eec.17.1798440308587;
        Sun, 27 Dec 2026 22:45:08 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm41934468eec.11.2026.12.27.22.45.07
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:45:07 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 19/19] canopenterm: fix a race with time synchronization in the delay ptest
Date: Sun, 27 Dec 2026 22:44:48 -0800
Message-ID: <20261228064448.1120267-20-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
References: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135110
Content-Type: text/plain; charset="utf-8"

test_os_delay sometimes fails when it runs soon after boot:

  elapsed >= 100000000ull is not true
  src/tests/test_os.c:103: error: Failure!

SDL measures the time with CLOCK_MONOTONIC_RAW but sleeps with
nanosleep(), which uses CLOCK_MONOTONIC. While the kernel slews the
clock after systemd-timesyncd has set an offset, CLOCK_MONOTONIC runs
faster than CLOCK_MONOTONIC_RAW, and a sleep of 100 ms was measured as
96.5 ms. It is never short when timesyncd is off.

The kernel slews by offset / 8 per second here and limits the offset to
500 ms, so a sleep is at most about 6% short. Accept 90 ms.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-extended/canopenterm/canopenterm_2.04.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-oe/recipes-extended/canopenterm/canopenterm_2.04.bb b/meta-oe/recipes-extended/canopenterm/canopenterm_2.04.bb
index 2c40e3454f..26c88e9d3d 100644
--- a/meta-oe/recipes-extended/canopenterm/canopenterm_2.04.bb
+++ b/meta-oe/recipes-extended/canopenterm/canopenterm_2.04.bb
@@ -32,6 +32,8 @@ do_compile_ptest() {
     # These two test pocketpy 2.2.0 features that pocketpy 2.2.1 removed
     sed -i -e '/cmocka_unit_test(test_python_920_picoterm)/d' \
         -e '/cmocka_unit_test(test_python_990_extras)/d' ${S}/src/tests/run_unit_tests.c
+    # SDL's clock ignores NTP slewing but nanosleep() does not, so 100 ms can read up to 6% short
+    sed -i -e 's/elapsed >= 100000000ull/elapsed >= 90000000ull/' ${S}/src/tests/test_os.c
     # test_dict_lookup() has 100000 lines and takes clang 18 minutes: split it
     awk '/^    assert_string_equal\(dict_lookup\(/ && ++c % 200 == 0 {
             f = "test_dict_lookup_" c / 200
