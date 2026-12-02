Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.30593.1796191575556910284
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 22:06:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=NKsv8WFB;
 spf=pass (domain: gmail.com, ip: 74.125.82.51, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b546061d58so4795116c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 22:06:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796191575; x=1796796375; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YpBsgG7rvpHUrK/SeDFugHXWJREGSmLkWtO2Tb8yb58=;
        b=NKsv8WFBv+Ws0Nlbg00rj4WScI4Rt+RwFVVq4IHfQ9KehJa3wv4woyDYL6vBLDek0C
         oQCZ5l1wy1InIo1G7q2x+APiKnXH4pF7A53iFdUPhSH3Cr0j3dP5tjfOw5MYux5o42vL
         ZtoTPLcLtSM0/DiQpW5P1c7zCfQhErFpUrs1uX6PxjY9s2dkx3vqBhzEYkrjpSbkIVxo
         TXCU9TuAW+4iT2MyssZc1wc6sKDClnTAn4nc6RPGzLpIar1IKGM/8zQ4vOLs86kd+a5n
         OGonIWJ9todDVGrWj7GI3B4fvM5j4Z3J6Y0blhn/kDuuUkrRYg6fFrqX0GPUW6Cwhz4M
         CYxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191575; x=1796796375;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YpBsgG7rvpHUrK/SeDFugHXWJREGSmLkWtO2Tb8yb58=;
        b=FuGnc7N9xUKeTuFMGXo4iDyvc+SzA2JWidXwMWDNtcTk0BUCGW93k7ZLqHSPsh//R5
         fxWKBysyahlZzVCSEss3TgUy3FkkimGrzX+F3/UraZmHxFwSacijV1a/9OqvIihMhN8V
         nawvlpZl8BB1OoTT19pOJdARFNCjt7JL6mPNQK3I2gUX42uaM3KvDNecAS97+pJOYmKu
         9IQrrvTUQA0du7Ag94Sl6NV/74EsD4+FGsQfH18zYehwo0CWDB6XmJgDNyoQbYUCMLYl
         6i6r/8H+UGFbP+T7t484b1ds4M7+n7AsL7uHa80to07I56ZIoQC/qbUUT3w2NVIZmx1/
         S4Qw==
X-Gm-Message-State: APuU4Z9q3yWvvhpQ+q6ScZ0+esJy/oYr0PeOg9wrpdgJp8jw0uuyDEA5
	f7zfTbjMNfL7s4s598rOSJBTGAq1viea01OfmgNt76N7D7BjPB3YqPInLX14m4Yc
X-Gm-Gg: AZFdTZfMXUL3nidaMV1siBjlLsL7WFo5Je8LWHrNwCXYYfvolEbXiItY5+/EOrKZ/rY
	WNSIiaG0Vx722EDX4Y9gKCv2kAtzbSEEOl4Cn3XYQ5mxl4+4yUUZQyQiyxpHKweAfEZ+zc3Zk0l
	GT8zIvcjUXqUXGywz0+lkgKuElIe641PWWc7rNehXx2hbiLwYgua6LgPqfVnu1UjkbIIP31XGKt
	qTH2dhazL2+LfHHhoXjOX6svWu/WfbsM985RiWyst2ZZ3XifAnO6oaorzSDO0yR51atdmhNgxqW
	YTsph7ZFdAaYOAgWTl867mGhzkzIT5DzZat5nqJOpXoWBeazLCTyuJVnhXgbnwU1P14tz/s9NFP
	/DeKW5N/gxjrYhstWncuUeQf1HCkqa78UqwZ2U3gLVrtEw3iC6q/qIYrMaOZ/FKKbd+8ZPlLWXA
	kDKXcWg1p+G7NwWPMFHzHEbhX8ROl+pPvnLW7iSeCHtb4kOrN1Bm9khlK9E11BdwfP0XgOs03rx
	wYoCRselOYk3WuBLL9lVCR7mPdxfRjN5pO8gVCdFEF+yKMP7gOl7q9jrK+kyql12+BOcmwK9qYQ
	WRZkN9Pu8N5sqGnK6xiQuijud9pwZxW3h4NcjEYjC0uHILJRG5nYsgpLU3/kN5Eelm6RlyZRYuv
	ncvRQ/QXGcqtS1WK3lJRxH/q2BebAT1FBZxA8AzYzjL3oyPfNPAtiPdinVBjpQ5bF+9T0ySGuWB
	5XxAA3Kuu2dbORmOgy9k5MFcBG1yLLO/avnVwV+bKPlMjP4C3E6MpjMqy2k+SiKpKOaSyYnohaB
	hUR6DnV0kZ2e3FepyQ16ecvCnkw4v8brbGZsdBBi595WbshLHFv9pMWyObNqNnYJ26xHNNusEpB
	lpqY
X-Received: by 2002:a05:7022:5f02:b0:1b5:b1a2:9873 with SMTP id a92af1059eb24-1b5b1a29b0amr8549750c88.25.1796191574714;
        Tue, 01 Dec 2026 22:06:14 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm90498541c88.8.2026.12.01.22.06.14
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:06:14 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 01/12] source-highlight: Match only release tags in the upstream check
Date: Tue,  1 Dec 2026 22:06:01 -0800
Message-ID: <20261202060612.3378528-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202060612.3378528-1-khem.raj@oss.qualcomm.com>
References: <20261202060612.3378528-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 06:06:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133811
Content-Type: text/plain; charset="utf-8"

Match the rel_X_Y_Z release tags and skip the old cvs-* tag; latest is
3.1.9.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-support/source-highlight/source-highlight_git.bb    | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-oe/recipes-support/source-highlight/source-highlight_git.bb b/meta-oe/recipes-support/source-highlight/source-highlight_git.bb
index 8b0a38095f..cda5525cc1 100644
--- a/meta-oe/recipes-support/source-highlight/source-highlight_git.bb
+++ b/meta-oe/recipes-support/source-highlight/source-highlight_git.bb
@@ -9,6 +9,8 @@ SRCREV = "894cacd0799ca60afa359a63782729dec76cbb79"
 PV = "3.1.9+git"
 SRC_URI = "git://git.savannah.gnu.org/git/src-highlite.git;protocol=https;branch=master"
 
+UPSTREAM_CHECK_GITTAGREGEX = "rel_(?P<pver>\d+([._]\d+)+)$"
+
 inherit autotools pkgconfig
 
 DEPENDS:append = " bison-native boost"
