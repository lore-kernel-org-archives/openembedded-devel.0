Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.30232.1796191574610498332
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 22:06:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=D9H06hSw;
 spf=pass (domain: gmail.com, ip: 74.125.82.46, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5b93bdc2dso4073905c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 22:06:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796191574; x=1796796374; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ywuWGXDthBd+nyRvlGCpJwuxXUm2Igy+KA5a5MEJRQk=;
        b=D9H06hSwG2zMXpaCZAKPU9CUIlqaAc7KLTlVH4lzgE+0h0RXHFnUcVnnE7uCwLHWK8
         t1F4lvl3lYat+u+kwJa7kx6TYpwjjDM3InIZIdXe98s2UFkV5WmndFzSC4mMtVQSrkzR
         ccBTGzFJLjDmCqafwI/2dKcsJpMsMKH1nahfuu8VEOcCH9Eu1ee/5ybIYqG3A+qnOLz6
         Cicp/z4ticgYRRAkXksaxbepyHGmVwOEV3eBbhmx2CzffofL3eJncuqDfRe+oc9t5q2V
         /S46DAG7KwRYBjT27pr5Y28jTVq1xxEWJ2X/8CIAhs+cRaJMBSPxHoWlzZt3lrWlzTuF
         /6gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191574; x=1796796374;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ywuWGXDthBd+nyRvlGCpJwuxXUm2Igy+KA5a5MEJRQk=;
        b=SXILtmlYwXlasLpU/XJlQYdcXyXP8khCZ5PrX3Rgu6tJUv4IQNDDT7pLkj1fI5MZUW
         lSuIh2G4ZsNq1f/BwPIODE0NZg/ZerTOa21DqOzEKFA6yip1xO5n6BGXuyqzKF01mXef
         +AntbFzLx9OJvXjRiClvbFRfF0oZpXneZkGTU0SShls/T1j0O4Ht/JHfocEQbXJS2vDb
         So/w/rn3BUvk+tmNqGPiPL6S4qNksmM63WaFVcoB12GpBADmXP/f8WAGkeNUEf+24Z6F
         eiLk0gZiZg23dFirJB/1FE5D9U+lyQqDXD6BPr7TuN0L+fRALHsrR/vAi6YFEh9WnX7c
         t2WQ==
X-Gm-Message-State: APuU4Z9uC+CR3+AuMRTXYHV3PIyjrLkzwXfd34KA8h9oW9fInqkjwwqZ
	wPbADRboyzkG9zEdJck+uzeBYiRUHlPnZsdzus+7HwPr3ybU8a39i5FAVg9HCiIP
X-Gm-Gg: AZFdTZfmyrVU4Uv25w2O7wbOpsWMSYzcc9qrIS1aLk9znFyGQwJLFAm/302bYPslzA5
	ShsHPTRW7S/qY8cpvegOkd0pyoOTekJQ5XfgZGL2J9JG1wM8vXyVbsmUDEKip2IyoGDTfyFcLkb
	V8m3WrVegESHXfSgY0A8xSvxOsfIAOVSVz1qV8TQhikQ8G5dYvtjwTPtkxpuQajq0MO3bGh6Mls
	/OOsgkeVqEmUr/ftDFiZK/DP0xPkrHJTdR/7T/YFcnFu+m8e8wX4fDahRPBoIjcHQhU8spRhMUi
	DCJFwQLA7vd1dBS+jz1/O1e3PEiu31lJNTz1M1ZQH1sLnEA7VEs08N3yFjg0uwEJtz0PmY4BmPb
	pFqDOG5yQ/yR0UkYNqprO3jzo9cfk809jbN5X/G4BO4eWoQJds+bvUui10XOQalknn/e6vVO07J
	unG3XImy4MzStIsDzfpuuaci05FJMioRoH/Vli50mFnNYs8p+pn+Of4avm2PluyZgi72DeO6hpJ
	YcCcmwu5T10HckX7xBaqnPSYd9VGOj6heB90CMmbpji+rwZOKvFDmdBzQH8QaPGE2UN652mqyMO
	pIiOqv6lbeAVLg0t9o/31Qf00W2sh3VJjcHy02he7SaR3Rg8AmhfPvcSULHx0HYmik6yTHQd5ik
	dt/tFMmpdJe10vji80hpX+0VL9sxF2R9NE6U6+9dLWIQPsoWFGjz7Ra9C77E2FszTDJE62OCLp2
	oays9ks5ImVc55ZjCvGRqWc82sCWUhndpwm/YDSY4bBbX4itUe0EptyCycXZLca3+t/5FsPHQLM
	VgFQsc3dZFr5LGGlJZum+3SW83iydmO1kQqbIBZ51HeX3qclGGAZa/J3J/MH2DYJklXEZoKCsD8
	eUt9
X-Received: by 2002:a05:7022:3f07:b0:19a:8e3e:530e with SMTP id a92af1059eb24-1b5568650c0mr41808983c88.8.1796191573879;
        Tue, 01 Dec 2026 22:06:13 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm90498541c88.8.2026.12.01.22.06.13
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:06:13 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 00/12] Fix broken upstream version checks in meta-oe
Date: Tue,  1 Dec 2026 22:06:00 -0800
Message-ID: <20261202060612.3378528-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 06:06:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133810
Content-Type: text/plain; charset="utf-8"

