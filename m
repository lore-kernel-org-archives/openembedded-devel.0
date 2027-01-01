Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1827.1798798103227085248
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 01 Jan 2027 02:08:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Dn6R5Zfg;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso16004056eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 01 Jan 2027 02:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798798102; x=1799402902; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AB4jNbk6AuBvfulx05uY/Yyf7nMXLRQInrOiRtIf7RQ=;
        b=Dn6R5ZfgWQFkQlbPB7wK8uSmsUJorsYsnVCsosY6Opdx4BasQ6aNKn/td6NTDGNlNw
         uucn4RvevAdG2qEbapL+PmU3AUcEX0UI9SCcdZm86r84ulCWseDMYidH9vPrwteW8Snw
         IsKgIM4WMhqDyKUnCoy4AE6OfIVZc0aY8LyDrMXH/YudP5jOJqDwzW7EWiUgoYZV6li0
         O1gM3kJjHbc46+2WmxvESdtscp1OeMKw6ZpYFNfJUyIvhH82pQJyOPJ1myZQ2jZ+BT3L
         /2UtOd7FSxt4IleRlo5X+MML0MZrZim02CjoYmzG4u2pLbYHcJHEkp0qRV0MrXLlodj3
         +llQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798798102; x=1799402902;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AB4jNbk6AuBvfulx05uY/Yyf7nMXLRQInrOiRtIf7RQ=;
        b=kOJr7NYZCtr58ISQWNtgywTn7jMAqDfNbAQ39ZtOWCVgkvn1WaBbc3FhQGBFwRPQwf
         sn1KsBcg2/cuE1r82ujp1pjp6LfJyqNXJtJEUWq18sWG2Y3snixPq77YGyBw92xWNgC/
         I70xW3UwRNJSDcWUhZKzd0Hdf5PbVXFZQntT+qNQB/sKgTrxmZP8rqdcn8hJIWRqc1Ha
         fR/47pqxv5kPvBrGJP/qD40YXngfxMC/m1o0ViVJO2pNC3JJrA5mH//Op/Z/x/uyGTjV
         n9uCRfTZZGl2Uwqv58LoOXca2CbfiU54yO6R+KC5BlFkS0YAuiVd5RDvOwLGUZp7Z71N
         A9yA==
X-Gm-Message-State: AB4q+uGrMF6CcI23FlufaypGakbwURv0z69LfjfsiWQ08RX4RktP+ZmQ
	MLLSOJiT7Kif3GUSWHSP1c4El17E/anAN/L/autg6dPn2Q/uP/i4LHTlrgMJgW6zxj0=
X-Gm-Gg: AZFdTZeIGd+2VY8t/NwTOaO9/yADOmpvBo0kPamR6mnZ9bCW8YW2rj6CDXX/uw8M/OJ
	3n3ZcMxiFKNOaOD2Z5wslQhajTSPfUG5qvxC7qrWVDBExGU2IrZyvE43HAv5hcEzfa2qopBIffI
	wnCist7qVdG7qNaXaDm/X1PFDZu2jhm9h1G1mNx1AqBtuNquPUr4hKPW+si7XlkO6U1wAOTfiET
	Q0gw32599igDHMvHqODb65cMbokCZIl0I5XOj9jd1Kx6NTeLwhaQCwX2l2Qiy6Ri1xp1yDvlLpE
	2JsjvLA33p9lwwndICumg0kiGJ5XnIhvMJdwukWQu3w2TC98bbOO2CZLcunnSP6uF1RLU0zOOvz
	q13MlnXMAW6K0qU67ZWHbgbpBwrBm5aJ6kLiUaUFZWRVLDA6kd62PLEEuEjQCC3ScewNfndt2WM
	cZh2eHoqd6A9DnAmS7xCDQsj+mZE8Wqt8GtU0z/wsGJBarKcqu+cFthTlqp42jws0l5I0fELdh2
	DTLDM0oM9qWgR6W7VMQqGD3wSrHCKMs+FdiKiYX3HrInEwiWxHOzTCOcV1hWl5ee/xH1hL5UMJ0
	F1oTjOuadhC9rvEWXFh3GjBwR4UTThRI3l3Ypgux0UYbLP5Zlr0KYR+McxoVTe6Ko3gGazgU6TJ
	1UYExjo5prJ4bTtlkJgThHO01v8NP+q0k1i6kJaGxOoJyO/S1hwzhuFNAQurtijWeG38lhNKexl
	uG+uW4D4aqHrzOoOJf9W6SIiICkDNVYTU36H25TdsBN1ENnP2i5RWPAQyY64PT4AF1KBqsnWgl9
	2qIUXoUhzFBa/ohZIqwOT9T37zQRAT+yy+6sIPrLVNEPqBR+UI/h/qvzGuHekxXcECdG37BffH/
	ppaBazxWdio4pscqKCjIy5dtoQ==
X-Received: by 2002:a05:7300:6da7:b0:38d:539e:c212 with SMTP id 5a478bee46e88-38d539eca3cmr24056105eec.23.1798798102245;
        Fri, 01 Jan 2027 02:08:22 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm77892916eec.20.2027.01.01.02.08.21
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 02:08:21 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 0/4] kernel-selftest: fix building with Linux 7.4 and on aarch64
Date: Fri,  1 Jan 2027 02:08:15 -0800
Message-ID: <20270101100819.699076-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 01 Jan 2027 10:08:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135251
Content-Type: text/plain; charset="utf-8"

The recipe takes its sources from the kernel being built. Linux 7.4
already has three of the fixes it applies, so do_patch fails there. The
first patch skips the fixes that the kernel already has.

On aarch64 no net test was installed, and the kvm tests did not build on
any machine, without do_compile failing. Patches 2 and 3 fix both and
make the build fail when one of the test collections doesn't build.

The last patch skips tests that need options the running kernel lacks.

Tested with glibc and clang:
- qemux86-64, Linux 7.2: 225 passed, 0 failed, 168 skipped, 103 of the
  skipped tests are kvm.
- An arm64 board with linux-qcom-next 7.4: 259 passed, 26 failed, 79
  skipped. Before the series it was 158 passed, 147 failed, 27 skipped.
  Of the remaining failures, 18 are net tests.
- qemuarm64: build only.

The optional mm PACKAGECONFIG, off by default, is not fixed here: its
patch doesn't apply to Linux 7.2 or 7.4.

Khem Raj (4):
  kernel-selftest: Support building with Linux 7.4
  kernel-selftest: Fix building the kvm and net tests
  kernel-selftest: Fail when a test collection doesn't build
  kernel-selftest: Skip more tests the running kernel can't support

 .../kernel-selftest/kernel-selftest.bb        | 33 +++++++++---
 ...-skip-the-cpu.max-tests-without-CONF.patch | 28 +++-------
 ...ck-fix-the-test-plan-count-in-ofdloc.patch |  2 +-
 ...stems-idmapped_tmpfile-chown-the-lay.patch | 52 +++++++++++--------
 .../kernel-selftest/kernel-selftest/run-ptest | 21 ++++++--
 5 files changed, 80 insertions(+), 56 deletions(-)

