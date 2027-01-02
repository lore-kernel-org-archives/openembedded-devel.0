Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12328.1798908049732510322
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 02 Jan 2027 08:40:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=LaGz7ay+;
 spf=pass (domain: gmail.com, ip: 74.125.82.44, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso15560123c88.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 08:40:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798908049; x=1799512849; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vAaQqPF4nkCDOKHGNWe8St+uH0SbIuPBJxbsdaFCcu4=;
        b=LaGz7ay+yGB/lpSxNmjKflEr9J+dO0chWZK0fhO/5p70TXZaPj0k+JKmckpG+holTF
         eVet7hFII3R6m/JN8sfoGl4JQV9mR7ebfN/S6DL8Cai0paA85SBpW1r3luLINLQ0Umub
         sQDo30qJT8aVvxx3C/c0m67Wh8sKMECwPwAJnVfGE+eeKOsYIqBLihBtCprjHH4bFtXz
         FvgJjqniBiU8/NK0s3BjNmMJPw5tx3/gZy5JVt7LUGra7Ewve2rLvaa/8gaVHxRfKFao
         HTAbwbthWngYa+zInbwK2SLiNnQKQx5W4Iw6wDJJlnBmY1UWPjjVDp7HeF77boKoV6Mj
         bcJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798908049; x=1799512849;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vAaQqPF4nkCDOKHGNWe8St+uH0SbIuPBJxbsdaFCcu4=;
        b=d1a7nULVZdmWaGM5AQAztUU/KZ/OxbnKdebf/eNWCGYiV2sOHDC1QInAYZahHb6ZP1
         ET6bREFAkWCX/7RMlv1ysVLkpTBBLy/dPdYBcbKNZrMVnsCsJ8Iwbe83CuUz7s5rFDdb
         s5FTBF4NXYWsvo6qfu6kFlgg/P7KF3+y8HLsZzIJpv91bb2Xsaf0gfsPsGeveL2E0LVw
         ZjEq/3Xxlckj9ZWQVbzgNbeNNh6g8Tn3cydcSyHbegV3eBCEkWwoRkwSESOwop8TpLQ9
         LB3Hf13h3VU9rWiESibWiQldXOk8IK5EogKFBhUbFyYNVDdvNXdtVTEhEiyKg3Whj5li
         3EgQ==
X-Gm-Message-State: AB4q+uEXU/x8fJA+8ZWfgHiaFrDXOEsV/DG7IWgE1RU5S45+922pqLKY
	63gPst1EOA2HcBmdwK6ZAogqJ4kPDNSs5ELIJU/V0US8eOMrbrhyTxlf6D2G9kYDU8g=
X-Gm-Gg: AZFdTZcAGou1dKhODChjY6uDsrfysUd35mNtNX6qPtWfCQKYaxeEsxQx0+tEl05MdbZ
	OuunGGyy2/k7+2WdikubpzUAaBgtPJm3A9LrsYL8fAD+LYtN9vrf+vu1gAlFig+Zf+yNlh6AE34
	dquRigPL/fJuC2AYHogyehmXlT+LqYfjSVzdgbM/LKAqrQw7HZdXUiJ2xw9EZr5dxACUMiiC3Gj
	bpDI75JmVJlpQ/6S85YBR2iLZjlc/Lu6zTwT0xte2HEmgWwcMmLz3Dc7k9BhWinF1Aak7RdExk2
	7lDRhjK6GQqLAnbrbQdTvFaRj58ZEPctOKE7iOrlfaXcCUs+urCwbbVfT7dz3b4p1gZlgVlADsF
	aLkfRyq5E6mQDoCDwoVeFLqPQLsN8LQTqIgHmc7mXle9y/yaLjnPpbggd2Y4+u88QbpQ8a1cz3q
	Phf1Dk3KKptJhfH26m6mQ3HOKAwbZ0Ap/S882CL++ccvdu3yfQU1K7gZOactCgTSLZnawJDkjdo
	0EjyBm1nXWJNHbHMkdRwOLAwIGobdfKREgYn64znVN0wo42qTuLFa6tqnlTuOLBn7BeDbUALTrS
	T7KyVgq4AYRCSpMmi4Y8hwisJwYDVSBzTdkbYHu9K+ajEIUzonaQ2Edqi2vqEwo3ILcw8fuxO4S
	lc8aO80OGUaQ1A128Xuboc7hJyby79P0gfvin7m9J/riVBJAy91IqbtfKindo53++ROMWKTg46D
	94phu7sgd7KsgyUN1tpyT/EX05T2i8r8SQS/cpUS0c3UriEChhE04XJxIY35+Ukx2TKiUeoOHs7
	DaOvo+06P63uDIVkEiQUPKDdS1iQI9Kr40Vb6VNbPMnXl+ejlchmN/QptG2UYNVhSKbdSIIdHkq
	WBV4lwL4GOiiEsW4FYIMUXE2RpM=
X-Received: by 2002:a05:7300:7c18:b0:38d:6507:30ee with SMTP id 5a478bee46e88-38d650733d4mr24608436eec.29.1798908048786;
        Sat, 02 Jan 2027 08:40:48 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm110895340eec.11.2027.01.02.08.40.47
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 08:40:48 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][PATCH 0/2] Upgrades for ot-br-posix and ot-daemon
Date: Sat,  2 Jan 2027 08:40:44 -0800
Message-ID: <20270102164046.3684345-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 16:40:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135260
Content-Type: text/plain; charset="utf-8"

Both move to the 2027.01.0 releases, which make C++17 the default and
harden the checks of DNS and SNTP responses.

Built for qemux86-64 with glibc and musl, and with clang and gcc. The
programs start, but were not tested with a Thread radio.

Khem Raj (2):
  ot-br-posix: Upgrade 2026.12.0 -> 2027.01.0
  ot-daemon: Upgrade 2026.12.0 -> 2027.01.0

 ...sable-nonnull-compare-warning-on-gcc.patch |  4 ++--
 .../ot-br-posix/default-cxx-std.patch         | 22 +++++++++----------
 ..._2026.12.0.bb => ot-br-posix_2027.01.0.bb} | 10 ++++-----
 ...on_2026.12.0.bb => ot-daemon_2027.01.0.bb} |  2 +-
 4 files changed, 18 insertions(+), 20 deletions(-)
 rename meta-networking/recipes-connectivity/openthread/{ot-br-posix_2026.12.0.bb => ot-br-posix_2027.01.0.bb} (91%)
 rename meta-networking/recipes-connectivity/openthread/{ot-daemon_2026.12.0.bb => ot-daemon_2027.01.0.bb} (96%)