devtool check-upgrade-status reported these recipes as UNKNOWN or
UNKNOWN_BROKEN. Each check was tested against the live upstream listing
or tags, and the changed recipes were built (plus v4l2rtspserver for
live555 and libblockdev for libatasmart).

Check-only fixes: source-highlight, spdm-utils, ttf-ubuntu-font-family,
wvdial, wvstreams, wifi-test-suite.

Recipe changes needed to make the check work:
- tclap: build from the 1.4.0 release tarball; releases are tarball-only
  (the check now reports 1.6.0)
- libjson-perl: 4.05 -> 4.11 with PE = "1", dropping the zero-padded
  CPAN PV that sorted above every newer release
- live555: 20260112 -> 2026.06.24 with PE = "1", using upstream's dotted
  version
- ttf-ipa, ttf-takao: PV renamed to upstream's 00303 / 00303.01 (sorts
  above the old PV, no PE needed)
- libatasmart: fetch the 0.19 release tarball; git.0pointer.net no
  longer serves the repository

Based on master-next.

Khem Raj (12):
  source-highlight: Match only release tags in the upstream check
  spdm-utils: Track master commits in the upstream check
  ttf-ubuntu-font-family: Check the Ubuntu ports pool for new versions
  wvdial: Check the Debian pool for new versions
  wvstreams: Check the Debian pool for new versions
  tclap: Build from the 1.4.0 release tarball
  libjson-perl: Upgrade 4.05 -> 4.11
  live555: Upgrade 20260112 -> 2026.06.24
  ttf-ipa: Use upstream's compact version as PV
  ttf-takao: Use upstream's version as PV
  wifi-test-suite: Track master commits in the upstream check
  libatasmart: Fetch the 0.19 release tarball

 .../wifi-test-suite/wifi-test-suite_10.10.1.bb     |  9 +++++----
 meta-oe/recipes-connectivity/wvdial/wvdial_1.61.bb |  7 ++++---
 .../recipes-connectivity/wvdial/wvstreams_4.6.1.bb |  7 ++++---
 ...ibjson-perl_4.05000.bb => libjson-perl_4.11.bb} | 11 +++++------
 .../spdm-utils/spdm-utils_0.7.2.bb                 |  6 ++----
 meta-oe/recipes-devtools/tclap/tclap_1.4.0.bb      | 14 +++++++-------
 .../{ttf-ipa_003.03.01.bb => ttf-ipa_00303.bb}     | 11 ++++++-----
 ...tf-takao_003.03.01.bb => ttf-takao_00303.01.bb} | 10 +++++-----
 .../ttf-fonts/ttf-ubuntu-font-family_0.83.bb       |  5 +++--
 .../{live555_20260112.bb => live555_2026.06.24.bb} | 13 +++++++------
 .../libatasmart/libatasmart_0.19.bb                | 11 +++++------
 .../source-highlight/source-highlight_git.bb       |  2 ++
 12 files changed, 55 insertions(+), 51 deletions(-)
 rename meta-oe/recipes-devtools/perl/{libjson-perl_4.05000.bb => libjson-perl_4.11.bb} (59%)
 rename meta-oe/recipes-graphics/ttf-fonts/{ttf-ipa_003.03.01.bb => ttf-ipa_00303.bb} (74%)
 rename meta-oe/recipes-graphics/ttf-fonts/{ttf-takao_003.03.01.bb => ttf-takao_00303.01.bb} (79%)
 rename meta-oe/recipes-multimedia/live555/{live555_20260112.bb => live555_2026.06.24.bb} (89%)

