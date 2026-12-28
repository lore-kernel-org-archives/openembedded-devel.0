Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25851.1798440313566297222
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:45:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=lwo9+Vy4;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386bd881d39so7813086eec.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:45:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440313; x=1799045113; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4gVZNeGlSs1aXsH4ppcKDNcTOoMYmnQXNgophMeBTTY=;
        b=lwo9+Vy4CUlpDpjTExXshHDYy3861IKqUzcgGFJ9d07RqS9FNvMWZokjxdWY02DNpn
         gm2roLAkyCy6UjJtnzKdv90QxarmuNlufu3BgMopP1JOat+KYmvEC+rYaYkgoin2aIw8
         CQbHa5v3viRcPfctanOtNHd0MgG8+oBT000dUuQlcFfpJQWs2HcISjfc3QUg1NBC5qrS
         uGgEak6C+mAeXtV9H7UjIAQxTdERsAX1PAhXLlI5cKdXan/qdfr/N4MJEUYRgR7/Axxc
         vOpEwp6Gwlar3rK29gSIEqlKlmaOXnCuK3Z4yHsQw4CQEkEvTOcfXRJAsvRA3FKpMiG/
         4uVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440313; x=1799045113;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4gVZNeGlSs1aXsH4ppcKDNcTOoMYmnQXNgophMeBTTY=;
        b=h0CYSCJYO2SvjbK+dh24jo2y4tySW9PpOYrLtUch6/50/6NY9APflukNcP8YoUdC4r
         cLoQh0T8T9DB000Dpdf6zDbTRfoMMvqyek5YoIQ6kp86jOF6XV8bu3+4MnEYUb5ZFhWc
         bM8ZfpIx/AgPv8EjYF76mDZpCiDHrD82m4uycbtwhrij2kqADWC1eWkSMpNztEVHNEZO
         muwWCbyJIMM7LD3TKEDR3zg2sOEqbo0odWorc2G8TGmrqJ4Xqrf5uBvQwQKxjk8COzbT
         Kldd9R7deXN4tgcqzpiaECln9EpxtkyCnoU0G51eVq/C6uj/T6en2mAqKyjlcOnE6k6i
         aJTw==
X-Gm-Message-State: AB4q+uF3g89NFSLL/gQQmMDTqNW0ShoONjDMufeFZ1YwEloTyy346ODJ
	1M0l9lNi/LpsBEePVG1yyC/sPXaW4euiSOWMrQKaqI2CX1yPdxdvjIR1LHL7oBjNFsU=
X-Gm-Gg: AZFdTZfzia+4N0QsyK57uA0HTqmMxLqTi6JnbsxQsWeEB43bXkgu/3z5tGZs7Tl6eki
	Tbk1J+VMU1qAJGSc3tKJObD4KUf8oqpbx0GKrwlo9Qu73L/D/SjB3NiIQti2bu5OEUsoUd+s6qk
	h0Zr4sMbsMrfoF0w0NVwpWLwxH/muJCUPzQHfa4WIo5z4/aS+R6a5HTExBFbz9AIsWi1/5Mnm8h
	EaQQTgvyDTQPenBBRkEXPqa+F3EsSS1v+BUzlwDgQmH4XdDxg2HpgBFrcX8HUNIxe0TWXKR7Cyi
	bn257bFoK67nuDmSRSIIC3kBxEoMbgxY8eq3d2t7R9yRssmWnGCP6IAOekwr2ocdaHLAnZCs72D
	ECNotipFP+CtEyAOYNeWzVLTPDSu5o6tW3i5hFFTqzFJ+DoRNWhztjtlpkpiUii9wwnAAV937Nx
	rhqiPwLryx/XBDk4f2mKSyiYyDGtiXn8eZkUqUAIrqLPbQ0PPwTnk1dpm72wgbHaq7MCTQ2yBwI
	JgUZFLvj2OLWEnUlReMvn2ClPwoGoalF7vb7ESiQFSkjcBGKTQ8hA1WwAzGKKNxuWkDnmxyMq1a
	N5NlwY623CkT2g0CA91ykjrwsAMrdYRbI/GA/S827nGOM7zmJV6fUG208vGnNaMDACCKdneHsiU
	U1jrv0V7OhPO8DhjDCWY41F7zHpYnsgx6zydnNlA/cUQilsGWnvVmwZdVzLXi1yroRtWMxZ5fnL
	vfAyusIjIaBuWr36KKXi3r87V9pN1adLvKT7EhHbEZC2dwPMAR4E41hNSczYnRhweOIPqfzgsu0
	OOV14XXCxcRKPzDZ6vzb5o2iCMnfuLpOTeEtgmE4o6VTREoTwTy5Y7rUbBh0OZ61p/8d+BzrUP3
	7pF/h4DhI1bY+ahi1Vzziz3qzA==
X-Received: by 2002:a05:7300:d0c:b0:381:1eb7:938e with SMTP id 5a478bee46e88-38b181e7711mr29739758eec.4.1798440312970;
        Sun, 27 Dec 2026 22:45:12 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm27869186eec.26.2026.12.27.22.45.12
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:45:12 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 0/6] meta-python: contourpy, ptest fixes and upgrades
Date: Sun, 27 Dec 2026 22:45:05 -0800
Message-ID: <20261228064511.1121146-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135112
Content-Type: text/plain; charset="utf-8"

python3-contourpy is a new recipe. It is a required dependency of
matplotlib, which now depends on it. Patch 1 stops python from aborting
at exit after matplotlib was used.

Patches 4 and 5 are upgrades, patch 6 fixes an intermittent scrypt ptest
failure.

Built in Yoe CI (glibc and musl world builds, ptest runs).
The series applies on master c8b2b4cce8.

Khem Raj (6):
  python3-matplotlib: disable the pybind11 debug checks
  python3-contourpy: add recipe
  python3-matplotlib: add missing python3-contourpy dependency
  python3-cmake: Upgrade 4.5.1 -> 4.5.2
  python3-coverage: Upgrade 7.18.0 -> 7.18.1
  python3-scrypt: Fix intermittent ptest failure in
    test_pickparams_low_maxtime

 .../ptest-packagelists-meta-python.inc        |  1 +
 .../packagegroups/packagegroup-meta-python.bb |  1 +
 ...-cmake_4.5.1.bb => python3-cmake_4.5.2.bb} |  2 +-
 .../python/python3-contourpy/run-ptest        |  4 ++
 .../python/python3-contourpy_1.4.0.bb         | 33 ++++++++++++++++
 ...e_7.18.0.bb => python3-coverage_7.18.1.bb} |  2 +-
 .../python/python3-matplotlib_3.11.2.bb       |  4 ++
 ...pare-CPU-speed-estimates-in-the-low-.patch | 38 +++++++++++++++++++
 .../python/python3-scrypt_0.9.4.bb            |  1 +
 9 files changed, 84 insertions(+), 2 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-cmake_4.5.1.bb => python3-cmake_4.5.2.bb} (91%)
 create mode 100755 meta-python/recipes-devtools/python/python3-contourpy/run-ptest
 create mode 100644 meta-python/recipes-devtools/python/python3-contourpy_1.4.0.bb
 rename meta-python/recipes-devtools/python/{python3-coverage_7.18.0.bb => python3-coverage_7.18.1.bb} (84%)
 create mode 100644 meta-python/recipes-devtools/python/python3-scrypt/0003-tests-Do-not-compare-CPU-speed-estimates-in-the-low-.patch

